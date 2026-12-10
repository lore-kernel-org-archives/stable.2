Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934233;
	b=Kdxf0bVCdqINbWN301dmv/pbi4c7ceeTOsBYt2pqAcOPsNnMpkbyMPBx0gxmudelGTNx
	 /naNoorp21CFllgcDxJPl6dFjy3JOM4SnLLzg2JNskepT4ZRofO5utPSVyX0onG2jMTSB
	 4ZImkhJWI5lHNt1gXldg3dFJ0pBmirVJiDwxs/T0iDrddqHcj6HVXFXrHnzvVAoX0KrEg
	 arDA16ayAu5q0AkKxgFg2IXOxKLTyGxSwohmqezco9kd1woY0Kdyklaevgt5jhqSEXV+8
	 6iXigVQ9YPxlSaiw6ELWHHguNM01tS1XRxxZL46yNeB3SP6s7G9ZFVMSyNKhmEg06mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934233;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M2hv3Ro0mJtLx24T0SyL2e5j6aRvZ6FGZDKjqCCgz9M=;
	b=ga4Xsr/ODk3SBGnCtVY1YV81akgborz4XK+WFc/BJLhlGX2CIoI/2lJiGC+r/uoFZlzs
	 9J5uIu/0fqLIdZRFy71bPklZ/WSTqoQgH4DOZop/kqxWl0oJchJ/vRf5Em1LQVG0zIF8t
	 nYLirz0m3imPSEqRO25dQH9oSKHSmS8N9udXkeZnsLKOh6dhs6xaVfza2UXBNq4wnfPHV
	 4skZOCNHgDH9Txga82UNcrz1nutzmxU8a8PCcbaJmOCdevCxlr+y8VnbwReSox30Sq3in
	 YZagGFtTsXvMwk9e/0/TjGYSXVHcGjxoehWaCQpKfKeXogGMNGFE+9U0IcPZotyRbQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP8ryTf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727E6606A31A;
	Thu, 10 Dec 2026 20:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP8ryTf+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796934233;
	b=jU61LMDjH/UwSRm8dcCHrn2MIE4CTkqR+Ipt5Ji7ac/TXe5rZw4bYvTRhs/SiCPfBTIb
	 JF0oHe2EdmcgH+rpxc+BHOzQQfvGIZcdL8Q6Mm5G1B5Z6n4GMgEIfNhvvp+EwnIwskQax
	 E2e+LksUJFCZbnQvPiR6HWAv47/O/L0U5OweNjSMDLFOd6cfOVhA5nvpJUn04IYiM/jci
	 YQ71ksPxeOzgw7czgmotl9yPgmG0IIlniYRV8rEMKGzAo/F4vJUl/n2Yo07MGU1ZdjmpM
	 7H/xwIcuWMowD74zixJ1EAh/ka9OM/ApVYO5y3HAOFG4DDpKJ/jT1ITpn7ppbugvXJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934233;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M2hv3Ro0mJtLx24T0SyL2e5j6aRvZ6FGZDKjqCCgz9M=;
	b=gQ5xmmYV6bp99NbWR2OKK15wwJ3Xp3epLSaRW50KPBDSwDu81wZSl/5xeVLsuKtRoNgn
	 S02xzJ89oUb/yZKMp0g5ZYk7lNC1v+/JtOp/KvAvbkKSCHSdwhmx0nrYuyesU/GMCOjoL
	 6vYguX9tx3IfEzFojt+pMZIyQA/Vyoi3/cJqkE+vQv6Zyd35KtAvH5I4RjqHIhc3CThBs
	 oeGrVjWIGi3qb69rsSGliVYh0mikUc6gUMhZza8egRCMWJko+oOa86IOs9de4+TVxV8cL
	 fMheQxudDUa/mra/iOwxXGVj3d+LYDxJVtMqF0NFIsUfQK2yoGVpOs4/jgzOg1SB1+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 957B71F00A12;
	Thu, 10 Dec 2026 20:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934233;
	bh=M2hv3Ro0mJtLx24T0SyL2e5j6aRvZ6FGZDKjqCCgz9M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QP8ryTf+Idvc8yluJci+R8AxzDmTQKRaEX4gbrp0Zyarhi8KRM/c8iQMWWR+dRMy7
	 FNU+JxH0b7vQxUKVGKa4tMHDoIWzpJAsfbcq65laiS5CgTQ6ZE9zOsCYzxSHTmZOZ1
	 W18Bq0Sm+UmT1bmedESRGcV1q2hnBUENeMBd+s8/l/JzEKhRZULGq0MbxKbEIbXBLw
	 5QrYoQ7Ie+DdhSQW9HVuJgwrk82JyIcYroroyANRDNVFJUS6DHt6yyT6imgA7e6Gg9
	 I9ssURneLnoI7rVIo1f9XPMWV8RSMDnFPydLZFM/3+3GvQt3VflBMWfmuTm6rNvwzm
	 sONoQLi/GbYAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2357F522D3;
	Thu, 10 Dec 2026 20:23:52 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 21:23:51 +0100
Subject: [PATCH v2 1/2] ntfs: zero the old end-of-file folio before a write
 extends the file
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
Message-Id: <20261210-ntfs-write-pagecache-extend-v2-1-3d196ecae3a0@proton.me>
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5920;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=v0/KT1meYabEoeuEkRr1dOJlzzDOxHtLDcPHvLpUAFA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxprvDoJeX7U++Zf5goKPnhltRu7vBL0ye4X/besOGZC
 Fe+JIdzRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYy6TXDP/v/PJM2rutL3TW5
 Oae5XkgqS8z2YYMRn+6CgLXqbG3nfjEydNbb/Vl0de6yqbdY1JU/p9mdyb6SZ7rwyvSIVUYve3Z
 G8wAA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_file_write_iter() raises i_size through ntfs_expand_for_write() and
then the initialized size through ntfs_extend_initialized_size(). Only
the second step holds the invalidate lock that ->page_mkwrite() waits
for. A store through a shared mapping into the folio that holds the old
end of file can run between the two steps. When the store goes through
a writable PTE after the new size is visible,
ntfs_extend_initialized_size() zeroes it and the store is lost. When
it faults, ->page_mkwrite() moves the initialized size to the end
of that folio or to the new end of file, ntfs_extend_initialized_size()
skips that range, and bytes stored past the old end of file before
the write become file data. A resident file needs no race. Once a write
that starts past the old end of file extends it, read(2) returns
the bytes stored in the gap through a mapping.

Hold the invalidate lock across both size updates. Before the size goes
up, write-protect the old end-of-file folio in every shared mapping and
zero it from the old end of file up to the new size or the end
of the folio, whichever comes first, so that a later store faults and
waits until both sizes are set. Drop the lock before the copy, whose
source may be a mapping of the same file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c  | 56 ++++++++++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.c |  5 ++---
 fs/ntfs/inode.h |  2 ++
 3 files changed, 56 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index a026459281b..45ed6f94205 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -20,6 +20,7 @@
 #include <linux/filelock.h>
 #include <linux/list.h>
 #include <linux/overflow.h>
+#include <linux/rmap.h>
 #include <linux/security.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
@@ -435,6 +436,42 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	return ret;
 }
 
+/*
+ * Prepare the folio that holds the end of file @vi had before its size is
+ * raised to @to: write-protect it in every shared mapping and zero it from
+ * the old end of file up to @to.  Bytes stored there through a mapping are
+ * not file data and must not become file data when the size goes up; those
+ * past @to stay past the end of file.  The caller holds the
+ * invalidate lock exclusively until the new size is set, and for a write
+ * the initialized size too, so a store after this call goes through
+ * ->page_mkwrite() and waits.
+ */
+static void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to)
+{
+	loff_t size = i_size_read(vi);
+	struct folio *folio;
+	size_t offset, end;
+
+	lockdep_assert_held_write(&vi->i_mapping->invalidate_lock);
+
+	folio = filemap_lock_folio(vi->i_mapping, size >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return;
+
+	offset = offset_in_folio(folio, size);
+	if (offset) {
+		/* See folio_clear_dirty_for_io() for the folio_mark_dirty(). */
+		if (folio_mkclean(folio))
+			folio_mark_dirty(folio);
+		folio_wait_stable(folio);
+		end = min_t(loff_t, to - folio_pos(folio), folio_size(folio));
+		if (end > offset)
+			folio_zero_segment(folio, offset, end);
+	}
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
 static void ntfs_pagecache_extend(struct inode *vi, loff_t from, loff_t to)
 {
 	pagecache_isize_extended(vi, from, to);
@@ -1130,14 +1167,25 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	    old_alloc_size > round_up(old_data_size, vol->cluster_size))
 		old_alloc_size = ntfs_allocated_end_on_disk(ni);
 
+	/*
+	 * Zero what lies past the old end of file and set both sizes under
+	 * the invalidate lock, which ->page_mkwrite() also takes, so that a
+	 * store through a shared mapping sees either the old sizes or the new
+	 * ones with the gap already zeroed.  Drop the lock before the copy,
+	 * whose source may be a mapping of this file.
+	 */
 	if (end > old_data_size) {
+		filemap_invalidate_lock(vi->i_mapping);
+		ntfs_pagecache_zero_eof(vi, end);
 		ret = ntfs_expand_for_write(ni, end);
+		if (!ret && NInoNonResident(ni) && !NInoCompressed(ni) &&
+		    end > old_init_size)
+			ret = __ntfs_extend_initialized_size(vi, pos, end);
+		filemap_invalidate_unlock(vi->i_mapping);
 		if (ret < 0)
 			goto out;
-	}
-
-	if (NInoNonResident(ni) && !NInoCompressed(ni) &&
-	    end > old_init_size) {
+	} else if (NInoNonResident(ni) && !NInoCompressed(ni) &&
+		   end > old_init_size) {
 		ret = ntfs_extend_initialized_size(vi, pos, end);
 		if (ret < 0)
 			goto out;
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310..8f11007a33e 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2593,9 +2593,8 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
 /*
  * The caller must hold @vi's mapping invalidate lock.
  */
-static int __ntfs_extend_initialized_size(struct inode *vi,
-					  const loff_t offset,
-					  const loff_t new_size)
+int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
+				   const loff_t new_size)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 8c1929bebe4..f8bb9037684 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -380,6 +380,8 @@ static inline void ntfs_commit_inode(struct inode *vi)
 }
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
+int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
+				   const loff_t new_size);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		const loff_t new_size);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);

-- 
2.56.1


