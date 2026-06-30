import { QueryClient, QueryClientProvider } from '@tanstack/react-query';
import { Toaster } from '@/components/ui/toaster';
import { TooltipProvider } from '@/components/ui/tooltip';
import NotFound from '@/pages/not-found';
import { Route, Switch, Router as WouterRouter, useLocation } from 'wouter';
import { useEffect } from 'react';

import { AppProvider, useApp } from './store';
import { PhoneShell } from './components/PhoneShell';

import { Login } from './pages/Login';
import { Otp } from './pages/Otp';
import { Home } from './pages/Home';
import { SendMoney } from './pages/SendMoney';
import { Payment } from './pages/Payment';
import { PaymentSuccess } from './pages/PaymentSuccess';
import { History } from './pages/History';
import { TransactionDetail } from './pages/TransactionDetail';
import { Profile } from './pages/Profile';

const queryClient = new QueryClient();

// Auth Guard Component
function ProtectedRoute({ component: Component }: { component: React.ComponentType }) {
  const { state } = useApp();
  const [, setLocation] = useLocation();

  useEffect(() => {
    if (!state.auth.isLoggedIn) {
      setLocation('/');
    }
  }, [state.auth.isLoggedIn, setLocation]);

  if (!state.auth.isLoggedIn) return null;

  return <Component />;
}

// Redirect if already logged in
function AuthRoute({ component: Component }: { component: React.ComponentType }) {
  const { state } = useApp();
  const [, setLocation] = useLocation();

  useEffect(() => {
    if (state.auth.isLoggedIn) {
      setLocation('/home');
    }
  }, [state.auth.isLoggedIn, setLocation]);

  if (state.auth.isLoggedIn) return null;

  return <Component />;
}

function Router() {
  return (
    <Switch>
      <Route path="/" component={() => <AuthRoute component={Login} />} />
      <Route path="/otp" component={() => <AuthRoute component={Otp} />} />
      
      <Route path="/home" component={() => <ProtectedRoute component={Home} />} />
      <Route path="/send" component={() => <ProtectedRoute component={SendMoney} />} />
      <Route path="/pay/:contactId" component={() => <ProtectedRoute component={Payment} />} />
      <Route path="/pay-success/:id" component={() => <ProtectedRoute component={PaymentSuccess} />} />
      <Route path="/history" component={() => <ProtectedRoute component={History} />} />
      <Route path="/transaction/:id" component={() => <ProtectedRoute component={TransactionDetail} />} />
      <Route path="/profile" component={() => <ProtectedRoute component={Profile} />} />
      
      {/* Fallback routes for uncompleted features */}
      <Route path="/analytics" component={() => <ProtectedRoute component={Home} />} />
      <Route path="/qr" component={() => <ProtectedRoute component={Home} />} />
      <Route path="/recharge" component={() => <ProtectedRoute component={Home} />} />
      <Route path="/bills" component={() => <ProtectedRoute component={Home} />} />
      <Route path="/offers" component={() => <ProtectedRoute component={Home} />} />
      
      <Route component={NotFound} />
    </Switch>
  );
}

function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <TooltipProvider>
        <AppProvider>
          <WouterRouter base={import.meta.env.BASE_URL.replace(/\/$/, '')}>
            <PhoneShell>
              <Router />
            </PhoneShell>
          </WouterRouter>
        </AppProvider>
        <Toaster />
      </TooltipProvider>
    </QueryClientProvider>
  );
}

export default App;
