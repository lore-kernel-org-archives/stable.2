Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748928;
	b=xwu3Hh/olLB+pVwxfAMvhowCsUejRlDwiB6H2ep/ImKqefeCYsoireMsmIPY5v6/PYF0
	 g669y4QWk9tzJQg2Ydf4bD3GR6tNNT8VY5M45c2uADI8dxs0ZomNyQFJfloOQn75YiOei
	 hD3HriWhjUvU9nP2SN+n1enKJUPPeU4GPQ31gtkkPuMF+uq4no4EzEqYYc2n3+oJCivJb
	 cuJRuIhIATpaO4tAPwizgwVOukpo5AtVWl6yfGf0H8mldL1PS7BKb+FLRqUg1JiKmKeHl
	 5KVQI77QpXRJ3+qRKU4sUS79vrsgQTaPpPkYxt73o7aT10WTS7AJagsL4M5HaO8fbGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bLj++5WebkQ2UEc/t4K3HtgRF0LJ3qFnrybuYZXvkgI=;
	b=Zklp52GfoLkhBk948F3k41UvliekQKBE+nuwG4SdWXS2jwZdJkI9y34B+ysibWeanfrI
	 pJHg2vcqjEOrqCPmBrwCEUACnaqFR259okyRDX+JHBzTBfM7ENJQZQwsOgUG/YZ9WvwL9
	 hvZYN6I+W/WgqdqLsIdp1mBD0R+LuPtv3E4lcK36gmHP2hyolLrnU/B4qeNgSpu/UcDtT
	 rENDUmBfrNrtUQcfsyTzTXC6kFcvTtYVV3cAM8QPxiMAdnw6N/FWHuQ9BNrzml7+V83xi
	 6008CgM/oskDPGqCyoasOof/20JDANE3LPfPi8ELI3U9wdNXgzP3LjSzVo3XTFzbBbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afcLs3YQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2A7606A339
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afcLs3YQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35561F0092B;
	Tue,  8 Dec 2026 16:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748928;
	bh=bLj++5WebkQ2UEc/t4K3HtgRF0LJ3qFnrybuYZXvkgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=afcLs3YQT8H1z9RuJ0PIcOucorJJl9WylnDpjK0HrukmfJK59xqmh88sVEmk/RPD5
	 mFjDafszpsCUSn5CT5dLSdH+iGA5lHD6/O9PSW/bwTVWyNN+WmqvkPK/+UG2yu3tx2
	 YGgp5uw2CgtoaB2J4XObm5m5DK+zTAZ//MU/Lp8N/gVXoo+cExVEJrEiJn1G06Ehym
	 e/iEq+cIPLpFoqmQmr8iiIfj4sVDEcXnzuQYFSDIUeLkyZkIdorZ2h3SGddhpc3cBs
	 lSks1F8ET9E+CDg7IKKdqXvzG5mrgzGE99C5EgXofZCBpNZvvsqI/AvQwZCew9aIEM
	 9KV8ows24gzJw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daniel Wade <danjwade95@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Tue,  8 Dec 2026 11:55:26 -0500
Message-ID: <20261208165504.2953848-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120738-ignore-defiant-1f5a@gregkh>
References: <2026120738-ignore-defiant-1f5a@gregkh>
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
[ sashal: Adjusted wp_page_copy() context to match the page-based mk_pte() call and older userfaultfd write-protection helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index e1d63349fae30..535574aeaa44f 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3210,8 +3210,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = mk_pte(new_page, vma->vm_page_prot);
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

