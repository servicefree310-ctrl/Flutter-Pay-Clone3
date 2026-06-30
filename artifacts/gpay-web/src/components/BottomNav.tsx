import React from 'react';
import { Link, useLocation } from 'wouter';
import { Home, PieChart, Clock, User } from 'lucide-react';
import { motion } from 'framer-motion';

const navItems = [
  { path: '/home', icon: Home, label: 'Home' },
  { path: '/analytics', icon: PieChart, label: 'Analytics' },
  { path: '/history', icon: Clock, label: 'History' },
  { path: '/profile', icon: User, label: 'Profile' },
];

export function BottomNav() {
  const [location] = useLocation();

  return (
    <div className="absolute bottom-0 w-full bg-white border-t border-gray-100 px-6 py-2 pb-6 z-40">
      <div className="flex justify-between items-center">
        {navItems.map((item) => {
          const isActive = location === item.path;
          const Icon = item.icon;
          
          return (
            <Link key={item.path} href={item.path}>
              <div className="flex flex-col items-center gap-1 p-2 cursor-pointer relative group">
                <div className={`relative z-10 transition-colors ${isActive ? 'text-primary' : 'text-gray-400 group-hover:text-gray-600'}`}>
                  <Icon size={24} strokeWidth={isActive ? 2.5 : 2} />
                </div>
                {isActive && (
                  <motion.div
                    layoutId="bottomNavIndicator"
                    className="absolute -top-1 w-12 h-1 bg-primary rounded-b-full"
                    transition={{ type: "spring", stiffness: 300, damping: 30 }}
                  />
                )}
                {isActive && (
                   <motion.div
                   layoutId="bottomNavBackground"
                   className="absolute inset-0 bg-blue-50 rounded-xl z-0"
                   transition={{ type: "spring", stiffness: 300, damping: 30 }}
                 />
                )}
                <span className={`text-[10px] font-medium z-10 ${isActive ? 'text-primary' : 'text-gray-500'}`}>
                  {item.label}
                </span>
              </div>
            </Link>
          );
        })}
      </div>
    </div>
  );
}
