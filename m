Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942031;
	b=jm3Lq31Yx/3vK1NKuYpHD7wVFL1idB+A2qir6Poes+EJITcrJlSIGwWReDm4Zp8fmJIL
	 iO0cmB+AND94ZKpsn1298MSed3LcNnkCa3C83pGjHxqzKOJ+jXkI1zPtfnY9aV33MVlkp
	 87SH3Tb9P+e6xOOWhS0sd3gpNqZkxvRwS85Cs0jkJ+EYY5VAleiJ3bB7gkyG+w4s12oqs
	 LS3ncTHDacEVsubhrOcg9i2PBMh3rMKS965yFMQWbdVROcJr8VqQ8yBqraE1VEXUHVP68
	 jGp9cf2TQNLH2AT+zIlhotUVU/3OjgCcTcPNtLc0C9DSJ3fmujgbhjroTUj9sOJ1luw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942031;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JXQCGOKoA0JXpRFkaDHMMO9GMStgBejm41NGOMt511s=;
	b=2G1ih2aLY8ev/bUcTxKQl4MAYqC++UKNK23xb7txEZ/K9ryIa1879fWqWE6KmkGOnUbt
	 CG0SkRZcQgkGEMTgCS5owMPCLIw485z3iiLL8Q1kuT7Cvo92kpnF89IlOuQOklc0AYXFB
	 mcNos/vEYNuva6jL25l994RmFsIJIgzMS2jhRL8kuErUyX1ZkO7Q22Z5Il/R2sn4CHmb9
	 0H2+eTs4RI9xbKVdvR7ueS270p+fpOvn9yMaBBkLlz1SDjw7XYy1KFab0szz34GRS5ihG
	 /Xlb+L3V7INT7YfvnLFnZgYFcb49mEUa4E4O9Dgw1CrZvVDnS5ZtXok6OUPRVzI4Q0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHrFktGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E721606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 08:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHrFktGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BF261F000C1;
	Sun, 29 Nov 2026 08:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795942031;
	bh=JXQCGOKoA0JXpRFkaDHMMO9GMStgBejm41NGOMt511s=;
	h=From:Date:Subject:To:Cc;
	b=gHrFktGMLhu/aegoV7R9FRyTdhcJph9g1+kdMyYN/AWOFZRtlB8rOjzh8bgbG0Xcr
	 6V1oy9O08ucnkgo9BFNvRlBZk1ihUBL+KMdXs/wp7ur9yxvs88VCgtjZKGE5QpRKmd
	 h3AzdJymGbwjoR+zLyDw8Q3A7rqlMKeMWP+vSEHvjZ6SayXKdz/K/1uQP3EyYK3j+w
	 7I78/sGYxXWIF3bS3ADypA/E4mSmXU4mwxEHU/OujBMqBaYPIytireaOaB9/BMwuqd
	 pDUSYg83KexBHmPQKY9tHXiraCfIwjYsXgdcMAfyBunqFmQK7leyPt/tyRjl5AeQdm
	 1sekeZhB8zJRg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 09:47:02 +0100
Subject: [PATCH] mm/hmm: refuse secretmem VMAs in hmm_range_fault()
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
Message-Id: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf91Ak2jVXKUUsdPRjpBaMlWE0
 ruLunybt8KkqBgSrSjyUtPHhES+IvB4mW7idEAihDo03oeTG3M+m3CRJUt28RiZ42HX+H2PijA
 Xuer797Xd3/bs78LLN8G2fQCrWTwXcQAAAA==
X-Change-ID: 20261129-hmm_secretmem-383cc374615b
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Hagen Paul Pfeifer <hagen@jauu.net>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>, 
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2226; i=david@kernel.org;
 h=from:subject:message-id; bh=nKr7ua0F3bzyGpp06jnn06Ie860xLlEbQr4fivrE7go=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5n3Xa+jKdV3Y2nzZnbXTEkke3mfy0mLvznrL0VO9pO
 ftu2p2IjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACaSP5vhfxTzjJ1GTj2+jw9M
 FdzIvLWB71NB2oS9ezrmZiSa8IWsv8DIsC23WHDHmkmfneqv3JiqqXSy2yvRbfLpJRtrVmyfl7N
 gAzMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

secretmem folios are removed from the directmap. GUP refuses secretmem
VMAs for that reason, but hmm_range_fault() hands out secretmem folios
to drivers.

Consequently, drivers that are not aware of this might access these
folios through the directmap, resulting in a kernel page fault. For
example, the rxe ODP code accesses the folios through kmap_local_page()
when copying data or performing atomic operations on a memory region.

Let's fix it by refusing secretmem VMAs in hmm_range_fault(), just like
GUP does.

This has low urgency, as it requires registering secretmem with a driver
that uses hmm_range_fault(), such as rxe ODP.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description and comment ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
On top of akpm/mm-unstable.
---
 mm/hmm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 6b9def3c06879..12e2033604d27 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -28,6 +28,7 @@
 #include <linux/pci-p2pdma.h>
 #include <linux/mmu_notifier.h>
 #include <linux/memory_hotplug.h>
+#include <linux/secretmem.h>
 
 #include "internal.h"
 
@@ -598,7 +599,7 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 
 	if (!vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT) &&
 	    !vma_test_single_mask(vma, VMA_SHADOW_STACK) &&
-	    vma_test(vma, VMA_READ_BIT))
+	    !vma_is_secretmem(vma) && vma_test(vma, VMA_READ_BIT))
 		return 0;
 
 	/*
@@ -611,6 +612,9 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	 *
 	 * Devices must not gain ordinary write access to shadow stacks.
 	 *
+	 * secretmem folios have no directmap and drivers are not aware of
+	 * that; refuse such mappings, just like GUP does.
+	 *
 	 * If a fault is requested for an unsupported range then it is a hard
 	 * failure.
 	 */

---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261129-hmm_secretmem-383cc374615b

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>

