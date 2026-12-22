Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945764;
	b=EgyEultluHDMAzz0FXaD88q9IbNEYB9bgnLdBifjYVtCdHEMbqIc+3ZCeCQZoK4+Q7SJ
	 7VdEmvlBdLmpKefYh1XFM44GcmIe6zXTlVebq/8CopXcQJ5z13JT8F1EV95AF5O+Jq+1r
	 Po2jegpSL6Z6PvAIi3TTtYA6qfgukEN6j9uwI1pp9EPC3W45zjR6jftEF+aevwqZQjaI/
	 Vxzv5DQpRJwWz0d6vmqiNfFAqjRARCDDtR2Z37RNQy6d9OPf1QQ/I006OA3ti1AHhHdMf
	 mVR5NDaQC0lqSKG9UhXBFDL5v9d79ARfVHtMoiFfbKSTTOFoROuSDEvF702qjD6681g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Vtbu9rAx6YQfxjTzk39e4P8gEI9LQ53xLJwCiQnKvXQ=;
	b=ZrOff6+n25cHPuJRqOsj2zGr2mZuo/7nitX80BToV+xcCtT0/nnxwDKZ3w7zBdnCJREb
	 Z8VuSC6QJut7soANGhlxt8AWzR4H9fUkUJqAVaq7ILjuGpTfUZKAvjajJVUCCfIU0xDWF
	 Su1QEJ4XXEdFg2mPLsd1gTyS7Vr84A56SYTJXVBNHuJKYpTJ5lUS5rWkPWPn7ydvVm1J0
	 WcnJBceLA2Dex7D8BsoHaXN99iS8RKeaPxnZaSzblXXu2qR4fiSFLoUQnsmDUEuQDR8I9
	 /RuHqt1hJaVuIiS7ykISakeBK5v3tqeSl2gxBxM1Nk2iNrY1K8NxR84/7KRTbKOJfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Xszseso1;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27926606A31A;
	Tue, 22 Dec 2026 13:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27926606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Xszseso1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945764; x=1829481764;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Vtbu9rAx6YQfxjTzk39e4P8gEI9LQ53xLJwCiQnKvXQ=;
  b=Xszseso1rsVVlz9mA/Jh4X+/jCtdN3xJReeBGHdRS5CMi+JBU4aQT/R4
   53F1EwAkIp0nIwxz80w8uRPDYx2KDVBv9hQ9FuuzIbhgwiTs2i6VdIH3X
   /nzN8FLvb8GcPocSAmbAF8tA0rwyj+iOAXtHLw8FOZBE4roGYTqsQWlio
   6zmEWP9LHLLk3MITKvp/AdlpWYeFenb+BuwbNNWcYh6TSEV5Z1EnJo5I0
   rzNRfasrcbvEN5YWI0nje+RRqCePKRabuMYL/lNSKCNoKDyGtEJTzdiQq
   GEnVu/I/bsyMHtsq5cDSvkxPdi8QmsGxKyrXaXowqlei+Nd3NoD/TnFqc
   g==;
X-CSE-ConnectionGUID: peh6QpSBT4uYwBKOH4R8kA==
X-CSE-MsgGUID: Igda5VNiSdmi8EFm/vJa8Q==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37614107"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:22:41 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:30737]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 0d288053-2700-49df-a817-5ee1dadad14b; Tue, 22 Dec 2026 13:22:40 +0000 (UTC)
X-Farcaster-Flow-ID: 0d288053-2700-49df-a817-5ee1dadad14b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:22:40 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:22:38 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Bjoern Doebel
	<doebel@amazon.de>, <linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 6.1.y 0/7] Backport of the pagecache folio refcount limit series to 6.1.y
Date: Tue, 22 Dec 2026 13:22:18 +0000
Message-ID: <20261222132225.1175764-1-doebel@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi,

this backports the remaining pieces of the pagecache folio/page refcount
limit series (David Hildenbrand) to linux-6.1.y, completing the series
for this tree. 6.1.y already carries commit 317bd7d28b24 ("mm/mmu_gather:
flush pending references early before the folio limit", released in
6.1.195) and commit c818150bf00b ("mm/huge_memory: flush dirty file PMDs
before removing rmap", released in 6.1.196), and 6.1.196 also released
commit 1024f1207161 ("net: splice: Drop unused @pipe") and commit
ee511454c59ba ("net: skbuff: limit folio refcount when splicing from
sockets").

The series prevents folio refcount (and mapcount) overflows with large
pagecache folios. The missing pieces for 6.1.y are the mapping/GUP/splice
mm legs, the skb copy/rearrange/splice-in legs, and the TCP follow-up:

  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags
  net: skbuff: limit folio refcount when splicing pages into skbs
  tcp: fall back to a copy at the folio refcount limit

Patch 7 is the follow-up fix for the TCP sendpage path (upstream commit
165445225ae26 ("tcp: fall back to a copy at the folio refcount limit"),
Fixes: the splice-in patch). It is not in a released stable tree yet,
but the stable maintainers have already queued it for the newer stable
trees. Without it, kernel_sendpage() users such as nvme-tcp see
-EFAULT in the middle of a PDU when a page reaches the limit. On 6.1
the refusal surfaces in tcp_sendpage_locked(), which falls back to the
copy path via sock_no_sendpage_locked() - the same fallback it already
uses when the device lacks scatter-gather. Zerocopy TLS offload still
gets the error, as upstream.

The net patches follow the rollback convention of the linux-6.12.y
backport of the copying patch (commit 79d03890b210a, "net: skbuff:
limit folio refcount when copying skb frag references", released in
v6.12.123): plain try_get_page() acquisition with plain-release
rollbacks (__skb_frag_unref(..., false)) - the extra references do not
own page-pool recycling, so they must not be released through the
pp_recycle path.

User-visible differences from upstream on this tree:

  - a refused splice() surfaces as -EAGAIN instead of -EFAULT,
    because generic_file_splice_read() converts the read_iter's
    -EFAULT into -EAGAIN here (patch 2);
  - the hugetlb follow_hugetlb_page()/follow_huge_pmd_pte()/
    follow_huge_pud() WARN_ON_ONCE()s on try_grab_*() failure are
    dropped: the limit makes that failure reachable from userspace,
    and the error paths stay (patch 3);
  - the splice-in refusal is routed through tcp_build_frag() and
    unix_stream_sendpage() instead of skb_splice_from_iter() (patch 6);
  - the TCP copy fallback lives in tcp_sendpage_locked() instead of
    tcp_sendmsg_locked() (patch 7).

Testing: every commit compiles warning-free on its own with
CONFIG_WERROR. The same adaptations are carried by the Amazon Linux
6.1 tree (an older base carrying an earlier revision of these
patches), where the series was boot-tested under QEMU: driving a
folio's refcount towards the limit gets capped at
FOLIO_REF_COUNT_LIMIT (SIGBUS plus the ratelimited "reached refcount
limit" warning). The skb copy/rearrange paths were exercised under
load; no reference-count regression was observed there, though those
runs stayed on the healthy-refcount path and did not hit the new
rollback paths at the limit.

Chris Mason (1):
  tcp: fall back to a copy at the folio refcount limit

David Hildenbrand (Arm) (6):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags
  net: skbuff: limit folio refcount when splicing pages into skbs

 fs/fuse/dev.c          |  4 +-
 include/linux/mm.h     | 88 +++++++++++++++++++++++++++++++++++-------
 include/linux/skbuff.h | 42 ++++++++++++++++++++
 lib/iov_iter.c         |  5 ++-
 mm/filemap.c           |  2 +
 mm/gup.c               | 11 +++++-
 mm/huge_memory.c       | 10 +++++
 mm/hugetlb.c           | 12 +++---
 mm/memory.c            | 32 ++++++++++++++-
 mm/migrate.c           | 13 +++++++
 mm/userfaultfd.c       |  4 ++
 mm/util.c              | 27 +++++++++++++
 net/core/skbuff.c      | 74 +++++++++++++++++++++++------------
 net/ipv4/tcp.c         | 16 +++++++-
 net/unix/af_unix.c     |  7 +++-
 15 files changed, 295 insertions(+), 52 deletions(-)


base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.50.1

