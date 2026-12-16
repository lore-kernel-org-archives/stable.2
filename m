Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435490;
	b=Ep3YnbxHHv9ZSaqBAGPLVH6g1ySycEdlN8warrPcSXmB0dU9Q4CXYX6x067HCgCVcEjx
	 hCvbthZGQBdYI9ZT/h1y1eu3aokXZXdq7HoZVBR+1RkPEQbfftJ5MAQyfj8T6cid6uFyt
	 h57XW1Gz39mksIBzI/7+c/N/rk8APWBc9nmi6F38AZrUyER4uly2Q6p53KKhH3KPKmznZ
	 1bOxy3tC7cay9aAeGsrvG29hSFnRzCfioIVAhRdW/ZDdeexL4T15ZR585uhAyc0DLJ2E/
	 j5xLqh36v1FHo2XcQ8EgiF05mnHz/A54bNU9hPW+0p4UeNYEJt8gjQxRBDxO0xk57sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=fM7GIR//+ayC4/ZVKw8lU8w2m0plb31afIVIXJBsKxY=;
	b=wYmNFHeOpVotwbVvbTkfV3Y4tRc3t2aVirbGDL8Vw0d2Li+amKAwspIWyb0h+u3rH4et
	 T8vfdlzLHIWgXCIZH0/yVBAIutbdgUTPw2Ido4ykVVL0oCV5JQ/QKzJajpE77oKejUY4y
	 xXTJaZkzgE9CeNZXJlZqieNbtWZI/S/apvonUUNXGQtmFHdi/+3t0trefoZ9eTSYyP1F4
	 XuUnIJbjdnIhqvsm1N/usJDKpk2FT5sTpqmbUDdvldAW7QH3e53QUAOrYwP8mIHBP8lS2
	 sQ0pfbLUxwdaoruFgkkOfcIrXCric25hUsx1JfCXio7lRgVDebIC5H76UNgWxZuypmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=H5f9dba7;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404EA606A31D;
	Wed, 16 Dec 2026 15:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=H5f9dba7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797435490; x=1828971490;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=fM7GIR//+ayC4/ZVKw8lU8w2m0plb31afIVIXJBsKxY=;
  b=H5f9dba7tBIldkDt0rh/xqJcnh3dQNEIyxJyHAIV6nQdJQpHKXvrKdmZ
   5BJWdEMQjTgeVq22IAFj2JzJ+OTT1v0UUZuQ19/MLMEjVeuqWC5mVRzgy
   5EHv4XGvVelGlK2sV70MAlVDoQ9qQCKEVfRzygqb5pN9r7xDesC9kEgtR
   g3cjLg0htrB0BxpcDqYanPJOl0y41ix++Ude3+pjvgeQP1EUmz07O+fCX
   M43XNFHN3+HwrDVsVaOLZDz1W6xIVg+I+eGPV2MlvuK2JPdHA53BK2peU
   NoeV2rDJGillVZIsd7SjAe4rGT4KZG3c5VU/J4fm15hh7UAovjjR+8fBj
   g==;
X-CSE-ConnectionGUID: a+zsqRfkSTyLWUk/dl1ufQ==
X-CSE-MsgGUID: LAmy3NyMSFSmvOjjmLpflw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36997403"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:38:04 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:11885]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 6afa04f4-db22-431e-bbc5-29868d3c8c44; Wed, 16 Dec 2026 15:38:04 +0000 (UTC)
X-Farcaster-Flow-ID: 6afa04f4-db22-431e-bbc5-29868d3c8c44
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:38:04 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:38:03 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: "David Hildenbrand (Arm)" <david@kernel.org>, <netdev@vger.kernel.org>,
	Willem de Bruijn <willemb@google.com>, <gregkh@linuxfoundation.org>, "Pedro
 Falcato" <pfalcato@suse.de>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.12 2/3] net: skbuff: limit folio refcount when rearranging skb frags
Date: Wed, 16 Dec 2026 15:37:54 +0000
Message-ID: <20261216153755.893605-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2026120738-hurt-massager-8513@gregkh>
References: <2026120738-hurt-massager-8513@gregkh>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit c4c0e59c6b75b upstream.

Various networking features take additional references to frag pages
that are still referenced elsewhere when rearranging skb frags, for
example software GSO segmentation, TCP receive coalescing of clones, SACK
shifting and MTU probing. This is an effective way for multiplying folio
references held by an skb, allowing for exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use skb_frag_try_ref() and skb_frags_try_ref() in skb_segment(),
skb_try_coalesce(), skb_shift() and tcp_clone_payload(). All of these can
already fail, and their callers handle that.

skb_split() can still add one reference when splitting a frag. But each
split also allocates a new skb that is charged to the socket, reaching
the refcount limit that way would require a lot of socket memory, and the
references go away once the data was acked, so it's not that relevant in
practice. Making skb_split() fail is more involved, so let's leave it alone
for now.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-2-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Backport to 6.12: adjusted to this older code base, like the other
  backports of this series. In skb_shift(), the reference is taken before
  the frag is copied to the target (upstream takes it after), so the check
  sits before the copy. In skb_try_coalesce(), frags backed by page_pool
  are still reference-counted through a separate helper here, so the new
  limit check only covers regular pages and the page_pool path is left
  as is. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 net/core/skbuff.c     | 42 ++++++++++++++++++++++++++++++------------
 net/ipv4/tcp_output.c |  8 +++++---
 2 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 95d9a69753334..a81a2f66f6fbe 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4239,7 +4239,8 @@ static int skb_prepare_for_shift(struct sk_buff *skb)
  * the length of the skb, from skb to tgt. Returns number bytes shifted.
  * It's up to caller to free skb if everything was shifted.
  *
- * If @tgt runs out of frags, the whole operation is aborted.
+ * If @tgt runs out of frags, or we cannot take an additional frag reference,
+ * the whole operation is aborted.
  *
  * Skb cannot include anything else but paged data while tgt is allowed
  * to have non-paged data as well.
@@ -4318,7 +4319,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 			to++;
 
 		} else {
-			__skb_frag_ref(fragfrom);
+			/* Nothing has been committed yet. */
+			if (!skb_frag_try_ref(skb, from))
+				return 0;
 			skb_frag_page_copy(fragto, fragfrom);
 			skb_frag_off_copy(fragto, fragfrom);
 			skb_frag_size_set(fragto, todo);
@@ -5022,7 +5025,10 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 			}
 
 			*nskb_frag = (i < 0) ? skb_head_frag_to_page_desc(frag_skb) : *frag;
-			__skb_frag_ref(nskb_frag);
+			if (!skb_frag_try_ref(nskb, skb_shinfo(nskb)->nr_frags)) {
+				err = -ENOMEM;
+				goto err;
+			}
 			size = skb_frag_size(nskb_frag);
 
 			if (pos < offset) {
@@ -6100,6 +6106,7 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 {
 	struct skb_shared_info *to_shinfo, *from_shinfo;
 	int i, delta, len = from->len;
+	bool cloned;
 
 	*fragstolen = false;
 
@@ -6161,6 +6168,25 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 
 	WARN_ON_ONCE(delta < len);
 
+	/*
+	 * A clone keeps referencing its frags, so we need our own references.
+	 * Nothing was added to @to yet: we only steal the head of @from above
+	 * if it is not locked, and the head of a clone is always locked.
+	 */
+	cloned = skb_cloned(from);
+	if (cloned) {
+		if (skb_pp_frag_ref(from)) {
+			for (i = 0; i < from_shinfo->nr_frags; i++) {
+				if (!skb_frag_try_ref(from, i)) {
+					/* Drop the references acquired so far. */
+					while (i--)
+						skb_frag_unref(from, i);
+					return false;
+				}
+			}
+		}
+	}
+
 	memcpy(to_shinfo->frags + to_shinfo->nr_frags,
 	       from_shinfo->frags,
 	       from_shinfo->nr_frags * sizeof(skb_frag_t));
@@ -6168,17 +6194,9 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	if (from_shinfo->nr_frags)
 		to_shinfo->flags |= from_shinfo->flags & SKBFL_SHARED_FRAG;
 
-	if (!skb_cloned(from))
+	if (!cloned)
 		from_shinfo->nr_frags = 0;
 
-	/* if the skb is not cloned this does nothing
-	 * since we set nr_frags to 0.
-	 */
-	if (skb_pp_frag_ref(from)) {
-		for (i = 0; i < from_shinfo->nr_frags; i++)
-			__skb_frag_ref(&from_shinfo->frags[i]);
-	}
-
 	to->truesize += delta;
 	to->len += len;
 	to->data_len += len;
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 600b1c6551740..38b284edf5200 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2410,10 +2410,12 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 	}
 commit:
 	WARN_ON_ONCE(len != probe_size);
-	for (i = 0; i < nr_frags; i++)
-		skb_frag_ref(to, i);
-
 	skb_shinfo(to)->nr_frags = nr_frags;
+	if (!skb_frags_try_ref(to)) {
+		skb_shinfo(to)->nr_frags = 0;
+		return -ENOMEM;
+	}
+
 	to->truesize += probe_size;
 	to->len += probe_size;
 	to->data_len += probe_size;
-- 
2.50.1

