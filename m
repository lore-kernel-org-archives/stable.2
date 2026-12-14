Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279443;
	b=Ewj2cFNjfSAzeJeKucPciHALhdg9ezSKED/GkQT+GxPTkS/aE4cNXmmcEYyDmKg0Iiw3
	 4W6W41U6S2OOZMHgbteRoASKUce92pK+EXSqYtaWOv5GTt2NCgHSP1kg977NFGg7VvFKC
	 7X3kXrght78Eoz3BLgvAVLKaYgPLDktgRLbz3Wsaj8cXrIdw05tN95X8fMUbBY8/F6FPg
	 YXst5+GYQ6fDu88WJGzUtpTeiJXNnj+6c/fNdEFvbLwBjP6tVA3w22B31kL2APXcxK77u
	 ET9l7ZdiyJugRWsiVC4XtpSp29j8zH6YNQE9vWcKDgYH+x/xDpWs42tH3FER0ZaG04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279443;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=MJij+bA657rGzbt0yea+mekZiu2tgd0PLx0AY34hunA=;
	b=Pz9eFVhjVLiCUgMVZn42YS986fWBiygyAxXveVu8iqVdRKSB1ExrJdj+Rpxs9cC/wMzq
	 BpBueIAIPJM7cFkY2mHp1jqbu6HEEHNZPkFOgwyjl/VoSKZiOxyNJ2bT80ozh6CXf2WAW
	 Xq/gxBw2LqWZO7papdRLNINzvWREyP0kmL0xAGlKxVyC5j9PH9jRR04LmRRNyAEe8oNfW
	 h15mnj5p8HB2FSqAZQu2mJfUBKRtT6p4HRoUh+5EU55GdH9p6O18KjNtKh/XkLSvcOjqC
	 soR+E8me6cvj1CAUyqeK60TZSrrTzR6pKcVEZ2H+k+FXK1U+EIHvz+OGhm2oTFzIigg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=V6LfN095;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2727606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2727606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=V6LfN095
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=MJij+bA657rGzbt0yea+mekZiu2tgd0PLx0AY34hunA=; t=1797279442; x=2112639442; 
	b=V6LfN095NrGzo/Lmfs0oU2mOzZS6FXYNf+hnomLG+GW5BDzwfYcq1p1hTcTcDRcYtydtkX8RZbt
	aDiIkoYtit9ZMJ8sWxt70FCpDaQYtLp34Xw5erRAJPjGv+kYsYN8Uld+j6BQC8MqCl3R64OoJLIhl
	1N0xDjHLMVOokFeHHfMxDwUlXZyUYFZ/vZodjwlkfDLNVL8vRQozJAzKf6l1RnseZiBSzKLFculWT
	85QS3myjfF2nCjk9CRsWBv1EaMUyU0N1YYFnVjwDfAGCbBv46sqZb87OUN79B1I0YLpxqu4nbcanI
	UGZaJ+tLyRcSVR8p/hrQIyWr0RrlRUR9oqEw==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=[127.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xdCTt-000000062yl-32mm;
	Mon, 14 Dec 2026 21:17:10 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Date: Mon, 14 Dec 2026 17:15:30 -0300
Subject: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
X-B4-Tracking: v=1; b=H4sIAG9OIGsC/5WOQQ6DIBQFr2JYlwao1dhV79EYgvDR31AxgNrGe
 PeqPUGXk0zevIVECAiR3LKFBJgwou83EKeM6E71LVA0GxPBRMEFq+grdYP0wUCIsgHnZxlnNVh
 0ILUbY4JAweTFlZnyUuQ52YaGABbfR+RR/ziOzRN02pd3o8OYfPgcLya+e38FJ04ZZZWyFRdlI
 6y5Y6scqrP2L1Kv6/oFFvcETOcAAAA=
X-Change-ID: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644
To: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>, 
 Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com, 
 stable@vger.kernel.org, Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
X-Mailer: b4 0.17-dev-04696

On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
to swapin a huge page would try to allocate a swap cache folio larger
than a cluster, which is not allowed.

That would trigger a WARNING like the one below and an unresolved fault
that will loop until the process is killed.

[   51.828467] ------------[ cut here ]------------
[   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
[   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
[   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
[   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
[   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
[   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
[   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
[   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
[   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
[   51.832762] Call Trace:
[   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
[   51.832762]  swapin_sync+0x5b/0xc0
[   51.832762]  do_swap_page+0x223/0x12f0
[   51.832762]  ? madvise_do_behavior+0x190/0x4f0
[   51.832762]  ? folio_add_lru_vma+0x2d/0x70
[   51.832762]  handle_mm_fault+0x790/0x16c0
[   51.832762]  exc_page_fault+0x35d/0x7b0
[   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
[   51.832762]  ? __common_interrupt+0x44/0xd0
[   51.832762]  ? doublefault_shim+0x160/0x160
[   51.832762]  handle_exception+0x12f/0x12f
[   51.832762] EIP: 0x4f2278
[   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
[   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
[   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
[   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
[   51.836781]  ? doublefault_shim+0x160/0x160
[   51.836781] ---[ end trace 0000000000000000 ]---
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF

As large folio swapout on such systems will be split into 0-order
folios, and those will rarely lead to aligned contiguous slots being
used, such mTHP swapins will rarely happen. That means that checks for
such alignments will also waste CPU time, so just not try to attempt
such large swapins in those systems.

Running thp_swap_allocater_test shows no such large swapins happen. That
is due to the splitting of folios leading to a reverse order swapout of
the 0-order folios. But even with that fixed, large order swapins rarely
happen.

Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
Cc: stable@vger.kernel.org
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
Changes in v2:
- Do not defensively fall back in __swap_cache_alloc_folio.
- Instead of masking orders to up to SWAPFILE_CLUSTER size, do not
  support any large folio swapin on non-THP_SWAP platforms, as suggested
  by Barry Song.
- Link to v1: https://patch.msgid.link/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..312d488d8214 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4903,6 +4903,9 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	pte_t *pte;
 	int order;
 
+	if (!IS_ENABLED(CONFIG_THP_SWAP))
+		return 0;
+
 	/*
 	 * If uffd is active for the vma we need per-page fault fidelity to
 	 * maintain the uffd semantics.

---
base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
change-id: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644

Best regards,
--  
Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

