// Gerado a partir da curadoria de vídeos (dezembro de 2026).
// Todos os vídeos foram conferidos no YouTube (oEmbed) antes de entrar aqui.

import 'schedule.dart';

/// Uma videoaula gratuita no YouTube.
class VideoLesson {
  const VideoLesson(this.youtubeId, this.channel);

  final String youtubeId;
  final String channel;

  String get watchUrl => 'https://www.youtube.com/watch?v=$youtubeId';
  String get thumbnailUrl => 'https://i.ytimg.com/vi/$youtubeId/mqdefault.jpg';
}

/// Vídeos por id de tópico do cronograma.
const Map<String, List<VideoLesson>> videosByTopicId = {
  'm1-biologia-0': [VideoLesson('LNA0pFABxtg', 'Biologia com Patrick Gomes'), VideoLesson('Zh0lpZSXkPk', 'Biologia com Patrick Gomes')],
  'm1-biologia-1': [VideoLesson('N1dyROZWPOs', 'Semente do Saber'), VideoLesson('cYkiPQc9q3o', 'Professor Thiago Ferreira - Biologia')],
  'm1-biologia-2': [VideoLesson('GrAq-PTCpQs', 'Marcos André Bio')],
  'm1-fisica-0': [VideoLesson('U2n3Ogcj4Jo', 'Não Perca a Cabeça'), VideoLesson('nRbb6c2I1lk', 'O Estudante')],
  'm1-fisica-1': [VideoLesson('YZwgHWD47dE', 'Quadro Livre'), VideoLesson('vpxk8LmG6Eo', 'JaimeFisico')],
  'm1-humanas-0': [VideoLesson('CTPfsvvSxWI', 'Historizando'), VideoLesson('EXUqReNOmb8', 'Dez de História')],
  'm1-humanas-1': [VideoLesson('kTuh98rQZeo', 'Professor Ricardo Marcílio'), VideoLesson('lyAwssqnE6E', 'Geografia Irada com Prof. Marcelo')],
  'm1-linguagens-0': [VideoLesson('PWsrFPy3IZg', 'Gramática com Laércio'), VideoLesson('pCS_jn-M2fs', 'Prof. Álvaro Ferreira')],
  'm1-matematica-0': [VideoLesson('RjaV8XhZYJQ', 'Professor Victor Polillo - Matemática'), VideoLesson('RJ6DB6CSCIw', 'Fique Tranquilo - Matemática com prof. Bruno')],
  'm1-matematica-1': [VideoLesson('hdMFlAv5GkU', 'Professor Ferretto'), VideoLesson('rZ3VZQND-qM', 'Professor Silvio Matemática')],
  'm1-matematica-2': [VideoLesson('Z5aVW_Zgifk', 'Professor Ferretto'), VideoLesson('7r7DDHnQpqc', 'Dicasdemat Sandro Curió')],
  'm1-quimica-0': [VideoLesson('ACMxNgBCsEs', 'KiFacil')],
  'm1-quimica-1': [VideoLesson('sWlJcaEFGoM', 'Prof. Felippe Garcia'), VideoLesson('drcoEOe_Bu0', 'Resolvendo a Química')],
  'm1-quimica-2': [VideoLesson('0FZ3_Ee8TrU', 'Prof. Felippe Garcia'), VideoLesson('p5D-z20eeFE', 'Átomo Acadêmico')],
  'm2-biologia-0': [VideoLesson('BhUGxRncxn8', 'Biologia com Patrick Gomes')],
  'm2-biologia-1': [VideoLesson('9m-MlN_EmVk', 'Biologia com Patrick Gomes')],
  'm2-fisica-0': [VideoLesson('iuPrkzJp20I', 'Eureka Matemática'), VideoLesson('fBHRxkcORxc', 'Zeca Fuscella')],
  'm2-fisica-1': [VideoLesson('HU08AcmUT54', 'FISICATOTAL'), VideoLesson('jggD82vw_7s', 'Professor Boaro')],
  'm2-humanas-0': [VideoLesson('1JBI8zBb-9o', 'História para Contar'), VideoLesson('O3P79Bbf3BQ', 'Brasil Escola Oficial')],
  'm2-humanas-1': [VideoLesson('9BXRcyzb7Jk', 'Prof. JeanGrafia - GabaritaGeo'), VideoLesson('TllxDkWChUo', 'Professor Ricardo Marcílio')],
  'm2-linguagens-0': [VideoLesson('C8JPK8vBfa0', 'Prof. Álvaro Ferreira')],
  'm2-matematica-0': [VideoLesson('uHnfaNWJdjw', 'Gis com Giz')],
  'm2-matematica-1': [VideoLesson('O2WLH_hfDb0', 'Matemática do aluno - Prof. Rodrigo Ribeiro'), VideoLesson('3gNGS4vzM_o', 'Professor Ferretto')],
  'm2-quimica-0': [VideoLesson('sfSzO-IWn3g', 'Gustavo Hollanda'), VideoLesson('UR7mFWrnCPk', 'Ciência Mapeada')],
  'm2-quimica-1': [VideoLesson('HbWmLIpYyM0', 'Prof Mari Tavares'), VideoLesson('vV1dfSZ8NWA', 'Química Extrema')],
  'm2-quimica-2': [VideoLesson('vV1dfSZ8NWA', 'Química Extrema'), VideoLesson('eMijoZ0UljI', 'Quimicapontocom - Prof. Zanin')],
  'm3-biologia-0': [VideoLesson('WKFiN_qBwNI', 'Biologia com Samuel Cunha'), VideoLesson('5Iupgov7jY0', 'Descomplica')],
  'm3-biologia-1': [VideoLesson('lNvp3wNkAq8', 'Discutindo Biologia'), VideoLesson('J_RtUqI1Yyo', 'Kennedy Ramos')],
  'm3-fisica-0': [VideoLesson('b_mnqMXKVmM', 'Fabrício Pessoa'), VideoLesson('2_AdL24kyrU', 'FisicaInterativa.Com')],
  'm3-fisica-1': [VideoLesson('K3IwlYAYnIE', 'SNP Educacional'), VideoLesson('JEax3FYm7SI', 'Zeca Fuscella')],
  'm3-humanas-0': [VideoLesson('jaHcA7gyFPM', 'Descomplica'), VideoLesson('4eHP0WBvU_4', 'Débora Aladim')],
  'm3-humanas-1': [VideoLesson('Vl3pmC0WtBo', 'Canal Geographacil Malafaia'), VideoLesson('R5yQKOIt5Oc', 'Prof. Detto')],
  'm3-linguagens-0': [VideoLesson('sQGWAZ_EOOM', 'Português para Vestibular')],
  'm3-matematica-0': [VideoLesson('zg9e6xW3ufA', 'Matflix Matemática'), VideoLesson('oDuC3kY7hC8', 'Filadd Brasil')],
  'm3-matematica-1': [VideoLesson('PjqZMWZ6t9Q', 'Matemática em Exercícios'), VideoLesson('ghn2r-n1pIM', 'Gis com Giz')],
  'm3-quimica-0': [VideoLesson('q1-f8vlSFCw', 'Brasil Escola Oficial'), VideoLesson('qEMStx7_f3U', 'Ciência Mapeada')],
  'm3-quimica-1': [VideoLesson('4gO6hmqoIWA', 'Fórmula de Soluções com Prof. Leonardo Costa'), VideoLesson('2NrkJP1lNrk', 'Cássia Bossardi')],
  'm4-biologia-0': [VideoLesson('3SmyPBbmRmQ', 'Biologia com Samuel Cunha'), VideoLesson('CVqfMN0ypoQ', 'Biologia com Samuel Cunha')],
  'm4-biologia-1': [VideoLesson('XQBsUu-i-2U', 'BIOLOGIA com o TUBARÃO'), VideoLesson('514rHP1U_fw', 'Prof Paulo Roberto BIO')],
  'm4-biologia-2': [VideoLesson('YHVGww7D7Ig', 'Biologia com Samuel Cunha'), VideoLesson('_Nb46hoO-NE', 'Biologia com Patrick Gomes')],
  'm4-fisica-0': [VideoLesson('Ll2DRwxzVv8', 'Meu Canal de Física!')],
  'm4-fisica-1': [VideoLesson('TazLIICIfAM', 'Mundo QuiFis com Cecília Brustolini'), VideoLesson('xZBSKj4vVx4', 'Davi Oliveira - Física 2.0')],
  'm4-fisica-2': [VideoLesson('pQlCv40jTCc', 'Professor Boaro'), VideoLesson('y7Uokg9bXRE', 'centrodemidias')],
  'm4-humanas-0': [VideoLesson('kg_wK3fJrBE', 'Não Perca a Cabeça'), VideoLesson('ceCcZooYDBo', 'Débora Aladim')],
  'm4-humanas-1': [VideoLesson('kaHwgUCIKFI', 'Professor Ricardo Marcílio'), VideoLesson('j2btPAQEfA4', 'Professor Ricardo Marcílio')],
  'm4-linguagens-0': [VideoLesson('kizDFv3gORg', 'Português On-line - Profa. Aline'), VideoLesson('2JeNi0LlpUU', 'Trilhante')],
  'm4-matematica-0': [VideoLesson('fSalJmaYlUU', 'Matemática em Exercícios')],
  'm4-matematica-1': [VideoLesson('xsb-D-qsAoQ', 'Aula De'), VideoLesson('Ju5j6UZVeqU', 'Amo Matemática by Fernão Eberlin')],
  'm4-quimica-0': [VideoLesson('Tf905IrmiL4', 'Marcelão da Química'), VideoLesson('F9QCLS04gCY', 'Walquíria Paiva - Química na Cuca')],
  'm4-quimica-1': [VideoLesson('UfQ60Kw6MxQ', 'Marcelão da Química'), VideoLesson('FameMKDku3o', 'Química com o Professor Junior')],
  'm5-biologia-0': [VideoLesson('FiPH4nfD_Zs', 'Prof. Guilherme Goulart - Biologia'), VideoLesson('6e8BmeZUyxs', 'Não Perca a Cabeça')],
  'm5-biologia-1': [VideoLesson('JbzM3wtWOUU', 'Pandêmicos'), VideoLesson('CiRVngWAmcM', 'fabiologos')],
  'm5-biologia-2': [VideoLesson('2VgcZfNdfHQ', 'Biologia com Patrick Gomes'), VideoLesson('JL13eisAC_U', 'Biologia com Patrick Gomes')],
  'm5-fisica-0': [VideoLesson('o69TIqxomEE', 'Não Perca a Cabeça'), VideoLesson('fYzY_ru1Tz0', 'Quadro Livre')],
  'm5-fisica-1': [VideoLesson('ncoBlPozSWE', 'Não Perca a Cabeça'), VideoLesson('hTB_Iu35fz4', 'Exatas com Francisco Medeiros')],
  'm5-fisica-2': [VideoLesson('V5hNSEM2whU', 'Projeto Mentoria'), VideoLesson('sKsYoX4PJ2E', 'FISICATOTAL')],
  'm5-humanas-0': [VideoLesson('TzwFrYCd-6M', 'Débora Aladim'), VideoLesson('ynedrjEAOgo', 'Ôxe Humanas')],
  'm5-humanas-1': [VideoLesson('TcjV2vRkSJU', 'Não Perca a Cabeça')],
  'm5-linguagens-0': [VideoLesson('q1nfd3QW2tU', 'Cursos Unipré'), VideoLesson('HNtZEpjBf4U', 'Português no Youtube')],
  'm5-matematica-0': [VideoLesson('UZAfgi6iP2c', 'Foco Matemático - Prof. Wanzeller'), VideoLesson('o_B5yk6ME0E', 'Prof. Sérgio Mendes')],
  'm5-matematica-1': [VideoLesson('WjonxRW7EBI', 'Fabrício Pessoa'), VideoLesson('f7WKY_m7cBE', 'Escola de Números com Thyago Araujo')],
  'm5-quimica-0': [VideoLesson('wjKmmmuVXO0', 'Marcelão da Química'), VideoLesson('iW2eCIID7qk', 'Química do Monstro')],
  'm5-quimica-1': [VideoLesson('A0Z1Xpdd0LI', 'Professor Igor Química'), VideoLesson('ICDKS5EryfQ', 'Brasil Escola Oficial')],
  'm6-biologia-0': [VideoLesson('ccxiObyUGRA', 'Biologia com Samuel Cunha'), VideoLesson('N3TqQ4_1LPs', 'Toda Matéria')],
  'm6-biologia-1': [VideoLesson('djFj1-zHde4', 'Paulo Jubilut'), VideoLesson('pkoxn69uFXE', 'QUIBIO com Vitor Considera')],
  'm6-biologia-2': [VideoLesson('0fPazt-B994', 'Paulo Jubilut'), VideoLesson('u5Ujnzgy7fA', 'Enfermagem Digital')],
  'm6-fisica-0': [VideoLesson('sKoNBTChhYA', 'GETUSSP'), VideoLesson('9Qs6fKLJeYo', 'FISICATOTAL')],
  'm6-fisica-1': [VideoLesson('iv1gnGeXzV4', 'C4CHOLAS'), VideoLesson('7jzt2IuQ1bw', 'Juliana Custódio')],
  'm6-humanas-0': [VideoLesson('W0q4hdaCsNc', 'Não Perca a Cabeça'), VideoLesson('TajR9OeiCCw', 'Brasil Escola Oficial')],
  'm6-humanas-1': [VideoLesson('D99GKisz9Gg', 'Prof Silvester Geografia'), VideoLesson('RUPoFIJHn-Y', 'Não Perca a Cabeça')],
  'm6-linguagens-0': [VideoLesson('n0e75nRstcU', 'Professor Noslen'), VideoLesson('nw9vrkUnVm8', 'centrodemidias')],
  'm6-matematica-0': [VideoLesson('-QcO7g8t0SI', 'Matemática em Exercícios'), VideoLesson('oQtjuoApc7c', 'Gis com Giz')],
  'm6-matematica-1': [VideoLesson('y28gg4_JxZE', 'Matemática Simples & Prática Dimas'), VideoLesson('ob5IO2VrnSU', 'Khan Academy Brasil')],
  'm6-quimica-0': [VideoLesson('zW1Va8DTyrU', 'Olhar Químico'), VideoLesson('9Mh5M_JDa_k', 'TV Oficina')],
  'm6-quimica-1': [VideoLesson('45hs0dVtf7Q', 'Quimicapontocom - Prof. Zanin'), VideoLesson('ysyGVeGG8xs', 'TV Oficina')],
  'm7-fisica-0': [VideoLesson('qHXUeLgnzr8', 'Matemática no Papel'), VideoLesson('zTiIrGOBxXA', 'Brasil Escola Oficial')],
  'm7-fisica-1': [VideoLesson('8lLRSJPQ5EQ', 'Física Flávio'), VideoLesson('tSOZlofCZlU', 'Brasil Escola Oficial')],
  'm7-humanas-0': [VideoLesson('EYPPSnwN3ag', 'Descomplica'), VideoLesson('LdW-PhTK6B0', 'Não Perca a Cabeça')],
  'm7-humanas-1': [VideoLesson('n1w3mJxeUS0', 'Prof Silvester Geografia'), VideoLesson('ht1TVGAMiVM', 'Meandros Geográficos')],
  'm7-linguagens-0': [VideoLesson('NswMjsPnsZw', 'Sora, me ajuda'), VideoLesson('1SUpePmlxnE', 'Pablo Jamilk')],
  'm7-matematica-0': [VideoLesson('F1jv-TYaeMk', 'Prof. Reinaldo Amirato'), VideoLesson('Ogpvwh5vx8Q', 'Matemática em Exercícios')],
  'm7-matematica-1': [VideoLesson('JFgyTmj_CGg', 'Doroty Paiva'), VideoLesson('pRPouZA41Os', 'Matematicando')],
  'm7-quimica-0': [VideoLesson('MHXlKduwHa0', 'Quimicapontocom - Prof. Zanin'), VideoLesson('e70HCY9nCPI', 'Química e Neuroaprendizagem - Profa Elaine Ruzgus')],
  'm7-quimica-1': [VideoLesson('IWfe_Ict670', 'Química com Sandrão'), VideoLesson('b2yj2Dsg9oc', 'Química com Prof. Paulo Valim')],
  'm8-biologia-0': [VideoLesson('5NGe0pjnTsA', 'BIOLOGIA com o TUBARÃO'), VideoLesson('ViqMuMkL7ZM', 'Prof Paulo Roberto BIO')],
  'm8-biologia-1': [VideoLesson('vFo5TGkqnJM', 'Anatomia e etc. com Natalia Reinecke'), VideoLesson('IjCy6zXq0qo', 'BemnaBIO')],
  'm8-biologia-2': [VideoLesson('ycY8UGhpRqs', 'BIOLOGIA com o TUBARÃO'), VideoLesson('5-wrsDP0BbQ', 'Dr. Cristian Morato')],
  'm8-fisica-0': [VideoLesson('r_8COeRtmgg', 'FISICATOTAL'), VideoLesson('cuhrCf5PZXY', 'Felipe Sampaio - Física')],
  'm8-fisica-1': [VideoLesson('ARCV7gl3M-k', 'FísiKa'), VideoLesson('II9EAfq8C1c', 'Estação 14 Escola de Exatas')],
  'm8-humanas-0': [VideoLesson('MVQxkUIeYjU', 'Biologia com Samuel Cunha'), VideoLesson('hSw2Mk3Rl-M', 'Estratégia ENEM e Vestibulares')],
  'm8-humanas-1': [VideoLesson('WNDyCmznAnc', 'Estratégia ENEM e Vestibulares'), VideoLesson('zoiqjFFS3qU', 'Prof. JeanGrafia - GabaritaGeo')],
  'm8-linguagens-0': [VideoLesson('j1wMDpnG8pw', 'Redação e Gramática com a Taciana e Lívia'), VideoLesson('GWgKHwa8DkI', 'Terra Negra')],
  'm8-matematica-0': [VideoLesson('YIYEiCOUvMg', 'Matemática Fácil'), VideoLesson('bG_U9ecaRCo', 'Bote Fé na Matemática')],
  'm8-matematica-1': [VideoLesson('BOKfEYdM3is', 'Matemática em Exercícios'), VideoLesson('sH1F9vxKNX0', 'Canal do Cálculo')],
  'm8-quimica-0': [VideoLesson('qh7_pJ123C0', 'Toda Matéria'), VideoLesson('z5GziuQoUxk', 'Química com Prof. Paulo Valim')],
  'm8-quimica-1': [VideoLesson('3p1mthPcezU', 'Vem de química bb'), VideoLesson('wYTQreDCecY', 'Canal Quimicamente')],
  'm9-biologia-0': [VideoLesson('piRSx5SvYv8', 'Biologia com Samuel Cunha'), VideoLesson('fFVP3xjELpA', 'prof.ricardomaciel')],
  'm9-biologia-1': [VideoLesson('Nq7f6V4l040', 'BIOLOGIA com o TUBARÃO'), VideoLesson('nFhVEuo-_c0', 'Colégio Adélia')],
  'm9-biologia-2': [VideoLesson('nFeYVg1x5E0', 'Estudar Mais Biologia com Prof. Fontinele'), VideoLesson('4nySwqn_LgM', 'Guia do Estudante')],
  'm9-biologia-3': [VideoLesson('SenZEC_RUrs', 'Biologia com Patrick Gomes'), VideoLesson('CJUS_tsKbFg', 'Estratégia ENEM e Vestibulares')],
  'm9-fisica-0': [VideoLesson('ORBAIAtJcew', 'Professor Luiz Felipe Truran'), VideoLesson('mVODaoX0Bgs', 'Professor Pinguim Física')],
  'm9-fisica-1': [VideoLesson('-0FgrxDdlq8', 'FisicaMatsumoto'), VideoLesson('LdtSUzF8kVA', 'Exatas com Francisco Medeiros')],
  'm9-humanas-0': [VideoLesson('nM8MxpK58jc', 'TV Brasil')],
  'm9-humanas-1': [VideoLesson('M_e78kxShZ0', 'Não Perca a Cabeça'), VideoLesson('s27F-IRjekg', 'Brasil Escola Oficial')],
  'm9-linguagens-0': [VideoLesson('xfu6Igi1PoM', 'Objetivo Oficial')],
  'm9-matematica-0': [VideoLesson('1ZEPQ1glJME', 'Matemática em Exercícios'), VideoLesson('FYzGUkm6Prs', 'Helio Trinas')],
  'm9-matematica-1': [VideoLesson('tD8yRwFqLik', 'Portal da Matemática OBMEP'), VideoLesson('BbT0nTQUlCQ', 'Matemática Fácil')],
  'm9-quimica-0': [VideoLesson('WQBpu-IbFKw', 'Toda Matéria'), VideoLesson('2d8ZsTfmBQE', 'Não Perca a Cabeça')],
  'm9-quimica-1': [VideoLesson('TKa69iiqfv8', 'Cintia Rodrigues Levien'), VideoLesson('XQ26yLNj4aQ', 'Resolvendo a Química')],
  'm9-quimica-2': [VideoLesson('wKslffEnkFw', 'Não Perca a Cabeça'), VideoLesson('5H4qSTo1d1A', 'Café com química - Prof Michel')],
};

/// Vídeos para tópicos que se repetem em vários meses (pelo título).
const Map<String, List<VideoLesson>> videosByTopicTitle = {
  '2 redações por semana': [VideoLesson('PV5bjQfOqxA', 'Poliedro Educação'), VideoLesson('czp9wNCpe4g', 'Professor Maikon Souza')],
  '2ª fase antiga: Português': [VideoLesson('QPzTbNQpOfU', 'Redação e Gramática com a Taciana e Lívia')],
  'Discursivas de Biologia': [VideoLesson('QPzTbNQpOfU', 'Redação e Gramática com a Taciana e Lívia')],
  'Discursivas de Física': [VideoLesson('QPzTbNQpOfU', 'Redação e Gramática com a Taciana e Lívia')],
  'Discursivas de Química': [VideoLesson('QPzTbNQpOfU', 'Redação e Gramática com a Taciana e Lívia')],
  'Inglês e Filosofia/Sociologia (1 h cada)': [VideoLesson('q6lV5XwJKrY', 'GabaritaGeo Vestibular'), VideoLesson('OVvGqgyHIVc', 'Teacher Andrea Belo')],
  'Português e literatura (3 h na semana)': [VideoLesson('j5J7doX6LhQ', 'FPTV Fernanda Pessoa TV')],
  'Redação da semana': [VideoLesson('PV5bjQfOqxA', 'Poliedro Educação'), VideoLesson('czp9wNCpe4g', 'Professor Maikon Souza')],
  'Revisão dos livros': [VideoLesson('j1wMDpnG8pw', 'Redação e Gramática com a Taciana e Lívia')],
};

/// Vídeos de um tópico (pelo id ou, se não houver, pelo título).
List<VideoLesson> videosFor(Topic t) =>
    videosByTopicId[t.id] ?? videosByTopicTitle[t.title] ?? const [];

/// Link de busca no YouTube para o tópico, que nunca quebra.
Uri youtubeSearchUri(String topicTitle) => Uri.https(
      'www.youtube.com',
      '/results',
      {'search_query': 'aula $topicTitle vestibular'},
    );
