Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290096;
	b=vLijJMc9tin7icRgvseM6NeLcRUEYvSQ2r5EfsRs+opgWQS/DB/2Yu3fEB8gf307fDq/
	 vu2CxDIdA7InrWXuQErQm9kuPUO8ovwcgXpIXQ6DZAJGZrJrqbVVN0FjEp0MpRF+QHwiC
	 quoKVLazh3tRAmjeVj6cbWLqkKlBp6ZU/tZx8AEsuVex5WhRiL37CbCI8XfAAKxSJiuyF
	 AY4j81JyrYk503Oei+GCv6+jXj4SIN7bwrkzV3o8F7EFqeoW0iEid8Ds95/H8POiDz0K2
	 1/RfaDvKGck65FRpUH9tWGZ+zfj2EV4FZaBbiaGKYbQ5ALfeHuIk4GYzQk8bgO0B0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c6z9y/Uu495dUH4Seu/yH7OVZUElTKrEJittW0MbP94=;
	b=skboku/GE17PtMsWQ9V3aCG8UI+0nrfkJIQkAFxxzaPUa5FOtkW/iXc3G2PVzX8G4vmX
	 oNSEq9FjsfrXplB5+xpVQ+n+JCrU4u1Wumr8MUAjc8GlNp27I1qb7XvHEJDPF6vcWvOtU
	 sulX9uLKN+twphDLv7On7OkpuAGnBlatb/GDP2fdfSiUkc8rnbI0+PINNNvk6qHYv7uF5
	 o52FurczD6KiMF8Wd+QusSrZwemABmX8wgwHJ2iPOzgO1mizK82M23juzoHx69LTSwBzg
	 +Ms6N61YZYEJOxCzSotWIoPbntEqqh7LC7yTx4Kp2tjA4eBpu1jEuNsQSw0znz/kgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHtDdnIe;
	arc=none smtp.remote-ip=95.215.58.42
Received: from mta1.migadu.com (out-42.mta1.migadu.com [95.215.58.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B543D606A332
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B543D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHtDdnIe
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zCB383SIU49NkQWBJhHsyh4y4zp9ly+oRh9MGFOI39E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290093; v=1; x=1796894893;
 b=cHtDdnIeKxl/x/+dhbdoU/xNr2SyfXvYFN1zXKgb0ybo/l1lCX5Aifg91up2NK+flvSmEAw1
 TOwSVw3kcn51bqBnw/O/8UnfLQKe8FOB7DHCEKZwaaOuVwg+D7+EZmuPno7axMNThVZHEQPAubi
 BABU1Bp3lwCIKPJIqQ8ucilw=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6551159961790406;
	Thu, 03 Dec 2026 09:28:13 +0000
X-Mizu-Trace-ID: 6551159961790406
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
Date: Thu,  3 Dec 2026 17:27:22 +0800
Message-Id: <20261203092728.157806-5-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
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

kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
error cleanup of kmsan_ioremap_page_range() all call
flush_cache_vmap() after the page tables were cleared.
Documentation/core-api/cachetlb.rst is explicit about the order.

    6) void flush_cache_vmap(unsigned long start, unsigned long end)
       void flush_cache_vunmap(unsigned long start, unsigned long end)

       The first of these two routines is invoked after vmap_range()
       has installed the page table entries.  The second is invoked
       before vunmap_range() deletes the page table entries.

Switch the teardown paths to flush_cache_vunmap() before clearing
the PTEs, and before the metadata pages are freed: a dirty cache line of
a freed page may be written back after the page has been handed out to
somebody else. The iounmap side does the flush inside
kmsan_iounmap_pages(). The successful install path of
kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
after the install.

Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/kmsan/hooks.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index 69008b085658..f2d6a598ad3c 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -139,12 +139,12 @@ static unsigned long vmalloc_origin(unsigned long addr)
 void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 				bool can_resched)
 {
+	flush_cache_vunmap(vmalloc_shadow(start), vmalloc_shadow(end));
+	flush_cache_vunmap(vmalloc_origin(start), vmalloc_origin(end));
 	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
 			       can_resched);
 	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
 			       can_resched);
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 }
 
 #define KMSAN_IOREMAP_META_ORDER 1
@@ -162,6 +162,10 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 	nr = (end - start) / PAGE_SIZE;
 	v_shadow = shadow_start;
 	v_origin = origin_start;
+
+	flush_cache_vunmap(shadow_start, shadow_end);
+	flush_cache_vunmap(origin_start, origin_end);
+
 	for (int i = 0; i < nr;
 	     i++, v_shadow += PAGE_SIZE, v_origin += PAGE_SIZE) {
 		shadow = kmsan_vmalloc_to_page_or_null((void *)v_shadow);
@@ -171,6 +175,7 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 		if (origin)
 			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
 	}
+
 	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
 	__vunmap_range_noflush(shadow_start, shadow_end, true);
 	__vunmap_range_noflush(origin_start, origin_end, true);
@@ -235,9 +240,10 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 
 		if (mapped_end > start)
 			kmsan_iounmap_pages(start, mapped_end);
+	} else {
+		flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
+		flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	}
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	kmsan_leave_runtime();
 	return err;
 }
@@ -249,8 +255,6 @@ void kmsan_iounmap_page_range(unsigned long start, unsigned long end)
 
 	kmsan_enter_runtime();
 	kmsan_iounmap_pages(start, end);
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	kmsan_leave_runtime();
 }
 
-- 
2.25.1

