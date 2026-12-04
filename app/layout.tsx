import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'Bookcase — Little stories, growing confidence', description: 'Bilingual picture-book English learning for children aged 6–8.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="zh-CN"><body>{children}</body></html>; }
