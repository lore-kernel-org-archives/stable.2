Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126028;
	b=4KLPNx/afmIGP29m5JvOJNCInyUNtonqqzM0u9A8O3uA9s+VvxYL+wwULL/xyR8JVMJr
	 5Il8lEJBLskJ7MmKdGUrmC81/TPCl07mWXfHbHQt9HjKe7iyMQEuz3G0parzlLSQ8gWuJ
	 IUt7BS/oAYY62pPKWcYLPts+BAuu5gwreEvROfXJxr3paYY+Pgb5BV7VybvXP1IwBRuWg
	 EcuypiuqWs9pyxlzcN81YsV7VjIvjNhLdtuEZcWVPaKcYu5DgJax3Ede0E5rVZhTC4hyQ
	 vmDKmE8oEBRRnpryamvLrTR7SJcCGCp+/isNmrc2P5Tme1nHxqrK1vHu9tApCFMztMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
	b=QzZ9yUP4VYOjWrNDFjG12+cGBYPg20FIiRvrHtbuckIhl2gYY/4tD4H8mNa9LZSWiise
	 0RuLX/5fes02NIsy6irfl2Hy2m9C1lFCdlrWViQHOZ6a1v9m89Ew7BoAFmEZDR2A6mSO/
	 eBBwZrbu3iSiaSD8ms5QyNAew/q1X0oRiwgPiA6W8G1vnMJ3sJzIuQCW8e8HXXE9W9dyM
	 pcMJ7GqV/o4amn5yhCuZ983wy0LnZh/MaTH4fPKLg06SYTGBF2iH7CPbDe1aRvUai9Si4
	 /XRqWE/C6V4GGcRpZkrHxT13H8XMA865yyW6I7GjV+mf0xipiYuQiQ+uXd5Fl0XG+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8wmaCCW;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2E9606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2E9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8wmaCCW
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6633849f8f.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126026; x=1796730826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
        b=p8wmaCCW0x+97y9odsBwrFyZNICV52Prh5g6RHGEmECMnmFCoRG9NWYoFIX8/c/DfE
         KfmOke3gki3F/Zr61JwlW9l3kYfL2iPIpNX7rKYQVj2bUZIqIr17cKwMe87t1IoOp82P
         uKBrhB9s8L+DGAyvH0cKNkB8sI1sPR+NIPzr0t7oPB1TJF0L3RT4sSjA/57uKKOKIIZJ
         Dmeksur724rPi7PlpQ3HHqiUI2X0+ZUA82xgkFpuOtRmevMjLa9D4IvOVz2g34LZ28hW
         D8aYqalgWk50mHFQzSDSX+alSw7ml54kvDL9K7QD8be0jBaN250xeM2d1v+FrJGK0CWk
         kKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126026; x=1796730826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
        b=SjY86Vzhc75IO/mMJXpekjiGlgAYyEUbGWd8gWu2nfnFLhUhbKL3Q/f3nkJelqEd6b
         7VZTkAl+YdfhY6F+PmcMACZF55x70n2mEIoBuwwfmd546p7yP0ioJiBH4rkCjsJnCG3c
         4wy5p4dsPdJFfHvbMKZPk12POZ4foOMRSYUEIhRdZRkkDnggg40AEacSNEzG97M/nsVu
         x/+oRGSIPfhu5SszNFDSyvN1T6VXSZChWmegM+leiNDus7josemLsMvJkCdhGWaPEZsI
         wfPfylCPEVq+QqNgsopV9fxl0lryvCV679VRoi5miV/+0U+xvxx08XJH45OTx3VRIY2z
         mMrg==
X-Forwarded-Encrypted: i=1; AL+hErGMLnQsW4TNJFLyx8iWOzxZly86AoOf8gOW+y6jXvfGOtIJlJ/fq873jupkbKwEN+8FGvhsyq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pNO2q6NuSns9wRNqncRxMwN7eZlCRlUuj1rStukiALdTzB+kA
	r0MubLcBFGOmxGEULxdA4I/gsCCQ63REodmv8Lk4Ggn8siDJh/cPcqPn
X-Gm-Gg: AZFdTZdVCd5WknMg+UR/Z9v052TTksqNbsSp1koNaHDn9tLs9UHPuEWBVnth3n27nbU
	ZYj04DcZLtFSEvFaXFzZjG5ZwkDyCc4Q8bE0eZlsk1nenF9TXaf5PChQugC9jhQEPbKxrD5p/dT
	0ftYPmTDJbRU+tUXQzlRIHnfdVXZSSA1UL7+Wdh8A6hEc/aM4b+rPc3ogMIYB2qSRAj5GU34jJ6
	QhZS3Kji1e9JDnn+VIS8cg16SCda/1BVYnM+zoxiot9SsBA60I7Bx1pOxKQs6qddI6DSMrNrP/v
	tFkeCZOyHpzw/4ZvLeZXZWgV/wfcn8UwSd3rHfwuiA7qgyeB9QLZ7QLHWVGzxQa0ASbx9QtPiy7
	+kiFXFwpNpLUIfcM0LCAU9vZoiFAkQq6KIlh6YgcKEDzNI3od35FS9V5k/wXEvqlilK3kQEkOlR
	U3tgqvpDCLdoeHk6KUHy0pt4Kn28ktbdXwViiUzCUXTNnil+7KFWLSgXGVikkEJl9Pn0FpmMCmf
	9oYx3Ve4SMQGyRXaLnNKubGzGfFKno2ogZ0L5ZebA+LlJyXXSgYMNBupiN4hlVpDOEZ+xcdG62S
	fy8vB5jPR0d9U3+94xYkhnPVxHQ/0URUuqKoaZs4iflGyQ==
X-Received: by 2002:a05:6000:470c:b0:491:ed89:a38f with SMTP id ffacd0b85a97d-4abb04b0a94mr67958322f8f.23.1796126026283;
        Tue, 01 Dec 2026 03:53:46 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:45 -0800 (PST)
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
Subject: [PATCH v3 3/3] mm/memory: don't allocate in finish_fault() with the folio locked
Date: Tue,  1 Dec 2026 12:53:21 +0100
Message-ID: <20261201115332.88194-4-azpijr@gmail.com>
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

__do_fault() tries to avoid page table allocation in finish_fault() by
pre-allocating one if the PMD is empty.

However, it is no longer safe to assume that a page table found here
(thus avoiding pre-allocation) remains in place, since
retract_page_tables() no longer takes the mmap and VMA locks. If the
table is retracted, finish_fault() allocates one with the folio locked,
which can deadlock in reclaim.

If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
as we already do when pte_offset_map_lock() fails. The retry
preallocates the page table, so it only loops if the table is retracted
again every time.

Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- take Lorenzo's finish_fault() comment
- note at the __do_fault() preallocation that it is best-effort
  (Lorenzo)
- reword the changelog opener, mention the NOPAGE retry, drop the
  memcg v1 example (Lorenzo)

Changes in v2:
- return VM_FAULT_NOPAGE after trying do_set_pmd() (David)
- drop the ppc64 sentence, do_set_pmd() is handled on its own now

v2: https://lore.kernel.org/20261127091344.113688-4-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-3-azpijr@gmail.com

 mm/memory.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index aab038740a8c..4f4a11bca741 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5701,6 +5701,8 @@ static vm_fault_t __do_fault(struct vm_fault *vmf)
 	 *				folio_set_writeback(B)
 	 *				folio_unlock(B)
 	 *				# flush A, B to clear the writeback
+	 *
+	 * Best-effort: the page table can be retracted after this check.
 	 */
 	if (pmd_none(*vmf->pmd) && !vmf->prealloc_pte) {
 		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
@@ -5997,10 +5999,14 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 				return ret;
 		}
 
-		if (vmf->prealloc_pte)
-			pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
-		else if (unlikely(pte_alloc(vma->vm_mm, vmf->pmd)))
-			return VM_FAULT_OOM;
+		/*
+		 * Page table retraction can happen after we decided there was
+		 * no need to prealloc and the folio is locked, so to avoid
+		 * deadlock against concurrent reclaim, just retry the fault.
+		 */
+		if (!vmf->prealloc_pte)
+			return VM_FAULT_NOPAGE;
+		pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
 	}
 
 	nr_pages = folio_nr_pages(folio);
-- 
2.56.1

