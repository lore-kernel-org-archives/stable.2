Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434158;
	b=b0B/8bpm1Fouy9IqFs6eNqUgMEak2UcW34533YTc2L89R11YqlPK8MsIYVGogyMH1wN2
	 Ry7VfFUcezUq9Sw8Xuo1AO4FB3HPm5jk6QgL8SQYXc9a5IHtWAYEJEflHLBX/M51slqaT
	 k6SISBit99SdAYdel4iIcX9+GjiKXrq3awHGlcM2aHqOnaDfuLJy6nH1NuLDpxNYBQKgC
	 ryHBzNRFJryt6VLNlSBz8abIEnaT3LqtL+hfl+9Mg0dTUIFF5rEua9RS6uMFH2pOiaDDv
	 DX/ZdUUZ3HU6/ceTAz5Yp/zmGG7kxix6rVC4xiZzSjW/7sTv58iWnnGG9pbcKvcpH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BhKkKWVExEVTNJemlh7Wt9SQGmL9r2GLCQAkRPMdt0s=;
	b=OMiGyh+bG+PX6Yk62VuYaEYwC4bkN90Tgc8v+qmcmd0iAPV1lwQwvrXM+jnaYXSl6j4F
	 ra6/SCda3rjzRqeYUS2MITG+nW1iNuwB3OsCFr16bXNMsSHjys9aZ3u7Bb+oUIQkk/9fu
	 Uz+G9NoFFps5nqbFcrS/xhbg1dfcI4dt8zuyaaGBo7ubeerERHHjaIPSph8CKtiBp14Zp
	 QQ6rSoPSptUT4clQnqEc4CaYs4RHY6f7pQnUTSkyj1sxjc0JGcQf+OUgbWMTGZtoe7ohF
	 tvppW1UN9E3go+GmE3MsXYCTMnHyIHpTWchSlYWz80Fi5DOLiBC5J1wdFe+VjIbFyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="YRP3Rw/U";
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67A6606A327;
	Wed, 16 Dec 2026 15:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=YRP3Rw/U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797434157; x=1828970157;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BhKkKWVExEVTNJemlh7Wt9SQGmL9r2GLCQAkRPMdt0s=;
  b=YRP3Rw/Uo7ireIBIUEZ1o1ai4Yam5DGTvpYHWZGbdXS+LU09WrYexgWM
   IH0+gBS00KihTxPfm6TjMOzm+nS5lWBYCxhqk55Vr0u0labfcIIdKtdFR
   uQtEbPPSDDPO0OuMDToMcQ8IqxdZ9wj3VaQTcurC9wcJrbMh+bXMIMrrs
   hDbNPDljuvCvlwprtOoJBGZ5hMm54xKflN+x6O/xYkeYdIi0KrK9MlvYf
   +fHrCaABuSLdqpfnt+KKPmXqeZL0I5Sa4wBw0joOlVKt0IL78M1ch4YMG
   3vKjfTZO1Loa6/mHj+P8oHMAzC2QNSKUoo11olaqHLGDOdcFpIxF6ntaR
   g==;
X-CSE-ConnectionGUID: DwI0EBxwQb6pH2ZlyjeW7A==
X-CSE-MsgGUID: DQP8CuDTSeyFwBMr/6B1ZQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37121569"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:15:54 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:4192]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 5cbf9e51-41fa-40ca-9982-8186cb6f2837; Wed, 16 Dec 2026 15:15:54 +0000 (UTC)
X-Farcaster-Flow-ID: 5cbf9e51-41fa-40ca-9982-8186cb6f2837
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:15:54 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:15:53 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: "David Hildenbrand (Arm)" <david@kernel.org>, <netdev@vger.kernel.org>,
	Willem de Bruijn <willemb@google.com>, <gregkh@linuxfoundation.org>, "Pedro
 Falcato" <pfalcato@suse.de>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.18] net: skbuff: limit folio refcount when rearranging skb frags
Date: Wed, 16 Dec 2026 15:15:38 +0000
Message-ID: <20261216151539.809418-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2026120737-dentist-unplanned-d72c@gregkh>
References: <2026120737-dentist-unplanned-d72c@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit c4c0e59c6b75b620af0bbfd09417c4b314cf658f upstream.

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
[ Backport to 6.18: adjusted to this older code base. In skb_shift(), the
  reference is taken before the frag is copied to the target (upstream
  takes it after), so the check sits before the copy. In skb_try_coalesce(),
  frags backed by page_pool are still reference-counted through a separate
  helper here, so the new limit check only covers regular pages and the
  page_pool path is left as is — the same approach the already-queued
  patches of this series take. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 net/core/skbuff.c     | 42 ++++++++++++++++++++++++++++++------------
 net/ipv4/tcp_output.c |  8 +++++---
 2 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 6b9b11f8d067a..e6284c7727346 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4259,7 +4259,8 @@ static int skb_prepare_for_shift(struct sk_buff *skb)
  * the length of the skb, from skb to tgt. Returns number bytes shifted.
  * It's up to caller to free skb if everything was shifted.
  *
- * If @tgt runs out of frags, the whole operation is aborted.
+ * If @tgt runs out of frags, or we cannot take an additional frag reference,
+ * the whole operation is aborted.
  *
  * Skb cannot include anything else but paged data while tgt is allowed
  * to have non-paged data as well.
@@ -4338,7 +4339,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 			to++;
 
 		} else {
-			__skb_frag_ref(fragfrom);
+			/* Nothing has been committed yet. */
+			if (!skb_frag_try_ref(skb, from))
+				return 0;
 			skb_frag_page_copy(fragto, fragfrom);
 			skb_frag_off_copy(fragto, fragfrom);
 			skb_frag_size_set(fragto, todo);
@@ -5042,7 +5045,10 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 			}
 
 			*nskb_frag = (i < 0) ? skb_head_frag_to_page_desc(frag_skb) : *frag;
-			__skb_frag_ref(nskb_frag);
+			if (!skb_frag_try_ref(nskb, skb_shinfo(nskb)->nr_frags)) {
+				err = -ENOMEM;
+				goto err;
+			}
 			size = skb_frag_size(nskb_frag);
 
 			if (pos < offset) {
@@ -6178,6 +6184,7 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 {
 	struct skb_shared_info *to_shinfo, *from_shinfo;
 	int i, delta, len = from->len;
+	bool cloned;
 
 	*fragstolen = false;
 
@@ -6239,6 +6246,25 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 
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
@@ -6246,17 +6272,9 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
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
index b39ab081e3a66..c0feef6bac295 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2565,10 +2565,12 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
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

