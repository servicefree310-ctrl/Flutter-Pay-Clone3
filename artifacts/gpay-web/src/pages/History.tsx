import React from 'react';
import { useLocation } from 'wouter';
import { ArrowLeft, Clock, Search, Filter, TrendingUp, ArrowDownLeft, ArrowUpRight, Copy } from 'lucide-react';
import { useApp } from '../store';
import { formatCurrency, formatDate } from '../lib/utils';
import { BottomNav } from '../components/BottomNav';

export function History() {
  const { state } = useApp();
  const [, setLocation] = useLocation();

  // Calculate summaries
  const totalSent = state.transactions.filter(t => t.type === 'sent' && t.status === 'success').reduce((acc, curr) => acc + curr.amount, 0);
  const totalReceived = state.transactions.filter(t => t.type === 'received' && t.status === 'success').reduce((acc, curr) => acc + curr.amount, 0);

  // Group by date
  const groupedTransactions = state.transactions.reduce((acc, tx) => {
    const dateStr = new Date(tx.dateTime).toDateString();
    if (!acc[dateStr]) acc[dateStr] = [];
    acc[dateStr].push(tx);
    return acc;
  }, {} as Record<string, typeof state.transactions>);

  return (
    <div className="h-full flex flex-col bg-gray-50 pb-20">
      <div className="bg-white px-4 pt-12 pb-4 shadow-sm z-10 sticky top-0">
        <div className="flex items-center gap-3 mb-6">
          <button onClick={() => setLocation('/home')} className="p-2 -ml-2 rounded-full hover:bg-gray-100">
            <ArrowLeft className="w-6 h-6 text-gray-700" />
          </button>
          <h1 className="text-xl font-bold text-gray-900">Transaction History</h1>
        </div>

        <div className="relative">
          <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
          <input
            type="text"
            placeholder="Search name, number or UPI ID"
            className="w-full bg-gray-50 border border-gray-200 rounded-xl py-3 pl-12 pr-4 outline-none focus:border-primary focus:bg-white transition-colors"
          />
        </div>
      </div>

      <div className="flex-1 overflow-y-auto p-4">
        {/* Summary Cards */}
        <div className="grid grid-cols-2 gap-3 mb-6">
          <div className="bg-white p-4 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-3">
            <div className="w-10 h-10 rounded-full bg-red-50 text-red-500 flex items-center justify-center shrink-0">
              <ArrowUpRight className="w-5 h-5" />
            </div>
            <div>
              <p className="text-xs text-gray-500 font-medium">Money Sent</p>
              <p className="font-bold text-gray-900">{formatCurrency(totalSent)}</p>
            </div>
          </div>
          <div className="bg-white p-4 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-3">
            <div className="w-10 h-10 rounded-full bg-green-50 text-green-500 flex items-center justify-center shrink-0">
              <ArrowDownLeft className="w-5 h-5" />
            </div>
            <div>
              <p className="text-xs text-gray-500 font-medium">Received</p>
              <p className="font-bold text-gray-900">{formatCurrency(totalReceived)}</p>
            </div>
          </div>
        </div>

        {/* Filter Chips */}
        <div className="flex gap-2 overflow-x-auto hide-scrollbar mb-6 pb-1">
          <button className="px-4 py-1.5 bg-gray-900 text-white rounded-full text-sm font-medium whitespace-nowrap">All</button>
          <button className="px-4 py-1.5 bg-white border border-gray-200 text-gray-700 rounded-full text-sm font-medium whitespace-nowrap hover:bg-gray-50">Received</button>
          <button className="px-4 py-1.5 bg-white border border-gray-200 text-gray-700 rounded-full text-sm font-medium whitespace-nowrap hover:bg-gray-50">Sent</button>
          <button className="px-4 py-1.5 bg-white border border-gray-200 text-gray-700 rounded-full text-sm font-medium whitespace-nowrap hover:bg-gray-50">Failed</button>
        </div>

        {/* Transaction List */}
        <div className="space-y-6">
          {Object.entries(groupedTransactions).map(([date, txs]) => (
            <div key={date}>
              <h3 className="text-xs font-bold text-gray-500 uppercase tracking-wider mb-3 px-2">
                {date === new Date().toDateString() ? 'Today' : 
                 date === new Date(Date.now() - 86400000).toDateString() ? 'Yesterday' : 
                 new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })}
              </h3>
              <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden divide-y divide-gray-50">
                {txs.map(tx => (
                  <div 
                    key={tx.id} 
                    className="p-4 flex items-start gap-4 active:bg-gray-50 transition-colors"
                    onClick={() => setLocation(`/transaction/${tx.id}`)}
                  >
                    <div className={`w-12 h-12 rounded-full flex items-center justify-center shrink-0 mt-0.5 ${
                      tx.type === 'received' ? 'bg-green-100 text-green-600' :
                      tx.status === 'failed' ? 'bg-red-100 text-red-600' :
                      'bg-blue-100 text-blue-600'
                    }`}>
                      <span className="font-bold text-lg uppercase">{tx.title.charAt(0)}</span>
                    </div>
                    
                    <div className="flex-1 min-w-0">
                      <div className="flex justify-between items-start mb-0.5">
                        <p className="font-bold text-gray-900 truncate pr-2">{tx.title}</p>
                        <p className={`font-bold whitespace-nowrap ${
                          tx.type === 'received' ? 'text-green-600' : 
                          tx.status === 'failed' ? 'text-gray-400 line-through' : 'text-gray-900'
                        }`}>
                          {tx.type === 'received' ? '+' : '-'} {formatCurrency(tx.amount)}
                        </p>
                      </div>
                      
                      <div className="flex justify-between items-center text-xs text-gray-500">
                        <p className="truncate pr-2">{tx.subtitle || tx.type}</p>
                        <p className="whitespace-nowrap">{new Date(tx.dateTime).toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' })}</p>
                      </div>

                      {tx.status === 'failed' && (
                        <p className="text-xs font-medium text-red-500 mt-1">Failed</p>
                      )}
                    </div>
                  </div>
                ))}
              </div>
            </div>
          ))}
        </div>
      </div>
      
      <BottomNav />
    </div>
  );
}
