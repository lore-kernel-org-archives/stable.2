Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737102;
	b=5tDZ1E7NcxAhkCoH4Iw20uFTLncXa0jpApybnD8b2LtxBApRICMVsCYJp+RRIPaOMByB
	 v5vh0AowJ0P7XkzrSDJpRzUcTkLZEJaM8jfAfcRUKaP6d3f2J3iR+eYpikxvcrnu2EHBx
	 tcaHinLF1L9TbPStm7s6gKGLRokJXft4wZXXPAkj+3T7M06M5lrAq7TRe7geHeOd7xHXD
	 1LHyC0xhtKx6353Umo6OZEpgjKjmOkjL/afhktmMHjmllZWiw/OyAz12LAPiydJ1bxpYm
	 Dv+S6WrLPFunFee3HTS9NW50bwLD/1Kgkca8DPF3sggUS49Y0YP9p58Nk1TY71mUnvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737102;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B/jEecySONQWluRBUfwn+RNBkAUU42IatfYtSGXUpLs=;
	b=f5273J+baw7FPOJ42ykOEbO7j9/JFTeD+6UeLM67YARvOrenCd73eDZQiWhohlH4YRuM
	 lRqPOm6hmFxvNrP4IHHeTzi4t/bGjeLZj7wOMt2tiZf2lhY+KeY0NeJmohddpfSo0Fy84
	 2Euf7drrnaEgLFFkMx6hs0UlMD7zW4vX8qv4wkf3EV2UUIOqmNx1iIeoPOB9VkZlD2PZB
	 5NrSlb23D6eCF6wP/8oastYPc0RKsBohliVeI9FwT0xFCl7oqVoErMVXmbDW9IJvgGm7z
	 YHaeDQt/0knzClhYuDWOgj+3iEW8N33ea5D9QsxJAbVRshjZKvV4pA6DpItBR4XSlfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhpxRjxq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A95606A31F;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhpxRjxq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737102;
	b=PjDvuK+CXPPSTJgoThOYfzqLg69EMJ5/DeSZCsxLVCHTdedoSjBzfZbZX8w8K89LBohy
	 AdX/dPvTNDp1rPIpStsajyfXAjlSvRe6sYJN020nl/lY+uTDQaWwLr8iqIq+Lh3523yMG
	 P40a7xnl8VVxNfFJRwR5jWJ10DMpI268wBDdgXjia2Nrrj0pDlesEf3I11QJSM9gEl8YT
	 u/97MYtMhdaG2cXQ84ncYy/ZFNNBxQf1dwjStH7t4I9fOV/2AlPJBXQbhHvEd8Ep+InEp
	 gM7H1MzSzT2bSHBroMT+go0bfsVMzp4kb9Xe/zwRi2KRVnbTvDuo2gUxVwZ6MrB4k9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B/jEecySONQWluRBUfwn+RNBkAUU42IatfYtSGXUpLs=;
	b=M1cbmhkmrHWb/VyPB6PUYmyBUeZbgZeufv1lHE31aD7c0daQiUKboXzXkxs94OrYr06F
	 2HlkSaIJqfW/v2MbkaKjeNVuFd76n5HQjRqgBjnw7h3CWu/HtxdpfD74zqYIUCpgXQSp5
	 ozK76zuVBt7IP011icPaby9U4R8ZKqn2Elkb+GiKrkXFTtsvMF9vX1kAHF9K5KabYCaHt
	 0edBRFrADkYaGut0mK2zpmSkJr2EnMViMZdoKZEQNx7PL30Cx15N1eert62okkyv+hVPV
	 8d11ap5whQ1fOx45J+O4Tidy0tOMoMhS46Fa9TKvfqrGDeW+Bar0DomhiQsPYxatI/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 184941F000D0;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737102;
	bh=B/jEecySONQWluRBUfwn+RNBkAUU42IatfYtSGXUpLs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UhpxRjxqZC21iEqq6tvEdqQGY/24pVw4VFHZXItlng0gyywsrXkzXajLV5a0FOzih
	 JDWQp+I6DvrG3YhsCMTanVuSIkAdwD0x1gnB8Wh85SO+l3b4SSjjWWKiFDyTj+zGmm
	 1jslwvsvWBPZFKWRlA5zY+sgrrPJgW5zU8pcqVrbfDAVPx4yQntX0ONjgx5OJaAu0F
	 kWRh0tKoiE9JQ5193SLo+5FUHjqU9dxtQKvJzpC1cENAvHunaFd4ZY6mk0CBl6ju+k
	 98YElzjnosXuOo9orUYs11naqQI5NmEr5gb3LojtQmJHH9elisWZVwgmAwo1m0j3dZ
	 dCBEPK71yC5Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CFFC54E2A;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:44 +0100
Subject: [PATCH v9 12/16] ntfs: do not write uninitialized pages after a
 short copy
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-12-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4230;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=gGUbD6f4QZF7azTVL4yPd8YHCxz6H54HfXBedD6L88Q=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznuMJNk6PYj7sWcIrd0/npV6McDyfeq18+NXwM8dXX
 mTuMb3VUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIns42L4K3eOa8VMZYEJK9/K
 2bCtuDP3W/tByZdHhTLe5H302WySe5uR4aSY0pzePEaNRa7lBYLs81geW16cxr8nMMhousEe1/k
 ZPAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_compress_write() does not read the pages of a compression block
that a write covers completely. If the source is paged out or unmapped
again after fault_in_iov_iter_readable(), the copy stops early.
The block is then written to disk with whatever the rest of its pages
held. The next round usually repairs this, but when it fails with
-EFAULT, the file has lost its old data and can show memory
of the kernel.

Start over after such a copy, and read the pages first. Also start over
when nothing was copied, instead of failing a write whose source
is valid. Leave the pages alone if nothing was copied.

When a write makes a resident file non-resident, its data is only
in its first page, which is dirty. Marking that page as not uptodate
would lose the data, and when raising the initialized size fails after
the block was written, writeback would put the plain page over
the compressed data. For a compressed file, write the data to the new
clusters before the record changes, as is already done
for the attributes of a deleted file. If that fails, the file stays
as it was.

tests/compressed_short_copy.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 5b676a77f3e4 ("ntfs: skip reads for full compression unit overwrites")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c   |  6 ++++--
 fs/ntfs/compress.c | 21 ++++++++++++++++-----
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index baaa5fcc7d3..c9cdc2951e3 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2064,8 +2064,10 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 		base_ni = ni;
 	else
 		base_ni = ni->ext.base_ntfs_ino;
-	sync = NInoAttr(ni) && (!vi->i_nlink || !VFS_I(base_ni)->i_nlink) &&
-		!ntfs_inode_is_named_stream(ni);
+	/* ntfs_compress_write() writes its pages itself: leave none dirty. */
+	sync = NInoCompressed(ni) ||
+		(NInoAttr(ni) && (!vi->i_nlink || !VFS_I(base_ni)->i_nlink) &&
+		 !ntfs_inode_is_named_stream(ni));
 	m = map_mft_record(base_ni);
 	if (IS_ERR(m)) {
 		err = PTR_ERR(m);
diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 41de7f5b7a5..129a1377764 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1627,6 +1627,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	int i, ip;
 	loff_t cb_off;
 	size_t written = 0;
+	bool short_copy = false;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 
 	pages_per_cb = DIV_ROUND_UP(offset_in_page(pos & ~(cb_size - 1)) +
@@ -1664,7 +1665,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		pages_per_cb = DIV_ROUND_UP(page_offset + cb_size, PAGE_SIZE);
 		index = cb_off >> PAGE_SHIFT;
 		full_cb = !off && bytes == cb_size && !page_offset &&
-				!(cb_size & (PAGE_SIZE - 1));
+				!(cb_size & (PAGE_SIZE - 1)) && !short_copy;
 
 		if (unlikely(fault_in_iov_iter_readable(from, bytes))) {
 			err = -EFAULT;
@@ -1716,8 +1717,15 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 			}
 		}
 
-		if (!copied) {
-			err = -EFAULT;
+		/*
+		 * The source can be paged out again after it was faulted in.
+		 * The pages of a whole block were not read, so do not write
+		 * what the copy missed.
+		 */
+		short_copy = !copied || (full_cb && bytes);
+		if (short_copy) {
+			iov_iter_revert(from, copied);
+			err = -EINTR;
 			goto release_pages;
 		}
 
@@ -1734,17 +1742,20 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 			if (!err) {
 				folio_clear_dirty(folio);
 				folio_mark_uptodate(folio);
-			} else {
+			} else if (copied) {
 				folio_clear_uptodate(folio);
 			}
 			folio_unlock(folio);
 			folio_put(folio);
 		}
 
+		cond_resched();
+		/* Start over, and read the pages of a whole block this time. */
+		if (short_copy && !fatal_signal_pending(current))
+			continue;
 		if (err)
 			goto out;
 
-		cond_resched();
 		pos += copied;
 		written += copied;
 		count = iov_iter_count(from);

-- 
2.98.0


