-- Add 'Failed' status to transactions
-- This allows admins to mark previously approved transactions as failed

-- Drop the old constraint
alter table public.transactions
drop constraint "transactions_status_check";

-- Add new constraint with 'Failed' status included
alter table public.transactions
add constraint "transactions_status_check" check (status in ('Pending','Completed','Rejected','Failed'));
