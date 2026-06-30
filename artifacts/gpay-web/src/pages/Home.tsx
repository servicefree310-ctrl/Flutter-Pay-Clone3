import React, { useState } from 'react';
import { useLocation } from 'wouter';
import { motion } from 'framer-motion';
import { 
  Search, ScanLine, Send, Phone, User, 
  Landmark, Receipt, Smartphone, MoreHorizontal,
  Eye, EyeOff, ChevronRight, Bell, Zap
} from 'lucide-react';
import { useApp } from '../store';
import { formatCurrency, formatDate } from '../lib/utils';
import { BottomNav } from '../components/BottomNav';

export function Home() {
  const { state } = useApp();
  const [, setLocation] = useLocation();
  const [showBalance, setShowBalance] = useState(false);

  const quickActions = [
    { icon: ScanLine, label: 'Scan any QR', path: '/qr', color: 'text-blue-600', bg: 'bg-blue-50' },
    { icon: User, label: 'Pay contacts', path: '/send', color: 'text-purple-600', bg: 'bg-purple-50' },
    { icon: Phone, label: 'Pay phone', path: '/send', color: 'text-green-600', bg: 'bg-green-50' },
    { icon: Landmark, label: 'Bank transfer', path: '/send', color: 'text-orange-600', bg: 'bg-orange-50' },
    { icon: Send, label: 'Pay UPI ID', path: '/send', color: 'text-teal-600', bg: 'bg-teal-50' },
    { icon: Smartphone, label: 'Recharge', path: '/recharge', color: 'text-indigo-600', bg: 'bg-indigo-50' },
    { icon: Receipt, label: 'Pay bills', path: '/bills', color: 'text-pink-600', bg: 'bg-pink-50' },
    { icon: Zap, label: 'Offers', path: '/offers', color: 'text-amber-600', bg: 'bg-amber-50' },
  ];

  return (
    <div className="h-full flex flex-col bg-gray-50 pb-20 overflow-y-auto hide-scrollbar">
      {/* Header */}
      <div className="bg-white px-6 pt-14 pb-4 flex justify-between items-center sticky top-0 z-30 shadow-sm">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-full bg-primary/10 text-primary flex items-center justify-center font-bold text-lg border border-primary/20">
            D
          </div>
          <div>
            <h2 className="text-xs text-gray-500 font-medium">Good morning</h2>
            <h1 className="text-base font-bold text-gray-900">Demo User</h1>
          </div>
        </div>
        <div className="flex gap-4">
          <button className="text-gray-600 hover:text-gray-900 relative">
            <Bell className="w-6 h-6" />
            <span className="absolute top-0 right-0 w-2.5 h-2.5 bg-red-500 border-2 border-white rounded-full"></span>
          </button>
          <button className="text-gray-600 hover:text-gray-900">
            <Search className="w-6 h-6" />
          </button>
        </div>
      </div>

      <div className="p-6 space-y-6">
        {/* Balance Card */}
        <motion.div 
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          className="bg-gradient-to-br from-blue-600 to-blue-800 rounded-2xl p-6 text-white shadow-lg relative overflow-hidden"
        >
          <div className="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full -mr-10 -mt-10 blur-xl"></div>
          <div className="absolute bottom-0 left-0 w-24 h-24 bg-blue-400/20 rounded-full -ml-8 -mb-8 blur-lg"></div>
          
          <div className="relative z-10">
            <div className="flex justify-between items-start mb-4">
              <div className="bg-white/20 px-3 py-1 rounded-full text-xs font-medium backdrop-blur-sm border border-white/20">
                HDFC Bank • 4567
              </div>
              <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/768px-Google_%22G%22_logo.svg.png" alt="GPay" className="w-6 h-6 opacity-80" />
            </div>
            <p className="text-blue-100 text-sm mb-1">Total Balance</p>
            <div className="flex items-center gap-3">
              <h2 className="text-3xl font-bold tracking-tight">
                {showBalance ? formatCurrency(state.auth.user?.balance || 0) : '••••••••'}
              </h2>
              <button 
                onClick={() => setShowBalance(!showBalance)}
                className="p-1.5 bg-white/10 rounded-full hover:bg-white/20 transition-colors"
              >
                {showBalance ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
              </button>
            </div>
          </div>
        </motion.div>

        {/* Quick Actions Grid */}
        <motion.div 
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.1 }}
          className="bg-white rounded-2xl p-5 shadow-sm border border-gray-100 grid grid-cols-4 gap-y-6 gap-x-2"
        >
          {quickActions.map((action, i) => {
            const Icon = action.icon;
            return (
              <button 
                key={i} 
                onClick={() => setLocation(action.path)}
                className="flex flex-col items-center gap-2 group"
              >
                <div className={`w-12 h-12 rounded-2xl ${action.bg} flex items-center justify-center transition-transform active:scale-95 group-hover:shadow-sm`}>
                  <Icon className={`w-6 h-6 ${action.color}`} />
                </div>
                <span className="text-[11px] font-medium text-gray-600 text-center leading-tight w-16">{action.label}</span>
              </button>
            );
          })}
        </motion.div>

        {/* People Section */}
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.2 }}
        >
          <div className="flex justify-between items-center mb-4">
            <h3 className="font-bold text-gray-900">People</h3>
            <button className="text-primary text-sm font-medium flex items-center gap-1" onClick={() => setLocation('/send')}>
              See all <ChevronRight className="w-4 h-4" />
            </button>
          </div>
          <div className="flex gap-4 overflow-x-auto hide-scrollbar pb-2 -mx-6 px-6">
            <button 
              onClick={() => setLocation('/send')}
              className="flex flex-col items-center gap-2 shrink-0 w-16"
            >
              <div className="w-14 h-14 rounded-full border-2 border-dashed border-gray-300 flex items-center justify-center text-gray-400 bg-gray-50 active:bg-gray-100">
                <Search className="w-6 h-6" />
              </div>
              <span className="text-xs font-medium text-gray-600 truncate w-full text-center">Find</span>
            </button>
            
            {state.contacts.filter(c => c.isRecent).map((contact) => (
              <button 
                key={contact.id} 
                onClick={() => setLocation(`/pay/${contact.id}`)}
                className="flex flex-col items-center gap-2 shrink-0 w-16 group"
              >
                <div className={`w-14 h-14 rounded-full ${contact.avatarColor} text-white flex items-center justify-center text-xl font-bold uppercase shadow-sm active:scale-95 transition-transform relative`}>
                  {contact.name.charAt(0)}
                  {contact.isFavorite && (
                    <div className="absolute bottom-0 right-0 w-4 h-4 bg-white rounded-full flex items-center justify-center">
                      <div className="w-3 h-3 bg-yellow-400 rounded-full"></div>
                    </div>
                  )}
                </div>
                <span className="text-xs font-medium text-gray-700 truncate w-full text-center">{contact.name.split(' ')[0]}</span>
              </button>
            ))}
          </div>
        </motion.div>

        {/* Recent Transactions */}
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.3 }}
          className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden"
        >
          <div className="p-5 border-b border-gray-100 flex justify-between items-center bg-gray-50/50">
            <h3 className="font-bold text-gray-900">Recent Activity</h3>
            <button className="text-primary text-sm font-medium" onClick={() => setLocation('/history')}>
              Show all
            </button>
          </div>
          <div className="divide-y divide-gray-50">
            {state.transactions.slice(0, 4).map((tx) => (
              <div key={tx.id} className="p-4 flex items-center gap-4 active:bg-gray-50 transition-colors cursor-pointer" onClick={() => setLocation(`/transaction/${tx.id}`)}>
                <div className={`w-12 h-12 rounded-full flex items-center justify-center shrink-0 ${
                  tx.type === 'received' || tx.type === 'cashback' ? 'bg-green-100 text-green-600' :
                  tx.status === 'failed' ? 'bg-red-100 text-red-600' :
                  'bg-blue-100 text-blue-600'
                }`}>
                  {tx.type === 'received' ? <User className="w-6 h-6" /> :
                   tx.type === 'cashback' ? <Zap className="w-6 h-6" /> :
                   tx.type === 'recharge' ? <Smartphone className="w-6 h-6" /> :
                   tx.type === 'bill' ? <Receipt className="w-6 h-6" /> :
                   <Send className="w-6 h-6" />}
                </div>
                <div className="flex-1 min-w-0">
                  <p className="font-semibold text-gray-900 truncate">{tx.title}</p>
                  <p className="text-xs text-gray-500 truncate">{formatDate(tx.dateTime)}</p>
                </div>
                <div className="text-right shrink-0">
                  <p className={`font-bold ${
                    tx.type === 'received' || tx.type === 'cashback' ? 'text-green-600' : 
                    tx.status === 'failed' ? 'text-gray-400 line-through' : 'text-gray-900'
                  }`}>
                    {tx.type === 'received' || tx.type === 'cashback' ? '+' : '-'} {formatCurrency(tx.amount)}
                  </p>
                  {tx.status === 'failed' && (
                    <p className="text-[10px] font-medium text-red-500">Failed</p>
                  )}
                </div>
              </div>
            ))}
          </div>
        </motion.div>
      </div>

      <BottomNav />
    </div>
  );
}
