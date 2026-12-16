Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436063;
	b=i/m0gi4xX1Ep5EO/qBUkuhYheLpHC3chhw39mos4lBFINUkrMOrjpcTQfLca5DwhPpJi
	 w+Bwn2iJgrRp0sjBpAaEXgDi4HMeb7en535B1PUPOHT/OBT7rPU/HyfAiH/A8KgysLHrj
	 Z12HJ24p3Ta43mskOWnPbOmKBUCZZRAcSccRTNm2kUGq2kpt1UuX7Arr1Ye5b/mu8bwVR
	 AK7gZwdVw/OJHK/cJKoQQnnkkeEd6lEF/9wZ2xiM9Mmk2Pl2CyjOinc1VXr/xFCGklLwi
	 nPnMZXcKlL+ql2tOk8XX33jisW6wznOPbcMjjKVZPIzLriIXmBEX7S0zeqoQjBFOoXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436063;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RoqsyC9bskjY9igfLkQeTGxb8lGqp4OSrNJTvg96UgE=;
	b=RYZPHSZOkyRhp4FZ+6pm5t+o6n6HXzCXTofpcS+9wfLQlseBrc5AxDzqXw5OqvZIEflk
	 9Drs+Mg9lbEYLXHAihUrw05dofdLjuqu0TRQ3L+DiCv5lB4vt4bkRMEF4GPjNmKQJcSbi
	 L5TC0IhZC6hPcu0IyXta9bEKTIQYa/ugMT8ZafOZYgt1oT7izWOAloak+v2eUOfa/9fQf
	 bPuBie4U10RbYijx00ATuMCK07VK8y8S3msQRfUjS8kvUo+qHOjNKLgy6cF+oVy7Hwt3N
	 QlbgL3B6Btfnw9J3GTU6gF/laZXUmwbcPv+65sqAuJ90ULap+vJT9jmOjV7qxQPxcCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nIHZose2;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F4B606A31D;
	Wed, 16 Dec 2026 15:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nIHZose2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797436062; x=1828972062;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RoqsyC9bskjY9igfLkQeTGxb8lGqp4OSrNJTvg96UgE=;
  b=nIHZose2Cr2jKA+qBPUkE/cEFUz63gE1Q2sh95UV6uG+9vOMlrfGar0Z
   pLQC2XDQLboHYpJ5ZS8WkuCCdM4fLJC2ovmpioZsWVCzlEQN7hVYf4MrF
   bTgnJ1psU8yZC1RppSQvv11zp3kWchWV7AGUwjf4lu+Fku/i1kemke7bZ
   mUBReXYGf9A+TAGEZaROMXZhZgNVpIEqKIAFJQoPgYUmxNqiNdb+wEI8u
   tz6pUKROQbtfKJ9RLCVv3B1zMRLPoZy/6pkC9cHk6Y5xfa1vxaFZP+CWH
   o/nK0h6DfYkOwYRDdt7cT/fwCWeLINtcBrZNySqIof/ZY8gg1aUwCv+OR
   w==;
X-CSE-ConnectionGUID: ULZAXa/DRq6At/XWKFw9BA==
X-CSE-MsgGUID: xxV7+C5DThuWXjzVsiXCfg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37077051"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:47:40 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:9794]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 6fa7818f-e3e8-458c-9f57-c6e849940aa4; Wed, 16 Dec 2026 15:47:40 +0000 (UTC)
X-Farcaster-Flow-ID: 6fa7818f-e3e8-458c-9f57-c6e849940aa4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:47:39 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:47:38 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: "David Hildenbrand (Arm)" <david@kernel.org>, <netdev@vger.kernel.org>,
	Willem de Bruijn <willemb@google.com>, <gregkh@linuxfoundation.org>, "Bjoern
 Doebel" <doebel@amazon.de>
Subject: [PATCH 6.12 3/3] net: skbuff: limit folio refcount when splicing from sockets
Date: Wed, 16 Dec 2026 15:47:29 +0000
Message-ID: <20261216154731.936918-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2026120755-uniquely-gauging-a0ef@gregkh>
References: <2026120755-uniquely-gauging-a0ef@gregkh>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit ee511454c59ba upstream.

Various networking features support splicing data from sockets into
pipes (TCP, AF_UNIX, KCM, kTLS), whereby spd_fill_page() takes an
additional page reference for each fragment, while the skb keeps its own
reference until it was fully consumed. This allows for exceeding folio
refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use try_get_page() in spd_fill_page() and stop splicing with
-EFAULT if that fails. To propagate the error, add an "err" output
parameter to spd_fill_page(), __splice_segment() and __skb_splice_bits().

If we could not splice anything, return the error from skb_splice_bits():
returning 0 would make the callers (TCP, AF_UNIX, KCM, kTLS) report EOF,
although data is still queued. The callers already handle errors.

Use -EFAULT, consistent with splice_folio_into_pipe().

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-4-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Backport to 6.12: only adjusted for context — the helper functions here
  still take an extra pipe parameter that upstream has since dropped, so
  the new error parameter is passed alongside it. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 net/core/skbuff.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index a81a2f66f6fbe..7bf493fc57d87 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3129,13 +3129,14 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
 }
 
 /*
- * Fill page/offset/length into spd, if it can hold more pages.
+ * Fill page/offset/length into spd, if it can hold more pages and we can
+ * take a page reference.
  */
 static bool spd_fill_page(struct splice_pipe_desc *spd,
 			  struct pipe_inode_info *pipe, struct page *page,
 			  unsigned int *len, unsigned int offset,
 			  bool linear,
-			  struct sock *sk)
+			  struct sock *sk, int *err)
 {
 	if (unlikely(spd->nr_pages == MAX_SKB_FRAGS))
 		return true;
@@ -3149,7 +3150,10 @@ static bool spd_fill_page(struct splice_pipe_desc *spd,
 		spd->partial[spd->nr_pages - 1].len += *len;
 		return false;
 	}
-	get_page(page);
+	if (!try_get_page(page)) {
+		*err = -EFAULT;
+		return true;
+	}
 	spd->pages[spd->nr_pages] = page;
 	spd->partial[spd->nr_pages].len = *len;
 	spd->partial[spd->nr_pages].offset = offset;
@@ -3163,7 +3167,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
 			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct pipe_inode_info *pipe, int *err)
 {
 	if (!*len)
 		return true;
@@ -3183,7 +3187,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 		unsigned int flen = min(*len, plen);
 
 		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+				  linear, sk, err))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -3195,11 +3199,12 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 
 /*
  * Map linear and fragment data from the skb to spd. It reports true if the
- * pipe is full or if we already spliced the requested length.
+ * pipe is full, if we already spliced the requested length, or on error.
  */
 static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
-			      struct splice_pipe_desc *spd, struct sock *sk)
+			      struct splice_pipe_desc *spd, struct sock *sk,
+			      int *err)
 {
 	int seg;
 	struct sk_buff *iter;
@@ -3214,7 +3219,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk, pipe, err))
 		return true;
 
 	/*
@@ -3231,7 +3236,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk, pipe, err))
 			return true;
 	}
 
@@ -3241,10 +3246,10 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			continue;
 		}
 		/* __skb_splice_bits() only fails if the output has no room
-		 * left, so no point in going over the frag_list for the error
-		 * case.
+		 * left or on error, so no point in going over the frag_list
+		 * for the error case.
 		 */
-		if (__skb_splice_bits(iter, pipe, offset, len, spd, sk))
+		if (__skb_splice_bits(iter, pipe, offset, len, spd, sk, err))
 			return true;
 	}
 
@@ -3253,7 +3258,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 /*
  * Map data from the skb to a pipe. Should handle both the linear part,
- * the fragments, and the frag list.
+ * the fragments, and the frag list. Returns the number of bytes spliced,
+ * or an error if splicing failed.
  */
 int skb_splice_bits(struct sk_buff *skb, struct sock *sk, unsigned int offset,
 		    struct pipe_inode_info *pipe, unsigned int tlen,
@@ -3268,12 +3274,14 @@ int skb_splice_bits(struct sk_buff *skb, struct sock *sk, unsigned int offset,
 		.ops = &nosteal_pipe_buf_ops,
 		.spd_release = sock_spd_release,
 	};
-	int ret = 0;
+	int ret = 0, err = 0;
 
-	__skb_splice_bits(skb, pipe, &offset, &tlen, &spd, sk);
+	__skb_splice_bits(skb, pipe, &offset, &tlen, &spd, sk, &err);
 
 	if (spd.nr_pages)
 		ret = splice_to_pipe(pipe, &spd);
+	else if (err)
+		ret = err;
 
 	return ret;
 }
-- 
2.50.1

