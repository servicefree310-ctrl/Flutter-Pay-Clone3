import React, { createContext, useContext, useReducer, ReactNode } from 'react';

export type TransactionType = 'sent' | 'received' | 'recharge' | 'bill' | 'cashback' | 'failed';
export type TransactionStatus = 'success' | 'pending' | 'failed';

export interface Transaction {
  id: string;
  title: string;
  subtitle: string;
  amount: number;
  type: TransactionType;
  status: TransactionStatus;
  dateTime: Date;
  receiverUpiId: string;
  upiTransactionId?: string;
  note?: string;
}

export interface Contact {
  id: string;
  name: string;
  phone: string;
  upiId: string;
  isRecent: boolean;
  isFavorite: boolean;
  avatarColor?: string;
}

interface User {
  name: string;
  phone: string;
  upiId: string;
  balance: number;
}

interface AuthState {
  isLoggedIn: boolean;
  user: User | null;
}

interface AppState {
  auth: AuthState;
  transactions: Transaction[];
  contacts: Contact[];
}

type Action =
  | { type: 'LOGIN'; payload: { phone: string } }
  | { type: 'LOGOUT' }
  | { type: 'ADD_TRANSACTION'; payload: Transaction }
  | { type: 'UPDATE_BALANCE'; payload: number }
  | { type: 'ADD_CONTACT'; payload: Contact };

const generateId = () => Math.random().toString(36).substring(2, 9);

const INITIAL_CONTACTS: Contact[] = [
  { id: 'c1', name: 'Rahul Sharma', phone: '9876543210', upiId: 'rahul@okicici', isRecent: true, isFavorite: true, avatarColor: 'bg-blue-500' },
  { id: 'c2', name: 'Priya Patel', phone: '9876543211', upiId: 'priya@okhdfc', isRecent: true, isFavorite: false, avatarColor: 'bg-pink-500' },
  { id: 'c3', name: 'Amit Kumar', phone: '9876543212', upiId: 'amit@oksbi', isRecent: true, isFavorite: true, avatarColor: 'bg-green-500' },
  { id: 'c4', name: 'Neha Singh', phone: '9876543213', upiId: 'neha@okaxis', isRecent: true, isFavorite: false, avatarColor: 'bg-purple-500' },
  { id: 'c5', name: 'Vikram Reddy', phone: '9876543214', upiId: 'vikram@okicici', isRecent: true, isFavorite: false, avatarColor: 'bg-indigo-500' },
  { id: 'c6', name: 'Sneha Gupta', phone: '9876543215', upiId: 'sneha@okhdfc', isRecent: true, isFavorite: true, avatarColor: 'bg-yellow-500' },
  { id: 'c7', name: 'Aditya Verma', phone: '9876543216', upiId: 'aditya@oksbi', isRecent: false, isFavorite: false, avatarColor: 'bg-orange-500' },
  { id: 'c8', name: 'Pooja Desai', phone: '9876543217', upiId: 'pooja@okaxis', isRecent: false, isFavorite: false, avatarColor: 'bg-teal-500' },
];

const INITIAL_TRANSACTIONS: Transaction[] = [
  { id: 't1', title: 'Rahul Sharma', subtitle: 'Paid for dinner', amount: 850, type: 'sent', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 2), receiverUpiId: 'rahul@okicici', upiTransactionId: '123456789012' },
  { id: 't2', title: 'Jio Prepaid', subtitle: 'Mobile Recharge', amount: 299, type: 'recharge', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 24), receiverUpiId: 'jio@okbiz', upiTransactionId: '123456789013' },
  { id: 't3', title: 'Priya Patel', subtitle: 'Rent split', amount: 4500, type: 'received', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 48), receiverUpiId: 'priya@okhdfc', upiTransactionId: '123456789014' },
  { id: 't4', title: 'Zomato', subtitle: 'Food delivery', amount: 345, type: 'sent', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 72), receiverUpiId: 'zomato@okbiz', upiTransactionId: '123456789015' },
  { id: 't5', title: 'Cashback', subtitle: 'GPay Reward', amount: 25, type: 'cashback', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 73), receiverUpiId: 'gpay@okbiz' },
  { id: 't6', title: 'BESCOM', subtitle: 'Electricity Bill', amount: 1240, type: 'bill', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 96), receiverUpiId: 'bescom@okbiz', upiTransactionId: '123456789016' },
  { id: 't7', title: 'Amit Kumar', subtitle: 'Movie tickets', amount: 600, type: 'sent', status: 'failed', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 120), receiverUpiId: 'amit@oksbi', upiTransactionId: '123456789017' },
  { id: 't8', title: 'Salary', subtitle: 'Acme Corp', amount: 45000, type: 'received', status: 'success', dateTime: new Date(Date.now() - 1000 * 60 * 60 * 240), receiverUpiId: 'acme@okbiz', upiTransactionId: '123456789018' },
];

const INITIAL_STATE: AppState = {
  auth: {
    isLoggedIn: false,
    user: null,
  },
  transactions: INITIAL_TRANSACTIONS,
  contacts: INITIAL_CONTACTS,
};

function appReducer(state: AppState, action: Action): AppState {
  switch (action.type) {
    case 'LOGIN':
      return {
        ...state,
        auth: {
          isLoggedIn: true,
          user: {
            name: 'Demo User',
            phone: action.payload.phone,
            upiId: 'demo@okicici',
            balance: 12580.50,
          },
        },
      };
    case 'LOGOUT':
      return {
        ...state,
        auth: {
          isLoggedIn: false,
          user: null,
        },
      };
    case 'ADD_TRANSACTION':
      return {
        ...state,
        transactions: [action.payload, ...state.transactions],
      };
    case 'UPDATE_BALANCE':
      if (state.auth.user) {
        return {
          ...state,
          auth: {
            ...state.auth,
            user: {
              ...state.auth.user,
              balance: state.auth.user.balance + action.payload,
            },
          },
        };
      }
      return state;
    case 'ADD_CONTACT':
      return {
        ...state,
        contacts: [...state.contacts, action.payload],
      };
    default:
      return state;
  }
}

const AppContext = createContext<{
  state: AppState;
  dispatch: React.Dispatch<Action>;
} | undefined>(undefined);

export function AppProvider({ children }: { children: ReactNode }) {
  const [state, dispatch] = useReducer(appReducer, INITIAL_STATE);

  return (
    <AppContext.Provider value={{ state, dispatch }}>
      {children}
    </AppContext.Provider>
  );
}

export function useApp() {
  const context = useContext(AppContext);
  if (context === undefined) {
    throw new Error('useApp must be used within an AppProvider');
  }
  return context;
}
