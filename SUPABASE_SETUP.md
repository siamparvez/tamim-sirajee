# তামিম শিরাজী ওয়েবসাইট — Admin ও Backend সেটআপ

Admin URL: `/admin/` — লেখক এখানেই ইমেইল ও পাসওয়ার্ড দিয়ে লগইন করবেন। GitHub বা CMS-এ যেতে হবে না।

## একবারের Backend setup (সাইট মালিক করবেন)
1. Supabase-এ একটি Free project তৈরি করুন।
2. Project Settings → API থেকে Project URL এবং Publishable/anon key কপি করুন।
3. Repository-র `supabase-config.js` ফাইলে `YOUR_SUPABASE_PROJECT_URL` ও `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY`-এর জায়গায় মান বসান। Publishable/anon key ব্রাউজারে থাকা স্বাভাবিক; কখনো service_role key বসাবেন না।
4. Supabase → SQL Editor-এ `supabase/schema.sql`-এর সম্পূর্ণ SQL Run করুন। এতে articles টেবিল, Row Level Security এবং article-covers image bucket তৈরি হবে।
5. Supabase → Authentication → Sign In / Providers-এ Email provider চালু রাখুন। **Allow new users to sign up বন্ধ** করুন।
6. Authentication → Users থেকে তামিমের ইমেইলে Invite user পাঠান। তিনি ইমেইলের লিংক থেকে পাসওয়ার্ড সেট করবেন।
7. GitHub Pages-এ সাইট deploy থাকলে একইভাবে চলবে; কোনো Netlify migration দরকার নেই।

## লেখক কীভাবে ব্যবহার করবেন
- নিজের সাইটের `/admin/` খুলবেন।
- আমন্ত্রণ পাওয়া ইমেইল ও পাসওয়ার্ড দিয়ে লগইন করবেন।
- নতুন প্রবন্ধ/গল্প/কবিতা লিখবেন, চাইলে প্রচ্ছদ ছবি আপলোড করবেন।
- Publish checkbox অন রেখে Save করলে সঙ্গে সঙ্গে মূল ওয়েবসাইটে প্রকাশিত হবে। Draft রাখলে শুধু Admin-এ থাকবে।
- পুরোনো লেখা Edit/Delete করা যাবে।

## নিরাপত্তা
- Supabase Row Level Security সক্রিয়। Public visitor শুধু published লেখা পড়তে পারবে।
- শুধু authenticated account-ই লেখা ও ছবি যোগ/সম্পাদনা/মুছতে পারবে। Public sign-up বন্ধ রাখুন এবং কেবল তামিমের account তৈরি করুন।
- `service_role` key কখনো `supabase-config.js` বা browser code-এ রাখবেন না।
