Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797044048;
	b=ZVNvePobLmI4RSNZuQh+94IQH9PJDExRC0VJOxv+e/wyfxjaPcAvs9h0ODcAdujGIl5k
	 8zHri9CvLDXoG9urty0EOa2wYp9DY/GtNChjHX97TbefAP/WcO/jTSnYkTvcKkn5DU+nC
	 l3dke4EnFOC79nIp1J0g0vN2B5RqryIuz632CEiM1LmjR/mxeCTk9fKl9YG/zFX4LnRlQ
	 FRw6stwA01Md3eaO5NQ2Ca3ADmICPh2a1YYOfCjleAyV88eU5wV9F0DnZHqL/QFQnghQ9
	 2tSI2P3Za6KnC7RvRHB132bsk+gfHSpTQT7gp8Afu09Z+e43QthENMTKJKDiLrLwc7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044048;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4E4BkgGfsNJDUhhkdBa09mRBD0Ea28qBwYg8Lwa03po=;
	b=whw78TVLjOM5viLKPyFf4eNtv4AF6M5qhKDBGYFYe2vz1MK6vB6Zo1BV4cFMXzYd1WoK
	 kwCuIPf8PMUQhUQ2wDxklI/IGBqTdavPGv4+YvQYmykPBJKMlij23jCsIOYI/v6Pw7oEL
	 xPiZAe8SswY8WCSUAR4a2RyEQ939Y1TlzdUB7B9z+RzVeFA5tl1HC392mkycEebyK6dLu
	 Rk7I3BR9jzscmSjB+PysVHiXdbQOBICHFVm2o67bvGMwZsvpcY7tARGYbr/TMU3JsdytX
	 r7mpYf86Sx9ODmI1LK8xpR8waOHbELp1CxzRJYVGnFx1qZ/LAimCcNnfD2Y1TxKkiPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aPOnE/Ms";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3910606A31A;
	Sat, 12 Dec 2026 02:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPOnE/Ms
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797044047;
	b=O7vEO90N8sAmLAd2eD7rXGf57VD/i9HkG0S94NEIPJR0b9n7r4Og8/uimEXHSkwvIgEv
	 o2aEhPHQwnrl+FfuTpvdVKpHgZJOqiLIcSs8ph6N6maNqUpOUHVOuqzI5XgbgehLfCoJJ
	 2t/EJKi007GIJonbmgh+663y8H0nRbtBJyCeN8sF3KAZ0jNpOkcmP+h3axyE48x4tXk0F
	 VjhiVylSalZAu5M1q23RUFoXHc97O8rpctHu0pI0A6G70E/UtS9Od/oivpjxLghQiWqwD
	 lMfmG9INR+GpYIMXc5Qe9KsgX6envu9ZwhNlHWyqTbNUyU4r3ROb0FeOrCJhZ9DBPpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797044047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4E4BkgGfsNJDUhhkdBa09mRBD0Ea28qBwYg8Lwa03po=;
	b=ZtfVruFFv2ZVsxU7M0RbgkxGOHon/FcfFrcxTap+mtrmJrVqDCLC53+ubiS39EenuzCr
	 o+TDTXv79Ne4oBd2k3ueVoq5KQC3NQK2pF7+AD3Y0nf1g1pAjeudNMQlJ2aQs9MQDlswV
	 Mn2iDVKHe7icycBSE3c5lLRNt9jnT1c5Sua2YBdZtqaOAaWp+f0z2qCX77w8+N/X3DKB0
	 9MbN5WdFMPAa/WwtAQV6BLlzmh5OoZu24xlvp7I2jQRsn1TCMalCY3cbp6ljA9JfZpJYR
	 oBYqxkwrBMRwe9zTU8gAnPT4LwgLZ+Cf8Z1L58hpZv7Q1CMwv3gtfd7UC4pxyYb5i5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3233B1F00936;
	Sat, 12 Dec 2026 02:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797044047;
	bh=4E4BkgGfsNJDUhhkdBa09mRBD0Ea28qBwYg8Lwa03po=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aPOnE/MsmSZ2vPprO+EOGNFB3wHoC0Iq5UVgfH3vlqsDpmFGQzvNGvnu0lbRJJZor
	 DEI/w6wNCHGNZlYUeTRXwZJwxkI33YYrIBWFZcORFlAj6ZlWz/f4qKuxX0yWZrTLS7
	 fKnycrAtiirQkuHpjBuv+6CqJdvh6eUbsgVhV+nvAmPhLbM/C1FGbN7DquYbCln05w
	 K6pLCsF2yx1LoCl4/aqiq1afZSVV4JR4NdS1xhp2ZqtyOmvukbT3S8nj2D5tzA2mjL
	 0Awq+9DgY8lglWmodC6LYb573/HmDmwhb2gnwtYmzDTwqJJg2AbOgyLhQ/ccktR1L8
	 5CdQnXUwGqbZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B973E52C13;
	Sat, 12 Dec 2026 02:54:06 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 02:45:51 +0000
Subject: [PATCH 6.12.y] af_unix: Unify scc_index when finalising SCC in
 __unix_walk_scc().
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-afunix-scc-612-v1-1-cca91c1386d9@certik.com>
X-B4-Tracking: v=1; b=H4sIAF61HGsC/1WNzQ7CIBCEX6XZs1sLGKK+ivHAz2IxBgzbmpqm7
 y7oyeN8mflmBaYSieHcrVDoFTnmVIPYdeBGk26E0dcMcpBaSCHRhDnFBdk5rAA9HdRJq2MYFEE
 dPQuFuHyFF9C9kP0brj/Os72Tm5qtNa1hQltMcmNDTMlPOT+w8f3/C2zbByq5+v6pAAAA
X-Change-ID: 20261212-afunix-scc-612-de439638f03e
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>, Jakub Kicinski <kuba@kernel.org>, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797043551; l=5002;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Mu/dZwkZyqRLqLff7mKk+whcENUV0zNzIDk9NWE0omo=;
 b=ybVfWF6Br90pDYwSOIiV4HBN6Y7owMYUZqH2k2mt9/DZOyXE7YaxA9AD11YbOs0kh8gO0CW4M
 RVN0Uf/mLuGBkTZADVJmFhhgE3X77NKvDWzi8er9AKYi4tg3g9411l5
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Kuniyuki Iwashima <kuniyu@google.com>

commit 4a4263dfeabad72f95e8ab6e15146861fa4144dd upstream.

Commit bfdb01283ee8 ("af_unix: Assign a unique index to SCC.")
changed Tarjan's algorithm to update lowlink with lowlink,
which is called lowpoint (unix_vertex.scc_index).

unix_vertex_dead() assumes all vertices in an SCC share the same
lowpoint, but this is not always true if an SCC has two or more
back edges, depending on the order of DFS.

For example, the graph below has two back edges from B to A
and from C to B.

  A --> B --> C
  ^    | ^    |
  `----' `----'

If DFS walks through A -> B -> C -> B (-> C -> B) -> A (-> B -> A),
each index and scc_index will be updated as follows.

  A --> B --> C    C = (3, 3)  (index, scc_index)
                   B = (2, 2)
                   A = (1, 1)

  A ... B ... C    C = (3, 2)<-.
         ^    |    B = (2, 2) -'
         `----'    A = (1, 1)

  A ... B ... C    C = (3, 2)
  ^    | .    .    B = (2, 1)<-.
  `----'  ....     A = (1, 1) -'

Then, unix_vertex_dead() thinks that B is passed to another
SCC with scc_index 2, and the SCC is not garbage-collected.

This does not happen if DFS walks in a different order below
or starts from B.

    1      3
  A --> B --> C
  ^    | ^    |
  `----' `----'
     2      4

Let's unify scc_index across the SCC when finalising it.

Note that updating v->index was previously done in unix_scc_dead(),
when called from __unix_walk_scc(), just to save one loop.  Since
__unix_walk_scc() now iterates over the SCC anyway, the update is
moved back to __unix_walk_scc() and 'fast' argument is dropped.

Fixes: 4090fa373f0e ("af_unix: Replace garbage collection algorithm.")
Reported-by: James Burton <jamesburton@meta.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260912030852.1467872-2-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.12.y: retain unix_graph_maybe_cyclic fast path ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only context differs from upstream: in 6.12.y the unix_scc_dead() call
in unix_walk_scc_fast() has no braces around its branch.

Tested on v6.12.121: allmodconfig W=1 build of net/unix/garbage.o, base
vs patched, no new warnings. Under QEMU/KVM, five mixed_lowpoint
variants of the af_unix GC selftest fail on the base kernel and pass
with this patch; the other 20 selftests pass on both.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/unix/garbage.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/net/unix/garbage.c b/net/unix/garbage.c
index 9c1afd8507c57..65fed8e470de2 100644
--- a/net/unix/garbage.c
+++ b/net/unix/garbage.c
@@ -359,7 +359,7 @@ static bool unix_vertex_dead(struct unix_vertex *vertex)
 static LIST_HEAD(unix_visited_vertices);
 static unsigned long unix_vertex_grouped_index = UNIX_VERTEX_INDEX_MARK2;
 
-static bool unix_scc_dead(struct list_head *scc, bool fast)
+static bool unix_scc_dead(struct list_head *scc)
 {
 	struct unix_vertex *vertex;
 	bool scc_dead = true;
@@ -371,10 +371,6 @@ static bool unix_scc_dead(struct list_head *scc, bool fast)
 		/* Don't restart DFS from this vertex. */
 		list_move_tail(&vertex->entry, &unix_visited_vertices);
 
-		/* Mark vertex as off-stack for __unix_walk_scc(). */
-		if (!fast)
-			vertex->index = unix_vertex_grouped_index;
-
 		if (scc_dead)
 			scc_dead = unix_vertex_dead(vertex);
 	}
@@ -504,6 +500,7 @@ static void __unix_walk_scc(struct unix_vertex *vertex, unsigned long *last_inde
 	}
 
 	if (vertex->index == vertex->scc_index) {
+		struct unix_vertex *v;
 		struct list_head scc;
 
 		/* SCC finalised.
@@ -513,7 +510,13 @@ static void __unix_walk_scc(struct unix_vertex *vertex, unsigned long *last_inde
 		 */
 		__list_cut_position(&scc, &vertex_stack, &vertex->scc_entry);
 
-		if (unix_scc_dead(&scc, false)) {
+		list_for_each_entry_reverse(v, &scc, scc_entry) {
+			/* Mark vertex as off-stack and assign a unique ID. */
+			v->index = unix_vertex_grouped_index;
+			v->scc_index = vertex->scc_index;
+		}
+
+		if (unix_scc_dead(&scc)) {
 			unix_collect_skb(&scc, hitlist);
 		} else {
 			if (unix_vertex_max_scc_index < vertex->scc_index)
@@ -565,7 +568,7 @@ static void unix_walk_scc_fast(struct sk_buff_head *hitlist)
 		vertex = list_first_entry(&unix_unvisited_vertices, typeof(*vertex), entry);
 		list_add(&scc, &vertex->scc_entry);
 
-		if (unix_scc_dead(&scc, true))
+		if (unix_scc_dead(&scc))
 			unix_collect_skb(&scc, hitlist);
 		else if (!unix_graph_maybe_cyclic)
 			unix_graph_maybe_cyclic = unix_scc_cyclic(&scc);

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261212-afunix-scc-612-de439638f03e

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


