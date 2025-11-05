import { useState, useEffect } from 'react'
import Layout from '../components/Layout'
import api from '../services/api'

const Dashboard = () => {
  const [stats, setStats] = useState(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    fetchStats()
  }, [])

  const fetchStats = async () => {
    try {
      const response = await api.get('/api/v1/dashboard/stats')
      setStats(response.data)
    } catch (error) {
      console.error('Error fetching stats:', error)
    } finally {
      setLoading(false)
    }
  }

  if (loading) {
    return (
      <Layout>
        <div className="text-center py-12">
          <div className="text-slate-600">Loading dashboard...</div>
        </div>
      </Layout>
    )
  }

  const formatCurrency = (amount) => {
    return new Intl.NumberFormat('en-US', {
      style: 'currency',
      currency: 'USD'
    }).format(amount)
  }

  return (
    <Layout>
      <div className="space-y-6">
        <h1 className="text-3xl font-bold text-slate-900">Dashboard</h1>

        <div className="grid grid-cols-1 gap-5 sm:grid-cols-3">
          <div className="bg-white overflow-hidden shadow rounded-lg">
            <div className="p-5">
              <div className="flex items-center">
                <div className="flex-shrink-0">
                  <div className="text-slate-400 text-sm font-medium">Total Income</div>
                </div>
              </div>
              <div className="mt-2 text-3xl font-semibold text-slate-900">
                {formatCurrency(stats?.total_income || 0)}
              </div>
            </div>
          </div>

          <div className="bg-white overflow-hidden shadow rounded-lg">
            <div className="p-5">
              <div className="flex items-center">
                <div className="flex-shrink-0">
                  <div className="text-slate-400 text-sm font-medium">Total Expenses</div>
                </div>
              </div>
              <div className="mt-2 text-3xl font-semibold text-slate-900">
                {formatCurrency(stats?.total_expenses || 0)}
              </div>
            </div>
          </div>

          <div className="bg-white overflow-hidden shadow rounded-lg">
            <div className="p-5">
              <div className="flex items-center">
                <div className="flex-shrink-0">
                  <div className="text-slate-400 text-sm font-medium">Balance</div>
                </div>
              </div>
              <div
                className={`mt-2 text-3xl font-semibold ${
                  (stats?.balance || 0) >= 0 ? 'text-slate-900' : 'text-slate-600'
                }`}
              >
                {formatCurrency(stats?.balance || 0)}
              </div>
            </div>
          </div>
        </div>

        <div className="grid grid-cols-1 gap-5 lg:grid-cols-2">
          <div className="bg-white shadow rounded-lg">
            <div className="px-4 py-5 sm:p-6">
              <h3 className="text-lg leading-6 font-medium text-slate-900 mb-4">
                Expenses by Category
              </h3>
              {stats?.expenses_by_category?.length > 0 ? (
                <div className="space-y-3">
                  {stats.expenses_by_category.map((item, index) => (
                    <div key={index} className="flex items-center justify-between">
                      <div className="flex items-center">
                        <div
                          className="w-4 h-4 rounded mr-2"
                          style={{ backgroundColor: item.color }}
                        ></div>
                        <span className="text-slate-700">{item.category}</span>
                      </div>
                      <span className="font-semibold text-slate-900">
                        {formatCurrency(item.amount)}
                      </span>
                    </div>
                  ))}
                </div>
              ) : (
                <p className="text-slate-500">No expenses data available</p>
              )}
            </div>
          </div>

          <div className="bg-white shadow rounded-lg">
            <div className="px-4 py-5 sm:p-6">
              <h3 className="text-lg leading-6 font-medium text-slate-900 mb-4">
                Recent Transactions
              </h3>
              {stats?.recent_transactions?.length > 0 ? (
                <div className="space-y-3">
                  {stats.recent_transactions.map((transaction) => (
                    <div
                      key={transaction.id}
                      className="flex items-center justify-between border-b border-slate-200 pb-2"
                    >
                      <div>
                        <div className="text-slate-900 font-medium">
                          {transaction.description}
                        </div>
                        <div className="text-sm text-slate-500">
                          {new Date(transaction.date).toLocaleDateString()}
                          {transaction.category && (
                            <span className="ml-2">• {transaction.category.name}</span>
                          )}
                        </div>
                      </div>
                      <div
                        className={`font-semibold ${
                          transaction.transaction_type === 'income'
                            ? 'text-slate-900'
                            : 'text-slate-600'
                        }`}
                      >
                        {transaction.transaction_type === 'income' ? '+' : '-'}
                        {formatCurrency(transaction.amount)}
                      </div>
                    </div>
                  ))}
                </div>
              ) : (
                <p className="text-slate-500">No recent transactions</p>
              )}
            </div>
          </div>
        </div>
      </div>
    </Layout>
  )
}

export default Dashboard


