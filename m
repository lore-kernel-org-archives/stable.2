Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934233;
	b=bkDo9woCgNiC2W4dHehYT37qB1xvs/TsUiroQsK9m1JPjVUeV+JPP2t7XV/IQco/sDVE
	 lRdTw3LWcjFC1Ic1VmekAj9NyWESYQHuBJ9FhE+//Z6kcor1da7/y73z9dOXCaObTgVtY
	 VnCczu42kLljKK7Wt2U6oHFakbBMwscxgML3vOz6k1A8jU0eDEOXhJ0ZHV06PzoPFYRPh
	 9da0jjAgJFNpqqa3MNHmSEZBsO7X12IBXu62sANnQdm8Mg2k1zuI2A92mK9VbQ+Iqw1Ux
	 RdlcZRP0pc/ibVsSteNdwTGdGbXQUHxybo9LI/t9RwgTYpIQOWFaoJqdSoHLcpwEjXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934233;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PIUX51/RfZEocfr9rUbAxaxBJj2Qk2HUToGdrQcugjE=;
	b=jVYL8usGIPks0VQCa927aE7AclmulivbxFN4Ur0T7i1v+aRClVKAVLfnE/bdTQNCAsX4
	 d6bSXZoOgX9O8BTV8uWiU3mHd66Iq0jPWbiVYjEgrGzWKnip3TEsb8Y1uAjX2U9DFVvSX
	 g5F/1BefhI+vhy6RdnbgZS7VVdQ0aC8POi+7apDYtF0r/hTwKQATi3Smv5ZtZc7y46wiK
	 TOJuFYnp/7R7AhskwRUdQJr3TN8L9QApwB3ml9bjnn86++C577y9qYzKZp9InX4i0nmrA
	 FDVCNheNUkHUW9xQY6/m4eyVcdyEIjxDrCuXpobd+AFCeipeX1old093N/o+UcoKE8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAMmMp57;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC83606A32E;
	Thu, 10 Dec 2026 20:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAMmMp57
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796934233;
	b=Xuserug4zwMsketGnGitez3uR1DDBEadqfuWmJlDwR1yvbsA3r6kiMc+4C/+rHOmfVOx
	 a3AeCfGMx/PuyRRg99ZZ2va9V//cIKVD39VidyT2Ux65jk8sYhY1kmSeaZaQR4JHwwW89
	 fjb64KWnsUTiETWJ3J7PPpQNF66+gpMbNzxJXswbQMasoU9Mm0KHNxQebMcY7G2qdOHbq
	 IDDn3MsS2GfmkBR7pVWhoJq6Kp0K9oiJz+PfmA05ifTR0LqmphOyUAnVous05o8sFQzLH
	 8LKwjmKW+CEdc355cCYuGbcdbzEgEm4/RQ9ozFsAJItlbV7N6OGS3DRmOUh+jFOWjJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934233;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PIUX51/RfZEocfr9rUbAxaxBJj2Qk2HUToGdrQcugjE=;
	b=2FrLWnNipMM/rnX0XWByaq6FMRHpranfF/YiRuj9iev5s5dOyDQUyOB7AqgBGqKhC4Iy
	 hLpVAnaRJHvq7UdH8uAIPsX9fwmybD5dhy5s27wliDp/MAux4P0tqMSgb/q5ZOovAYdOl
	 L7tqB7SXlGdPhUMX973g4OxEvO9UKpPbYj9Juxl5Yr5N2/qqmFic3/+tAwY0cuS8CqWCQ
	 5BJclKg7qeTqsY0jQNfaCd4ajd9r1MO7iezyovOiEjxrkxjI+45iyfzNp5t2T6zL/6Not
	 oKilH5dIN5GSUvJkoDEBS0/ZALyVTlX2YF/4xJRwA+I5ic7etA5o/pzlNnCPR9H5Ulw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC23D1F00A13;
	Thu, 10 Dec 2026 20:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934233;
	bh=PIUX51/RfZEocfr9rUbAxaxBJj2Qk2HUToGdrQcugjE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XAMmMp57LNurGqrB/UvuBHfzew2GlF0Sei7vsr2aiokYY0jeRqYn2grQ9tWJtMi2b
	 EveP8r5kUhc3wgG4GiIeajOZ2XTdPpQUHon1wJKVbXwWVctAcOXBzddFUD7cGEWjea
	 C1r6YQ+777hrhbcmi0e/LO/N+mnLWwbddLu+iIg2O+j7RCGhdKO0R3R+55LqgG8VpP
	 dXRXZKkTQ3QC36Tr6LTlULVDlve2dWo6jcpBjEWJUOuLE+wu4WnnwgVgB0SOc0fEsE
	 NU+IcBu0ylVG90M9tcl3JBYQ5AUTf4xzgjGR2WNwPJhC0l5CWDCd5QCpQGSmndq2ug
	 BoufgUSV7RSLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58C4C522D7;
	Thu, 10 Dec 2026 20:23:52 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 21:23:52 +0100
Subject: [PATCH v2 2/2] ntfs: zero the old EOF folio in truncate, fallocate
 and stream writes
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
Message-Id: <20261210-ntfs-write-pagecache-extend-v2-2-3d196ecae3a0@proton.me>
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5339;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=JUYKHmlFhk2VobyJXdTkCRbgcxQbNSmKGbsnevM/JjM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxprnClqhX/jz7UsxH5Ojdsd8XvRxM051pdu5rnFTNB4
 YdIyu6HHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIiSLDX3m18nYdCb/a5Ze3
 fHaZGbjovMdCp6+75HdaplVd1oxjEGNkWJPZeerML8+UnJ2r4uWyK+IXLrx549vcaa2OAVPP7nB
 pZAYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_setattr_size() and ntfs_fallocate() raise i_size before they
write-protect the old end-of-file folio in ntfs_pagecache_extend().
A store through a shared mapping that already has a writable PTE can
land once the new size is visible and still be zeroed afterwards,
by pagecache_isize_extended() in ntfs_pagecache_extend()
or by the truncate_pagecache() that ntfs_fallocate() runs after the size
change. A test maps a 1000-byte file, stores past its end to get
a writable PTE, extends the file and stores again once the new size
is visible. The second store is lost in 97% of rounds when a truncate
extends the file past the 512-byte block that holds the old end of file,
and in 98% to 99% of rounds for fallocate. The stream write ioctl raises
the size of a named stream, which can be mapped too, and then zeroes
the gap up to the write without write-protecting the old end-of-file
folio first. The same test loses about 99% of the stores there.

Call ntfs_pagecache_zero_eof() in all three before the size goes up and
remove ntfs_pagecache_extend(). All three hold the invalidate lock
across the size change and any zeroing after it, so a store after
the write-protect waits in ->page_mkwrite() and lands after the zeroing.

Fixes: 9c87959601e8 ("ntfs: update file operations")
Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c         | 26 +++++---------------------
 fs/ntfs/named_stream.c |  3 +++
 fs/ntfs/stream.h       |  1 +
 3 files changed, 9 insertions(+), 21 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 45ed6f94205..5a041108cec 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -446,7 +446,7 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
  * the initialized size too, so a store after this call goes through
  * ->page_mkwrite() and waits.
  */
-static void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to)
+void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to)
 {
 	loff_t size = i_size_read(vi);
 	struct folio *folio;
@@ -472,22 +472,6 @@ static void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to)
 	folio_put(folio);
 }
 
-static void ntfs_pagecache_extend(struct inode *vi, loff_t from, loff_t to)
-{
-	pagecache_isize_extended(vi, from, to);
-
-	/*
-	 * NTFS initialized_size is byte-granular, so a partial old-EOF page
-	 * must stay write-protected until page_mkwrite() updates it. The
-	 * generic helper skips this when the block size is at least a page,
-	 * the extension ends before the rounded block boundary, or that
-	 * boundary is page-aligned.
-	 */
-	if (from < to && from & (PAGE_SIZE - 1))
-		unmap_mapping_range(vi->i_mapping, round_down(from, PAGE_SIZE),
-				    PAGE_SIZE, 0);
-}
-
 int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
@@ -535,8 +519,8 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 
 	if (attr->ia_size > old_size) {
 		truncate_pagecache(vi, old_size);
+		ntfs_pagecache_zero_eof(vi, attr->ia_size);
 		i_size_write(vi, attr->ia_size);
-		ntfs_pagecache_extend(vi, old_size, attr->ia_size);
 	} else {
 		truncate_setsize(vi, attr->ia_size);
 	}
@@ -1504,6 +1488,8 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
 		goto out;
 	}
 
+	if (!(mode & FALLOC_FL_KEEP_SIZE) && new_size > old_size)
+		ntfs_pagecache_zero_eof(vi, new_size);
 	err = ntfs_attr_fallocate(ni, offset, len,
 			mode & FALLOC_FL_KEEP_SIZE ? true : false);
 
@@ -1772,10 +1758,8 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 out:
 	if (!err && mode == 0 && NInoNonResident(ni)) {
 		new_size = i_size_read(vi);
-		if (new_size > old_size) {
+		if (new_size > old_size)
 			truncate_pagecache(vi, old_size);
-			ntfs_pagecache_extend(vi, old_size, new_size);
-		}
 	}
 
 	filemap_invalidate_unlock(vi->i_mapping);
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8d5c8a32741..b866f8c5470 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -1537,6 +1537,9 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
 		filemap_invalidate_lock(stream_vi->i_mapping);
 		err = inode_newsize_ok(stream_vi, pos + data_size);
 		if (!err) {
+			if (pos + data_size > i_size_read(stream_vi))
+				ntfs_pagecache_zero_eof(stream_vi,
+							pos + data_size);
 			ret = ntfs_inode_attr_pwrite(stream_vi, pos, data_size,
 					req->buffer + req->name_len, false);
 			if (ret < 0)
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 18b20e7d7ff..6d741102b52 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -67,6 +67,7 @@ int ntfs_file_release(struct inode *inode, struct file *file);
 int ntfs_file_fsync(struct file *file, loff_t start, loff_t end,
 		int datasync);
 int ntfs_setattr_size(struct inode *inode, struct iattr *attr);
+void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to);
 loff_t ntfs_file_llseek(struct file *file, loff_t offset, int whence);
 ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *to);
 ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from);

-- 
2.56.1


