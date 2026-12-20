import { createClient } from '@supabase/supabase-js';

const url = import.meta.env.VITE_SUPABASE_URL;
const key = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const hasSupabase = Boolean(url && key);
export const supabase = hasSupabase ? createClient(url, key) : null;

export async function getProjects() {
  if (!supabase) return [];
  const { data, error } = await supabase.from('projects').select('*').eq('is_published', true).order('created_at', { ascending: false });
  if (error) throw error;
  return data ?? [];
}

export async function getServices() {
  if (!supabase) return [];
  const { data, error } = await supabase.from('services').select('*').eq('is_active', true).order('sort_order');
  if (error) throw error;
  return data ?? [];
}