Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945811;
	b=eGY9s3cBOSJs4ZMhNtRuf0gPc1NU+JA48ubv9ryusJBNNhGc74/+6ds5XKBzacxVu+tu
	 WZZjPrtaD9qp/zrnSXZ0KGGUNqf6e9uj+kiWqFkaFdOAc4s1fzqKGVKUqS0Ua50PSfsIF
	 oV0Fa1f98/OFmAJl+qvujqh4nQAyTo9/LD3Jv5phVM12tA7dU8gY/kDyO52e71oHAOhXN
	 0RvGZ/DZikYGfHUzQEDU0q7RPFShddeFYTyAbVFcm+mi3+Dw7CUTaSeuOxoRUqxgAVs4X
	 rWZ/gEbSCnLx8J/sE7VIJs7vQtGisApGOoyZ90Pjt9gX2RiddQ3OCbF0O5gQAeHv86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945811;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vBi6OFnHemHspmdj5d7J1EzGsprM1wencPrt16MoFiM=;
	b=phU6DmNCTgEWRi54uIDYjmb8R7BwjI9nOKef+tsR4v2O6JpSeVvxEPWAKlq+GV/xsQ+3
	 FxJFXYwW4Oi/FFloPwjs3SYZqiO+zET6rMUTmwoDKH5dAJBRYCWV1sgwHBNurRsQSX3HD
	 mwAQfnrAF7C1AaX2RWauhRHO9zNWTpvaa9DfbbBXOeyRAoPccqt25buS4wJGAooNFmzUY
	 NKG3os4S4xmWv1rXHtCx89+mbIrHpKg+y6s6WVbScZgkMiP4ZPpNDbDDJQ6WaqimpU5Mc
	 iRqgdr4ELo3e4eetkz/lo7+8PXmX9xj1DHiP3dNSygGgFql/1/Bst/ecVJK7ODl19eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=M9QajPP7;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E90606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=M9QajPP7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945810; x=1829481810;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vBi6OFnHemHspmdj5d7J1EzGsprM1wencPrt16MoFiM=;
  b=M9QajPP75Ez8ZSAhcMFeptArjzvuu5hRKSvBOGSk87YpT4y/sHl0b5FW
   FWtEGqqDkZW83aBQBvZD+4hM7SyLm1g/oYkmkJ5+Dai7bokq/UwzpKE7z
   pNOrjf3mmdj8WKl1Ydo4SSdo6v3vKjsdvRx/eaUVMx4D3owc2IXQ45qtD
   6a1cdaDTQwhNnDQwdjab5jcNMvnooeK4ZgiVmFSmJANkesRuD+EhFOVYx
   qHr7xsaK6Y+FBPqgwINa/HoOim6XZ0R2IH9cALAjoEAZiOUADhiRoAftL
   b8QHEZCziPstOzY4dtMnPhjYcng3A+L3b77cethLDuI3XfaptWsAZHTGY
   Q==;
X-CSE-ConnectionGUID: fA7trKb3QBSxaOF4RyXqMg==
X-CSE-MsgGUID: JIz9j9wwQVy5qTiPnQbbIA==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37655056"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:23:30 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3790]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 797fe3f1-4107-415a-9008-55953a446722; Tue, 22 Dec 2026 13:23:30 +0000 (UTC)
X-Farcaster-Flow-ID: 797fe3f1-4107-415a-9008-55953a446722
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:29 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:28 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Pedro Falcato
	<pfalcato@suse.de>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.1.y 4/7] net: skbuff: limit folio refcount when copying skb frag references
Date: Tue, 22 Dec 2026 13:22:22 +0000
Message-ID: <20261222132225.1175764-5-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
References: <20261222132225.1175764-1-doebel@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit ee5c8fcd02634e5a694f7fdcd352a0b0eb90de6a upstream.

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
[ Backport to 6.1.y: helpers live in include/linux/skbuff.h (no
  skbuff_ref.h here); skb_frag_try_ref() takes plain page refs via
  try_get_page(skb_frag_page()) like the linux-6.12.y backport of
  this commit (commit 79d03890b210a, "net: skbuff: limit folio
  refcount when copying skb frag references"), as this tree's ref
  side is a bare get_page(), so the rollbacks release them plainly
  via __skb_frag_unref(..., false) - they do not own page-pool
  recycling; skb_frags_try_ref() guards with
  DEBUG_NET_WARN_ON_ONCE() like upstream; the pskb_carve_inside_*()
  paths free the new head with kfree() here. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/skbuff.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c      | 35 +++++++++++++++++++++++------------
 2 files changed, 65 insertions(+), 12 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index a51f1b79fd4ad..75fdff4b5adb5 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -3468,6 +3468,22 @@ static inline void skb_frag_ref(struct sk_buff *skb, int f)
 	__skb_frag_ref(&skb_shinfo(skb)->frags[f]);
 }
 
+/**
+ * skb_frag_try_ref - try to acquire a reference on a paged fragment of an skb
+ * @skb: the buffer
+ * @f: the fragment offset
+ *
+ * Like skb_frag_ref(), but acquires page references using try_get_page(),
+ * refusing additional references to a page whose refcount is at its limit.
+ *
+ * Return: True if a reference was acquired, otherwise false.
+ */
+static inline __must_check bool skb_frag_try_ref(struct sk_buff *skb,
+						 int f)
+{
+	return try_get_page(skb_frag_page(&skb_shinfo(skb)->frags[f]));
+}
+
 static inline void
 skb_page_unref(const struct sk_buff *skb, struct page *page, bool napi_safe)
 {
@@ -3512,6 +3528,32 @@ static inline void skb_frag_unref(struct sk_buff *skb, int f)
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
+			while (i--)
+				__skb_frag_unref(&skb_shinfo(skb)->frags[i], false);
+			return false;
+		}
+	}
+	return true;
+}
+
 /**
  * skb_frag_address - gets the address of the data contained in a paged fragment
  * @frag: the paged fragment buffer
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index cae859331d6f3..7fc77f33d5c90 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1809,7 +1809,13 @@ struct sk_buff *__pskb_copy_fclone(struct sk_buff *skb, int headroom,
 		}
 		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 			skb_shinfo(n)->frags[i] = skb_shinfo(skb)->frags[i];
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* Drop the references acquired so far. */
+				skb_shinfo(n)->nr_frags = i;
+				kfree_skb(n);
+				n = NULL;
+				goto out;
+			}
 		}
 		skb_shinfo(n)->nr_frags = i;
 		skb_shinfo(n)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
@@ -1849,7 +1855,6 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	unsigned int size = osize + nhead + ntail;
 	long off;
 	u8 *data;
-	int i;
 
 	BUG_ON(nhead < 0);
 
@@ -1880,12 +1885,10 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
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
@@ -3334,7 +3337,8 @@ EXPORT_SYMBOL_GPL(skb_zerocopy_headlen);
  *
  *	Return value:
  *	0: everything is OK
- *	-ENOMEM: couldn't orphan frags of @from due to lack of memory
+ *	-ENOMEM: couldn't orphan frags of @from due to lack of memory, or
+ *	couldn't take additional references to the frags of @from
  *	-EFAULT: skb_copy_bits() found some problem with skb geometry
  */
 int
@@ -3386,7 +3390,11 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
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
@@ -6275,7 +6283,6 @@ EXPORT_SYMBOL(alloc_skb_with_frags);
 static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 				    const int headlen, gfp_t gfp_mask)
 {
-	int i;
 	unsigned int size = skb_end_offset(skb);
 	int new_hlen = headlen - off;
 	u8 *data;
@@ -6303,14 +6310,12 @@ static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 			frags[skb_shinfo(skb)->nr_frags]));
 	if (skb_cloned(skb)) {
 		/* drop the old head gracefully */
-		if (skb_orphan_frags(skb, gfp_mask)) {
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb)) {
 			kfree(data);
 			return -ENOMEM;
 		}
 		if (skb_zcopy(skb))
 			net_zcopy_get(skb_zcopy(skb));
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
 		skb_release_data(skb);
@@ -6441,7 +6446,13 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 				skb_frag_off_add(&shinfo->frags[0], off - pos);
 				skb_frag_size_sub(&shinfo->frags[0], off - pos);
 			}
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* We referenced frags i - k ... i - 1 so far. */
+				while (k--)
+					__skb_frag_unref(&skb_shinfo(skb)->frags[--i], false);
+				kfree(data);
+				return -ENOMEM;
+			}
 			k++;
 		}
 		pos += fsize;
-- 
2.50.1

