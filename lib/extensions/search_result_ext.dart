import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:just_do_it/src/rust/models/search_result.dart';

extension SearchResultExt on SearchResult {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'query': query,
    'results': results.map((e) => e.toMap()).toList(),
    'answers': answers,
    'corrections': corrections,
    'infoboxes': infoboxes,
    'suggestions': suggestions,
    'unresponsiveEngines': unresponsiveEngines,
  };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toMap());

  String toDebugString() =>
      'SearchResult(query: $query, results: ${results.map((e) => e.toDebugString()).toList()}, answers: $answers, corrections: $corrections, infoboxes: $infoboxes, suggestions: $suggestions, unresponsiveEngines: $unresponsiveEngines)';

  SearchResult copyWith({
    String? query,
    List<Content>? results,
    List<Object?>? answers,
    List<Object?>? corrections,
    List<Object?>? infoboxes,
    List<Object?>? suggestions,
    List<List<String>>? unresponsiveEngines,
  }) {
    return SearchResult(
      query: query ?? this.query,
      results: results ?? this.results,
      answers: answers ?? this.answers,
      corrections: corrections ?? this.corrections,
      infoboxes: infoboxes ?? this.infoboxes,
      suggestions: suggestions ?? this.suggestions,
      unresponsiveEngines: unresponsiveEngines ?? this.unresponsiveEngines,
    );
  }
}

extension ContentExt on Content {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'template': template,
    'title': title,
    'content': content,
    'imgSrc': imgSrc,
    'iframeSrc': iframeSrc,
    'audioSrc': audioSrc,
    'thumbnail': thumbnail,
    'publishedDate': publishedDate,
    'pubdate': pubdate,
    'length': length,
    'views': views,
    'author': author,
    'metadata': metadata,
    'priority': priority,
    'engines': engines,
    'openGroup': openGroup,
    'closeGroup': closeGroup,
    'positions': positions,
    'score': score,
    'category': category,
    'url': url,
    'engine': engine,
    'parsedUrl': parsedUrl,
  };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toMap());

  String toDebugString() =>
      'Content(template: $template, title: $title, content: $content, imgSrc: $imgSrc, iframeSrc: $iframeSrc, audioSrc: $audioSrc, thumbnail: $thumbnail, publishedDate: $publishedDate, pubdate: $pubdate, length: $length, views: $views, author: $author, metadata: $metadata, priority: $priority, engines: $engines, openGroup: $openGroup, closeGroup: $closeGroup, positions: $positions, score: $score, category: $category, url: $url, engine: $engine, parsedUrl: $parsedUrl)';

  Content copyWith({
    String? template,
    String? title,
    String? content,
    String? imgSrc,
    String? iframeSrc,
    String? audioSrc,
    String? thumbnail,
    Object? publishedDate,
    String? pubdate,
    Object? length,
    String? views,
    String? author,
    String? metadata,
    String? priority,
    List<String>? engines,
    bool? openGroup,
    bool? closeGroup,
    Int64List? positions,
    double? score,
    String? category,
    String? url,
    String? engine,
    List<String>? parsedUrl,
  }) {
    return Content(
      template: template ?? this.template,
      title: title ?? this.title,
      content: content ?? this.content,
      imgSrc: imgSrc ?? this.imgSrc,
      iframeSrc: iframeSrc ?? this.iframeSrc,
      audioSrc: audioSrc ?? this.audioSrc,
      thumbnail: thumbnail ?? this.thumbnail,
      publishedDate: publishedDate ?? this.publishedDate,
      pubdate: pubdate ?? this.pubdate,
      length: length ?? this.length,
      views: views ?? this.views,
      author: author ?? this.author,
      metadata: metadata ?? this.metadata,
      priority: priority ?? this.priority,
      engines: engines ?? this.engines,
      openGroup: openGroup ?? this.openGroup,
      closeGroup: closeGroup ?? this.closeGroup,
      positions: positions ?? this.positions,
      score: score ?? this.score,
      category: category ?? this.category,
      url: url ?? this.url,
      engine: engine ?? this.engine,
      parsedUrl: parsedUrl ?? this.parsedUrl,
    );
  }
}
