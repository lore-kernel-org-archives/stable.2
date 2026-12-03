Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290078;
	b=d1yVG2lidkLkUG2XmlKMp8f3k6v5fvtO48yYm2wC93Jwwy3Q3uq0vB7aPkkhxf31sRJ8
	 j8CI9+aPIUw7yERTrke7GmBV7oD0GT75XP+ldqBBTzqmXtPedwoqFcBEqeRZQucOeD8yp
	 E+prpaysu4V9d16U27dETPt73zg/XlMJfgoG8keZ3wz2Wc+InA6IXFJWRwtL199aLkxns
	 kL/So89D0TePXTAuYyr0ZpFgg1xynTaHOalLfc/b3VbAQzlpbaNwT0qQjtoEOeO75VrQd
	 CYZ9dFmx5iUkycRv0k9tUdP7jkVL0MOBOwVjWgkQfbStSq1AVaNNyzGjyOarsiqe+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290078;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IaWQ6UvMKlGtHYLxw4WhLwPdOZ2DpLOIKDNfJdPvSyg=;
	b=PXQpYO/hMNCGx3MUTLCcRkMfnKbHI8oQib9VFzGIh4eHsH4JP0d6WZW7dqCJZ1UZDQFy
	 SYt2P/6dzbVo1FaBwqHeA6RvQ/lhNX5hO0v5s+YZqJi1FT4Hreb2PItZM5Atj3kqllodz
	 1j6f8XEEGHHpY/+oJnuLVG4EffEJNOg31tWiTY21uRF5b/rAuN8A3uk8uasorP6IZhSx7
	 tPxK1bbuKoiD4etnl8Uxs+L7kzUq7Rod+PuDZVHIUSOiQNxfxxWyF0Kp6nujctQ5meKWA
	 UC6/zm+fjyRH1sJ0QmxIirbMbSzOLjVCP8YjC5BYMIrHKSTW6ZUIop3N+JdYN2qyybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ctpUZunN;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693F3606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ctpUZunN
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hY+cpLNRROP83Gdlmw7cjlHDRXZFo9fka0OdZNa5PNQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290075; v=1; x=1796894875;
 b=ctpUZunNPmexpSI1VyDMUaSm8/5s2dQI01TCDfsa6pjXua2QZFwfuTlI47KcFixKkjPBMsnc
 8cwCBl/GezBaFiZTgIj5cq0BxYFUkFGhs5MsJKPSYRU0KcJRtf9qmAl6vF8doMM2EcrRXrIDOfH
 ixulQEE2y99UfRW8svB4Inwo=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 146f5cc8c8c1853c;
	Thu, 03 Dec 2026 09:27:55 +0000
X-Mizu-Trace-ID: 146f5cc8c8c1853c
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
Subject: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the origin mapping fails
Date: Thu,  3 Dec 2026 17:27:20 +0800
Message-Id: <20261203092728.157806-3-hao.ge@linux.dev>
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

kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
the origin pages. If the second mapping fails, the first one is left
mapped, and the callers do not roll it back. The next vmap of the
same metadata range hits the stale PTEs again and fails with a
WARN_ON() and -EBUSY in vmap_pages_pte_range().

Undo the shadow mapping on that error path and flush the cache and the
TLB for the shadow range.  The mapping may still be cached even though
nothing accessed it, and Documentation/core-api/cachetlb.rst requires
the cache flush to happen before the page table change and the TLB
flush after it.

Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()")
Cc: stable@vger.kernel.org
Suggested-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/kmsan/shadow.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
index fa2a403d87c2..1af03f83d2ea 100644
--- a/mm/kmsan/shadow.c
+++ b/mm/kmsan/shadow.c
@@ -343,6 +343,13 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
 					    o_pages, page_shift);
 	kmsan_leave_runtime();
 	if (mapped) {
+		/* Undo the shadow mapping set up above. */
+		flush_cache_vunmap(shadow_start, shadow_end);
+		kmsan_enter_runtime();
+		__vunmap_range_noflush(shadow_start, shadow_end,
+				       gfpflags_allow_blocking(gfp_mask));
+		kmsan_leave_runtime();
+		flush_tlb_kernel_range(shadow_start, shadow_end);
 		err = mapped;
 		goto ret;
 	}
-- 
2.25.1

