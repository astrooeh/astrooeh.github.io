---
layout: page
permalink: /publications/
title: publications
description: On my first author papers I am the corresponding author. The full and current list is available on my <a href="https://orcid.org/0000-0001-6529-9769">ORCID</a> record and in my <a href="https://ui.adsabs.harvard.edu/user/libraries/BcIepM6FQ6SD-Cxnkp8stQ">NASA ADS library</a>.
nav: true
nav_order: 2
---

<!-- _pages/publications.md -->

{% include bib_search.liquid %}

<div class="publications">

<h2 class="bibliography">Refereed journal articles</h2>
{% bibliography --query @*[pubtype=refereed] --order descending %}

<h2 class="bibliography">Submitted and under review</h2>
{% bibliography --query @*[pubtype=underreview] --order descending %}

<h2 class="bibliography">Conference proceedings and research notes</h2>
{% bibliography --query @*[pubtype=proceedings] --order descending %}

</div>
