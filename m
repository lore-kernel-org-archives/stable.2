Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261442;
	b=UQvIP++Zp4CdMzTCI5Ok2cDb3AKQYQC38R49Tdh6vhChSd4VwlwBp1PEC+nCJWrvF5re
	 kfyttClimJZtRyn77cvRqus+8EzwFJPfK83BMDq1v6l0e/mDpxHEhUe8jLq00t4jv2SnP
	 ZoAHpjJsq8uJkDu9xGvRjKU50daKL8/G+wV6o5PThULTdQFzalw1t/xCcOAgCmWyd85jD
	 fQmwWIhDECcSEnV3Ge50pLXwda6EY/AWbfccaLJ0S3NNe9CjGmjacR2yKJzSb70RG8Nrv
	 kSGxpLnUhd+kV1e+oGKuhIqLEtgGsx/iNxkh6xzQ9L/dpMU7Hcs7a+fmJWMcN6laTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261442;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1D6932N88V8vWWQo5osPpBJuBAECj2toaolqCS44IYQ=;
	b=kqFQeK7ivTdTjWZkrM9HraeVPBkrSmkgq66xaQaPtF279SLFkDFaOU71mRerSsq4Mg6e
	 O3aq5TM6j9Pyi4iaksCj4B4XwR8T4L9VJxEaaThRzjtbiRTXLDBJOtJsqUHJaFI1jT5Gj
	 8dcrg2XhrAMPmc63Sw+6kqCChEZVxXjm4eGnuHNMU8g9Sj5irhCyXNzVuaobpyB1TpIYO
	 juAmLVlfq8e+s1/usNZ9kgtezxj6RDWPyPVwqmzMKHvSI/FDDXKsTmx6Bm+huMAJarWv6
	 FcKzRqdOmIPBCZuPoXHfAIabh4BMKirZnT13hHfmQmIQvaQigAkucsh41pJr3L0jb6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPcz5vEV;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C745606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C745606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPcz5vEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=1D6932N88V8vWWQo5osPpBJuBAECj2toaolqCS44IYQ=; b=QPcz5vEV5SgbZcDL33OROWht7Y
	7VxkWYc2SjhQ7l8WHAvtVzqfGf8e1d+bfPQu5OZokzFhgj93/WzmA88CntwKXNwhW5+Z5dHZWMx3E
	FcCbcDeNjzBRUuvuxSETiohPVKJ1JBAs3o6Qe0VA2voQrqr3gYMdZPw6UC3OJAaUmd/eIKddwN0da
	qJ6c6rUbx9DMzbQpew8BWhEHB6O0jBhh+hSR90ejgE2sdlr9wFBm4I8+G0oEbAuVFGECEqrA3Tj7M
	yNcn9JQBmhaRGHtY7o34jqKLdPnCGeRR9rrss90vkQoRP/Ak/VZNtzyJYZ4f7qQqyPvz8EdyPFwh7
	wY+pct6Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7nl-000000080eS-0UHn;
	Mon, 14 Dec 2026 15:17:21 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: stable@vger.kernel.org
Cc: maple-tree@lists.infradead.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 6.1.y 2/3] maple_tree: fix rcu reader NULL dereference after the tree is emptied
Date: Mon, 14 Dec 2026 10:17:09 -0500
Message-ID: <20261214151710.1765458-3-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214151710.1765458-1-liam@infradead.org>
References: <20261214151710.1765458-1-liam@infradead.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

commit e8a71f284ba7eeddd9475bb0b65200e95428b497 upstream.

Patch series "maple_tree fixes for 7.3", v2.

Two bugs found by an LLM review, and one problem Lorenzo Stoakes
reported off list.

An RCU reader that restarts after its node dies can dereference NULL if
the tree was emptied, or holds a single entry in the root pointer.
Patch 1 fixes it and patch 2 adds a test.

With CONFIG_DEBUG_MAPLE_TREE, MT_WARN_ON() and the other WARN macros
print the tree and call dump_stack() rather than WARN(), so syzbot never
sees them.  Patch 3 makes them WARN once per call site, after the dump,
and makes the BUG macros BUG() after theirs.  The userspace tests make
WARN() fatal to keep failing as they did on dump_stack().

This patch (of 3):

RCU readers may hit a NULL dereference if the tree is emptied while the
walker is restarted from a dead node.  Avoid the NULL dereference by
checking for an emptied/pointer tree (0->ptr, 1-ULONG_MAX -> NULL) and
set the maple state limits correctly.

A reader of /proc/<pid>/maps racing with an munmap() of the whole
address space can hit this.  The first implementation has the same
problem in both directions.

Initial fix was generated by LLM and sent by Chris Mason in private.

[akpm@linux-foundation.org: fix reverse iterator state when the root disappears]
  Link: https://lore.kernel.org/20261104104137.2058705ac29734a7ab5666c1@linux-foundation.org
Link: https://lore.kernel.org/20261103020724.2614498-1-liam@infradead.org
Link: https://lore.kernel.org/20261103020724.2614498-2-liam@infradead.org
Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>
Cc: Andrew Ballance <andrewjballance@gmail.com>
Cc: <stable@vger.kernel.org>
[ 6.1: mas_next_slot() and mas_prev_slot() do not exist here.  Make the same
  change in mas_next_entry(), mas_prev_nentry() and mas_prev_entry(), with
  the state kept in mas->node. ]
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 132 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 107 insertions(+), 25 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 9855fa96be34c..b35bf9565c32f 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4758,6 +4758,66 @@ static inline void mas_rewalk(struct ma_state *mas, unsigned long index)
 
 }
 
+/*
+ * mas_next_no_node() - Finish a next walk that restarted into a tree without
+ * nodes.
+ * @mas: The maple state (MAS_NONE or MAS_ROOT)
+ *
+ * The arrival here is either because there is a root value or nothing.  Either
+ * way, the next entry is nothing.  So set the limits and overwrite the status.
+ *
+ * Return: NULL
+ */
+static inline void *mas_next_no_node(struct ma_state *mas)
+{
+	if (mas_is_ptr(mas))
+		mas->index = 1;
+	else
+		mas->index = 0;
+
+	mas->last = ULONG_MAX;
+	mas->node = MAS_NONE;
+	return NULL;
+}
+
+/*
+ * mas_prev_no_node() - Finish a prev walk that restarted into a tree without
+ * nodes.
+ * @mas: The maple state (MAS_NONE or MAS_ROOT)
+ * @index: The start of the range the walk left
+ * @min: The lowest index to return
+ *
+ * The arrival here is either because there is a root value or nothing.  With
+ * nothing, leave the limits mas_walk() sets for an empty tree.  A root value
+ * sits at 0: stop on it as mas_prev() does, unless the walk was at 0.
+ *
+ * Return: The root entry if @index and @min allow it, NULL otherwise.  A node
+ * if the root changed again since the walk; the caller restarts.
+ */
+static inline void *mas_prev_no_node(struct ma_state *mas, unsigned long index,
+		unsigned long min)
+{
+	void *entry;
+
+	mas->index = 0;
+	if (mas_is_none(mas)) {
+		mas->last = ULONG_MAX;
+		return NULL;
+	}
+
+	mas->last = 0;
+	if (!index || min)
+		return NULL;
+
+	entry = mas_root(mas);
+	if (!entry) {
+		mas->node = MAS_NONE;
+		mas->last = ULONG_MAX;
+	}
+
+	return entry;
+}
+
 /*
  * mas_next_entry() - Internal function to get the next entry.
  * @mas: The maple state
@@ -4798,10 +4858,8 @@ static inline void *mas_next_entry(struct ma_state *mas, unsigned long limit)
 
 	while (!mas_is_none(mas)) {
 		entry = mas_next_nentry(mas, node, limit, mt);
-		if (unlikely(ma_dead_node(node))) {
-			mas_rewalk(mas, last);
-			goto retry;
-		}
+		if (unlikely(ma_dead_node(node)))
+			goto dead;
 
 		if (likely(entry))
 			return entry;
@@ -4812,10 +4870,8 @@ static inline void *mas_next_entry(struct ma_state *mas, unsigned long limit)
 next_node:
 		prev_node = mas->node;
 		offset = mas->offset;
-		if (unlikely(mas_next_node(mas, node, limit))) {
-			mas_rewalk(mas, last);
-			goto retry;
-		}
+		if (unlikely(mas_next_node(mas, node, limit)))
+			goto dead;
 		mas->offset = 0;
 		node = mas_mn(mas);
 		mt = mte_node_type(mas->node);
@@ -4825,12 +4881,22 @@ static inline void *mas_next_entry(struct ma_state *mas, unsigned long limit)
 	mas->offset = offset;
 	mas->node = prev_node;
 	return NULL;
+
+dead:
+	mas_rewalk(mas, last);
+	if (likely(mas_searchable(mas)))
+		goto retry;
+
+	return mas_next_no_node(mas);
 }
 
 /*
  * mas_prev_nentry() - Get the previous node entry.
  * @mas: The maple state.
  * @limit: The lower limit to check for a value.
+ * @index: The index to restart from on a dead node.
+ *
+ * Note: @mas is MAS_NONE or MAS_ROOT if a restart found a tree without nodes.
  *
  * Return: the entry, %NULL otherwise.
  */
@@ -4857,20 +4923,16 @@ static inline void *mas_prev_nentry(struct ma_state *mas, unsigned long limit,
 
 	slots = ma_slots(mn, mt);
 	pivots = ma_pivots(mn, mt);
-	if (unlikely(ma_dead_node(mn))) {
-		mas_rewalk(mas, index);
-		goto retry;
-	}
+	if (unlikely(ma_dead_node(mn)))
+		goto dead;
 
 	if (offset == mt_pivots[mt])
 		pivot = mas->max;
 	else
 		pivot = pivots[offset];
 
-	if (unlikely(ma_dead_node(mn))) {
-		mas_rewalk(mas, index);
-		goto retry;
-	}
+	if (unlikely(ma_dead_node(mn)))
+		goto dead;
 
 	while (offset && ((!mas_slot(mas, slots, offset) && pivot >= limit) ||
 	       !pivot))
@@ -4878,10 +4940,8 @@ static inline void *mas_prev_nentry(struct ma_state *mas, unsigned long limit,
 
 	min = mas_safe_min(mas, pivots, offset);
 	entry = mas_slot(mas, slots, offset);
-	if (unlikely(ma_dead_node(mn))) {
-		mas_rewalk(mas, index);
-		goto retry;
-	}
+	if (unlikely(ma_dead_node(mn)))
+		goto dead;
 
 	if (likely(entry)) {
 		mas->offset = offset;
@@ -4889,11 +4949,19 @@ static inline void *mas_prev_nentry(struct ma_state *mas, unsigned long limit,
 		mas->index = min;
 	}
 	return entry;
+
+dead:
+	mas_rewalk(mas, index);
+	if (likely(mas_searchable(mas)))
+		goto retry;
+
+	return NULL;
 }
 
 static inline void *mas_prev_entry(struct ma_state *mas, unsigned long min)
 {
 	void *entry;
+	unsigned long index;
 
 	if (mas->index < min) {
 		mas->index = mas->last = min;
@@ -4902,17 +4970,19 @@ static inline void *mas_prev_entry(struct ma_state *mas, unsigned long min)
 	}
 retry:
 	while (likely(!mas_is_none(mas))) {
-		entry = mas_prev_nentry(mas, min, mas->index);
+		index = mas->index;
+		entry = mas_prev_nentry(mas, min, index);
+		if (unlikely(!mas_searchable(mas)))
+			goto no_node;
+
 		if (unlikely(mas->last < min))
 			goto not_found;
 
 		if (likely(entry))
 			return entry;
 
-		if (unlikely(mas_prev_node(mas, min))) {
-			mas_rewalk(mas, mas->index);
-			goto retry;
-		}
+		if (unlikely(mas_prev_node(mas, min)))
+			goto dead;
 
 		mas->offset++;
 	}
@@ -4921,6 +4991,18 @@ static inline void *mas_prev_entry(struct ma_state *mas, unsigned long min)
 not_found:
 	mas->index = mas->last = min;
 	return NULL;
+
+dead:
+	mas_rewalk(mas, index);
+	if (likely(mas_searchable(mas)))
+		goto retry;
+
+no_node:
+	entry = mas_prev_no_node(mas, index, min);
+	if (unlikely(xa_is_node(entry))) /* The root changed again */
+		goto dead;
+
+	return entry;
 }
 
 /*
-- 
2.47.3

