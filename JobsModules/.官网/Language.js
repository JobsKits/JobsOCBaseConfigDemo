// 组件站共用同一份离线界面词典。站点专有词条和带参数的句子由各自的内容脚本提供。
;(() => {
  'use strict'
  const theme = document.querySelector('header #theme, header select[aria-label="主题"], header .theme select')
  if (!theme || document.querySelector('header #language-choice')) return
  const languages = new Map([
    ['zh-CN', '🇨🇳 简体中文'], ['zh-TW', '🇨🇳 繁體中文'], ['bo', '🇨🇳 བོད་ཡིག'],
    ['en', '🇬🇧 English'], ['ja', '🇯🇵 日本語'], ['fr', '🇫🇷 Français'],
    ['es', '🇪🇸 Español'], ['de', '🇩🇪 Deutsch'], ['ru', '🇷🇺 Русский'], ['ko', '🇰🇷 한국어'],
  ])
  const key = 'jobs-component-language'
  const words = {
    // 繁中、藏文、英文、日文、法文、西班牙文、德文、俄文、韩文
    "数据库与版本": ["資料庫與版本","གཞི་གྲངས་མཛོད་དང་པར་གཞི།","Databases and versions","データベースとバージョン","Bases de données et versions","Bases de datos y versiones","Datenbanken und Versionen","Базы данных и версии","데이터베이스 및 버전"],
    "复制": ["複製","འདྲ་བཤུས།","Copy","コピー","Copier","Copiar","Kopieren","Копировать","복사"],
    "主题": ["主題","མཐོང་སྣང་།","Theme","テーマ","Thème","Tema","Design","Тема","테마"],
    "跟随系统": ["跟隨系統","མ་ལག་ལྟར།","Follow system","システムに合わせる","Selon le système","Según el sistema","Wie im System","Как в системе","시스템 설정 따르기"],
    "白天": ["淺色","ཉིན་མོ།","Light","ライト","Clair","Claro","Hell","Светлая","밝게"],
    "黑夜": ["深色","མཚན་མོ།","Dark","ダーク","Sombre","Oscuro","Dunkel","Тёмная","어둡게"],
    "回到顶部": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "媒体九宫格": ["媒體九宮格","སྨྱན་སྦྱོར་དྲ་མིག","Media grid","メディアグリッド","Grille de médias","Cuadrícula multimedia","Medienraster","Сетка медиафайлов","미디어 그리드"],
    "到底部": ["到頁底","མཇུག་ཏུ་འགྲོ།","Go to bottom","ページ下部へ","Aller en bas","Ir al final","Nach unten","В конец","맨 아래로"],
    "登录": ["登錄","ནང་འཛུལ་བྱེད་","Log In","ログインする","Se connecter","Iniciar sesión","Anmelden","Войти","로그인"],
    "二维码与条形码": ["QR 碼與條碼","QR ཨང་དང་ཐིག་ཨང་།","QR codes and barcodes","QR コードとバーコード","QR codes et codes-barres","Códigos QR y de barras","QR- und Barcodes","QR- и штрихкоды","QR 코드 및 바코드"],
    "相册": ["相簿","པར་དེབ།","Photo library","写真ライブラリ","Photothèque","Galería","Galerie","Галерея","앨범"],
    "开始": ["開始","འགོ་འཛུགས།","Start","開始","Démarrer","Iniciar","Starten","Начать","시작"],
    "注册": ["註冊","ཐོ་འགོད།","Register","新規登録","S’inscrire","Registrarse","Registrieren","Регистрация","회원 가입"],
    "读取": ["讀取","ཀློག","Read","読み込む","Lire","Leer","Lesen","Прочитать","읽기"],
    "置顶": ["置頂","སྟེང་མཐར་འཇོག","Pin","上部に固定","Épingler en haut","Fijar arriba","Oben anheften","Закрепить сверху","상단 고정"],
    "重复确认": ["重複確認","བསྐྱར་ངེས་གཏན།","Confirm twice","2 回確認","Confirmer deux fois","Confirmar dos veces","Zweimal bestätigen","Подтвердить дважды","두 번 확인"],
    "暂停": ["暫停","མཚམས་འཇོག","Pause","一時停止","Pause","Pausar","Pause","Пауза","일시 정지"],
    "语言": ["語言","སྐད་ཡིག","Language","言語","Langue","Idioma","Sprache","Язык","언어"],
    "重置": ["重置","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
    "取消": ["取消","འདོར་བ།","Cancel","キャンセル","Annuler","Cancelar","Abbrechen","Отмена","취소"],
    "预览": ["預覽","སྔོན་ལྟ།","Preview","プレビュー","Aperçu","Vista previa","Vorschau","Предпросмотр","미리보기"],
    "返回": ["返回","ཕྱིར་ལོག","Back","戻る","Retour","Atrás","Zurück","Назад","뒤로"],
    "下一页": ["下一頁","ཤོག་ངོས་རྗེས་མ།","Next","次へ","Suivant","Siguiente","Weiter","Вперёд","다음"],
    "上一页": ["上一頁","ཤོག་ངོས་སྔ་མ།","Previous","前へ","Précédent","Anterior","Zurück","Назад","이전"],
    "关闭": ["關閉","ཁ་རྒྱག","Close","閉じる","Fermer","Cerrar","Schließen","Закрыть","닫기"],
    "复制失败": ["複製失敗","འདྲ་བཤུས་བྱེད་མ་ཐུབ།","Copy failed","コピーできませんでした","Échec de la copie","No se pudo copiar","Kopieren fehlgeschlagen","Не удалось скопировать","복사 실패"],
    "示例": ["範例","དཔེ་མཚོན།","Example","例","Exemple","Ejemplo","Beispiel","Пример","예시"],
    "删除": ["刪除","སུབ་པ།","Delete","削除","Supprimer","Eliminar","Löschen","Удалить","삭제"],
    "搜索": ["搜尋","འཚོལ།","Search","検索","Rechercher","Buscar","Suchen","Поиск","검색"],
    "选择": ["選取","འདེམས།","Select","選択","Sélectionner","Seleccionar","Auswählen","Выбрать","선택"],
    "保存": ["保存","ཉར་ཚགས།","Save","保存","Enregistrer","Guardar","Speichern","Сохранить","저장"],
    "接入示例": ["接入範例","སྦྲེལ་མཐུད་དཔེ་གཞི།","Integration examples","導入例","Exemples d’intégration","Ejemplos de integración","Integrationsbeispiele","Примеры интеграции","연동 예제"],
    "组件目录": ["元件目錄","གྲུབ་ཆའི་དཀར་ཆག","Component catalog","コンポーネント一覧","Catalogue des composants","Catálogo de componentes","Komponentenkatalog","Каталог компонентов","구성 요소 목록"],
    "架构与流程": ["架構與流程","སྒྲོམ་གཞི་དང་རྒྱུད་རིམ།","Architecture and flow","構成とフロー","Architecture et flux","Arquitectura y flujo","Architektur und Ablauf","Архитектура и процессы","구조와 흐름"],
    "工程评分": ["工程評分","ལས་གཞིའི་སྐར་གྲངས།","Project score","プロジェクト評価","Note du projet","Puntuación del proyecto","Projektbewertung","Оценка проекта","프로젝트 평가"],
    "适用环境": ["適用環境","འོས་འཚམ་ཁོར་ཡུག","Requirements","動作環境","Prérequis","Requisitos","Voraussetzungen","Требования","요구 사항"],
    "放大": ["放大","ཆེར་གཏོང་།","Zoom in","拡大","Agrandir","Ampliar","Vergrößern","Увеличить","확대"],
    "缩小": ["縮小","ཆུང་དུ་གཏོང་།","Zoom out","縮小","Réduire","Reducir","Verkleinern","Уменьшить","축소"],
    "搜索组件": ["搜尋元件","གྲུབ་ཆ་འཚོལ།","Search components","コンポーネントを検索","Rechercher un composant","Buscar componentes","Komponenten suchen","Поиск компонентов","구성 요소 검색"],
    "Mermaid 源码": ["Mermaid 原始碼","Mermaid ཁུངས་ཨང་།","Mermaid source","Mermaid ソース","Source Mermaid","Código Mermaid","Mermaid-Quelltext","Исходный код Mermaid","Mermaid 소스"],
    "全部": ["全部","ཚང་མ།","All","すべて","Tout","Todo","Alle","Все","전체"],
    "组件版本": ["元件版本","གྲུབ་ཆའི་པར་གཞི།","Component version","バージョン","Version du composant","Versión del componente","Komponentenversion","Версия компонента","구성 요소 버전"],
    "关键流程": ["關鍵流程","གཙོ་བོའི་བརྒྱུད་རིམ།","Key flow","主な処理","Flux principal","Flujo principal","Kernablauf","Основной процесс","주요 흐름"],
    "清空筛选": ["清除篩選","འདེམས་སེལ་གཙང་སེལ།","Clear filters","絞り込みを解除","Effacer les filtres","Borrar filtros","Filter löschen","Сбросить фильтры","필터 초기화"],
    "数据与网络": ["資料與網路","གཞི་གྲངས་དང་དྲ་བ།","Data and networking","データと通信","Données et réseau","Datos y red","Daten und Netzwerk","Данные и сеть","데이터 및 네트워크"],
    "调用示例": ["呼叫範例","འབོད་སྤྱོད་དཔེ་གཞི།","Usage example","呼び出し例","Exemple d’appel","Ejemplo de uso","Aufrufbeispiel","Пример вызова","호출 예제"],
    "和": ["和","དང་།","and","と","et","y","und","и","및"],
    "上一项": ["上一項","གོང་མ།","Previous item","前の項目","Élément précédent","Anterior","Voriger Eintrag","Предыдущий элемент","이전 항목"],
    "下一项": ["下一項","རྗེས་མ།","Next item","次の項目","Élément suivant","Siguiente","Nächster Eintrag","Следующий элемент","다음 항목"],
    "统计概览": ["統計概覽","བསྡོམས་རྩིས་སྤྱི་བཤད།","Overview","統計概要","Vue d’ensemble","Resumen","Überblick","Обзор","통계 개요"],
    "收录说明": ["收錄說明","བསྡུ་རུབ་གསལ་བཤད།","Scope","収録範囲","Périmètre","Alcance","Umfang","Состав каталога","수록 범위"],
    "全部组件": ["全部元件","གྲུབ་ཆ་ཚང་མ།","All components","すべてのコンポーネント","Tous les composants","Todos los componentes","Alle Komponenten","Все компоненты","모든 구성 요소"],
    "按用途筛选": ["依用途篩選","བེད་སྤྱོད་ལྟར་འདེམས།","Filter by purpose","用途で絞り込み","Filtrer par usage","Filtrar por uso","Nach Zweck filtern","По назначению","용도별 필터"],
    "名称 A–Z": ["名稱 A–Z","མིང་ A–Z","Name A–Z","名前 A–Z","Nom A–Z","Nombre A–Z","Name A–Z","Имя A–Z","이름 A–Z"],
    "名称 Z–A": ["名稱 Z–A","མིང་ Z–A","Name Z–A","名前 Z–A","Nom Z–A","Nombre Z–A","Name Z–A","Имя Z–A","이름 Z–A"],
    "没有匹配的组件": ["沒有相符的元件","མཐུན་པའི་གྲུབ་ཆ་མི་འདུག","No matching components","該当なし","Aucun composant trouvé","Sin coincidencias","Keine Treffer","Ничего не найдено","일치하는 구성 요소 없음"],
    "试试其他关键词，或清除当前筛选条件。": ["請試試其他關鍵字，或清除篩選。","ཚིག་གཞན་འཚོལ་བའམ་འདེམས་སེལ་གསུབ།","Try another keyword or clear the filters.","別の語句を試すか、絞り込みを解除してください。","Modifiez la recherche ou effacez les filtres.","Prueba otra palabra o borra los filtros.","Anderen Suchbegriff wählen oder Filter löschen.","Измените запрос или сбросьте фильтры.","검색어를 바꾸거나 필터를 지우세요."],
    "显示全部": ["顯示全部","ཚང་མ་སྟོན།","Show all","すべて表示","Tout afficher","Mostrar todo","Alle anzeigen","Показать все","모두 표시"],
    "组件来源": ["元件來源","གྲུབ་ཆའི་ཁུངས།","Component source","提供元","Origine des composants","Origen de componentes","Komponentenquelle","Источник компонентов","구성 요소 출처"],
    "目录 README": ["目錄 README","དཀར་ཆག README","Catalog README","一覧 README","README du catalogue","README del catálogo","Katalog-README","README каталога","목록 README"],
    "页内导航": ["頁內導覽","ཤོག་ངོས་དཀར་ཆག","On this page","ページ内目次","Sur cette page","En esta página","Auf dieser Seite","На этой странице","페이지 목차"],
    "功能分类分布": ["功能分類分佈","བྱེད་ནུས་དབྱེ་བ།","Components by category","機能別の内訳","Répartition par catégorie","Distribución por categoría","Nach Kategorie","Распределение по категориям","기능별 분포"],
    "搜索名称、用途或依赖": ["搜尋名稱、用途或依賴","མིང་དང་བེད་སྤྱོད་དམ་བརྟེན་ཆ་འཚོལ།","Search name, purpose or dependency","名前・用途・依存関係で検索","Nom, usage ou dépendance","Nombre, uso o dependencia","Name, Zweck oder Abhängigkeit","Имя, назначение или зависимость","이름, 용도 또는 종속성 검색"],
    "排序方式": ["排序方式","རིམ་སྒྲིག་ཐབས།","Sort by","並べ替え","Trier par","Ordenar por","Sortieren nach","Сортировка","정렬 기준"],
    "卡片视图": ["卡片檢視","བྱང་བུ།","Card view","カード表示","Cartes","Tarjetas","Kartenansicht","Карточки","카드 보기"],
    "列表视图": ["清單檢視","ཐོ་གཞུང་།","List view","リスト表示","Liste","Lista","Listenansicht","Список","목록 보기"],
    "直接依赖": ["直接依賴","ཐད་ཀར་བརྟེན་ཆ།","Direct dependencies","直接依存","Dépendances directes","Dependencias directas","Direkte Abhängigkeiten","Прямые зависимости","직접 종속성"],
    "模块依赖": ["模組依賴","ལྷུ་ལག་བརྟེན་ཆ།","Module dependencies","モジュール依存関係","Dépendances des modules","Dependencias del módulo","Modulabhängigkeiten","Зависимости модуля","모듈 종속성"],
    "复验命令": ["複驗指令","ཡང་བསྐྱར་ཞིབ་བཤེར་བཀའ།","Retest commands","再検証コマンド","Commandes de vérification","Comandos de verificación","Prüfbefehle","Команды проверки","재검증 명령어"],
    "左滑": ["向左滑動","གཡོན་དུ་འདྲུད།","Swipe left","左にスワイプ","Balayer à gauche","Deslizar a la izquierda","Nach links wischen","Смахнуть влево","왼쪽으로 밀기"],
    "重开": ["重新開啟","ཡང་བསྐྱར་ཁ་ཕྱེ།","Reopen","再度開く","Rouvrir","Reabrir","Erneut öffnen","Открыть заново","다시 열기"],
    "已复制": ["已複製","བཤུས་ཟིན།","Copied","コピーしました","Copié","Copiado","Kopiert","Скопировано","복사됨"],
    "请手动复制": ["請手動複製","ལག་བཤུས་བྱེད་རོགས།","Copy manually","手動でコピー","Copier manuellement","Copiar manualmente","Manuell kopieren","Скопируйте вручную","직접 복사하세요"],
    "查看源码": ["檢視原始碼","ཁུངས་ཨང་ལ་ལྟ།","View source","ソースを見る","Voir le code","Ver código","Quelltext anzeigen","Исходный код","소스 보기"],
    "调用顺序": ["呼叫順序","འབོད་སྤྱོད་རིམ་པ།","Call sequence","呼び出し順","Ordre des appels","Secuencia de llamadas","Aufrufreihenfolge","Порядок вызовов","호출 순서"],
    "登录与注册": ["登入與註冊","ནང་འཛུལ་དང་ཐོ་འགོད།","Sign-in and registration","ログインと登録","Connexion et inscription","Acceso y registro","Anmeldung und Registrierung","Вход и регистрация","로그인 및 가입"],
    "计时器": ["計時器","དུས་ཚོད་འཇལ་ཆས།","Timer","タイマー","Minuteur","Temporizador","Timer","Таймер","타이머"],
    "确认": ["確認","གཏན་འཁེལ།","Confirm","確認","Confirmer","Confirmar","Bestätigen","Подтвердить","확인"],
    "高对比": ["高對比","ཁ་དོག་ཁྱད་པར་ཆེན་པོ།","High contrast","高コントラスト","Contraste élevé","Alto contraste","Hoher Kontrast","Высокая контрастность","고대비"],
    "浅色": ["淺色","ཉིན་མོ།","Light","ライト","Clair","Claro","Hell","Светлая","밝게"],
    "深色": ["深色","མཚན་མོ།","Dark","ダーク","Sombre","Oscuro","Dunkel","Тёмная","어둡게"],
    "回到页首": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "去页尾": ["到頁底","མཇུག་ཏུ་འགྲོ།","Go to bottom","ページ下部へ","Aller en bas","Ir al final","Nach unten","В конец","맨 아래로"],
    "复位": ["重置","སླར་སྒྲིག","Reset","リセット","Réinitialiser","Restablecer","Zurücksetzen","Сбросить","초기화"],
    "切换主题": ["主題","མཐོང་སྣང་།","Theme","テーマ","Thème","Tema","Design","Тема","테마"],
    "未找到组件": ["沒有相符的元件","མཐུན་པའི་གྲུབ་ཆ་མི་འདུག","No matching components","該当なし","Aucun composant trouvé","Sin coincidencias","Keine Treffer","Ничего не найдено","일치하는 구성 요소 없음"],
    "返回顶部": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "页首": ["回到頂部","ཐོག་ལ་ལོག","Back to top","ページ上部へ","Retour en haut","Volver arriba","Nach oben","В начало","맨 위로"],
    "页尾": ["到頁底","མཇུག་ཏུ་འགྲོ།","Go to bottom","ページ下部へ","Aller en bas","Ir al final","Nach unten","В конец","맨 아래로"],
    "与": ["和","དང་།","and","と","et","y","und","и","및"],
    "查看代码": ["檢視原始碼","ཁུངས་ཨང་ལ་ལྟ།","View source","ソースを見る","Voir le code","Ver código","Quelltext anzeigen","Исходный код","소스 보기"],
    "页面导航": ["頁內導覽","ཤོག་ངོས་དཀར་ཆག","On this page","ページ内目次","Sur cette page","En esta página","Auf dieser Seite","На этой странице","페이지 목차"],
    "本页目录": ["頁內導覽","ཤོག་ངོས་དཀར་ཆག","On this page","ページ内目次","Sur cette page","En esta página","Auf dieser Seite","На этой странице","페이지 목차"],
    ...window.jobsSiteWords,
  }
  const patterns = []
  for (const [source, row] of Object.entries(words)) {
    if (!/\{\d+\}/.test(source)) continue
    const order = []
    const pattern = source.split(/(\{\d+\})/).map(part => {
      if (!/^\{\d+\}$/.test(part)) return part.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
      order.push(part)
      return '(.+?)'
    }).join('')
    patterns.push({ test: new RegExp('^' + pattern + '$'), order, row })
  }
  const codes = [...languages.keys()]
  let locale, column
  function systemLanguage() {
    for (const entry of navigator.languages?.length ? navigator.languages : [navigator.language]) {
      const tag = entry.toLowerCase().replaceAll('_', '-')
      const base = tag.split('-')[0]
      if (base === 'zh') return /^zh-(hant|tw|hk|mo)(-|$)/.test(tag) ? 'zh-TW' : 'zh-CN'
      if (languages.has(base)) return base
    }
    return 'zh-CN'
  }
  function translate(source) {
    if (column < 0 || typeof source !== 'string') return source
    if (Object.hasOwn(words, source)) return words[source][column] || source
    if (!/[\u3400-\u9fff]/.test(source)) return source
    for (const { test, row, order } of patterns) {
      const match = test.exec(source)
      if (!match || !row[column]) continue
      return row[column].replace(/\{\d+\}/g, token => {
        const value = match[order.indexOf(token) + 1]
        return Object.hasOwn(words, value) ? words[value][column] || value : value
      })
    }
    if (locale === 'zh-TW' && window.jobsTraditional) {
      return window.jobsTraditional[source] || source.replace(/[\u3400-\u9fff]/g, ch => window.jobsTraditional[ch] || ch)
    }
    return source
  }
  window.jobsTranslate = translate
  const style = document.createElement('style')
  style.textContent = `
    header .site-preferences{display:inline-flex;flex:none;gap:8px;align-items:center;justify-self:end;white-space:nowrap}
    header .site-preferences label.site-choice{box-sizing:border-box;display:inline-flex;position:relative;align-items:center;justify-content:center;gap:7px;flex:none;margin:0;padding:0 10px;width:auto;height:40px;min-height:0;border:1px solid var(--line,currentColor);border-radius:9px;background:var(--panel,transparent);color:inherit;font:600 14px/1.3 system-ui,sans-serif;cursor:pointer}
    header .site-preferences .site-choice::before,header .site-preferences .site-choice::after{content:none}
    header .site-preferences .site-choice svg{width:18px;height:18px;flex:none;color:var(--accent,currentColor);pointer-events:none}
    header .site-preferences .site-choice .site-caption{display:inline;font:inherit;white-space:nowrap;pointer-events:none}
    header .site-preferences .site-choice .site-arrow{display:block;width:6px;height:6px;transform:rotate(45deg);margin:-3px 2px 0;border:solid currentColor;border-width:0 1.5px 1.5px 0}
    header .site-preferences label.site-choice select{display:block;position:absolute;inset:0;opacity:0;cursor:pointer;width:100%;height:100%;max-width:none;min-height:0;min-width:0;margin:0;padding:0;border:0;outline:0;font:16px system-ui,sans-serif}
    header .site-preferences label.site-choice:is(:hover,:focus-within){border-color:var(--accent,currentColor)}
    header .site-preferences label.site-choice:has(:focus-visible){outline:2px solid var(--accent,currentColor);outline-offset:2px;box-shadow:none}
    @media(max-width:1050px){header .site-preferences .site-theme :is(.site-caption,.site-arrow){display:none}}
    @media(max-width:720px){header .site-preferences {gap:6px}header .site-preferences label.site-choice{width:40px;padding:0}header .site-preferences .site-choice :is(.site-caption,.site-arrow){display:none}}
    @media(forced-colors:active){header .site-preferences label.site-choice:focus-within{outline:2px solid Highlight}}
    @media(prefers-reduced-motion:no-preference){header .site-preferences label.site-choice{transition:border-color .15s ease-out}}
    @supports (appearance:base-select) and selector(::picker(select)){
      header .site-preferences .site-choice select,header .site-preferences .site-choice select::picker(select){appearance:base-select}
      header .site-preferences label.site-choice select{opacity:1;font-size:0;color:transparent;background:none;outline:0;box-shadow:none}
      header .site-preferences .site-choice select::picker-icon{display:none}
      header .site-preferences .site-choice select::picker(select){
        inset:auto;top:anchor(bottom);right:anchor(right);margin:0;position-try-fallbacks:none;
        min-width:min(208px,calc(100vw - 88px));max-width:calc(100vw - 20px);max-height:min(70dvh,510px);overflow:auto;overscroll-behavior:contain;
        border:1px solid var(--line,ButtonBorder);border-radius:10px;background:var(--panel,Canvas);color:var(--ink,CanvasText);padding:5px;
        clip-path:inset(0 0 100%);transition:clip-path .14s ease-in,display .14s allow-discrete,overlay .14s allow-discrete
      }
      header .site-preferences .site-choice select::picker(select):popover-open{clip-path:inset(0);transition-timing-function:ease-out}
      @starting-style{header .site-preferences .site-choice select::picker(select):popover-open{clip-path:inset(0 0 100%)}}
      header .site-preferences .site-choice option{font:15px/1.45 system-ui,"Kailasa","Noto Sans Tibetan",sans-serif;color:var(--ink,CanvasText);border-radius:6px;padding:7px 10px;min-height:40px}
      header .site-preferences .site-choice option:checked{background:color-mix(in srgb,currentColor 11%,transparent);font-weight:650}
      header .site-preferences .site-choice option:is(:hover,:focus-visible){background:color-mix(in srgb,currentColor 17%,transparent)}
      @media(max-width:380px){
        header .site-preferences .site-theme select::picker(select){max-width:calc(100vw - 88px)}
        header .site-preferences .site-choice option{white-space:normal;overflow-wrap:anywhere}
      }
      @media(prefers-reduced-motion:reduce){header .site-preferences .site-choice select::picker(select){transition:none}}
    }
  `
  document.head.append(style)
  const language = document.createElement('select')
  language.id = 'language-choice'
  language.add(new Option('跟随系统', 'system'))
  for (const [code, name] of languages) {
    const option = new Option(name, code)
    option.lang = code
    language.add(option)
  }
  const pair = document.createElement('span')
  pair.className = 'site-preferences'
  pair.translate = false
  const previous = theme.closest('label') || theme
  previous.replaceWith(pair)
  // 移动原生控件，保留已有事件、键盘操作及宿主的主题存储逻辑。
  function choice(select, kind, shape) {
    const label = document.createElement('label')
    label.className = 'site-choice site-' + kind + (select === theme ? ' theme' : '')
    label.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><circle cx="12" cy="12" r="9"/>' + shape + '</svg><span class="site-caption" aria-hidden="true"></span><i class="site-arrow" aria-hidden="true"></i>'
    label.append(select)
    pair.append(label)
    return label.querySelector('.site-caption')
  }
  const mode = choice(theme, 'theme', '<path fill="currentColor" d="M12 3a9 9 0 0 1 0 18Z"/>')
  const name = choice(language, 'language', '<ellipse cx="12" cy="12" rx="4" ry="9"/><path d="M3 12h18"/>')
  const attributes = ['aria-label', 'title', 'placeholder', 'alt', 'aria-description', 'aria-valuetext']
  const ignore = 'pre,code,kbd,samp,script,style,textarea,svg,.mermaid,[translate="no"],[data-no-i18n]'
  const cache = new WeakMap()
  // 只记录文本节点及属性的原文。切换时保留筛选、焦点、折叠状态和演示对象。
  function localize(node, attr) {
    const current = attr ? node.getAttribute(attr) : node.data
    if (!current?.trim()) return
    const state = cache.get(node) || new Map()
    const saved = state.get(attr)
    const source = saved?.rendered === current ? saved.source : current
    const key = source.trim()
    const value = translate(key)
    if (value === key && !saved) return
    const rendered = source.replace(key, () => value)
    state.set(attr, { source, rendered })
    cache.set(node, state)
    if (current === rendered) return
    if (attr) node.setAttribute(attr, rendered)
    else node.data = rendered
  }
  function walk(node) {
    if (node.nodeType === Node.TEXT_NODE) return localize(node)
    if (node.nodeType !== Node.ELEMENT_NODE || node.matches(ignore)) return
    for (const attr of attributes) if (node.hasAttribute(attr)) localize(node, attr)
    for (const child of node.childNodes) walk(child)
  }
  const observer = new MutationObserver(records => {
    for (const record of records) {
      const parent = record.target.nodeType === Node.TEXT_NODE ? record.target.parentElement : record.target
      if (!parent?.isConnected || parent.closest(ignore)) continue
      if (record.type === 'attributes') localize(record.target, record.attributeName)
      else if (record.type === 'characterData') localize(record.target)
      else for (const node of record.addedNodes) walk(node)
    }
  })
  function captions() {
    mode.textContent = theme.selectedOptions[0]?.textContent || translate('跟随系统')
    name.textContent = languages.get(locale).split(' ').slice(1).join(' ')
    theme.parentNode.title = translate('切换主题') + '/' + mode.textContent
    language.parentNode.title = translate('语言') + '/' + language.selectedOptions[0].textContent
  }
  function apply() {
    locale = language.value === 'system' ? systemLanguage() : language.value
    column = codes.indexOf(locale) - 1
    document.documentElement.lang = locale
    observer.disconnect()
    language.setAttribute('aria-label', translate('语言'))
    theme.setAttribute('aria-label', translate('切换主题'))
    language.options[0].textContent = '🌐 ' + translate('跟随系统')
    for (const option of theme.options) {
      option.textContent = translate(({light:'白天', dark:'黑夜'})[option.value] || '跟随系统')
    }
    captions()
    walk(document.querySelector('title') || document.head)
    const description = document.querySelector('meta[name="description"]')
    if (description) localize(description, 'content')
    walk(document.body)
    observer.observe(document.body, { subtree:true, childList:true, characterData:true, attributeFilter:attributes })
    window.dispatchEvent(new CustomEvent('jobs-site-language', { detail:locale }))
  }
  function restore(value) {
    language.value = languages.has(value) ? value : 'system'
    apply()
  }
  theme.addEventListener('change', captions)
  language.addEventListener('change', () => {
    try { localStorage.setItem(key, language.value) } catch {}
    apply()
  })
  window.addEventListener('languagechange', () => { if (language.value === 'system') apply() })
  window.addEventListener('storage', event => {
    if (event.key === key || event.key === null) restore(event.newValue)
  })
  let saved
  try { saved = localStorage.getItem(key) } catch {}
  restore(saved)
})()
