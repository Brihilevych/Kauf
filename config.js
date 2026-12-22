// Встав свої дані з Supabase (тільки publishable/anon ключ, НІКОЛИ не secret!)
const SUPABASE_URL='https://ТВІЙ-ПРОЄКТ.supabase.co';
const SUPABASE_KEY='sb_publishable_...';
const SHOP_NAME='Мій магазин';
const db=supabase.createClient(SUPABASE_URL,SUPABASE_KEY);
const $=id=>document.getElementById(id);
function el(tag,cls,text){const e=document.createElement(tag);if(cls)e.className=cls;if(text)e.textContent=text;return e}
const photo=path=>db.storage.from('photos').getPublicUrl(path).data.publicUrl;
function check({data,error}){if(error){alert('Помилка / Fehler: '+error.message);throw error}return data}
