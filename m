Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346589;
	b=2kijizbga5Z25k/5WeTI5/K/afqvMuJ1/QiMvIL2SprX7TPBTcN0zzuczsd98f1xTgNV
	 N/CTCSqs6A8mJ2T+E563iHbRWbolc6+Ts4Elp8ZdRiRV6Ndvl8lBynOzDgnJuKxF8wwUl
	 emRA77Rm8onkY6blNOwHfeQmMVp8JZ8nbgxSyPKIIAHfVN0XRdfgEYPqqLTodiTZrEXYZ
	 YU2WJwDvWhANl+U+pqX035zzsdSanVZsMacjuY6rgZs70WmLeOejUFkuVGVHueYTPEI7N
	 532LkOgCuqPDSZXkvCVRHcRZvoYy8KtaqI7E2g8X4uPz37w3GYslALO/Cdq7FWR3Cbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lOvQHgJLmbIf7TesFrQpuyIKPW1ZZviHzCwS4fkwcMA=;
	b=PhtKPDMwRvIutvoFOYO4gvdEJcJk7Fk6cZJ0140mqx2EX9KLt5PSauDKmLcMu22jEShc
	 XVbwWBgNrehc+6pcJFLrI4axvYwE4dOmO8/qWw0i9qfySxhSzukxrLO/gbhGPnOrREoRM
	 wiXQ025P8s798bgQaTRqtNNEhyXNevrZ/N5LmJzXRK2gPSaITadNHyiiQHY7IshjjhN2b
	 xxAFa8d/FyJhmLCUqRLXYZpaaub3Y8a+npRyWSpWZBF5QZaJswxQjS+A+dvI68iCQVwGl
	 4VrvxoLGEmsMNYOMWIDPi3J33NqgqPXSngC5R8KTj8kt8bwJG2KEPfnoRfh/309UfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mglx6p+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154B5606A337
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mglx6p+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4534A1F01567;
	Tue, 15 Dec 2026 14:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346588;
	bh=lOvQHgJLmbIf7TesFrQpuyIKPW1ZZviHzCwS4fkwcMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mglx6p+M8Y1I1PX4e50RksHVeZoWp8vduRJLVM6ILMyhBpPVXdxHomGkQcMXrFuW1
	 Ig/4QUD1ML1Gzvds87Gn9pGmJMY7MFxBs+0auqAlIOe8x3f5hYflKT+DykwwJYpkoU
	 V9V/4oUo1s4dsW581UJqP5PqEySVGyh9uYEN7zrWgoIeToYOoh0jF+lQyk2Ey5JWkH
	 q+u9slWJD2Cbk8WXHdTrMhJRCkQ5ES2KaRj+a4VFrgmsd700i1zkzEvmHnK0yQDwlc
	 Cw+5ZLe/HH7jfWPBxEm3WBfwbjhfHunG0RyAuYcplMbOa/kqtdt5/FzRSxfcdx78pR
	 JlcKq7d85UvFA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hengyu Liang <hengyul@cs.unc.edu>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ext4: do not advance i_size on a buffered write that copied nothing
Date: Tue, 15 Dec 2026 09:56:27 -0500
Message-ID: <20261215145432.3239380-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121505-garbage-snowman-727a@gregkh>
References: <2026121505-garbage-snowman-727a@gregkh>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

[ Upstream commit e5db68ec43e9afc56ca3141ed16c70f0c6a48b0f ]

Commit 665575cff098 ("filemap: move prefaulting out of hot write path")
made generic_perform_write() call ->write_begin() and ->write_end()
before it finds out that the source buffer cannot be read.  In that
case ->write_end() is called with copied == 0.

However, ext4_write_end(), ext4_journalled_write_end() and
ext4_da_do_write_end() set i_size to pos + copied without checking
copied.  As of now, a buffered write() past EOF that fails with EFAULT
grows the file to the write offset, and the new size can reach the
disk.

The issue can be reproduced on an ext4 mount with:

    char *p = mmap(NULL, 4096, PROT_NONE,
                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    int fd = open("/mnt/ext4/file", O_CREAT | O_TRUNC | O_RDWR, 0600);
    pwrite(fd, p, 4096, 1024 * 1024);   /* fails with EFAULT */
    fstat(fd, &st);

Before that commit, the result is st_size = 0.
After it, the result is st_size = 1048576.

This patch will leave i_size alone when nothing was copied, as
ext4_write_inline_data_end() already does.  Unlike ext4_write_end(),
the delalloc path does not trim after a short write, so the folio and
the delayed blocks that ->write_begin() set up beyond i_size are left
behind, and the blocks stay reserved until the inode is evicted.  When
the write ends beyond i_size, drop them as well.

Fixes: 665575cff098 ("filemap: move prefaulting out of hot write path")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261030040520.4138904-1-hengyul@cs.unc.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: inlined the delayed-allocation cleanup at its only call site ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inode.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index ba3b543e78f6c..f82bdfcc55f2e 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -1467,15 +1467,18 @@ static int ext4_write_end(const struct kiocb *iocb,
 	 * it's important to update i_size while still holding folio lock:
 	 * page writeout could otherwise come in and zero beyond i_size.
 	 *
+	 * If nothing was copied (e.g. the source buffer was unreadable), do
+	 * not move i_size up to pos.
+	 *
 	 * If FS_IOC_ENABLE_VERITY is running on this inode, then Merkle tree
 	 * blocks are being written past EOF, so skip the i_size update.
 	 */
-	if (!verity)
+	if (copied && !verity)
 		i_size_changed = ext4_update_inode_size(inode, pos + copied);
 	folio_unlock(folio);
 	folio_put(folio);
 
-	if (old_size < pos && !verity) {
+	if (copied && old_size < pos && !verity) {
 		pagecache_isize_extended(inode, old_size, pos);
 		ext4_zero_partial_blocks(handle, inode, old_size, pos - old_size);
 	}
@@ -1587,13 +1590,13 @@ static int ext4_journalled_write_end(const struct kiocb *iocb,
 		if (!partial)
 			folio_mark_uptodate(folio);
 	}
-	if (!verity)
+	if (copied && !verity)
 		size_changed = ext4_update_inode_size(inode, pos + copied);
 	EXT4_I(inode)->i_datasync_tid = handle->h_transaction->t_tid;
 	folio_unlock(folio);
 	folio_put(folio);
 
-	if (old_size < pos && !verity) {
+	if (copied && old_size < pos && !verity) {
 		pagecache_isize_extended(inode, old_size, pos);
 		ext4_zero_partial_blocks(handle, inode, old_size, pos - old_size);
 	}
@@ -3277,12 +3280,12 @@ static int ext4_da_do_write_end(struct address_space *mapping,
 	 * checked, we need to update i_disksize here as certain
 	 * ext4_writepages() paths not allocating blocks and update i_disksize.
 	 */
-	if (new_i_size > inode->i_size) {
+	if (copied && new_i_size > inode->i_size) {
 		unsigned long end;
 
 		i_size_write(inode, new_i_size);
 		end = offset_in_folio(folio, new_i_size - 1);
-		if (copied && ext4_da_should_update_i_disksize(folio, end)) {
+		if (ext4_da_should_update_i_disksize(folio, end)) {
 			ext4_update_i_disksize(inode, new_i_size);
 			disksize_changed = true;
 		}
@@ -3291,11 +3294,27 @@ static int ext4_da_do_write_end(struct address_space *mapping,
 	folio_unlock(folio);
 	folio_put(folio);
 
-	if (pos > old_size) {
+	if (copied && pos > old_size) {
 		pagecache_isize_extended(inode, old_size, pos);
 		zero_len = pos - old_size;
 	}
 
+	/*
+	 * ->write_begin() only reserved delayed blocks, so drop the page cache
+	 * and the delayed extents beyond i_size and leave the blocks that are
+	 * allocated there alone.
+	 */
+	if (pos + len > inode->i_size) {
+		ext4_lblk_t lblk = EXT4_B_TO_LBLK(inode, inode->i_size);
+
+		filemap_invalidate_lock(mapping);
+		truncate_inode_pages(mapping, inode->i_size);
+		down_write(&EXT4_I(inode)->i_data_sem);
+		ext4_es_remove_extent(inode, lblk, EXT_MAX_BLOCKS - lblk);
+		up_write(&EXT4_I(inode)->i_data_sem);
+		filemap_invalidate_unlock(mapping);
+	}
+
 	if (!disksize_changed && !zero_len)
 		return copied;
 
-- 
2.53.0

