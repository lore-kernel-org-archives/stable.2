Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126021;
	b=knls8SEa2grZGpOJippATVqvzbfxNmuo5H0qhe14CaOl+N0XlHn9StapQWqqGyiZHj2L
	 qR6e+Ha7W0s/Wusv7qxoJRNjuiGKdF3uHU2UBstxvIH9cwVJMDS740ev6b8/zu5HE1rIw
	 AnoeZHUBqt/PaH8EuvppgWAHJUZ/M69LQMRcFb+IHIBcVYyl0mFkCvFW79A3PjJm/9V1M
	 bSGHeNUiE7a3wHi0L7l33wAUVaIWn9zD1uDZGsUeBakSLBDOWSr3t4k2Kgxb8ZUOhVs0Y
	 R1QWU+dVQ7M14BkQ//fDhAQK/B7I7c3hN+LBoJFnDbQFTbY2N9ay7zwbir2yB5V31vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
	b=jhnUJTnx3fTr5OzFVTcUEgc0owJLYTPOKAZTbHJ7ygvJsUxwrqaY0qj5oMvAHeyvNH0W
	 doBMUBZmyRLC9lCaHR0EYQ4ZGlgsam4yIevj7KyrvtJWozt5YuBnE+6XtYZf5GV/LfcJ1
	 sub2GUqNd8cw4TSn08pDpL7r6u17t7tbBzG204HlK34R3S3rUjZheXhZiqGBaJ6YLZCRt
	 zv0NJ5bLHlpwH5I7IReUlYSs/0OO2enIoq7SPnanm5FyEhG+7RoY/MBtIxTnotvIpYlcg
	 vgEgjdUtj6X7davKXo38eydV0XuO4ru9RbUEXL1F/qpzy8zCXC+J4XtiIsTTGRRo5aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1adlTja;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8406C606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8406C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1adlTja
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so6789474f8f.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126020; x=1796730820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
        b=k1adlTjaBe/MGDVnQr3pQhGob22Ew9rPOMONO8l73hktol5s7ycddNZh2xg01YDQLY
         4Y5wnTxKeVMa+Fk/AIBMuSKORrGFC8PBtaQp8y2zfa7+eCSklt3mu0oa/oQu4MEdqmcF
         hsaveKeMY8cCOAGSoR2Ue+Ev/vkULr/T7FjHteSBA/UpbYIJV+U7z61Vx6RNPDEJm2P6
         Fj69wQ8TGOfct2GDmNJtdXdzuL+bprkDHH/mamJXvvjtJrhf/TZQay1CANDVV2s/o27R
         5zWYUxyFZTIJiCnlm+EWRt9i92qVJZ2pjDG/VxBnF7i6YsTMzM1KU/LCy6ASbC7HcfaY
         krWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126020; x=1796730820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
        b=zgSN4ZXrqeKd1PmwhZcKPbdbKrUcGebuv2umESLHIrKy2GiKxamGjNmV9AplUAmZO6
         lpy13zI9QU6hTAbBJ5YvVwvWfDC94QuCLObRhgNGRVVFUfb/SrKdF9LdlMOawH15BDuS
         AQRO8XUApKBbdmuxo6GWtVBzpgSfv5ZJbFM7BrSWc44eDXj/qowrlyIaULtl5JI1P1Jk
         CTpFZl010h5Dux7I21/vGf2t1BKd+V7k2Zg+nAE0QUJn8G3k2PM6ILteM/uSguG9/RCx
         JBPAi54o9gxD16KuWsr+YbHtzbR1bIdWFAaurco6+SGJsgCDDdBh2EE0sbeabyEHnjRz
         hiMg==
X-Forwarded-Encrypted: i=1; AL+hErFxOrM8QK4E6dCI/GfhIGVHqsdLjURUBNa2G2DItRgp4cbLNf2S5qjzLt/wYRYgdDLNLOTxgwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HDn/SR2WMlDDXbV06YyNNwLzIco08Wvp/Cz7f0W+lbVI9MPii
	feIKtmw9Deof0Kyr4JzopP00amtcJApxA5jfDaAgmdvKs5CUyBx7ssYZ
X-Gm-Gg: AZFdTZdKBdqZ1WPDOXHUDFZ+a32/C5LUTcgz+oXP57SqdAF6Vr/cGmwl8qHZYhLalh8
	2tfn9G0REDMYHXMm410Br72XTCHIyOY7fuy0FGs6FznmhW3lFhCbiXJPilOkuekDWz0i9r43jf2
	r+WczTFTE3Q/m/7lIwHI98xQgAQXBa9ykFZgmJqk0bc7nbxXlNoJUFvBmHQ0pPbd2tvNviY6B00
	6b8kZltFpS+Us7VzZ/KcKK4SvcpIEn32C8Y6qQ0Ep0ORib5wOCbglGH+dzeTyWqBDJnp9FdH9R0
	XlTsIo5LcmqS8cnPg36LgRwHxBx1kKmRYxPinTfxx2eHlrkbRv1b7yM/oaIpAg4dOMcDVCP57Dk
	dG5aazdqEN5Rkf9zwPPZlYx2l5TmrLkTL1ndUlIGb+5e7HM2+5r/bVgbgksACSAYB9dnOwsbvo3
	1cev1HR4m/gm/AGWm/2jbDQVswWWFr0EcZGcASJZQ5S2DA8j29DwhGHdiVMDx09WQ409Rzpl6QX
	9va2WEEhs7gf69er7wIO0CDXmaSP0KNQQCX6cL2ENOkptnbPTE4zUk5i9VSg70SZMeWWu0OAMA0
	3lFW65/I+fOhRz7ew9cbYyCl0gSIQJNnlrZrRr9/dQZ71VY=
X-Received: by 2002:a05:6000:310b:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4b76dcbea9emr50731543f8f.21.1796126019813;
        Tue, 01 Dec 2026 03:53:39 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:39 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
Date: Tue,  1 Dec 2026 12:53:19 +0100
Message-ID: <20261201115332.88194-2-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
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

ppc64 allocates a page table in do_set_pmd() when it's not preallocated
while callers of it hold the folio lock, e.g. set_huge_pmd() and
finish_fault() (under certain circumstances).

Allocating with __GFP_FS while holding a folio lock can deadlock in
reclaim, for example the memcg reclaim deadlock on cgroup v1 described
in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
writeback").

pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
scope.

Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- rename nofs_flags to flags, one-line comment (Lorenzo)
- shorter changelog opener (Lorenzo)

Changes in v2:
- new, replaces v1 3/4 "mm/memory: never allocate a page table in
  do_set_pmd()" (David)

v2: https://lore.kernel.org/20261127091344.113688-2-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-4-azpijr@gmail.com

 mm/memory.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index dfa307a9228c..aab038740a8c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5806,9 +5806,14 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	 * related to pte entry. Use the preallocated table for that.
 	 */
 	if (arch_needs_pgtable_deposit() && !vmf->prealloc_pte) {
+		unsigned int flags;
+
 		if (!may_alloc)
 			return VM_FAULT_FALLBACK;
+		/* Folio is locked, so avoid deadlock against concurrent reclaim */
+		flags = memalloc_nofs_save();
 		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
+		memalloc_nofs_restore(flags);
 		if (!vmf->prealloc_pte)
 			return VM_FAULT_OOM;
 		pgtable_allocated = true;
-- 
2.56.1

