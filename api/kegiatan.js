// GET /api/kegiatan -> agenda kegiatan alumni (haul, reuni, kajian, …) yang ditampilkan.
// Berisi kegiatan yang akan datang dan yang sudah lewat dalam 12 bulan terakhir; dikelola dari halaman admin.
import { sql, KEGIATAN_COLS, ensureSchema, send } from './_lib/db.js';

export default async function handler(req, res) {
  if (!sql) return send(res, 500, { error: 'Database belum terhubung: hubungkan Neon di Vercel (Storage → Connect Database) lalu Redeploy.' });
  if (req.method !== 'GET') { res.setHeader('Allow', 'GET'); return send(res, 405, { error: 'Method tidak didukung.' }); }
  try {
    await ensureSchema();
    const rows = await sql.query(
      `select ${KEGIATAN_COLS} from peta_alumni.kegiatan
       where tampil and coalesce(selesai, mulai) >= now() - interval '365 days'
       order by mulai asc limit 500`
    );
    return send(res, 200, { data: rows }, { 'Cache-Control': 'no-store' });
  } catch (e) {
    console.error(e);
    return send(res, 500, { error: 'Terjadi kesalahan server.' });
  }
}
