import React from 'react';
import { useLocation, useParams } from 'wouter';
import { ArrowLeft, Share2, AlertCircle, RefreshCw, Download, CheckCircle2, XCircle, Copy } from 'lucide-react';
import { useApp } from '../store';
import { formatCurrency, formatDate } from '../lib/utils';

export function TransactionDetail() {
  const { id } = useParams();
  const { state } = useApp();
  const [, setLocation] = useLocation();

  const tx = state.transactions.find(t => t.id === id);

  if (!tx) {
    setLocation('/history');
    return null;
  }

  const isSuccess = tx.status === 'success';
  const isFailed = tx.status === 'failed';
  const isReceived = tx.type === 'received';

  return (
    <div className="h-full flex flex-col bg-gray-50">
      <div className={`px-4 pt-12 pb-16 transition-colors ${
        isFailed ? 'bg-red-600' : isReceived ? 'bg-green-600' : 'bg-primary'
      }`}>
        <div className="flex items-center justify-between text-white mb-6">
          <button onClick={() => setLocation(-1)} className="p-2 -ml-2 rounded-full hover:bg-white/20">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <div className="flex gap-2">
            <button className="p-2 rounded-full hover:bg-white/20"><AlertCircle className="w-5 h-5" /></button>
            <button className="p-2 rounded-full hover:bg-white/20"><Share2 className="w-5 h-5" /></button>
          </div>
        </div>

        <div className="text-center text-white">
          <div className="flex justify-center mb-4">
            {isFailed ? (
              <XCircle className="w-16 h-16 opacity-90" />
            ) : (
              <CheckCircle2 className="w-16 h-16 opacity-90" />
            )}
          </div>
          <h2 className="text-4xl font-bold mb-2 tracking-tight">
            {formatCurrency(tx.amount)}
          </h2>
          <p className="text-white/80 font-medium text-lg">
            {isFailed ? 'Payment Failed' : 
             isReceived ? 'Payment Received' : 'Payment Successful'}
          </p>
        </div>
      </div>

      <div className="flex-1 px-4 -mt-8">
        <div className="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6">
          <div className="flex items-center gap-4 border-b border-gray-100 pb-5 mb-5">
            <div className="w-14 h-14 bg-gray-100 rounded-full flex items-center justify-center text-2xl font-bold text-gray-600 shrink-0">
              {tx.title.charAt(0)}
            </div>
            <div>
              <p className="text-sm text-gray-500 mb-0.5">{isReceived ? 'From' : 'To'}</p>
              <h3 className="font-bold text-gray-900 text-lg leading-tight">{tx.title}</h3>
              <p className="text-sm text-gray-500">{tx.receiverUpiId}</p>
            </div>
          </div>

          <div className="space-y-4">
            <div>
              <p className="text-xs text-gray-500 mb-1">Date & Time</p>
              <p className="font-medium text-gray-900">{formatDate(tx.dateTime)}</p>
            </div>

            {tx.upiTransactionId && (
              <div className="flex justify-between items-center">
                <div>
                  <p className="text-xs text-gray-500 mb-1">UPI Transaction ID</p>
                  <p className="font-medium text-gray-900 font-mono">{tx.upiTransactionId}</p>
                </div>
                <button className="p-2 text-primary hover:bg-blue-50 rounded-lg">
                  <Copy className="w-4 h-4" />
                </button>
              </div>
            )}

            {tx.note && (
              <div>
                <p className="text-xs text-gray-500 mb-1">Note</p>
                <p className="font-medium text-gray-900 bg-gray-50 p-3 rounded-xl italic">"{tx.note}"</p>
              </div>
            )}
            
            <div className="pt-4 border-t border-gray-100">
              <p className="text-xs text-gray-500 mb-2">Debited from</p>
              <div className="flex items-center gap-2">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/768px-Google_%22G%22_logo.svg.png" className="w-5 h-5 opacity-60" alt="" />
                <span className="font-medium text-gray-900 text-sm">HDFC Bank •••• 4567</span>
              </div>
            </div>
          </div>
        </div>

        <div className="space-y-3 pb-8">
          {isFailed ? (
            <button className="w-full py-4 bg-primary text-white font-semibold rounded-xl flex items-center justify-center gap-2 active:scale-[0.98] transition-transform">
              <RefreshCw className="w-5 h-5" /> Retry Payment
            </button>
          ) : !isReceived && (
            <button className="w-full py-4 bg-white border border-gray-200 text-gray-900 font-semibold rounded-xl flex items-center justify-center gap-2 hover:bg-gray-50 active:scale-[0.98] transition-all">
              <RefreshCw className="w-5 h-5 text-primary" /> Pay Again
            </button>
          )}
          
          {isSuccess && (
            <button className="w-full py-4 bg-white border border-gray-200 text-gray-900 font-semibold rounded-xl flex items-center justify-center gap-2 hover:bg-gray-50 active:scale-[0.98] transition-all">
              <Download className="w-5 h-5 text-gray-500" /> Download Receipt
            </button>
          )}
        </div>
      </div>
    </div>
  );
}
