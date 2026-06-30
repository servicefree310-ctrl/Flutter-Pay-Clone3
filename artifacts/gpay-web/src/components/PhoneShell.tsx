import React from 'react';

export function PhoneShell({ children }: { children: React.ReactNode }) {
  return (
    <div className="min-h-screen w-full flex items-center justify-center bg-[#E5E7EB] sm:py-8">
      <div className="relative w-full h-[100dvh] sm:w-[390px] sm:h-[844px] bg-background sm:rounded-[40px] sm:shadow-2xl overflow-hidden flex flex-col border sm:border-gray-300">
        <PhoneStatusBar />
        <div className="flex-1 overflow-y-auto overflow-x-hidden relative scroll-smooth hide-scrollbar bg-gray-50">
          {children}
        </div>
      </div>
    </div>
  );
}

function PhoneStatusBar() {
  const [time, setTime] = React.useState('9:41');

  React.useEffect(() => {
    const updateTime = () => {
      const now = new Date();
      setTime(`${now.getHours()}:${now.getMinutes().toString().padStart(2, '0')}`);
    };
    updateTime();
    const interval = setInterval(updateTime, 1000 * 60);
    return () => clearInterval(interval);
  }, []);

  return (
    <div className="h-12 w-full flex justify-between items-center px-6 pt-2 shrink-0 z-50 bg-transparent absolute top-0 pointer-events-none mix-blend-difference text-white">
      <div className="text-sm font-semibold">{time}</div>
      <div className="flex gap-1.5 items-center">
        <svg className="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
          <path d="M12 20V10M18 20V4M6 20v-4" strokeLinecap="round" strokeLinejoin="round"/>
        </svg>
        <svg className="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
          <path d="M5 12.55a11 11 0 0114.08 0M1.42 9a16 16 0 0121.16 0M8.53 16.11a6 6 0 016.95 0M12 20h.01" strokeLinecap="round" strokeLinejoin="round"/>
        </svg>
        <svg className="w-5 h-5" viewBox="0 0 24 24" fill="currentColor">
          <path d="M20 18h2V6h-2v12zm-4-4h2V6h-2v8zm-4-4h2V6h-2v4z"/>
        </svg>
      </div>
    </div>
  );
}
