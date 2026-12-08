Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752969;
	b=pLsCUj2z9Pnw4ZdaMXL55haHFh/l3luZnrChXJOtJ7iMZwM+Kcbo/a9VvvyuMKIDoEpf
	 clqWIWJ3mxIEWGT/AfdyfmyE6fR7jgKGvemYocIQhl/sseBJm9DYD4p6CKdeFWEhqjNqk
	 RspQ5VpPiz6YY4Zb1N+Dttd/+vBJDWsRDYtHqfGA36Yim64LoOfJL/uAO/opbl6bTqXO+
	 Lr4Ph+LsrD5R9/mO9kYGX1Py61bAuvi+TY+Ht8+cYVkwRNLQZXFUq7i8LBTh0Y3lcCeLC
	 Kr22Z1gPfGD/4lwAZZX+cfEWHdYX8X0C47pOEuIeDUTDCwvxJal9zl0WM8ZVQ9hqwLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NO3upKdkTFMtSIAlvgMJ99oiQ3Nw6wqIytitehlex5g=;
	b=YfVJ95e1BSCeG9uYmWAzSS4PwlThB1r+BQ26gXt4crbVy04MwDrZ0zV7fOWLye3KIECY
	 zJ68FjGkDM+efC2rDr34zhWXk66YvvAqU76K0awKmlANjjwfzbGrJXrxJ5OEoosLHXHOZ
	 KfuBuMrBfsOqnLFbqNHLJOYMDteMFf6+HC7mGnXTH9MwRcBrqc6dSlTOt5kJI/PDDC1ZV
	 3EnC+DAi55vwKqX9iwpOjB6yVYj6N7pDR6XOy1gQ1tO5HhFMUebhc8195nE6EhBVndLf/
	 edaxxVB/Dt5RMUKB7NWDkabXOmAjVZIIVP//4q0mZP/tN2mVlPeP0gQ3EtxDPdGytbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9ovSOMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1163C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9ovSOMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C371F00936;
	Tue,  8 Dec 2026 18:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752968;
	bh=NO3upKdkTFMtSIAlvgMJ99oiQ3Nw6wqIytitehlex5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H9ovSOMHHQb7mNGPE2K+VB5hYIzxrOTEJk05S+kbwHVMEX2yGN8Z5XpAWNzqd2Tgw
	 YJoHYuaFOGYFHAn/SE1a4iQdKixLu+oUOehyDraXD5GBmvmaKwANI3cD3x5zTSeYbv
	 YSk5i+kaLwLH5g/uFgwYP5gHpTH/m41ddVoMklu0NVn4vBsjH7ToTF9GNC6TBLG/i3
	 gqN9PC4QRg/Sn20ICDzMD5tT1C+9P+KxKEnDLg/QYDVlJ3WN8lYf9CB9MaVSnzENpD
	 XlCFpdWmuzzwLGBKO5NpJf0qIltkfhx8nxx4R27L6YyoBWn5x90ewzhHK1c5HWWRxW
	 c/bm65RNHIqCQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] net: skbuff: limit folio refcount when copying skb frag references
Date: Tue,  8 Dec 2026 13:02:46 -0500
Message-ID: <20261208180228.3274618-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120724-shrink-vascular-cea4@gregkh>
References: <2026120724-shrink-vascular-cea4@gregkh>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit ee5c8fcd02634e5a694f7fdcd352a0b0eb90de6a ]

Various networking features copy frag references of an skb, for example
when unsharing a cloned skb (AF_PACKET trimming a clone), when copying an
skb (nft dup) or when building NFQUEUE messages. This is an effective
way for multiplying folio references held by an skb, allowing for
exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's introduce skb_frag_try_ref() and skb_frags_try_ref(), which use
try_get_page(), and use them in pskb_expand_head(), __pskb_copy_fclone(),
skb_zerocopy() and pskb_carve_inside_*(). All of these can already fail,
and their callers handle that.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-1-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Used try_get_page() for page-backed fragments while retaining get_netmem() for device-memory fragments. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/skbuff_ref.h | 50 ++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c          | 35 +++++++++++++++++---------
 2 files changed, 73 insertions(+), 12 deletions(-)

diff --git a/include/linux/skbuff_ref.h b/include/linux/skbuff_ref.h
index 9e49372ef1a05..2613f6a1fcd8a 100644
--- a/include/linux/skbuff_ref.h
+++ b/include/linux/skbuff_ref.h
@@ -32,6 +32,29 @@ static inline void skb_frag_ref(struct sk_buff *skb, int f)
 	__skb_frag_ref(&skb_shinfo(skb)->frags[f]);
 }
 
+/**
+ * skb_frag_try_ref - try to acquire a reference on a paged fragment of an skb
+ * @skb: the buffer
+ * @f: the fragment offset
+ *
+ * Like skb_frag_ref(), but acquires page references using
+ * try_get_page(), refusing additional references to a page whose refcount is
+ * at its limit.
+ *
+ * Return: True if a reference was acquired, otherwise false.
+ */
+static __always_inline __must_check bool skb_frag_try_ref(struct sk_buff *skb,
+							  int f)
+{
+	netmem_ref netmem = skb_frag_netmem(&skb_shinfo(skb)->frags[f]);
+
+	if (netmem_is_net_iov(netmem)) {
+		get_netmem(netmem);
+		return true;
+	}
+	return try_get_page(netmem_to_page(netmem));
+}
+
 bool napi_pp_put_page(netmem_ref netmem);
 
 static inline void skb_page_unref(netmem_ref netmem, bool recycle)
@@ -71,4 +94,31 @@ static inline void skb_frag_unref(struct sk_buff *skb, int f)
 		__skb_frag_unref(&shinfo->frags[f], skb->pp_recycle);
 }
 
+/**
+ * skb_frags_try_ref - try to acquire references on all paged fragments
+ * @skb: the buffer
+ *
+ * Try to acquire a reference on each paged fragment of @skb using
+ * skb_frag_try_ref(). On failure, acquired references are dropped.
+ *
+ * Must not be used on skbs with managed frag references.
+ *
+ * Return: True if all references were acquired, otherwise false.
+ */
+static inline __must_check bool skb_frags_try_ref(struct sk_buff *skb)
+{
+	int i;
+
+	DEBUG_NET_WARN_ON_ONCE(skb_zcopy_managed(skb));
+	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
+		if (unlikely(!skb_frag_try_ref(skb, i))) {
+			/* The extra references do not own page-pool recycling. */
+			while (i--)
+				__skb_frag_unref(&skb_shinfo(skb)->frags[i], false);
+			return false;
+		}
+	}
+	return true;
+}
+
 #endif	/* _LINUX_SKBUFF_REF_H */
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8cc351b665fd3..6b9b11f8d067a 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2206,7 +2206,13 @@ struct sk_buff *__pskb_copy_fclone(struct sk_buff *skb, int headroom,
 		}
 		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 			skb_shinfo(n)->frags[i] = skb_shinfo(skb)->frags[i];
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(n, i)) {
+				/* Drop the references acquired so far. */
+				skb_shinfo(n)->nr_frags = i;
+				kfree_skb(n);
+				n = NULL;
+				goto out;
+			}
 		}
 		skb_shinfo(n)->nr_frags = i;
 		skb_shinfo(n)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
@@ -2246,7 +2252,6 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	unsigned int size = osize + nhead + ntail;
 	long off;
 	u8 *data;
-	int i;
 
 	BUG_ON(nhead < 0);
 
@@ -2277,12 +2282,10 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	 * be since all we did is relocate the values
 	 */
 	if (skb_cloned(skb)) {
-		if (skb_orphan_frags(skb, gfp_mask))
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb))
 			goto nofrags;
 		if (skb_zcopy(skb))
 			refcount_inc(&skb_uarg(skb)->refcnt);
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
@@ -3845,7 +3848,8 @@ EXPORT_SYMBOL_GPL(skb_zerocopy_headlen);
  *
  *	Return value:
  *	0: everything is OK
- *	-ENOMEM: couldn't orphan frags of @from due to lack of memory
+ *	-ENOMEM: couldn't orphan frags of @from due to lack of memory, or
+ *	couldn't take additional references to the frags of @from
  *	-EFAULT: skb_copy_bits() found some problem with skb geometry
  */
 int
@@ -3898,7 +3902,11 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
 					len);
 		skb_frag_size_set(&skb_shinfo(to)->frags[j], size);
 		len -= size;
-		skb_frag_ref(to, j);
+		if (!skb_frag_try_ref(to, j)) {
+			/* The caller frees @to, dropping the acquired refs. */
+			skb_shinfo(to)->nr_frags = j;
+			return -ENOMEM;
+		}
 		j++;
 	}
 	skb_shinfo(to)->nr_frags = j;
@@ -6868,7 +6876,6 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
 static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 				    const int headlen, gfp_t gfp_mask)
 {
-	int i;
 	unsigned int size = skb_end_offset(skb);
 	int new_hlen = headlen - off;
 	u8 *data;
@@ -6896,14 +6903,12 @@ static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 			frags[skb_shinfo(skb)->nr_frags]));
 	if (skb_cloned(skb)) {
 		/* drop the old head gracefully */
-		if (skb_orphan_frags(skb, gfp_mask)) {
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb)) {
 			skb_kfree_head(data, size);
 			return -ENOMEM;
 		}
 		if (skb_zcopy(skb))
 			net_zcopy_get(skb_zcopy(skb));
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
 		skb_release_data(skb, SKB_CONSUMED);
@@ -7033,7 +7038,13 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 				skb_frag_off_add(&shinfo->frags[0], off - pos);
 				skb_frag_size_sub(&shinfo->frags[0], off - pos);
 			}
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* We referenced frags i - k ... i - 1 so far. */
+				while (k--)
+					__skb_frag_unref(&skb_shinfo(skb)->frags[--i], false);
+				skb_kfree_head(data, size);
+				return -ENOMEM;
+			}
 			k++;
 		}
 		pos += fsize;
-- 
2.53.0

