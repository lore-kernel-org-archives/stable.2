Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797155502;
	b=ZcO3nK0PT+u5JHVl4BY2dHjqBg5wiejaIpQl/okoBF0FDAh90R0pEOfikQXg6208GnHk
	 Ch6DAZjhU43qjhEZoU6Bwjow9pHBjeX1lu5DLqUlJ3Y3jy+RAOesQhqyzgwLO5ReJgZJm
	 U2Mk+giOdEgh2jN3dkSrubqK41HPAtEhCWZ4I1HLXew5xSDeMFgY6oe5TPQxuNYf/mLF8
	 Ai9t0pLvUjbuM5/mFnzuJtdwq7r7PXariQuJ/q+bKjLGJzQ89ACYXjXnzaed1kfMB12yK
	 bsgCvD9/vwIB5vH1fX1WAlGO/8qfVvk1z1S8AoKtgOYtUnX1/LOE0S5Q1xSkTI55KWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155502;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J16c/YYPxFwEztklg4lTLgOuX5il873lFNgY+PLRcfA=;
	b=VxnnMxUj6LGdTL+gfYR/ZBByLwtf0lMIgj2ccNcEKpeQyjJvJVvrs1XQKvCz291FHJXE
	 QEtSvl+R0HQFMWoD4PmJEEMtb4WGQJVcNz1QSnoWUr7e6XAoPSq1mPXE/gKye5WJL9iSm
	 9mHr0No3jqtMscxXaG8cwrVzH9BMFS5y+RuP7BnZGugTZD3JpvHb55i5pMxOOVW2kztyh
	 IouLcrtoHBzTwcRa9yV+hc+qGyenDsG+el9AleoSAHSKsQlxomo6TcfK2gNhgWDOIR1ws
	 0qZ1C989iOK6cV4G1KsxoonmcbI9fGmOpEuD4+nwvCYsKBYSDi2Uy8KUOzyZ/0zUHKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqbqK9Mw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB01606A338
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 09:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqbqK9Mw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797155502;
	b=qQzYlgL1/RZgzDeWOKP3VtclqL8ZjJkucTQyCyDuoC/P1XDvqYM7d8xz+mnXngtyMIEb
	 a6D0olWCjyau3DrfQPd2K0dSC73B1cmCHrKQ9UbOOsoIy668y5wrqsSCi07vhYm29SuCy
	 QcasiV3zj1rZ3OhfbBNOPZG9zOxCHr0/njuW51SNWJQuv9+zZPWZkVVK6fdOzl28lFxa6
	 heW92zMUf8eSPpayE7ZDwKmNviLfiyOp61dhlilDx/xVHe1FvAPeclT6607q70Hdw0/61
	 sTGpethyHjI9Dex+dZF3is4WLuSt6ujV+yh72R6++cuZ2rda9q9m5SGmceXlEkKwSKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797155502;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J16c/YYPxFwEztklg4lTLgOuX5il873lFNgY+PLRcfA=;
	b=lcbA1NHH200nRjq3opmQFlvAAAPYxX6CglmYS9uhs96yV2121FOi/4chNw3Q3JrtRPDp
	 +ApyBxxPXgec0TVGh84y0eIJCk+vs2c6hdw1faemEtzZbqc1UOXMi0ar+A/Wo0WkLWexj
	 2NhdHKbFr4Fg7zK7dXk3qNCnLKd2QOmIw5mYHSfDt9BDdxxwRuvMbXD/cGSOYJrYOXCxt
	 tbOk6y+96Ifcy3j/Ol9o9RofNfTLzibsr52CEaw4X3Gsd1at6gs4wk88chbG6CZalAIKy
	 dNH8FHE4i0w5T/hE3qsBwxRVAvHhQFI/Jq1xrOZZRSyurk8ubLA0onUBtfm34dat5vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CF561F00936;
	Sun, 13 Dec 2026 09:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155502;
	bh=J16c/YYPxFwEztklg4lTLgOuX5il873lFNgY+PLRcfA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OqbqK9MwL0go47rq2uaEf/umnPDpQ6eGc+TZvRpFWvWk1BOiQL4L6GiHPKhYKYrVX
	 FhL9CemSdHb+Qm1OXlsxPIF5/XRLcjQRGmmVUnmPKic/mkNO1mSdmqv9U2hURAs7kp
	 e8p3yC7X4VOS4SvU8TRZzGtyjEUob5jX9+9k2J8d3OO+hY+lUl6ctpmGEJIwuCdP1Y
	 eZ8bNq84gmvCCS8ryOrfEN5q4aSNEMxB+scEe4Xca9JHFb8Pr4LtkecWjwt/orzhIM
	 2RbkkwSyUC6QVt1ZRaHzUlGgOBJQy055MfZZfMdjR2IccVW+99RknNIIy4GlORADpg
	 aVlkQCksaCmBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5D2F53422;
	Sun, 13 Dec 2026 09:51:40 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 16:51:27 +0700
Subject: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed
 retry merge in __mmap_region()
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
Message-Id: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBG4avIrJ3gREhNryJdiP62s4iVSZGKe
 HeDy2/x3kEZpsj0rA4ybJr1uxRIXdH4GZY3WKdi8o0P4qXlJJzSsLLhZztjarrYxTjiASrNapj
 1f/96Ck682+l1nhdqWwlDZwAAAA==
X-Change-ID: 20261213-m1-mmap-retry-ed089899ce7e
To: stable@vger.kernel.org
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Sasha Levin <sashal@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-mm@kvack.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797155500; l=3449;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=Uhk5gbG7V8dC2ROCQAgu5qPBGGZ76c63dbsE+u+W/sY=;
 b=29JSJJtQSr57H7czqlARZDSRSDS5Dct7eleWS8jLQK2MnPldLTSJkyWABVSom8iCcm1DY5AhQ
 kuJqNeGeiwDCMZEdS4ZfwOXcg7g79LiDVw5rAzFdLcuUNoja5f0sVGk
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

When ->mmap() changes the VMA flags, __mmap_region() retries the merge.
If that merge fails with -ENOMEM, it falls back to a __GFP_NOFAIL
mas_preallocate() so that the following vma_iter_store() cannot fail.
That preallocation relies on the iterator still describing [addr, end),
since commit 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling
in rare merge failure case") dropped the explicit vma_iter_config()
there.

Since commit 97f295d2d436 ("mm/vma: update VMA iterator state on error
in new VMA merge") in 6.12.119, a failed merge that moved back to the
previous VMA restores the iterator with vma_iter_next_range(). This
leaves the iterator on the range after the previous VMA. That is the
gap, which can extend past end, or, for a MAP_FIXED mapping over
existing VMAs, the first old VMA, which is still in the tree at this
point. Before that commit, the iterator was left on the previous VMA,
which is not [addr, end) either.

The NOFAIL preallocation is then done for the wrong range, and
vma_iter_store() writes the new VMA with a store type computed for that
range. In the MAP_FIXED case, old VMAs that should have been overwritten
stay in the tree after vms_complete_munmap_vmas() frees them. This leads
to a use-after-free of a vm_area_struct (for example in acct_collect()
at exit) and to bad page map reports.

Set the iterator back to the new VMA's range before the NOFAIL
preallocation. This also covers a failed merge that did not move back,
where commit_merge() left the iterator on the merged range.

This needs an allocation failure in the retry merge, so it is hard to
hit outside fault injection, which is how syzkaller found it. On
6.12.121 with KASAN, the reproducer crashes the unpatched kernel and
runs clean with this patch while the injected failure still hits the
retry merge. The mm selftests map_fixed_noreplace, mremap_test,
mremap_dontunmap, mlock2-tests and madv_populate give the same results
before and after.

This is a stable-only fix. The retry merge in __mmap_region() was
reworked upstream after v6.12 and mainline no longer has it there;
__mmap_new_vma() sets the iterator range right before preallocating. So
there is no upstream commit to backport.

Fixes: 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling in rare merge failure case")
Fixes: 97f295d2d436 ("mm/vma: update VMA iterator state on error in new VMA merge")
Cc: stable@vger.kernel.org # 6.12.y
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
Stable-only fix for a 6.12.y regression; mainline does not have this
code path.
---
 mm/mmap.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/mmap.c b/mm/mmap.c
index e2c51c6ed8..a62c130ffd 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1515,6 +1515,12 @@ static unsigned long __mmap_region(struct file *file, unsigned long addr,
 			 * ensure the allocation for the store succeeds.
 			 */
 			if (vmg_nomem(&vmg)) {
+				/*
+				 * The failed merge can leave the iterator on
+				 * another range, so point it back at the new
+				 * VMA's range before preallocating.
+				 */
+				vma_iter_config(&vmi, addr, end);
 				mas_preallocate(&vmi.mas, vma,
 						GFP_KERNEL|__GFP_NOFAIL);
 			}

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261213-m1-mmap-retry-ed089899ce7e

Best regards,
-- 
Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>


