import React, { useState, useEffect } from 'react';
import { useLocation, useParams } from 'wouter';
import { motion, AnimatePresence } from 'framer-motion';
import { ArrowLeft, CheckCircle2, ShieldCheck, Loader2 } from 'lucide-react';
import { useApp } from '../store';
import { formatCurrency } from '../lib/utils';

export function Payment() {
  const { contactId } = useParams();
  const { state, dispatch } = useApp();
  const [, setLocation] = useLocation();
  const [amount, setAmount] = useState('');
  const [note, setNote] = useState('');
  const [isProcessing, setIsProcessing] = useState(false);

  const contact = state.contacts.find(c => c.id === contactId);

  // If directly hitting /pay without contact, fallback
  if (!contact) {
    setLocation('/home');
    return null;
  }

  const handleNumberClick = (num: string) => {
    if (amount === '0' && num === '0') return;
    if (amount.includes('.') && num === '.') return;
    if (amount.split('.')[1]?.length >= 2) return;
    if (amount.length > 7) return; // limit large numbers
    
    setAmount(prev => prev === '0' && num !== '.' ? num : prev + num);
  };

  const handleBackspace = () => {
    setAmount(prev => prev.slice(0, -1));
  };

  const handlePay = () => {
    const numAmount = parseFloat(amount);
    if (!numAmount || numAmount <= 0) return;

    setIsProcessing(true);

    // Simulate API delay
    setTimeout(() => {
      const newTx = {
        id: Math.random().toString(36).substring(2, 9),
        title: contact.name,
        subtitle: note || 'Money Sent',
        amount: numAmount,
        type: 'sent' as const,
        status: 'success' as const,
        dateTime: new Date(),
        receiverUpiId: contact.upiId,
        upiTransactionId: Math.floor(Math.random() * 1000000000000).toString(),
        note
      };

      dispatch({ type: 'ADD_TRANSACTION', payload: newTx });
      dispatch({ type: 'UPDATE_BALANCE', payload: -numAmount });
      
      setLocation(`/pay-success/${newTx.id}`);
    }, 2000);
  };

  return (
    <div className="h-full flex flex-col bg-white">
      {/* Header */}
      <div className="px-4 py-4 flex items-center justify-between sticky top-0 bg-white/80 backdrop-blur-md z-10">
        <button onClick={() => setLocation(-1)} className="p-2 -ml-2 rounded-full hover:bg-gray-100 transition-colors">
          <ArrowLeft className="w-6 h-6 text-gray-700" />
        </button>
        <div className="flex items-center gap-1 text-sm font-medium text-green-600 bg-green-50 px-3 py-1 rounded-full">
          <ShieldCheck className="w-4 h-4" /> 100% Secure
        </div>
      </div>

      {/* Receiver Info */}
      <div className="flex flex-col items-center mt-2 px-6">
        <div className={`w-20 h-20 rounded-full ${contact.avatarColor} text-white flex items-center justify-center text-3xl font-bold shadow-md mb-3`}>
          {contact.name.charAt(0)}
        </div>
        <h2 className="text-xl font-bold text-gray-900 flex items-center gap-1.5">
          {contact.name}
          <CheckCircle2 className="w-5 h-5 text-green-500" />
        </h2>
        <p className="text-sm text-gray-500">{contact.phone} • {contact.upiId}</p>
        <p className="text-xs text-gray-400 mt-1">Banking name: {contact.name.toUpperCase()}</p>
      </div>

      {/* Amount Input */}
      <div className="flex-1 flex flex-col items-center justify-center mt-8">
        <div className="flex items-center justify-center min-h-[80px]">
          <span className={`text-4xl font-semibold mr-1 transition-colors ${amount ? 'text-gray-900' : 'text-gray-300'}`}>₹</span>
          <span className={`text-5xl font-bold tracking-tight transition-colors ${amount ? 'text-gray-900' : 'text-gray-300'}`}>
            {amount || '0'}
          </span>
        </div>
        
        <input
          type="text"
          placeholder="Add a note (optional)"
          value={note}
          onChange={(e) => setNote(e.target.value)}
          className="mt-6 bg-gray-50 border border-gray-200 rounded-full px-6 py-2.5 text-sm outline-none focus:border-primary focus:ring-2 focus:ring-primary/20 w-3/4 text-center placeholder:text-gray-400"
          maxLength={50}
        />
      </div>

      {/* Bottom Action Area */}
      <div className="p-4 bg-white rounded-t-3xl shadow-[0_-4px_20px_rgba(0,0,0,0.05)] mt-auto relative z-20">
        <div className="bg-blue-50/50 border border-blue-100 rounded-2xl p-4 flex items-center gap-3 mb-4">
          <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/768px-Google_%22G%22_logo.svg.png" className="w-6 h-6" alt="Bank" />
          <div className="flex-1">
            <p className="text-sm font-semibold text-gray-900">HDFC Bank •••• 4567</p>
            <p className="text-xs text-gray-500">Balance: {formatCurrency(state.auth.user?.balance || 0)}</p>
          </div>
        </div>

        <button
          onClick={handlePay}
          disabled={!amount || parseFloat(amount) <= 0 || isProcessing}
          className="w-full bg-primary hover:bg-blue-700 disabled:bg-gray-300 disabled:text-gray-500 text-white font-bold py-4 rounded-xl transition-all active:scale-[0.98] flex justify-center items-center gap-2 overflow-hidden relative"
        >
          {isProcessing ? (
            <>
              <Loader2 className="w-5 h-5 animate-spin" />
              Processing...
            </>
          ) : (
            `Pay ${amount ? formatCurrency(parseFloat(amount)) : ''}`
          )}
          
          {/* Button highlight effect */}
          {!isProcessing && amount && parseFloat(amount) > 0 && (
            <motion.div 
              className="absolute inset-0 bg-white/20 w-1/2 skew-x-12 -ml-[100%]"
              animate={{ ml: ["-100%", "200%"] }}
              transition={{ repeat: Infinity, duration: 1.5, ease: "easeInOut", repeatDelay: 3 }}
            />
          )}
        </button>

        {/* Custom Numpad */}
        <div className="grid grid-cols-3 gap-2 mt-4 select-none">
          {[1, 2, 3, 4, 5, 6, 7, 8, 9, '.', 0].map((num) => (
            <button
              key={num}
              onClick={() => handleNumberClick(num.toString())}
              className="py-4 text-2xl font-medium text-gray-800 hover:bg-gray-100 rounded-xl transition-colors active:bg-gray-200"
            >
              {num}
            </button>
          ))}
          <button
            onClick={handleBackspace}
            className="py-4 flex justify-center items-center text-gray-800 hover:bg-gray-100 rounded-xl transition-colors active:bg-gray-200"
          >
            <svg className="w-8 h-8" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              <path d="M21 4H8l-7 8 7 8h13a2 2 0 002-2V6a2 2 0 00-2-2z" />
              <path d="M18 9l-6 6M12 9l6 6" />
            </svg>
          </button>
        </div>
      </div>
      
      {/* Overlay during processing */}
      <AnimatePresence>
        {isProcessing && (
          <motion.div 
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            className="absolute inset-0 bg-white/60 backdrop-blur-sm z-50 flex flex-col items-center justify-center"
          >
            <div className="w-20 h-20 bg-white rounded-2xl shadow-xl flex items-center justify-center border border-gray-100 mb-4">
              <Loader2 className="w-10 h-10 text-primary animate-spin" />
            </div>
            <p className="text-gray-900 font-semibold text-lg">Processing payment</p>
            <p className="text-gray-500 text-sm">Please do not close the app</p>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
