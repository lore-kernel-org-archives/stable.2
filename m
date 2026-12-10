Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921767;
	b=qa4KjZjFsZItoEDpYUVOLPuFtXkjhujSGJY9ILrOMExwGKbi0S+jTVFdcQeJYC9c37mO
	 RblbBU48zCwxdTbeBqxvJNHCVc0lc6yDT6f09T/H14rfwpaeGZi2Y8+UU03FzUGvthJlD
	 K1f8alc3fJEZeEVpyy/nLfWoAFGygl5Fi6IBWIHK7mWcHL3+UMVhZuy6c+uoDfpuNSrrE
	 R6vV9348dCf3/BsqyKrAbagJT/I6z5Z0h5Zg89lYu7RM8zxm+rzFqoauRVSh7sfe2eycH
	 OW5EK829OdIZch0huU1nFFyIUI2+YHo+MoENbE+RpYRGHJxNRpTbxIOQJPChhsVqewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wnCuuDqIyxUakUCWa24v0PkAOZHrHyPzWbr6F4z6DBQ=;
	b=2SYTBFUyJUkAy+PXINgwqJl/lWL+3GXaLl9e4xbJ/t8oZhbWFJ0gnOQ2+F0oK5zXwF4z
	 UDl5kogojSZhLVSbkZDmZKWkKzWX/J5F5vc18ISlBB7rTt/NU5IieasMr6hJLdA2QKhjQ
	 kHGUdxYTKe0ky91XzrK4EJbzcdgSsdxf0JrtUv3exBxKnqSIB7MG9E9llyWe4WznOqFVj
	 KkUajn/JVFS2JuXLGa2MiEfojsb3jLItL8GUybfqvlMuzsLg2HJOXbmb9FQgF2ASdP/CC
	 Fd8kMzt4b0cWcz+kc2xfmfUTPMogBc6xjekQ3bc0a2WNkEOJexxFuuDC3BGIpt6bCMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E6M/CON8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9942A606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6M/CON8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C881F00A07;
	Thu, 10 Dec 2026 16:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921767;
	bh=wnCuuDqIyxUakUCWa24v0PkAOZHrHyPzWbr6F4z6DBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E6M/CON8ybsYkr7asiG6zUZ9qwYZL9+NSOtWP1nl9yfXyFVVWDhTflS9gPyU+pY6W
	 wZzrf8+jPeNBjyYQUhn6Df5azDM04J/g5Mzc2uHkiethtPuMfFIqcSpvfxmolxFPDS
	 bd4N1IdF+v4huIj3fwj4DGtXSrBcVtrRWO9LksrGQ/iLhnqHalJLwoGmozxW2aDknK
	 GTlNk76rOXtflIX/saWU/tCK3QOTjj5jUfQhM+ZoC1CtmcUxQFTECfBjMpqUxrAbwl
	 t5lnN4N5BFD91ziUgnlZOmKEDzLwK+8eDZ8BnHKf++4INhFHUeCvEpinfiYfym0XS+
	 AmUCkfgEPJcnA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/5] workqueue: Add for_each_node_with_fallback()
Date: Thu, 10 Dec 2026 11:56:02 -0500
Message-ID: <20261210164655.3824750-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210164655.3824750-1-sashal@kernel.org>
References: <2026121020-unsnap-chowtime-35cc@gregkh>
 <20261210164655.3824750-1-sashal@kernel.org>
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
index f24c33c5b71de..b8277561f15f0 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -609,6 +609,26 @@ static void show_one_worker_pool(struct worker_pool *pool);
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
@@ -4950,13 +4970,10 @@ static void free_node_nr_active(struct wq_node_nr_active **nna_ar)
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
@@ -4976,21 +4993,15 @@ static int alloc_node_nr_active(struct wq_node_nr_active **nna_ar)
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

