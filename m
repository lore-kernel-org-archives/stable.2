Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762104;
	b=LzIFtQrKv/AN16slO9NxGt8m20187lNsmQrT0jHvEAvhqkGhku2vXPCPkauTDTIsy2Ao
	 cVULBs3LyfJmfGrHL/dsnfigTJ9Sb+rYr9Mu5fyEJl10YWfHVVEcsRP2fxDx+fVpLVbGr
	 AOvHr6WXizquDLDBJOoJrB41rvwyug8N1W2hlMQsKKP0iyVrJaZY7R3to0G+86Mhf1vTx
	 rQbY14Jef9qm7RjQTYt7LjXRXSD/nc92NviTaJnybcZ0i4+QbhL3D0pHYOIJAGCbXsYn/
	 417WFJ/zCIhzFYKFjUtnlzh4BBXH7Vqroe/EJKaDYkn/SHOBcWRkpB9uyqzBZCWaYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rXMrQz5GzGEnyJPSmG894F4CMqkEeDIsfcW8TFDJc3A=;
	b=lzMDbi5UkKVSzv0b5CP3y2yFjTA/tsl4OMYE3z3zLjSqDTnkU/ybj7VtZLYcMQSKkdXJ
	 lYEaiSriyyKmF5tCPCGndCDupWdASevxfbniJ1KZb5W/gSIdtsfJoO5mUjGxdHnVuTxWO
	 pIJrUOVV1Z9SzsaqK6PMubNN4437OrINF/w/8UZdfYoDlPAmkQ9dWUezeA17S0tYUJEWU
	 Mvdupp4KiBgwQeUEK7DM7O8yndPZUx4dNn8R01c5GwgMJIN06AcMoxJY/2YczNOhdsGEv
	 82rca+GGGPKZMOFnZ31OolMbD6TL31RG69J9kuG6zZHd/BFh+9LcLACqHoASXdUzEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrxJ+knk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA2B606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrxJ+knk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B001F00936;
	Tue,  8 Dec 2026 20:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762104;
	bh=rXMrQz5GzGEnyJPSmG894F4CMqkEeDIsfcW8TFDJc3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HrxJ+knkHQNs4iB4VYw1rymFdJva1Xv4TJhVkbKuPwum5H3L1lfjSEPzWyjIk2VQv
	 GwjSx4nND7R83ZqVyJO2fPBuKzLYoy/umwqQUWMPpA9/0dbauNpG0ea7pQfsdDdvfR
	 R1YHTLtDq5d3se+nLg7rwbJbUUMT5Rjk/DHOE2cfg+0TkK9YHaDcWoUOTYn//I+8Tr
	 RXEgXcQKLJDOM7SOGhRPYZ7PXojPogNfHmj8rZtUFl41f7j8Mh3Nbe1vDgc6IYRbpj
	 qQcHdtHk+5oippqmek4TzYL4t6gudvGpWD9pU/L9kH6udkd9ZAc6sOmDmzmbfmzgdH
	 VWaCwZv7wX5pA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	zeroday zhao <zerodayzhao@tencent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/3] net: fix xfrm_state refcount underflow and leak in skb_ext COW
Date: Tue,  8 Dec 2026 15:34:59 -0500
Message-ID: <20261208203002.3621745-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203002.3621745-1-sashal@kernel.org>
References: <2026120857-contently-moaner-505a@gregkh>
 <20261208203002.3621745-1-sashal@kernel.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

[ Upstream commit 0f48b1d42710f417bfb005f776423cd740ca86b5 ]

skb_ext_maybe_cow() re-acquires the SEC_PATH xfrm_state references for a
copied extension chunk, gated on the source skb's active bit, while the
release side (__skb_ext_put()) is gated on the chunk's
offset[SEC_PATH].

__skb_ext_del(SKB_EXT_SEC_PATH) on a shared chunk (refcnt > 1) only
clears the skb's active bit: the chunk keeps offset[SEC_PATH] and
sp->len, because the remaining sharers still use them.  A later
skb_ext_add() COWs such a chunk; the copy carries the SEC_PATH data, but
with the active bit clear no references are taken for it.  When the copy
is freed, __skb_ext_put() puts sp->len references that were never
acquired, underflowing the refcount of every xfrm_state in the sec_path.
The state is destroyed while still hashed in the SAD and is dereferenced
by later packet input.  On v7.4-rc4, as an unprivileged user:

    WARNING: net/xfrm/xfrm_state.c:805 at __xfrm_state_destroy
    BUG: KASAN: slab-use-after-free in xfrm_input_state_lookup
    ...
    Freed by task ...:
     xfrm_state_gc_task
     __xfrm_state_destroy

The MCTP flow slot has the same take/put asymmetry, so fix both slots:

 - skb_ext_maybe_cow(): a copy of a slot that exists but is not active
   keeps no references (sp->len = 0, flow->key = NULL); they stay with
   the old chunk.  The slot itself is kept, since skb_ext_add() must not
   append a second slot for the same id.

 - skb_ext_add(): when it reuses such a slot, the chunk is not shared,
   so release the references the slot still owns before reusing it.
   Otherwise secpath_set() zeroes sp->len in place and leaks them; this
   case predates the COW path.

Nothing passes SKB_EXT_MCTP to __skb_ext_del() today, so the MCTP half
is not reachable yet, but nothing in the code enforces that.

This issue was discovered by Tencent CodeBuddy Security.

Reported-by: zeroday zhao <zerodayzhao@tencent.com>
Fixes: 4165079ba328d ("net: switch secpath to use skb extension infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Link: https://patch.msgid.link/20261125020718.261041-1-bsdhenrymartin@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 186 +++++++++++++++++++++++++++++++---------------
 1 file changed, 127 insertions(+), 59 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 228fade97019f..58a00beeea60c 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7083,6 +7083,126 @@ struct skb_ext *__skb_ext_alloc(gfp_t flags)
 	return new;
 }
 
+#ifdef CONFIG_XFRM
+static void skb_ext_put_sp(struct sec_path *sp)
+{
+	unsigned int i;
+
+	if (!sp->len)
+		return;
+
+	for (i = 0; i < sp->len; i++)
+		xfrm_state_put(sp->xvec[i]);
+	sp->len = 0;
+}
+#endif
+
+#ifdef CONFIG_MCTP_FLOWS
+static void skb_ext_put_mctp(struct mctp_flow *flow)
+{
+	if (!flow->key)
+		return;
+
+	mctp_key_unref(flow->key);
+	flow->key = NULL;
+}
+#endif
+
+/* Release the references owned by one slot of an extension chunk. */
+static void skb_ext_put_slot(struct skb_ext *ext, enum skb_ext_id id)
+{
+	if (!__skb_ext_exist(ext, id))
+		return;
+
+	switch (id) {
+#ifdef CONFIG_XFRM
+	case SKB_EXT_SEC_PATH:
+		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
+		break;
+#endif
+#ifdef CONFIG_MCTP_FLOWS
+	case SKB_EXT_MCTP:
+		skb_ext_put_mctp(skb_ext_get_ptr(ext, SKB_EXT_MCTP));
+		break;
+#endif
+	default:
+		break;
+	}
+}
+
+/* Release the references of every slot of an extension chunk. */
+static void skb_ext_put_refs(struct skb_ext *ext)
+{
+	enum skb_ext_id id;
+
+	for (id = 0; id < SKB_EXT_NUM; id++)
+		skb_ext_put_slot(ext, id);
+}
+
+/*
+ * A COW copy carries the data of every slot, but only the slots that
+ * are active on the source skb may own references.  For an inactive
+ * slot the references stay with the old chunk.
+ */
+static void skb_ext_copy_refs(struct skb_ext *old, struct skb_ext *new,
+			      unsigned int old_active)
+{
+	enum skb_ext_id id;
+
+	for (id = 0; id < SKB_EXT_NUM; id++) {
+		if (!__skb_ext_exist(old, id))
+			continue;
+
+		switch (id) {
+#ifdef CONFIG_XFRM
+		case SKB_EXT_SEC_PATH: {
+			struct sec_path *sp;
+
+			sp = skb_ext_get_ptr(old, SKB_EXT_SEC_PATH);
+			if (old_active & (1 << id)) {
+				unsigned int i;
+
+				for (i = 0; i < sp->len; i++)
+					xfrm_state_hold(sp->xvec[i]);
+			} else {
+				struct sec_path *new_sp;
+
+				new_sp = skb_ext_get_ptr(new, SKB_EXT_SEC_PATH);
+				new_sp->len = 0;
+			}
+			break;
+		}
+#endif
+#ifdef CONFIG_MCTP_FLOWS
+		case SKB_EXT_MCTP: {
+			struct mctp_flow *flow;
+
+			flow = skb_ext_get_ptr(old, SKB_EXT_MCTP);
+			if (old_active & (1 << id)) {
+				if (flow->key)
+					refcount_inc(&flow->key->refs);
+			} else {
+				struct mctp_flow *new_flow;
+
+				new_flow = skb_ext_get_ptr(new, SKB_EXT_MCTP);
+				new_flow->key = NULL;
+			}
+			break;
+		}
+#endif
+		default:
+			break;
+		}
+	}
+}
+
+/*
+ * A slot that exists in the chunk but is not active must not own
+ * references: they belong to the chunk and are dropped by
+ * __skb_ext_put() when the chunk is freed, or released by
+ * skb_ext_add() when the slot is reused.  A COW copy of such a slot
+ * must therefore not take references for it.
+ */
 static struct skb_ext *skb_ext_maybe_cow(struct skb_ext *old,
 					 unsigned int old_active)
 {
@@ -7098,23 +7218,7 @@ static struct skb_ext *skb_ext_maybe_cow(struct skb_ext *old,
 	memcpy(new, old, old->chunks * SKB_EXT_ALIGN_VALUE);
 	refcount_set(&new->refcnt, 1);
 
-#ifdef CONFIG_XFRM
-	if (old_active & (1 << SKB_EXT_SEC_PATH)) {
-		struct sec_path *sp = skb_ext_get_ptr(old, SKB_EXT_SEC_PATH);
-		unsigned int i;
-
-		for (i = 0; i < sp->len; i++)
-			xfrm_state_hold(sp->xvec[i]);
-	}
-#endif
-#ifdef CONFIG_MCTP_FLOWS
-	if (old_active & (1 << SKB_EXT_MCTP)) {
-		struct mctp_flow *flow = skb_ext_get_ptr(old, SKB_EXT_MCTP);
-
-		if (flow->key)
-			refcount_inc(&flow->key->refs);
-	}
-#endif
+	skb_ext_copy_refs(old, new, old_active);
 	__skb_ext_put(old);
 	return new;
 }
@@ -7169,8 +7273,11 @@ void *skb_ext_add(struct sk_buff *skb, enum skb_ext_id id)
 		if (!new)
 			return NULL;
 
-		if (__skb_ext_exist(new, id))
+		if (__skb_ext_exist(new, id)) {
+			if (!(skb->active_extensions & (1 << id)))
+				skb_ext_put_slot(new, id);
 			goto set_active;
+		}
 
 		newoff = new->chunks;
 	} else {
@@ -7192,31 +7299,6 @@ void *skb_ext_add(struct sk_buff *skb, enum skb_ext_id id)
 }
 EXPORT_SYMBOL(skb_ext_add);
 
-#ifdef CONFIG_XFRM
-static void skb_ext_put_sp(struct sec_path *sp)
-{
-	unsigned int i;
-
-	if (!sp->len)
-		return;
-
-	for (i = 0; i < sp->len; i++)
-		xfrm_state_put(sp->xvec[i]);
-	sp->len = 0;
-}
-#endif
-
-#ifdef CONFIG_MCTP_FLOWS
-static void skb_ext_put_mctp(struct mctp_flow *flow)
-{
-	if (!flow->key)
-		return;
-
-	mctp_key_unref(flow->key);
-	flow->key = NULL;
-}
-#endif
-
 void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 {
 	struct skb_ext *ext = skb->extensions;
@@ -7231,14 +7313,7 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 	if (refcount_read(&ext->refcnt) > 1)
 		return;
 
-#ifdef CONFIG_XFRM
-	if (id == SKB_EXT_SEC_PATH)
-		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
-#endif
-#ifdef CONFIG_MCTP_FLOWS
-	if (id == SKB_EXT_MCTP)
-		skb_ext_put_mctp(skb_ext_get_ptr(ext, SKB_EXT_MCTP));
-#endif
+	skb_ext_put_slot(ext, id);
 }
 EXPORT_SYMBOL(__skb_ext_del);
 
@@ -7253,14 +7328,7 @@ void __skb_ext_put(struct skb_ext *ext)
 	if (!refcount_dec_and_test(&ext->refcnt))
 		return;
 free_now:
-#ifdef CONFIG_XFRM
-	if (__skb_ext_exist(ext, SKB_EXT_SEC_PATH))
-		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
-#endif
-#ifdef CONFIG_MCTP_FLOWS
-	if (__skb_ext_exist(ext, SKB_EXT_MCTP))
-		skb_ext_put_mctp(skb_ext_get_ptr(ext, SKB_EXT_MCTP));
-#endif
+	skb_ext_put_refs(ext);
 
 	kmem_cache_free(skbuff_ext_cache, ext);
 }
-- 
2.53.0

