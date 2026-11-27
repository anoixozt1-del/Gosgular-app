class Poem {
  final String title;
  final String author;
  final String excerpt;
  const Poem(this.title, this.author, this.excerpt);
}

const poems = <Poem>[
  Poem('Bahar', 'Awtoryň ady',
      'Gün dogar, gül açylar,\nGöwün şatlyga dolar.'),
  Poem('Watan', 'Awtoryň ady',
      'Dagy-daşy, çöli-bagy,\nÝüregimiň iň ýakyn ýeri.'),
  Poem('Ene', 'Awtoryň ady',
      'Mähriň bilen dünýä nur,\nSöýgiň bilen ömür dur.'),
  Poem('Dost', 'Awtoryň ady',
      'Dost bolsa ýanyňda ýoldaş,\nUzak ýol-da bolar ýakyn.'),
];
