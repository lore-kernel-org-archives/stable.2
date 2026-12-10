Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920395;
	b=v/FtFuKJp2gVee7Ph0orST2Q9cp84LxQIBxK/J3KnFOlMVYugkV8XVpBSS1CmANTmrck
	 8towR6ZN48PITIGSf023jjXAO6x99Nhuga9ptqU/+Haiz6hGZI9XxYcoxuaD9OhzCyVic
	 k8yEUgtjaxjUA1eHUgrn/8pIhDh/Cc0jRS+Qm1VASAiGpHst1jsGzAhZVzODYreK/i7ln
	 ioXr9wFVReLZcBK+i2GWqlupV+EBgmHP3L+Lew623iHtK713ZrMa3kQRg/4FdKcnomFYw
	 B7XBd5js6IyOpuea34BWYqtCyL8+VcfbyWd2hDrJLynYW5YMOku6RLCegxzKJaZAWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aLoCjIkQdELpuIZxYfNfM8bgI0jK/QoK1JGz31AKggc=;
	b=Ca91wW46W//Hne4jI7yRi1+FOqsQRcWMJhhWpBUi+UJ4qEEkQqyzdaU+V1W61ra7wEBw
	 HvJg26TYcpiZXuYdovlOK8hhVMvz6sziJYsLNqWF6K90cZ04GUsnAoVbhcX7FIy4S7mG5
	 x1x+eKOxRyAJ57TZRheqHEigN7rL6vD46nqbRQn0CucSKEZxlI+qQgPc0Mgplvuy+7+mf
	 di3I9jYwFgQ3jpCj8WBjrYLjDJKBBO4vBFhPuBRm0fk86v6TdfekddaJ0UJWuFeCtwXst
	 eS2plsNJENslFvPOlDrY9xecwf4bA0ncteqtReCMYRT2cpkdWV6mut+4c1yS+z9FECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIZFDq5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22090606A33A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIZFDq5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48A031F0092B;
	Thu, 10 Dec 2026 16:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920394;
	bh=aLoCjIkQdELpuIZxYfNfM8bgI0jK/QoK1JGz31AKggc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DIZFDq5cyZPMGeuxxscPBGgZWzvPcD1oQucoehrrUNo1L2SAo35JUIKYIxLpFPdSw
	 m04FUoRXdHI4d21MrAEHXLvv/5jLJo0pYKgzkQ90bfT4PqG/4BctRZ7LtwZH7Ea8mv
	 CSfHmgZ0t6Z6eMjAodM3aeHLarsi8XxxvgzHNy3NSNbcur9sRt8wmtmD7Z7vepD/iS
	 nCmV5USwCducW74wf4Z6lHEPZHiBCE6qg4FDmvgU8jUuwbf4VToYHd6ni4KbKJ1HoI
	 A9zilPeEXX9Gkk9LXx/o6BNP7YpWdV4NIyd2YH62SS/T7DSSYU0Yys7whDuEhg4CN7
	 xDnydyl/gZSQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/4] workqueue: Add for_each_node_with_fallback()
Date: Thu, 10 Dec 2026 11:33:10 -0500
Message-ID: <20261210162259.3575791-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121019-riverside-patience-6d38@gregkh>
References: <2026121019-riverside-patience-6d38@gregkh>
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

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 84a42d3829f0088967411106b81e942a67d0b53c ]

Per-node arrays in workqueue carry an extra slot at nr_node_ids for
NUMA_NO_NODE, and iterating them open-codes for_each_node() plus separate
handling of that slot. Add for_each_node_with_fallback() and convert
alloc/free_node_nr_active().

Signed-off-by: Tejun Heo <tj@kernel.org>
Stable-dep-of: 94ff2d27fafa ("workqueue: Fix drain_workqueue() missing work items chained across pwqs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 9999bdf326080..7ee71fa2de5a0 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -619,6 +619,26 @@ static void show_one_worker_pool(struct worker_pool *pool);
 	list_for_each_entry_rcu((pwq), &(wq)->pwqs, pwqs_node,		\
 				 lockdep_is_held(&(wq->mutex)))
 
+/*
+ * Per-node arrays in this file carry an extra slot at nr_node_ids serving
+ * NUMA_NO_NODE. Return the slot after all nodes.
+ */
+static int next_node_with_fallback(int node)
+{
+	if (node >= nr_node_ids)
+		return nr_node_ids + 1;
+
+	node = next_node(node, node_possible_map);
+	if (node >= nr_node_ids)
+		return nr_node_ids;
+	return node;
+}
+
+#define for_each_node_with_fallback(node)				\
+	for ((node) = first_node(node_possible_map);			\
+	     (node) <= nr_node_ids;					\
+	     (node) = next_node_with_fallback(node))
+
 #ifdef CONFIG_DEBUG_OBJECTS_WORK
 
 static const struct debug_obj_descr work_debug_descr;
@@ -5059,13 +5079,10 @@ static void free_node_nr_active(struct wq_node_nr_active **nna_ar)
 {
 	int node;
 
-	for_each_node(node) {
+	for_each_node_with_fallback(node) {
 		kfree(nna_ar[node]);
 		nna_ar[node] = NULL;
 	}
-
-	kfree(nna_ar[nr_node_ids]);
-	nna_ar[nr_node_ids] = NULL;
 }
 
 static void init_node_nr_active(struct wq_node_nr_active *nna)
@@ -5085,21 +5102,15 @@ static int alloc_node_nr_active(struct wq_node_nr_active **nna_ar)
 	struct wq_node_nr_active *nna;
 	int node;
 
-	for_each_node(node) {
-		nna = kzalloc_node(sizeof(*nna), GFP_KERNEL, node);
+	for_each_node_with_fallback(node) {
+		nna = kzalloc_node(sizeof(*nna), GFP_KERNEL,
+				   node < nr_node_ids ? node : NUMA_NO_NODE);
 		if (!nna)
 			goto err_free;
 		init_node_nr_active(nna);
 		nna_ar[node] = nna;
 	}
 
-	/* [nr_node_ids] is used as the fallback */
-	nna = kzalloc_node(sizeof(*nna), GFP_KERNEL, NUMA_NO_NODE);
-	if (!nna)
-		goto err_free;
-	init_node_nr_active(nna);
-	nna_ar[nr_node_ids] = nna;
-
 	return 0;
 
 err_free:
-- 
2.53.0

