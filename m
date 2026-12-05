Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440539;
	b=GFZqqIM6Crdra+RQFdFZGq1buLyfmZ6X7W4I6y2/vUHrlklpaNh2bVZOVm6kGu8Js/oc
	 /o+TpuZ66vEcKfn3ej7bTsoI4BpR6+x2f/XTDzRBQqEZ+oNbCE5h5CSQKxLyAVqMvyMr9
	 4oSIIJk8cjtZt7dAYavFv9kNh4xpReGFAI6XgNKxnXHKKIRqisQlRTmJClk2+oencnbH4
	 eUaadenCqSZ8+JtS0Lyd9W0pVhaXW4D2XMtApKTZYovuRyfL7E/t/GRnaMb5HOB4/FZ5S
	 FEhGveOBBP/FL9hfOCm7ifGJH4m+7xjnA2FV5CT6A1sYP6Eexz3EgnyXS6xPYDuXsbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440539;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=f6JAQc7eR1oekkBORFQ4H2Ek26Img2lYHvmKeLYmV1Y=;
	b=TV9GHdUIxWi850j9znT5pCZh/z2peEF2bJB4ats2z/CN/p2RKQ0g2C4LibU/9ecmquTh
	 ld2+RrYRTgnAv4RQrcbpZjKmhKL0B/296IZfyUhmA4Q/lPovU9wvpAe4WRlPlHieLk7bV
	 NsUtw7Q9ZkoPITlmTImzQ+y1xcJttS6ueGZ7Q5+t9GJ2NQCpumrXmMem6FD0NtsW7OcKe
	 K3QgDTMyj0LH65/F80GFHScrjGF8atOsc4jSA+Y16MLOPeivoGlD6gVUQjFyepxlWhuLM
	 CO6GeQw9xOhfrlrg36CEpnj8PBteMNMkcGh9RE58f+TcsCJ93oDZNtxGFafH/eO03SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="PpZ/JZP/";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D15E606A322;
	Sat,  5 Dec 2026 03:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D15E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PpZ/JZP/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=f6
	JAQc7eR1oekkBORFQ4H2Ek26Img2lYHvmKeLYmV1Y=; b=PpZ/JZP/i37pYdjBGF
	u50yHxStMitYxIUC8m33vfRjUD0Iaedmh/3Pprix8iXl6eU4vSTIM/LLQGCgdXR5
	R1yFiIRJnCoJmcCnd3McdfP+CgTVDjVMrT8YeQ0JiuvUJ6q5iuBAnbOlzBdmYxEw
	MSTXkYmxmhAl7qtcZO11tNj6s=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnL6asgRNr5uvRMA--.3510S2;
	Sat, 05 Dec 2026 11:14:52 +0800 (CST)
From: albin_yang@163.com
To: akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com
Cc: nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	albin_yang@163.com,
	albinwyang@tencent.com,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Sat,  5 Dec 2026 11:14:49 +0800
Message-ID: <20261205031449.319131-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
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
X-CM-TRANSID:_____wDnL6asgRNr5uvRMA--.3510S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4fAryDCFy5Zw47JF13urg_yoW5tw1kpr
	s0gas0kw4UWrySkw4Uur4xWryrW3ykAa15Jr4UGw4avw17Gr13JrZIk342qryUKrZ3GFZ8
	WF4qq3srAFWjkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRdwI3UUUUU=
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbC7w4rzWsTga4EFAAA3A

From: Wei Yang <albinwyang@tencent.com>

swap_sync_discard() walks swap_active_head and, for every device, drops
and re-takes the global swap_lock and does a get/put_swap_device()
round trip.  A device without SWP_PAGE_DISCARD can never make this
function return true, because swap_do_scheduled_discard() is only
reached under that flag.  For such devices all of that work is pure
overhead.

Skip them without dropping swap_lock.  A skipped device cannot affect
ret or any global state, so folio_alloc_swap() behaves identically.
Holding the lock keeps 'next' on the list (plist_del() takes the same
lock), so the plist_node_empty() re-check below is unnecessary here;
visited devices still unlock/relock and re-validate as before.
The inner check after spin_unlock() is redundant, so drop it as well.

We backported the upstream swap sync-discard changes into our 6.6-based
kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
spinning on swap_lock here, with 25 active devices and none carrying
SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
tags.

With swap full, each failed folio_alloc_swap() on an order-0,
non-swapcache folio walks all N devices, costing 1+N+N+1 global
swap_lock operations plus N get/put round trips.  The walk is over
swap_active_head, so an empty avail list no longer lets it exit early.
The same code is present in current mainline.

Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
100% full), unpatched vs patched:

  folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
  allocations in 30s         916,734   ->  6,216,609  (6.8x)
  per-page                   30.2 us   ->  4.0 us     (7.6x)
  spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)

The per-allocation cost used to grow linearly with the device count
and is now independent of it.

Semantics are unchanged: swap stayed 100% full in both runs, so
allocation outcomes were identical, and swap_do_scheduled_discard()
had 0 hits.  A separate test with 25 no-flag devices plus one enabled
with --discard=pages confirmed that flag-bearing devices still take
the original path: swap_do_scheduled_discard() was called once per
folio_alloc_swap() call, with no hung tasks or regression.

Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Yang <albinwyang@tencent.com>
---
Changes in v3:
  - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)

v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com

 mm/swapfile.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 226230dda0aa..89abc9e09b27 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
 	spin_lock(&swap_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
+		if (!(si->flags & SWP_PAGE_DISCARD))
+			continue;
 		spin_unlock(&swap_lock);
 		if (get_swap_device_info(si)) {
-			if (si->flags & SWP_PAGE_DISCARD)
-				ret = swap_do_scheduled_discard(si);
+			ret = swap_do_scheduled_discard(si);
 			put_swap_device(si);
 		}
 		if (ret)
-- 
2.43.7

