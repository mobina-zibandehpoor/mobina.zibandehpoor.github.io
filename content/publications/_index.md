---
title: ''
summary: Peer-reviewed journal articles, conference proceedings, and manuscripts under review.
type: landing

sections:
  - block: markdown
    content:
      title: Publications
      text: ''
    design:
      css_class: publications-main-title
      spacing:
        padding: ['2rem', '0', '0.5rem', '0']
  - block: markdown
    content:
      text: |
        ## Journal Articles
    design:
      css_class: publications-subheading
      spacing:
        padding: ['0.5rem', '0', '0', '0']
  - block: collection
    content:
      title: ''
      text: ''
      count: 0
      sort_by: Weight
      sort_ascending: false
      filters:
        folders:
          - publications
        publication_type: article-journal
    design:
      view: citation
      css_class: publications-list
      spacing:
        padding: ['0', '0', '2rem', '0']
  - block: markdown
    content:
      text: |
        ## Conference Proceedings
    design:
      css_class: publications-subheading
      spacing:
        padding: ['0.5rem', '0', '0', '0']
  - block: collection
    content:
      title: ''
      text: ''
      count: 0
      sort_by: Date
      sort_ascending: false
      filters:
        folders:
          - publications
        publication_type: paper-conference
    design:
      view: citation
      css_class: publications-list
      spacing:
        padding: ['0', '0', '3rem', '0']
---
