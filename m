Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926983;
	b=ESpk74FNeHDuJTqTQl6aUsKL2v397StcjCkzVazADWLXGri2BvPJl0muNCbSlAJKET+r
	 ErFXWebI1CiWjZ2o3sHkPEd0EDH04sHJ7jkgRwXl9Prg/15MgxKIoumstXExgKgwFC3KI
	 Mpg1zxD8aIZnAdOFXW4nCcXRxDAK/Z0ExAvk6NMC5p761bzyq8WTkcwU8JpStS/qAjD/f
	 rxz75rCymysONAkempr7mWttVeqGcGpj6WdrqXL0itsqJ60G1iCNHEGBOvQsw0do+U2sX
	 6obm5YLNHAzKLjKA3NHV7sIcleSxXtn5eXuTCG5xKodKrf2JR6A8WWPDg/oS8O7n22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+4hytN5EjzSFliQl3kM4M18DC4IM6fd+RNut/BaeOT4=;
	b=AJ360aqSiXbkQAfz8/NobsjX8xMOptrQ4AVaQR4RI4YSiWjJ1c9h+fsp71CTWUfst2Lu
	 8ud/fEh32LQji8NRUKad4ab2JIKLp1DmZFfrqlBD5Tr1WHP8oCGmIPT4FSVUeGDrSUgTN
	 uzvymYm3QN6z+ymElyst/0KIMFxrNzKp1k3+QDMbxBjAvRRx/nRWEpNFRcwILWALF7Jfz
	 2FPJWRoEOQjocYY/aoKyyWxfZNWkbOPxubpGxzAgxpVQPkIlaOOmpMONfF5BE83ntBR84
	 wL/J9p1UqR+mgQMnkUrXBzuVbj5wV9goSEvs+Nho9qyQGmjO+dRU+EUZMEX9VTys2vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=derXe4um;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3769606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=derXe4um
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305B31F00936;
	Thu, 10 Dec 2026 18:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926983;
	bh=+4hytN5EjzSFliQl3kM4M18DC4IM6fd+RNut/BaeOT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=derXe4umv/LI3RY6lLxBt/+Jvv9R8ahGxERiNNHVR9kv5wdqgNkfbMf6/cQ1RANBb
	 PDcWwstkxZBsI02Tu5NVPozJnhftPvSUja6hHJXyOTk9wy6jKhhVT1w8z9avyq834k
	 SXwMK83JWLClHHibUXHz4HomGC0EugnsEGu5T7Xk3juyQKqYOx/S5Aqi8Yklhvoo29
	 GXmTkoZuCAoVU5sP5e4hOv8e26grRd3H+AAFAjGrL2nWMdn67cgKf8Nb6/HSU0xy0S
	 xEpEL26uc7cg8+zXQiP0hNSSysMOWCmRe6hb1GYmtRAEUJ6nOoBLO8cBl9sMjRA4Ap
	 9/fYmydQ67HWw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/6] workqueue: Add for_each_node_with_fallback()
Date: Thu, 10 Dec 2026 13:22:57 -0500
Message-ID: <20261210181250.3919120-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210181250.3919120-1-sashal@kernel.org>
References: <2026121020-starved-umbilical-8cac@gregkh>
 <20261210181250.3919120-1-sashal@kernel.org>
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
index a93a5f1f2a131..6cd5d896653f3 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -607,6 +607,26 @@ static void show_one_worker_pool(struct worker_pool *pool);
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
@@ -4903,13 +4923,10 @@ static void free_node_nr_active(struct wq_node_nr_active **nna_ar)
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
@@ -4929,21 +4946,15 @@ static int alloc_node_nr_active(struct wq_node_nr_active **nna_ar)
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

