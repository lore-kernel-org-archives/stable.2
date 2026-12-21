Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854162;
	b=U+SroOeZiSUJR1ecdeXuGsvIhaLYUxdi2EWy8B46XmBTyYwA+0yUflLZx6KT4D+s6LNz
	 R0TCzkvskop0pjCNKHLxngKg6QmRjYFMZn2a7KhP+4qtWuKS5FSbw6M5AjHBJejOQ4FeM
	 C35ProVWnw57mEI/wgZ9xk3uuKWzHMErz/GRDiHbOPO6UVX/J3v9oud+9YoEx422fqsz5
	 2Wb1P0MLnVvZa9jTH3O8FWEd5uGXsoh132TZ418H10CX0kedRYNJXOFAFyt1/N+2tNMB3
	 +zIy2A22/oQWDCLxu48CZBGuCVJqLt9akNoSbyoKemq4uYtb/avmPQRj3Zb2BvHAKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854162;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=z7R/x3obZheX6No5YlHHGJmKCFIfKWyQvFZ/JEk/pSw=;
	b=AuvivFiJCHVxVHPtNKW+fS36srX7eye5Z5XijwGSVRIk/fkmI+b6HYhlWfBuEs7Cnv3p
	 sxZHqFUiQYrXvWuZ/D92/WUWK//yy9WUYkCQq1jTws++usub5uxHhPjWCq+8UD+f0zUXu
	 zzYlNtwZOBVldzUDxwis8W5A+32/cAVFPY4MH7ZxCvN+xcKRlnkSKeMYmgNWlORHD6g4r
	 oRMuLbw+6yIKu9Fj5QC3JmXvnp5lHjLJefrnnwkyQLX8thUzWtx3uB+/CHDHLZEb4Ure6
	 8p1JDsqP9GGtNdeV3kihJpAUHv8fBdoNAugkYr0tUt1CM7vJECSv6DbYm0t60WI1asg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KhiXoMh8;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078DC606A31A;
	Mon, 21 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KhiXoMh8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854162; x=1829390162;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=z7R/x3obZheX6No5YlHHGJmKCFIfKWyQvFZ/JEk/pSw=;
  b=KhiXoMh8j/AyjnZ6XyTgKcRoc5Lt5hPusIpFm+eqBLx9gb2CCZmFu1cv
   yemt3BLkks/8oomSPgA8KfeeOfqn9FYJZls9XMirqcQ+ltMUqAtCv61Hu
   bRIlObNuHApVyyjZFkiqRm8jCI9KNGsNZefvD/+YflvW/f896HC95kcjf
   v5m/q6o2VujgoZ4g8E0EcHspQ5MEXYiEu8m8TTqydJ6EkoUX8/Tfx/WGO
   jj3Iaj94IkBQ1Bc9p6UZRGkKxk/WOJWz5ytqUsFaK2KE3usHzSwQllcv5
   gOmtesajMIeZx+Mj1D6MGYVFpINgTackmaikdm8Bi9T915cjkeO1HEFtV
   w==;
X-CSE-ConnectionGUID: ATWL0XiaS0mh1CTuI1ICAw==
X-CSE-MsgGUID: AhOnGOP2TiCF5BLEXHRz7Q==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37547585"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:55:59 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:31895]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 50198270-eff8-40e2-b574-0c0dbefa3f54; Mon, 21 Dec 2026 11:55:58 +0000 (UTC)
X-Farcaster-Flow-ID: 50198270-eff8-40e2-b574-0c0dbefa3f54
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:55:58 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:55:57 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Bjoern Doebel <doebel@amazon.de>, "David S.
 Miller" <davem@davemloft.net>
Subject: [PATCH 6.6.y 0/6] Backport of the pagecache folio refcount limit series to 6.6.y
Date: Mon, 21 Dec 2026 11:55:38 +0000
Message-ID: <20261221115544.3245732-1-doebel@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi,

this backports the remaining pieces of the pagecache folio/page refcount
limit series (David Hildenbrand) to linux-6.6.y, completing the series
for this tree. 6.6.y already carries "mm/mmu_gather: flush pending
references early before the folio limit" and "net: skbuff: limit folio
refcount when splicing pages into skbs" in-tree, and 6.6.166 released
"net: splice: Drop unused @pipe" and "net: skbuff: limit folio refcount
when splicing from sockets".

The series prevents folio refcount (and mapcount) overflows with large
pagecache folios. The missing pieces for 6.6.y are the mapping/GUP/splice
mm legs and the skb copy/rearrange legs:

  mm: limit pagecache folio refcount when mapping pages
  filemap: Add folio_next_pos()                    [ prerequisite ]
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags

The net patches follow the rollback convention of Sasha Levin's queued
6.12.y backport of the copying patch (ee5c8fcd0263): plain
try_get_page() acquisition with plain-release rollbacks
(__skb_frag_unref(..., false)) - the extra references do not own
page-pool recycling, so they must not be released through the
pp_recycle path.

Testing: every commit compiles warning-free on its own with
CONFIG_WERROR; the series was boot-tested natively on EC2: driving a
folio's refcount towards the limit gets capped at FOLIO_REF_COUNT_LIMIT
(SIGBUS plus the ratelimited "reached refcount limit" warning). The skb
copy/rearrange paths were exercised under load
(AF_PACKET trimmed clones); no reference-count regression was observed
there, though those runs stayed on the healthy-refcount path and did
not hit the new rollback paths at the limit.

David: patch 1 ("mm: limit pagecache folio refcount when mapping pages")
is not a pure cherry-pick - the checks move into 6.6's pre-batching
copy_present_pte() and pre-is_cow finish_fault() forms, as described in
its backport note. I'd specifically appreciate your review of that one.
Patches 5 and 6 also change the rollback release semantics (plain page
references instead of the pp_recycle-forwarding skb_frag_unref()),
matching the 6.12.y backport convention; the rest are mechanical.

David Hildenbrand (Arm) (5):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags

Matthew Wilcox (Oracle) (1):
  filemap: Add folio_next_pos()

---
 fs/fuse/dev.c           |    4 +-
 fs/ocfs2/alloc.c        |    2 +-
 include/linux/mm.h      |   88 ++++++++++++++++-
 include/linux/pagemap.h |   11 ++
 include/linux/skbuff.h  |   43 ++++++++++
 mm/filemap.c            |   29 +++---
 mm/gup.c                |   28 +++--
 mm/huge_memory.c        |   11 ++
 mm/internal.h           |    4 +-
 mm/memory.c             |   31 ++++-
 mm/migrate.c            |   12 ++
 mm/shmem.c              |    7 +-
 mm/swap.c               |   26 ++++
 mm/userfaultfd.c        |    4 +
 net/core/skbuff.c       |   70 +++++++++---
 net/ipv4/tcp_output.c   |    8 +-
 16 files changed, 311 insertions(+), 67 deletions(-)

--
2.48.1

