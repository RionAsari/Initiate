import React from 'react';
import { useInitiaWallet } from '@initia/interwovenkit-react';

export function App() {
  const { accounts, connect, disconnect, connected } = useInitiaWallet();

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-900 to-slate-800">
      <header className="border-b border-slate-700">
        <div className="max-w-7xl mx-auto px-4 py-6 sm:px-6 lg:px-8">
          <h1 className="text-3xl font-bold text-white">Insightly</h1>
          <p className="text-slate-400 mt-1">Social Prediction Markets for Friend Groups</p>
        </div>
      </header>

      <main className="max-w-7xl mx-auto px-4 py-12 sm:px-6 lg:px-8">
        {!connected ? (
          <div className="text-center">
            <p className="text-white mb-4">Connect your wallet to get started</p>
            <button
              onClick={() => connect()}
              className="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded"
            >
              Connect Wallet
            </button>
          </div>
        ) : (
          <div className="text-white">
            <p>Connected accounts: {accounts.length}</p>
            <button
              onClick={() => disconnect()}
              className="bg-red-600 hover:bg-red-700 text-white font-bold py-2 px-4 rounded mt-4"
            >
              Disconnect
            </button>
          </div>
        )}
      </main>
    </div>
  );
}

export default App;
