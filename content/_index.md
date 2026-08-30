---
# Leave the homepage title empty to use the site title
title: ''
summary: ''
date: 2022-10-24
type: landing

sections:
  - block: resume-biography-3
    content:
      username: me
      text: ''
      headings:
        about: 'About Me'
        education: ''
        interests: ''
    design:
      background:
        gradient_mesh:
          enable: true
      name:
        size: sm
      avatar:
        size: medium
        shape: circle
  - block: markdown
    content:
      title: 'Research Focus'
      subtitle: ''
      text: |-
        My research focuses on understanding human behavior and cognitive performance through **interdisciplinary, data-driven approaches**. I work at the intersection of engineering, neuroscience, and artificial intelligence to develop practical tools for assessment and analysis.

        I am open to collaborations in human–machine interaction, cognitive and behavioral research, and applied AI. 
        
        Please feel free to reach out. 😉
    design:
      columns: '1'
  - block: collection
    id: papers
    content:
      title: Featured Publications
      count: 6
      sort_by: Weight
      sort_ascending: false
      filters:
        folders:
          - publications
        featured_only: true
    design:
      view: card
      columns: 2
      fill_image: false
  - block: markdown
    content:
      title: Community & Service
      subtitle: ''
      text: |-
        - **Peer Reviewer**, IEEE Access Journal 
        - **Peer Reviewer**, International Journal of Web Research 
        - **Peer Reviewer**, MEAAC International Conference 
        - **Student Conference Committee**, ICRoM (2024)
        - **Scientific Visibility & Research Impact Initiative**, K. N. Toosi University of Technology
    design:
      columns: '1'
---
