import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine, text
from tabulate import tabulate
import sys

class SalesAnalytics:
    def __init__(self):
        self.db_url = 'postgresql://postgres:shop_analytics_project@db.nufoifrrmsqtpdfnsayb.supabase.co:5432/postgres'
        self.local_db = 'sqlite:///local_task.db'
        self.engine = None

    def get_connection(self):
        try:
            engine = create_engine(self.db_url, connect_args={"connect_timeout": 5})
            with engine.connect() as conn:
                conn.execute(text("SELECT 1"))
            self.engine = engine
            print("Status: Connected to Supabase (Mumbai)")
        except Exception:
            print("Status: Supabase unavailable. Using local SQLite engine.")
            self.engine = create_engine(self.local_db)
            self._prepare_local_data()

    def _prepare_local_data(self):
        data = {
            'sale_date': pd.date_range(start='2026-05-01', periods=10),
            'total_amount': [500, 1200, 800, 1500, 2000, 1800, 2500, 2100, 3000, 2800]
        }
        pd.DataFrame(data).to_sql('sales', self.engine, if_exists='replace', index=False)

    def fetch_data(self):
        return pd.read_sql("SELECT sale_date, total_amount FROM sales", self.engine)

    def process_and_plot(self, df):
        df['sale_date'] = pd.to_datetime(df['sale_date'])
        df.set_index('sale_date', inplace=True)
        df.sort_index(inplace=True)

        daily = df['total_amount'].resample('D').sum()
        rolling = daily.rolling(window=3).mean()

        plt.figure(figsize=(12, 7))
        plt.bar(daily.index, daily, color='#3498db', alpha=0.7, label='Выручка')
        plt.plot(rolling.index, rolling, color='#e74c3c', linewidth=3, label='Тренд (3 дня)')
        
        plt.title('Sales Analytics Dashboard', fontsize=16)
        plt.legend()
        plt.grid(axis='y', linestyle='--', alpha=0.3)
        plt.savefig('dashboard.png', dpi=300)
        print("Dashboard generated: dashboard.png")

    def run(self):
        self.get_connection()
        data = self.fetch_data()
        
        print("\n--- ЗАГРУЖЕННЫЕ ДАННЫЕ ---")
        print(tabulate(data, headers='keys', tablefmt='psql', showindex=False))
        print("--------------------------\n")
        
        self.process_and_plot(data)

if __name__ == "__main__":
    app = SalesAnalytics()
    app.run()