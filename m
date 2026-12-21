Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854246;
	b=gn3YbkvQYTg6mgWYFu7IjXyJux4zoM26zYCdR+yjMFx3nmm+ly3Jaa1VCU6BCc79A0JR
	 ngAi3wT/AoV7M7+YybYiAfkTvDbr7y/7P9KcZRo96vhwnU8YZwJDR9dP/Rirz0XTg77hE
	 ItmExMi4z1EolpybushFOYIm+MGoucQEusqtbYsLT7Gh+DBeGzbTJV5blcwSFz3VOQWNx
	 RTBHzz7C8/rbLmHG35lJErkU4TVmKWvKrTuEqCognMgm5FCiqEegRMZ8ZRtbdng0oqcb1
	 GwGO3F+69QvQsJVjnQ5K9eoS1t9HcE9vArOK3xMbZyiCRIeUEKLbrS4ZTKORPoYtdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qhlaIbMF90S0WaY0VztSbmRRjkAgUfnyRrWxkV2ElPI=;
	b=BKzPAMgno2jeiHnAAU9hSGJhPgenaCw0nVTp7d8bvxwaZaOq5hYge8L7yfmQgzglp4NQ
	 HYN3+66xrwhVpkTuBxJSbF3yPre2a8QAc/DdJBT6CIRFy+JQI7pPOwcugwkLgWfffbwsp
	 2xQ57G+aKMDH4N9lXps+EnTU6nZdnggMuxUshK+m0sWbfFODUxglnTAx9Ba1k2Nh2QZuj
	 p9vkVYKQ6Zz6KAJk9rH5t8kthisZLKTASmY4F6nhatUa5mJ6iVCURBttJEUJ6NUXqxQcC
	 R0lRTYTVr38+UIa/Vl3GtIB0su5Iel5Q3noGudOtZHIDlkpLY+H/1a2ideljWyxn+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=AXJ8wLop;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D90606A698;
	Mon, 21 Dec 2026 11:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D90606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=AXJ8wLop
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854245; x=1829390245;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=qhlaIbMF90S0WaY0VztSbmRRjkAgUfnyRrWxkV2ElPI=;
  b=AXJ8wLopiJOwZb6/WIwJRpMgKaFt4qyg18wJoY8CnnEaTGxr83b5J3n9
   U5+7m9JxPwfOqed7WtgnSL3+tg9aPwrCbWVIVkFCf74ftw3hgwQe6j++M
   S3TuuyNnur1u8OzpPKTB+1fMQ7a0aJw7zK5AJN589M+p74eZbn587N5nV
   4q/5yo+Ai01ePyTIO49dZGgrpbWFvnBwl9pPLQu4RClErkF4Cav1u2lp4
   Bq7V1j816mSIdhICuoYrXl09bIALD84vtQymk2BnB8erQaKLnby1TmA1b
   fnLfvb8fBY/Qd5iZ0d00I9+j3y9Uug7L+Z1kCVB9BIfcgKKKtaKH+uksi
   Q==;
X-CSE-ConnectionGUID: r3YUvRQER2K/ao/HexfYiA==
X-CSE-MsgGUID: /1VJUrI2Q5S+WAI5GBFliw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37546612"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:57:11 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:7556]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id e61b900b-dcec-4ac9-9736-e0f45003e388; Mon, 21 Dec 2026 11:57:11 +0000 (UTC)
X-Farcaster-Flow-ID: e61b900b-dcec-4ac9-9736-e0f45003e388
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:57:11 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:57:09 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Pedro Falcato <pfalcato@suse.de>, "Willem de
 Bruijn" <willemb@google.com>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 5/6] net: skbuff: limit folio refcount when copying skb frag references
Date: Mon, 21 Dec 2026 11:57:01 +0000
Message-ID: <20261221115701.3249444-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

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

[ Backport to 6.6.y: adapted to 6.6, which predates the netmem
  refcounting (no skbuff_ref.h, frags are plain struct page, no net_iov):

  - the helpers live in include/linux/skbuff.h;
    skb_frag_try_ref() takes plain page references via
    try_get_page(skb_frag_page()) - there is no net_iov branch, as
    devmem TCP does not exist in 6.6.
  - like the stable backports to pre-netmem trees, the rollback paths
    release the acquired references as plain page references
    (__skb_frag_unref(..., false)): the extra references do not own
    page-pool recycling, so they must not be released through the
    pp_recycle path even for page-pool backed skbs.
  - pskb_expand_head() and the pskb_carve_inside_*() paths free the
    new head with 6.6's skb_kfree_head();
  - skb_frags_try_ref() guards with DEBUG_NET_WARN_ON_ONCE() like
    upstream. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/skbuff.h | 43 ++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c      | 38 +++++++++++++++++++++++++------------
 2 files changed, 69 insertions(+), 12 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 28c87acecd72e..6e49c8a05369e 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -3532,6 +3532,22 @@ static inline void skb_frag_ref(struct sk_buff *skb, int f)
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
 bool napi_pp_put_page(struct page *page, bool napi_safe);
 
 static inline void
@@ -3584,6 +3600,33 @@ static inline void skb_frag_unref(struct sk_buff *skb, int f)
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
 /**
  * skb_frag_address - gets the address of the data contained in a paged fragment
  * @frag: the paged fragment buffer
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 457485cdaff07..6d2210d13b43b 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2061,7 +2061,13 @@ struct sk_buff *__pskb_copy_fclone(struct sk_buff *skb, int headroom,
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
@@ -2101,7 +2107,6 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	unsigned int size = osize + nhead + ntail;
 	long off;
 	u8 *data;
-	int i;
 
 	BUG_ON(nhead < 0);
 
@@ -2132,12 +2137,10 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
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
@@ -3603,7 +3606,8 @@ EXPORT_SYMBOL_GPL(skb_zerocopy_headlen);
  *
  *	Return value:
  *	0: everything is OK
- *	-ENOMEM: couldn't orphan frags of @from due to lack of memory
+ *	-ENOMEM: couldn't orphan frags of @from due to lack of memory, or
+ *	couldn't take additional references to the frags of @from
  *	-EFAULT: skb_copy_bits() found some problem with skb geometry
  */
 int
@@ -3655,7 +3659,11 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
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
@@ -6460,7 +6468,6 @@ EXPORT_SYMBOL(alloc_skb_with_frags);
 static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 				    const int headlen, gfp_t gfp_mask)
 {
-	int i;
 	unsigned int size = skb_end_offset(skb);
 	int new_hlen = headlen - off;
 	u8 *data;
@@ -6488,14 +6495,12 @@ static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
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
 		skb_release_data(skb, SKB_CONSUMED, false);
@@ -6626,7 +6631,16 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 				skb_frag_off_add(&shinfo->frags[0], off - pos);
 				skb_frag_size_sub(&shinfo->frags[0], off - pos);
 			}
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* We referenced frags i - k ... i - 1 so far.
+				 * The extra references do not own page-pool
+				 * recycling.
+				 */
+				while (k--)
+					__skb_frag_unref(&skb_shinfo(skb)->frags[--i], false);
+				skb_kfree_head(data, size);
+				return -ENOMEM;
+			}
 			k++;
 		}
 		pos += fsize;
-- 
2.50.1

