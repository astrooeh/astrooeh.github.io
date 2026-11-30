---
layout: page
permalink: /publications/
title: publications
description: Peer-reviewed articles, preprints under review, and conference proceedings.
nav: true
nav_order: 2
---

<!-- _pages/publications.md -->

On my first author papers I am the corresponding author.I have an h index of h=6. The full and current list is available on my [ORCID record](https://orcid.org/0000-0001-6529-9769) and in my [NASA ADS library](https://ui.adsabs.harvard.edu/user/libraries/BcIepM6FQ6SD-Cxnkp8stQ).

{% include bib_search.liquid %}

<div class="publications">

<h2 class="bibliography">Refereed journal articles</h2>
{% bibliography --query @*[pubtype=refereed] --order descending %}

<h2 class="bibliography">Submitted and under review</h2>
{% bibliography --query @*[pubtype=underreview] --order descending %}

<h2 class="bibliography">Conference proceedings and research notes</h2>
{% bibliography --query @*[pubtype=proceedings] --order descending %}

</div>
