Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957455;
	b=o8fDhAg/jqMawv72shj3k3cvbcCWwXlt+EYm1VO7SFWvi3K+k29A0j+Qmiz4KXuISAEU
	 eLJa1JcasadT/HlNMA82Bu5jrbyRzm5b3mZ5BVR0YAAPw+2wrJAmj8S2HDQ9A5cdMb1bt
	 i8pj8Qu5tE5w1b5J7QxbkOWJRXvX5WY+v25LB/QNZ8hYbOAWtPKx2+3bPn/QgJDCvJggN
	 2jDIgbIgoGYQxvp5pVorHYH4k5CJ9BknUG2ucY1nCuqgbL7Ai9keHz9q8KcunSLirMO1p
	 MYIovRk4ikGuGRwNbpV0qtm7NyyR+MV26+s3WulBjRnhV5GaaDLa52c/7fKSnkzshRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957455;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=86PN3DqZI4YDjuaSAkd3syAih14Wqkn4aA0AO5729Ro=;
	b=H9E2BSFQHOWpULwU2MPfW2qGiQoHX4vSnlnZB3KvxgA/3GnvXjB6eeMOor12RY3Q8nfb
	 CobC5iSA/TRQwKzOFEF2TZ/VPb/heO2Yu1HQX3aPLac++JONGR5ncow8MBocRFzPygs7m
	 NVoTWoVrUyvvFqTns4fd7l5Yvtckd95DVZ026odePPG+uhPZre4AO6Hmhc21v31menC1r
	 khPvq/CpHgLuO5xCNLmszLxqsO3c24BVT00aiq7Jrpj3ySZ1n1En2ChbBjGYQf/Ysv9gb
	 eTTtA2o5nH+NoEdaizMe9chAMOP0Sg753ktP8BTMF935Fmx8phjY+SlfFWG8t/HMJ0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJj8ZIhr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26080606A337;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJj8ZIhr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957454;
	b=kEB6Gz2nyq2FWNq3fdJ6avDoeN0m/aMOqU2bit42lnZX9mnlrNmv9/ZoG+6rkb01p+ed
	 ROYMYCgi37OJ/ivJWAmDvRqNUmWghrLyivPjAISBGWLdtLj6m3QmRezHSbGiD4EFUnulb
	 CD/ua4GvegeYZfKUe9YDr0jWBGUORz/vCaW0U7z9JfxNxA6tNd7EhNkd63gyI3H5Yqt/Z
	 o5ROYjjRs6nsc/K+wutbnp+jKXnRuEh1TY1FaW+erGu0bvJRCXV2Umq4znWX41s91l2hC
	 l9HkTyaQ+sU8E2+7bU+OZE1g2TXYf3jZoBZvqa+860jd/WNewytfDO8GRhllsFoJ7sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957454;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=86PN3DqZI4YDjuaSAkd3syAih14Wqkn4aA0AO5729Ro=;
	b=3G/PXV2XmB+tCPE0luhvux8jbnGD967gGRgcZGLi+zIHq2q3Pq4M2RZYSxwR36ww8JcU
	 O8cWnuTshsAbsCs2yxH59XXMKx7NQ2N1HIkYUz1At6iUVxOpRopn1RtTET/m/8gElQkJJ
	 /kGGaXmzeUX05ShmQyQiM17WYXSpWup7t5a3pBey2sojXKcts/4TzVhbIhMfYyjeC8mhi
	 lu5GnxQXIUbt8u6jLgY8yXv10NBN3GJnxzcW2T9+BDxC+uthrsv5gF0O6egkZQ/q1c6Zn
	 GUNwvjvqdyxxwP0ORgP5Cxg7SgskM9Vy5FEoEmFVcghP3W+O6hq7y4Fnq/M8ciEFXTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 264EA1F000D9;
	Tue, 22 Dec 2026 16:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957454;
	bh=86PN3DqZI4YDjuaSAkd3syAih14Wqkn4aA0AO5729Ro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PJj8ZIhr0xUGX7LjHTVofyPWlg6CCtFpTngXimGlYpsKlE87bAY7jfS+lLS1bYwDo
	 97mtxdT9l7I4Uf6cti5F8qoBGiTnAK0KX1502g0trt1fkt7qXOb185Jx3z/qA1Mtlz
	 LU5odioDKm/2m7AoqeIdXRExTR5FFL9BR64hse26CL64sZ75RRAVWE23gOacVztYnK
	 2ntADAmOX+i9YcGojQxgXzZ9CJwKbIQ9T9zQdHv1EeS7ar3PJGmFIEC0yIlp7bROP7
	 lEjgF6kZp6LF18N4ruj/LpiRCEeshk5Huhfxly3byHAt9vKaWP+EVU/lvga9lSahaY
	 oAm6IG+LSM+9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7FA456923;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:37 +0100
Subject: [PATCH v8 11/16] ntfs: refuse a store through a mapping of a
 compressed file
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-11-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=oHm4t5uF8/es4fjrL5M6XpB+r+ZL+dEfwhBW36Kb7c8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5Z5eluIznpo6LtjHmJ2QvuHvsltp7xSfTy/xevxmT
 eTWzYbnO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCR2VoMfyUz6mJv8ITLWFS7
 3XjT4ftso5asdLeIvLr5ClmzySmnXzIy3NC4YNYWZbA4/+UPuZlb67wUL2q9/Csb2nZ7+9U1lja
 2rAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs does not support mmap() of compressed files. However, an empty file
can be mapped first and marked compressed with the system.ntfs_attrib
xattr afterwards. A store through that mapping then dirties a page
of a compressed file. Writeback writes the page as it is over
the compressed data, and the block cannot be read any more.

Refuse the write fault. The file is empty when it becomes compressed,
so no page can be mapped writable before that. A write that raises
the size takes the invalidate lock, so a fault that finds the new size
under that lock also finds the flag.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 82c3b2f205e..1d900eeb45a 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1243,7 +1243,15 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
 	filemap_invalidate_lock_shared(mapping);
-	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
+	/*
+	 * An empty file can become compressed after it was mapped.  Look under
+	 * the lock, which a write takes to raise the size of the file.
+	 */
+	if (NInoCompressed(NTFS_I(inode)))
+		ret = VM_FAULT_SIGBUS;
+	else
+		ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next,
+					 NULL);
 	filemap_invalidate_unlock_shared(mapping);
 	sb_end_pagefault(inode->i_sb);
 	return ret;

-- 
2.56.1


