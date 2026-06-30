import React, { useState } from 'react';
import { useLocation } from 'wouter';
import { motion, AnimatePresence } from 'framer-motion';
import { ArrowLeft, Search, User, CreditCard, Send, CheckCircle2, ChevronRight } from 'lucide-react';
import { useApp } from '../store';
import { Contact } from '../store';

export function SendMoney() {
  const [activeTab, setActiveTab] = useState<'contacts' | 'upi' | 'bank'>('contacts');
  const [searchQuery, setSearchQuery] = useState('');
  const [upiId, setUpiId] = useState('');
  const { state } = useApp();
  const [, setLocation] = useLocation();

  const filteredContacts = state.contacts.filter(c => 
    c.name.toLowerCase().includes(searchQuery.toLowerCase()) || 
    c.phone.includes(searchQuery)
  );

  return (
    <div className="h-full flex flex-col bg-gray-50">
      <div className="bg-white pt-12 pb-2 px-4 shadow-sm z-10">
        <div className="flex items-center gap-3 mb-4">
          <button onClick={() => setLocation('/home')} className="p-2 -ml-2 rounded-full hover:bg-gray-100">
            <ArrowLeft className="w-6 h-6 text-gray-700" />
          </button>
          <h1 className="text-xl font-bold text-gray-900">Send Money</h1>
        </div>

        <div className="flex gap-1 bg-gray-100 p-1 rounded-xl">
          {(['contacts', 'upi', 'bank'] as const).map((tab) => (
            <button
              key={tab}
              onClick={() => setActiveTab(tab)}
              className={`flex-1 py-2 text-sm font-medium rounded-lg capitalize transition-all ${
                activeTab === tab 
                  ? 'bg-white text-gray-900 shadow-sm' 
                  : 'text-gray-500 hover:text-gray-700'
              }`}
            >
              {tab === 'upi' ? 'UPI ID' : tab}
            </button>
          ))}
        </div>
      </div>

      <div className="flex-1 overflow-y-auto">
        <AnimatePresence mode="wait">
          {activeTab === 'contacts' && (
            <motion.div
              key="contacts"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: 20 }}
              className="p-4"
            >
              <div className="relative mb-6">
                <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
                <input
                  type="text"
                  placeholder="Search name or number"
                  value={searchQuery}
                  onChange={(e) => setSearchQuery(e.target.value)}
                  className="w-full bg-white border border-gray-200 rounded-2xl py-3.5 pl-12 pr-4 outline-none focus:border-primary focus:ring-2 focus:ring-primary/20 shadow-sm"
                />
              </div>

              {!searchQuery && (
                <div className="mb-6">
                  <h3 className="text-sm font-semibold text-gray-500 mb-3 px-2">Recents</h3>
                  <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden divide-y divide-gray-50">
                    {state.contacts.filter(c => c.isRecent).slice(0, 3).map(contact => (
                      <ContactRow key={contact.id} contact={contact} onClick={() => setLocation(`/pay/${contact.id}`)} />
                    ))}
                  </div>
                </div>
              )}

              <div>
                <h3 className="text-sm font-semibold text-gray-500 mb-3 px-2">
                  {searchQuery ? 'Search Results' : 'All Contacts'}
                </h3>
                <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden divide-y divide-gray-50">
                  {filteredContacts.length > 0 ? (
                    filteredContacts.map(contact => (
                      <ContactRow key={contact.id} contact={contact} onClick={() => setLocation(`/pay/${contact.id}`)} />
                    ))
                  ) : (
                    <div className="p-8 text-center text-gray-500">
                      No contacts found
                    </div>
                  )}
                </div>
              </div>
            </motion.div>
          )}

          {activeTab === 'upi' && (
            <motion.div
              key="upi"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: 20 }}
              className="p-6"
            >
              <div className="bg-white rounded-2xl p-6 shadow-sm border border-gray-100">
                <div className="w-12 h-12 bg-blue-50 text-blue-600 rounded-full flex items-center justify-center mb-4">
                  <Send className="w-6 h-6" />
                </div>
                <h2 className="text-lg font-bold text-gray-900 mb-1">Enter UPI ID</h2>
                <p className="text-sm text-gray-500 mb-6">Pay any UPI app using their UPI ID or number.</p>
                
                <input
                  type="text"
                  placeholder="e.g. name@bank"
                  value={upiId}
                  onChange={(e) => setUpiId(e.target.value)}
                  className="w-full border-b-2 border-gray-200 py-3 outline-none focus:border-primary text-lg transition-colors bg-transparent"
                  autoFocus
                />
                
                <button
                  disabled={!upiId.includes('@')}
                  className="w-full mt-8 bg-primary hover:bg-blue-700 disabled:bg-gray-200 disabled:text-gray-400 text-white font-semibold py-4 rounded-xl transition-colors"
                >
                  Verify & Pay
                </button>
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}

function ContactRow({ contact, onClick }: { contact: Contact; onClick: () => void }) {
  return (
    <button 
      onClick={onClick}
      className="w-full p-4 flex items-center gap-4 hover:bg-gray-50 active:bg-gray-100 transition-colors text-left"
    >
      <div className={`w-12 h-12 rounded-full ${contact.avatarColor} text-white flex items-center justify-center font-bold text-lg shrink-0`}>
        {contact.name.charAt(0)}
      </div>
      <div className="flex-1 min-w-0">
        <h4 className="font-semibold text-gray-900 truncate flex items-center gap-1.5">
          {contact.name}
          <CheckCircle2 className="w-3.5 h-3.5 text-green-500" />
        </h4>
        <p className="text-sm text-gray-500 truncate">{contact.phone}</p>
      </div>
      <ChevronRight className="w-5 h-5 text-gray-400" />
    </button>
  );
}
