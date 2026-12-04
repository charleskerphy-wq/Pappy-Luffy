import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
  title: "SEN Class 30 | FUTA Chapter",
  description: "The student guide and information hub for Software Engineering Class 30, Federal University of Technology Akure.",
};
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body>{children}</body></html>;
}