Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735745;
	b=fQRkTU2gFu7VkwT41s+A64Ge5flSDNP40nBAEPB7ALKwcrNWaK2NCxwSDBds+SwOXCxj
	 PTWfHRgc3Bsj86gkfeh5SU9aKHgpbgbInlE0TON3LZY5NxH2NWSFT/ha4OGGHAcv1TugI
	 tZfguW86H3cB6eRfZQgH+Bt0IvTLZiCh9yy3+lmKyRBtJTF3h3ElVBhQyhTHeB/6YZUa+
	 CLksohEhMoBEZopzIVd2ltt6i6vjicf/Hau2X9Qbt8w3hfNuNETgNgCoWV+bPAbfj4+0h
	 lcz/6G1pyoaXFzgKgjbP5f23ym31ov90+ZqYQEYAvCveNg0pTT7Adkawk1kZ0miawUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rEJQo9AGwbnwc4fTYvLZf33Bw1/amaKwWT4vIoM8HGU=;
	b=UqeQz3WiC1TcvZeysPzp+TY08Abx9k7we1ArYGX2aGpzgtqDn/wfkGEOa40AFt4EZZwD
	 r8PQhLD9T9smg6tppv++nki1Nw0dTDT2oN38Abo9U7iLR7RXk9JoruDQLegP5jUEmoWqA
	 Oj33TmnwRCwNckHCxXCR28QgS08hnLHkwmfQDaqzifj+QVfP4zX768ln5eExgB6mUrblw
	 H87eFwwPh69xwgrRLXJCpZm9uEceX8duIHOYi0fIpwsqPgMMHRWUU3b/S9P2X6pep0PyS
	 hkbZN37GqdrT8elIZlT5pTKDm4ZN27vCllW/a57WjvURrHpp3qXbIRie0aCkIpGIurQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cQmwuA7e;
	arc=none smtp.remote-ip=95.215.58.7
Received: from mta1.migadu.com (out-7.mta1.migadu.com [95.215.58.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3657606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3657606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cQmwuA7e
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Rb1lAaYsW9rnJ0SyiXcY2DZtqCSTwJlV/6VfUz+Y6C4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796735742; v=1; x=1797340542;
 b=cQmwuA7eZW1fe7F7DHvLRxsebpWLeF86YvmJIpxq2y94bsTMyCXHc0QagKMNCX22FADlg7/J
 Qj/vp+c4THvsct67QCUr1ovtydF5f1u10s2hweIwNs2LE+hEq/UmZPA2nWmWeYqM2V8SRgL+PBP
 DwChpz0Yl0si/wBAUa/F0nOI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 95be927b6368054a;
	Tue, 08 Dec 2026 13:15:40 +0000
X-Mizu-Trace-ID: 95be927b6368054a
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 08 Dec 2026 21:15:18 +0800
Subject: [PATCH] mm/hugetlb: always wait for free_hpage_work in
 test_pages_isolated()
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
Message-Id: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE3S1k/EVcRCa+iIIG2JRNxds
 fwW713gyTF5qJMLHB3seV0iZJqAsd0yEnIfDUqoUipR4bA6tPtIYda4dcFYhUUmjajyQmckIYa
 bo4HPb9q0v/2uJzLhPcF9PxIbBdl2AAAA
X-Change-ID: 20261208-for-hugetlb-patch2-531c0845b3e1
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Ge Yang <yangge1116@126.com>
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, 
 Hongfu Li <lihongfu@kylinos.cn>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796735729; l=1614;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=hWpnaX0aXadIPko1fHmXagTCKyAdA2AMV47muc/y71w=;
 b=QVG+dHrt55jDBiPmEfheoQagPchfxZ7JjT4r9s+gcAq3qNqmxSNcSWqDKgE1HF9xnLOZmlNVG
 nSTyp20QRmYBG++VOdwbIEB6dibqQakQWoFfwvHBU9/OPxqeQ/ofaXg
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
when hpage_freelist is empty, but free_hpage_workfn() calls
llist_del_all() first, which leaves hpage_freelist empty, and only then
walks the detached chain, restoring the vmemmap and freeing each folio
with cond_resched() in between. The list gives no indication that the
work is still in progress: while the worker is walking the detached
chain, hpage_freelist stays empty and the folios are neither in the
hugetlb pool nor in the buddy allocator.

test_pages_isolated() can therefore run in that window, find
PageBuddy(page) == false for the folios that are still being freed,
and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
the memory is already free.

Flush unconditionally; flush_work() returns immediately when the work
is not queued or running.

Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
Cc: stable@vger.kernel.org
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/hugetlb.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..6264a0495a0d 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3058,9 +3058,6 @@ int replace_free_hugepage_folios(unsigned long start_pfn, unsigned long end_pfn)
 
 void wait_for_freed_hugetlb_folios(void)
 {
-	if (llist_empty(&hpage_freelist))
-		return;
-
 	flush_work(&free_hpage_work);
 }
 

---
base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
change-id: 20261208-for-hugetlb-patch2-531c0845b3e1

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

