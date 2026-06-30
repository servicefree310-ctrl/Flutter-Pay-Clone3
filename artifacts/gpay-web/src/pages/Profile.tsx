import React from 'react';
import { useLocation } from 'wouter';
import { ArrowLeft, Settings, Shield, Bell, HelpCircle, LogOut, ChevronRight, Moon, User as UserIcon } from 'lucide-react';
import { useApp } from '../store';
import { BottomNav } from '../components/BottomNav';

export function Profile() {
  const { state, dispatch } = useApp();
  const [, setLocation] = useLocation();
  const user = state.auth.user;

  const handleLogout = () => {
    dispatch({ type: 'LOGOUT' });
    setLocation('/');
  };

  if (!user) return null;

  return (
    <div className="h-full flex flex-col bg-gray-50 pb-20 overflow-y-auto">
      {/* Profile Header */}
      <div className="bg-gradient-to-b from-blue-600 to-primary px-6 pt-16 pb-12 text-white rounded-b-[40px] shadow-sm">
        <div className="flex items-center gap-5">
          <div className="w-20 h-20 bg-white rounded-full flex items-center justify-center text-primary text-3xl font-bold shadow-lg ring-4 ring-white/20">
            {user.name.charAt(0)}
          </div>
          <div>
            <h1 className="text-2xl font-bold mb-1">{user.name}</h1>
            <p className="text-blue-100 mb-0.5">{user.phone}</p>
            <div className="flex items-center gap-2">
              <p className="text-sm font-medium bg-white/20 px-2 py-0.5 rounded backdrop-blur-sm">
                {user.upiId}
              </p>
            </div>
          </div>
        </div>
      </div>

      <div className="px-4 -mt-6">
        {/* Quick Stats */}
        <div className="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 mb-6 flex divide-x divide-gray-100">
          <div className="flex-1 text-center py-2">
            <p className="text-xs text-gray-500 mb-1">Total Rewards</p>
            <p className="font-bold text-gray-900">₹452</p>
          </div>
          <div className="flex-1 text-center py-2 cursor-pointer hover:bg-gray-50 transition-colors rounded-lg">
            <p className="text-xs text-gray-500 mb-1">QR Code</p>
            <p className="font-bold text-primary flex items-center justify-center gap-1">
              View <ChevronRight className="w-3 h-3" />
            </p>
          </div>
        </div>

        {/* Menu Sections */}
        <div className="space-y-6">
          <MenuSection title="Account">
            <MenuItem icon={UserIcon} title="Personal Info" />
            <MenuItem icon={Shield} title="Privacy & Security" subtitle="Biometrics, App Lock" />
            <MenuItem icon={Settings} title="Bank Accounts" subtitle="1 account linked" />
          </MenuSection>

          <MenuSection title="Preferences">
            <MenuItem icon={Bell} title="Notifications" />
            <MenuItem icon={Moon} title="Dark Theme" subtitle="System default" toggle />
          </MenuSection>

          <MenuSection title="Help & Support">
            <MenuItem icon={HelpCircle} title="Get Help" subtitle="FAQ, Contact Support" />
            <MenuItem icon={Shield} title="Report an Issue" />
          </MenuSection>

          <button 
            onClick={handleLogout}
            className="w-full bg-white rounded-2xl shadow-sm border border-gray-100 p-4 flex items-center gap-4 text-red-500 font-semibold hover:bg-red-50 transition-colors active:scale-[0.98]"
          >
            <LogOut className="w-6 h-6" />
            Logout
          </button>
        </div>
      </div>

      <BottomNav />
    </div>
  );
}

function MenuSection({ title, children }: { title: string, children: React.ReactNode }) {
  return (
    <div>
      <h3 className="text-xs font-bold text-gray-500 uppercase tracking-wider mb-2 px-2">{title}</h3>
      <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden divide-y divide-gray-50">
        {children}
      </div>
    </div>
  );
}

function MenuItem({ icon: Icon, title, subtitle, toggle }: { icon: any, title: string, subtitle?: string, toggle?: boolean }) {
  return (
    <div className="p-4 flex items-center gap-4 hover:bg-gray-50 cursor-pointer transition-colors active:bg-gray-100">
      <div className="w-10 h-10 rounded-full bg-gray-50 flex items-center justify-center shrink-0">
        <Icon className="w-5 h-5 text-gray-600" />
      </div>
      <div className="flex-1 min-w-0">
        <p className="font-semibold text-gray-900">{title}</p>
        {subtitle && <p className="text-xs text-gray-500">{subtitle}</p>}
      </div>
      {toggle ? (
        <div className="w-11 h-6 bg-gray-200 rounded-full relative">
          <div className="w-5 h-5 bg-white rounded-full absolute left-0.5 top-0.5 shadow-sm"></div>
        </div>
      ) : (
        <ChevronRight className="w-5 h-5 text-gray-400" />
      )}
    </div>
  );
}
