Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747593;
	b=YpGqvnztRPPuei/v5zvmExEAq351YPdEe7aIznnJTup3qyTXoW4JDpMRYTaV361ZIRvw
	 kEiY6Kak1Mr6pzZQTKIfv8CLaJ3BsXtuaHKYdrTO2jKXsWFlvf75LGpyHw0ZZH+iBWOjq
	 hpAoUK9hvQ+BDYZXYUmoEW6PhcbhxUeLk7wxRl4kKHhMr6xPl/NlmwPYDuLVOVhJ4ecAs
	 pLd5VoZuucfL4wAEWjbSDUIuOzr26loU36Hm+pmIVNP84LGesfPpeKdokCpjjqoIwYQls
	 1LYGykGNh16eYJwTGZe7NGIA+gobps4xb983mnmrRn82PmLV9OtCNTWuMM+nqZ+grrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fjSLOlNVvktgHx+upsq/WqEzALfXGpDgPob1lh6YcCg=;
	b=y2wIsYRBlWrCE3Q5uMgQetAfCxrP72xhKUQ0e4D7mQbVro17BsIRCkOxMG3pEh1LQP93
	 8B8+U3yjL9mvGMX9OELNpaJBqOrb/+sJ8NOlz7PnM8WBPPof3c9hlXuDlQLRzBAtWb648
	 Trr06O/OV05KPOfHEBRbZuBWmUyXUA4V8YAIYLFMHHS/LGEM/t5EGYa7NqY2K7+l16jxw
	 M0MT8haJ31vvU2vDXpxB1yNKBk08aNTG14/XuAo6fZicVA/CVioMYW+xPX6WTEYrBlR7X
	 Lm2QFdn4B//A2z8DyJ25Tylbv+9KG4FT9XodIbp+Qej8mKP1q2vBETPba2m6cVX2s0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi9Zxr3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AFE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi9Zxr3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6C21F00A04;
	Tue,  8 Dec 2026 16:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747593;
	bh=fjSLOlNVvktgHx+upsq/WqEzALfXGpDgPob1lh6YcCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bi9Zxr3vm81DtNHry5zc/4pg0JmlPfPTue586uq6v2yQxDnCT6+iJSNROs/lTs+0/
	 SZtArRC7WYepqUAWiWU7teEOqrk+cqsvhFzVjYZwWKXi8qJLsmUB/9AoJ7HAifpOZe
	 vPi01hKoOh3Nuk+UfAEwRES1UaziKnBczwy87u/Y0/Fx3aZ/a4Obzcs0krP0Yl7pfZ
	 JRDjATKIa14zE7zhfumoLDdE64hxo/rC7NlfU/oBIYGW2aUdU0OzxWPhggF7/cKxn2
	 i2uAU4ixzCoIFXL8ywrru0YxLEGnE/3ALl2h9RrLFKCqMuDHSvfAxRIueTMS6CK0Qj
	 lYJ34ysLZ3jqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daniel Wade <danjwade95@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Tue,  8 Dec 2026 11:33:11 -0500
Message-ID: <20261208163252.2881224-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120736-tingle-staring-ceeb@gregkh>
References: <2026120736-tingle-staring-ceeb@gregkh>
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

From: Daniel Wade <danjwade95@gmail.com>

[ Upstream commit e81dfb6df941a84ec004b1eff0a5492ca919d537 ]

wp_page_copy() only calls pte_mkdirty() for write faults, so the copy it
makes for FAULT_FLAG_UNSHARE comes out clean. Nothing marks the folio
dirty either and there is no swap entry.

Unshare faults come from R/O GUP pins, like process_vm_readv() on a page
shared with a child. If the process forks after the pin is gone,
MADV_FREE in one of them marks the folio lazyfree and reclaim frees it.
The other process then reads zeroes.

Mark the copy's PTE dirty. pte_mkdirty() also sets soft-dirty on x86, so
take soft-dirty from the old PTE in both directions.

Side effect: smaps and numa_maps count an unshare copy as Private_Dirty
or Shared_Dirty rather than _Clean.

Fixes: c89357e27f20 ("mm: support GUP-triggered unsharing of anonymous pages")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261117100622.807-1-danjwade95@gmail.com
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Retained the existing pte_uffd_wp() handling in wp_page_copy() in place of upstream's newer userfaultfd helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index ac6c4130656c8..38020454857fa 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3776,8 +3776,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = folio_mk_pte(new_folio, vma->vm_page_prot);
 		entry = pte_sw_mkyoung(entry);
 		if (unlikely(unshare)) {
+			entry = pte_mkdirty(entry);
 			if (pte_soft_dirty(vmf->orig_pte))
 				entry = pte_mksoft_dirty(entry);
+			else
+				entry = pte_clear_soft_dirty(entry);
 			if (pte_uffd_wp(vmf->orig_pte))
 				entry = pte_mkuffd_wp(entry);
 		} else {
-- 
2.53.0

