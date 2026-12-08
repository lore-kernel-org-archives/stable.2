Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748688;
	b=OkYPnFVINm7uV9vNnAvrwOUdm74xdq4AhGwUWGfY9J8Pjq03WvG74WrnpDIo307xUrLP
	 FYINFfdcYl/S6HvXkdSEj7p8N41X6jHxqfFSBCIJzBPf0WauwAgg5V4VoTPEkwMzJ6hDB
	 J9brsd5xh11/uKylpgPbhZozY5JM4bhS0k9z6F95my9zYhsQj8mAD9Zy9SJZbPKnD8FbU
	 8IGlSBTrA9eT5gILuYl1+a7Qv7I2PFtLtMuhzEJk/7kvWvwRBLmkdGZZzpbW8PaMAf0mQ
	 Et/E3fiz42rrpGKU3qbSAl2jTb67XuwC5jgVU0Rgo0zpJD318/KZKWWHNbn0h+O6ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JYM+1RHRIaV+/W1qxN4GhAQfceEV8X72RNTtslQER9M=;
	b=Ha4DCdrcWOBfx+fnPzzt8puY9DYRJBFI0EI8Efw/7FkDaXVrJgTvK3KOnWpIWulsXeg8
	 +beDPODhhqSENGI0zVX7xlB5n2WRLfrXjFzJxyv8eJ0cE7FLDp8LyPWXVegB+QXcsH2m/
	 wtXjCVFMydfHrRLTVW9rNMwET3G05stthA5nIcm/deJYpOMnLJFD2idXbF6o4YyxjRL5z
	 hp0FG2j0M4x/l5GOHD/XguWqzbO5+su8SutFWSbRN549LiJpjxEHqLiXqoGc6R0je2mv5
	 d0Bgb1qRZtnffCFB3zwlhMwTbA+UObfY5iG60r7c3ICVftzD1VIz6VqIH5eirD0bi5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcZ1fRHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502E4606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcZ1fRHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32661F00936;
	Tue,  8 Dec 2026 16:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748688;
	bh=JYM+1RHRIaV+/W1qxN4GhAQfceEV8X72RNTtslQER9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UcZ1fRHSU/GwfZ0ZhttRG2ppXJP9jL14l+q2iWWEli5a/7hhJA9LP1fHTMDvr5+u0
	 pP3sFcZhLnjl0GVnPSftQZvwxiO6w9iX2g6a1LRSmHGtAzza72hgFGXnAnx3LWjwhX
	 luoEkmaQTyyYao9dpKsqmZxsdtY8l1XbZTW39yb8dpS057Vccni2kJO+mWUcJSdL75
	 it13CpmnuOHdPPQOR63bp6YBLcevRdFvNS5eNHLtWzdl/whbY/lBz0nNDHDXThPyfx
	 FetnR0mtXbRgyxUfifVJ0Qz0cvT/Sgv7fgwQX5eF7RaHlEw92RH0AAiNW6jKBjRSEq
	 xbUtZJLzwDbng==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daniel Wade <danjwade95@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Tue,  8 Dec 2026 11:51:25 -0500
Message-ID: <20261208165109.2924034-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120737-exonerate-floral-3aae@gregkh>
References: <2026120737-exonerate-floral-3aae@gregkh>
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
[ sashal: Adjusted wp_page_copy() context to match mk_pte() on new_folio->page and the existing pte_uffd_wp() handling. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 35a9457042bad..6a4b6832457e2 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3170,8 +3170,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = mk_pte(&new_folio->page, vma->vm_page_prot);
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

