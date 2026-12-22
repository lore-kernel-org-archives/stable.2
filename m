Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945841;
	b=xypgEwYUgG61Iptvui1fisD+rtVF9pU6kmnfThofX8kYP17qSeh9R9FCKdSmj0+AyRkh
	 7tJN6KTmVpfwijDOLB5qsyyKExDWSO/C5fJ58RymtoIj4LKCS5ZyF5tSiX9cdKXbLQWAR
	 UEHy783cQVqFlfMFUrnSTMiyU5yAhR9j32sBSFxEV1SAisG0YVZzUUqgbtrq/+QXgt4wx
	 bMN6vKwZyYvHWwOR8R9hSMF+a33RcIF0NcETtwfpO+EShZXleDLag7EOdJMxXaBAoDcS5
	 iJyw+UPK7pTbFG03WeyqnyPZ12ok3hlXYMSVOth3675AtcT1MjhrIHz//KFALR3ltVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945841;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Va71qhHI655AFfVcjl+GnkTI1Ngr7mNzSE15yIT5Nx4=;
	b=5t/kHjtCp8pc1vKNOCeATlY2OiGwa23tK5VB1YLYkZTX7Ioa+nF4rtQB63dhEtDzMCWI
	 /QBz/TKReykauX0EF6Qn6WuxXMDOlR6uZsPlnZb2ERCV0N2eHHAUFNYyMX+E8Wd/Hdi18
	 CFBfVwoZZIthla1gT6g9Tv6nTCGakqCm7lRC0eOjvllQmZQx4Re+HEqsv+ELtIO0HGaDd
	 +l5/2Cz4SqhPT28eTEA2bxt8EBFPgyHmC1HrLNYBRbNs1romUO8oZzikDWbzZ8LLY4oAn
	 bNrnWDm8KYReBxXGt664ZmZZ3JHTV08hV/5tyImmwQyX/OXyeTPCJ+6+w61mrxa6TQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=axtEImDK;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC366606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC366606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=axtEImDK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945840; x=1829481840;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Va71qhHI655AFfVcjl+GnkTI1Ngr7mNzSE15yIT5Nx4=;
  b=axtEImDKzSNdzN/7K7doWL9504dmPfXAps7NQ3s9qW9q4UDUxw8J4gbC
   mMI7dcp+qL3WjTsCycA2CR//Xd2TGKKkn5jDWvoFvRz9dDlKE5hwmAehc
   JiRL03TR631Z6R+k2XvBPF+ZQRt3b3JA6lPPVz3l2OHUspAsQB0qMbuVg
   BiQ1aLMmRaFOGA/NgCrn6u2PxFT7jfjA1r59wQsD9GUDN1/2AX1tK0tJ/
   ZqKHu6ku4piLUwZbh/BbeCQVH3pqDfz6MA0Vev7qtxrFH4TOgpwnZ5its
   tIlApBNh44KR6LzMttKJKRUBssa1cnTxP0+4bAlN94XDax65kTEt2ur9u
   A==;
X-CSE-ConnectionGUID: 6QiTCkwJRgamh5f3m/g8rw==
X-CSE-MsgGUID: q64OIl0VTYW/MrBR2BBjtA==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37655093"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:24:00 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18134]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id b0cff358-c92c-44e5-99aa-5b9cf19fb33b; Tue, 22 Dec 2026 13:24:00 +0000 (UTC)
X-Farcaster-Flow-ID: b0cff358-c92c-44e5-99aa-5b9cf19fb33b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:59 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:58 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Pedro Falcato
	<pfalcato@suse.de>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.1.y 6/7] net: skbuff: limit folio refcount when splicing pages into skbs
Date: Tue, 22 Dec 2026 13:22:24 +0000
Message-ID: <20261222132225.1175764-7-doebel@amazon.de>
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

commit 7cdb6670b716c39b1fdb7e033d2f0f2b5d602ba2 upstream.

Various networking features use MSG_SPLICE_PAGES to add pages to skbs,
whereby skb_append_pagefrags() takes a page reference for each fragment it
adds. Pages spliced from pipes were already checked when entering the
pipe, but in-kernel users like sunrpc pass pagecache pages directly. This
allows for exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use try_get_page() in skb_append_pagefrags() and fail with -EFAULT.
Don't use -EMSGSIZE, as TCP would just retry with a new skb. The only
caller, skb_splice_from_iter(), handles that.

For nfsd, such a failure while sending a reply tears down the
connection. That can only happen if someone pushed the refcount of an
exported folio close to the limit, so it's not relevant in practice;
nfsd could handle that more gracefully in the future.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-3-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Backport to 6.1.y: only skb_append_pagefrags() exists here (no
  skb_splice_from_iter()); its callers are unix_stream_sendpage(),
  which must not retry the new -EFAULT with a fresh skb (only
  -EMSGSIZE warrants one), and ip_append_page(), which is dead code
  on this tree (no callers since udp_sendpage() was converted) and
  would relay the error as -EMSGSIZE; tcp_build_frag()'s get_page() -
  this tree's sunrpc/kernel_sendpage funnel - returns
  ERR_PTR(-EFAULT) on refusal, routed by do_tcp_sendpages() to
  do_error like upstream instead of waiting for memory. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 net/core/skbuff.c  | 7 ++++++-
 net/ipv4/tcp.c     | 7 ++++++-
 net/unix/af_unix.c | 7 ++++++-
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index e26a2b442deb3..85b023e2ac4cd 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4037,8 +4037,13 @@ int skb_append_pagefrags(struct sk_buff *skb, struct page *page,
 	if (skb_can_coalesce(skb, i, page, offset)) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], size);
 	} else if (i < MAX_SKB_FRAGS) {
+		/*
+		 * Don't use -EMSGSIZE, as callers would just retry with a new
+		 * skb.
+		 */
+		if (!try_get_page(page))
+			return -EFAULT;
 		skb_zcopy_downgrade_managed(skb);
-		get_page(page);
 		skb_fill_page_desc_noacc(skb, i, page, offset, size);
 	} else {
 		return -EMSGSIZE;
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 64fbe7673428a..5f7d8c6f3b1ec 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1026,7 +1026,8 @@ static struct sk_buff *tcp_build_frag(struct sock *sk, int size_goal, int flags,
 	if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
 	} else {
-		get_page(page);
+		if (!try_get_page(page))
+			return ERR_PTR(-EFAULT);
 		skb_fill_page_desc_noacc(skb, i, page, offset, copy);
 	}
 
@@ -1085,6 +1086,10 @@ ssize_t do_tcp_sendpages(struct sock *sk, struct page *page, int offset,
 		size_t copy = size;
 
 		skb = tcp_build_frag(sk, size_goal, flags, page, offset, &copy);
+		if (IS_ERR(skb)) {
+			err = PTR_ERR(skb);
+			goto do_error;
+		}
 		if (!skb)
 			goto wait_for_space;
 
diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
index b8824d374b52f..1b003e2cecd5f 100644
--- a/net/unix/af_unix.c
+++ b/net/unix/af_unix.c
@@ -2363,7 +2363,12 @@ static ssize_t unix_stream_sendpage(struct socket *socket, struct page *page,
 		newskb = NULL;
 	}
 
-	if (skb_append_pagefrags(skb, page, offset, size)) {
+	err = skb_append_pagefrags(skb, page, offset, size);
+	if (err == -EFAULT) {
+		/* Folio refcount limit: a new skb cannot help. */
+		spin_unlock(&other->sk_receive_queue.lock);
+		goto err_state_unlock;
+	} else if (err) {
 		tail = skb;
 		goto alloc_skb;
 	}
-- 
2.50.1

