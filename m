Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787736;
	b=fWVmwp86MgoKBiIRfFi6bZjgLcBG0zMLg/RyaGQeGN7n/EyR9ZEZkP1lW5SCaL65KMgP
	 DOGzh/JsxVUP80wgjbRc/su7kxdtiNIWqF1EO9wu0slXrS0t2E6z7M+L0jKcTJLb66Qz0
	 CG7VBFXRHfhZgqng+xNpTgUHUlHcgzyJgNPXnFtf47gx6r18GCeAhdxtEN8mMxv6BaOLf
	 plpIdORz16MWfWX9tGJTvy0wjRk/siYvWXVNxhvBU9VVIpwsJBZ/DmkEUDQQS9wYjh79O
	 PiJkenHSxn2tYXvnEs26B2EnFQl9L7HwKdLo75iQbpGsaEaI06yuDtSQ14pz2CBgtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787736;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s9uE8yXOCuD+5tOY72JlpmDYEp4Tdn7M0OYx2MG5ooM=;
	b=BKGSqqNyjRpAoh3KFOxu9hqSD+Dwa5YyO/isBXKDxiAN+GYDqhA/ow2KMeUcNE6EUlRJ
	 Y46ekIWNajKnssaxNM8+mo4jaMroWvinwYpDa6W95ZpeQ8gxKgFKuByebgklNVIV4jFYJ
	 krtuBkctthBJ5RfrV4rgG5FHKy4Yz+Cqn389cicBXCo7fRh7V2TXEUq4dHVW93xo99+U5
	 SHmhVjyYYqTqBOkzmw1+JVxa/WEoQ2Uisw/56ThXbgcNPfZ9N5pe549xp3KDHBxfpMbEA
	 jmY7wP/qd/HlQ+NiSJtSpoPxQ98BXhD2NCcnWy3C3NQA8FTS9Q0fBPs9MhJD2EyKkTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YE8RPOoR;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3B8606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YE8RPOoR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796787709; bh=s9uE8yXOCuD+5tOY72JlpmDYEp4Tdn7M0OYx2MG5ooM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YE8RPOoRt/7OCkeGloyhWGjmLjmuInKoB6+eMkkgw+PYOSL2IrgAUJ3EpqGo6ICZY
	 yNIsXAsfC7aqw1Uwu0AugHNBsVpFx1/rFwUlBFmqY+p7dZYV9gLx4p2rEl0J6eDRsq
	 tMYhibkxyRMnCS2yrVryZwOH/pwbZXNfCHmC4luo=
Received: from xkeyc-nixos.lan ([59.174.111.177])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id A3A3A8C0; Wed, 09 Dec 2026 11:40:58 +0800
X-QQ-mid: xmsmtpt1796787658tl3aws0ah
Message-ID: <tencent_C48D682830D164C618B2A03985D0B3EF2709@qq.com>
X-QQ-XMAILINFO: Od8VqZhFMB3N6MTXXRD/kjiSQHngV8NtNxqL8nJw54gVioYYo8/QFxyFb8fX6S
	 iavVZDZGxiCZ0mMfgVL4r+vBZM+21yAOO/zuk8XCpG7lPAJIa/ThlFzcS9ip9ppfnAhYsHKDhPvb
	 OKLWYoUBtOoDJgf9GbPW9pTqtg5xVEBqolvol+F57Ej5RiCVTF8wnxBjtY5P4RQNWxSzmhnKFcA7
	 CcppGKQI5tFELqu2l6zsPc26OkBgm04bggCEH+Hshx6arVWa/g5vWsAn7ma9pBwTa0mGTCK+vyCO
	 7vDPcipub9kJDDaMhY3QsmMA94Bq6P60F+Lh9pfA/qN2Ixe0vcLr2/seUKftQKKeN4Fy0MdhN6FI
	 o9QkwiSG9zREdnzQowzSO7eNRC2jCt8UXW/sjybAcp4FP/SH+4exwBZsxyRufg/7aJkfbYGG+Fny
	 2GSg1w+Ijnx/caw9Dty+3NAPa23EOKjT37vaQ/uJZZT0QQ3egneXlBXBIsyh9XsCJz6HbrqawUpY
	 4nP2Yr5zk7ZF7IT3kCZp6PMTZJ2JOF/nwRZ5XK07xrDIQhksczENnxib6pO9BYAbkR+HjKNK+a/S
	 kQ1egjijmn/vAX6CU2Nq+7hRWvnTCjGszDLSFvkrIIut4SUBw6fdTPBWarBZd2Oo9tcCiCy2kL+g
	 WdlllkEP1SPcAduext62eZnOPcB0mOhjF8Y7MZt9JID1jW7XlFJZX3GCmaI/EU1Lg3h2GW8HkzYg
	 ULjTfnGbjr1aZJZ0hHSOrcOQW6msXK7xUQLCof5VrR72hcJHvU1dD6Hs2OsURCcERmwUFWuhNj1E
	 ugarLVcSc0v2tka+dGuJ6dVGAmD06U/Ij25mbvviSlp1G7vxtVL9VxelkAUo0aYQk427Tm3t6Cd/
	 igcuIeNt/j+dd64NxX2BN6fbbmOKgvoU23dsiHcN4KFm4bIwGQk/uLFBGiWyPKst2xVzGNDvvf+J
	 0UIS6m9do8I2fbYhmQwcbS6q41/01bK5CKqhO5hSkBRh56cDjlRYLl35h61EPOTtl4XxEYO8fVEy
	 8IyDqt7d2BrsJ0+C+35esXwDDCxIGNxfigtQbZGgQBRU3pGz/0t/qV4unKiUciJGnA9olj93Wbw+
	 KXYtLFFqv9T+XtTwGanJd0SRrRWqU6LlGFSkt8
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Yue Yang <xkeyc@qq.com>
To: stable@vger.kernel.org
Cc: sashal@kernel.org,
	linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Yue Yang <xkeyc@qq.com>
Subject: [PATCH 7.3.y v2] ntfs: don't let a fatal signal interrupt metadata reads
Date: Wed,  9 Dec 2026 11:40:49 +0800
X-OQ-MSGID: <20261209034049.56910-1-xkeyc@qq.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026-12-08-1-daily-reply-0006@kernel.org>
References: <2026-12-08-1-daily-reply-0006@kernel.org>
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

[ Upstream commit 136760737a7659518e5aaa17b2630246ad0b7f33 ]

read_mapping_folio() returns -EINTR when the caller has a fatal signal
pending while it waits for the read it submitted. ntfs reads its metadata
through it and treats the failure as a volume error, so killing a task
that waits on a metadata read turns the volume read-only with
errors=remount-ro. A read that is part of an update also stops the update
half way: killing an rm can leave clusters allocated in $Bitmap, an MFT
record in use without a directory entry, or a directory index with
entries that point to freed records. Killing a mount makes it fail with
bogus $AttrDef and $UpCase errors, or leaves the volume mounted read-only
with a bogus $MFTMirr or $BadClus error.

Add ntfs_read_metadata_folio(), which waits for the read uninterruptibly,
and use it for metadata reads. Named stream contents, compressed data and
the read-only bitmap scans through ntfs_get_locked_folio(), whose callers
do not report a volume error, keep using read_mapping_folio(). A named
stream write that is interrupted that way no longer reports a volume
error either. A killed task now waits for its metadata read to complete,
as it does on filesystems that use the buffer cache.

Closes: https://github.com/namjaejeon/linux-ntfs/issues/98
Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Fixes: 115380f9a2f9 ("ntfs: update mft operations")
Fixes: af0db57d4293 ("ntfs: update inode operations")
Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Fixes: 5218cd102aec ("ntfs: update misc operations")
Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
Cc: stable@vger.kernel.org
Signed-off-by: Yue Yang <xkeyc@qq.com>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Yue Yang: 7.3.y has no named streams, so call ntfs_read_metadata_folio()
  unconditionally in ntfs_inode_attr_pread() and
  __ntfs_inode_non_resident_attr_pwrite(), whose 7.3.y callers only read
  metadata. ]
Signed-off-by: Yue Yang <xkeyc@qq.com>
---
Changes in v2:
- Rebased on the 7.3 queue, which now has 8506a8031ebf ("ntfs: validate
  and reserve bad clusters at mount"). Keep upstream's
  ntfs_bitmap_check_used() hunk and update the backport note (Sasha Levin).
v1: https://lore.kernel.org/stable/tencent_0065434C62D14462BAC9C03174415B09810A@qq.com/

Tested on 7.3.8 plus the 7.3 queue (stable-queue ac7ae99136) in QEMU with
KASAN, lockdep and hung task detection, using the reproducers from the
upstream submission:
https://github.com/xkeyC/linux-ntfs/tree/eintr-repro
Twenty runs per scenario, SIGKILL unless noted. "base" is the queue
without this patch and "fix" is the queue with it.

  scenario    base                                  fix
  spread      read-only in run 2, ntfsck: 5 errors  clean (KILL and TERM)
  bigfile     read-only in run 2, ntfsck: 60 errors clean
  dir-rm      read-only in run 1                    clean (KILL and TERM)
  lookup      read-only in run 1                    clean (KILL and TERM)
  falloc      read-only in run 1                    clean
  write       read-only in run 8, ntfsck: 1 error   clean
  mount       the killed mount failed in 20 runs    mounted read-write in 20 runs
                                                    (KILL and TERM)
  mount-bc    mounted read-only in run 1            mounted read-write in 20 runs
                                                    (KILL and TERM)
  dir-create  -                                     clean
  eio         -                                     read-only from the real I/O
                                                    error (-5), task exits

mount-bc mounts a volume with 12 bad clusters recorded in $BadClus, each
in a different $Bitmap page, and kills mount(8) once it waits in
ntfs_bitmap_check_used(). The base driver and v1 of this backport both
fail there with "Failed to initialize $BadClus (-4). Mounting read-only."

There were no KASAN, lockdep or hung task reports. The named stream
scenario does not apply, as 7.3.y has no named stream support.

 fs/ntfs/aops.c     | 60 ++++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/attrib.c   |  2 +-
 fs/ntfs/bdev-io.c  |  2 +-
 fs/ntfs/bitmap.c   |  7 +++---
 fs/ntfs/dir.c      |  4 ++--
 fs/ntfs/inode.c    |  4 ++--
 fs/ntfs/lcnalloc.c |  2 +-
 fs/ntfs/logfile.c  |  4 ++--
 fs/ntfs/mft.c      | 20 ++++++++--------
 fs/ntfs/ntfs.h     |  4 ++++
 fs/ntfs/super.c    | 14 +++++------
 11 files changed, 93 insertions(+), 30 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index ad781674f..f7b5c9c45 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2025 LG Electronics Co., Ltd.
  */
 
+#include <linux/swap.h>
 #include <linux/writeback.h>
 
 #include "attrib.h"
@@ -304,6 +305,65 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
 			&ntfs_read_iomap_ops);
 }
 
+/**
+ * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
+ * @mapping:	address space of the metadata inode or block device
+ * @index:	page cache index to read
+ *
+ * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
+ * so a fatal signal cannot fail a metadata read in the middle of an update.
+ * The caller must not hold the lock of the folio at @index.
+ *
+ * Return: the uptodate folio with a reference held, or an ERR_PTR().
+ */
+struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
+				       pgoff_t index)
+{
+	struct folio *folio;
+	int err;
+
+	folio = filemap_get_folio(mapping, index);
+	if (!IS_ERR(folio)) {
+		if (folio_test_uptodate(folio))
+			goto out;
+		folio_put(folio);
+	}
+repeat:
+	folio = __filemap_get_folio(mapping, index, FGP_LOCK | FGP_CREAT,
+				    mapping_gfp_mask(mapping));
+	if (IS_ERR(folio))
+		return folio;
+	/* $MFT updates clear uptodate under the folio lock, so check it locked. */
+	if (folio_test_uptodate(folio))
+		goto unlock;
+
+	/* ->read_folio() unlocks the folio when the read completes. */
+	err = mapping->a_ops->read_folio(NULL, folio);
+	if (err) {
+		folio_put(folio);
+		if (err == AOP_TRUNCATED_PAGE)
+			goto repeat;
+		return ERR_PTR(err);
+	}
+	folio_lock(folio);
+	if (folio->mapping != mapping) {
+		/* Truncated while the read was in flight. */
+		folio_unlock(folio);
+		folio_put(folio);
+		goto repeat;
+	}
+	if (!folio_test_uptodate(folio)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return ERR_PTR(-EIO);
+	}
+unlock:
+	folio_unlock(folio);
+out:
+	folio_mark_accessed(folio);
+	return folio;
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio		= ntfs_read_folio,
 	.readahead		= ntfs_readahead,
diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 666db09ea..12444cbf3 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2350,7 +2350,7 @@ int ntfs_attr_set(struct ntfs_inode *ni, s64 ofs, s64 cnt, const u8 val)
 
 	index = ofs >> PAGE_SHIFT;
 	while (cnt) {
-		folio = read_mapping_folio(mapping, index, NULL);
+		folio = ntfs_read_metadata_folio(mapping, index);
 		if (IS_ERR(folio)) {
 			ret = PTR_ERR(folio);
 			ntfs_error(VFS_I(ni)->i_sb, "Failed to read a page %lu for attr %#x: %ld",
diff --git a/fs/ntfs/bdev-io.c b/fs/ntfs/bdev-io.c
index 4f27eed3b..afb1d1df3 100644
--- a/fs/ntfs/bdev-io.c
+++ b/fs/ntfs/bdev-io.c
@@ -99,7 +99,7 @@ int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size
 	for (; idx < idx_end; idx++, from = 0) {
 		u32 len;
 
-		folio = read_mapping_folio(sb->s_bdev->bd_mapping, idx, NULL);
+		folio = ntfs_read_metadata_folio(sb->s_bdev->bd_mapping, idx);
 		if (IS_ERR(folio)) {
 			ntfs_error(sb, "Unable to read %ld page", idx);
 			return PTR_ERR(folio);
diff --git a/fs/ntfs/bitmap.c b/fs/ntfs/bitmap.c
index af86fb1c1..0ad80255d 100644
--- a/fs/ntfs/bitmap.c
+++ b/fs/ntfs/bitmap.c
@@ -36,8 +36,7 @@ int ntfs_bitmap_check_used(struct ntfs_volume *vol, s64 start, s64 count,
 		return -EROFS;
 
 	while (count) {
-		folio = read_mapping_folio(mapping,
-					   start >> (PAGE_SHIFT + 3), NULL);
+		folio = ntfs_read_metadata_folio(mapping, start >> (PAGE_SHIFT + 3));
 		if (IS_ERR(folio))
 			return PTR_ERR(folio);
 
@@ -203,7 +202,7 @@ int __ntfs_bitmap_set_bits_in_run(struct inode *vi, const s64 start_bit,
 
 	/* Get the page containing the first bit (@start_bit). */
 	mapping = vi->i_mapping;
-	folio = read_mapping_folio(mapping, index, NULL);
+	folio = ntfs_read_metadata_folio(mapping, index);
 	if (IS_ERR(folio)) {
 		if (!is_rollback)
 			ntfs_error(vi->i_sb,
@@ -267,7 +266,7 @@ int __ntfs_bitmap_set_bits_in_run(struct inode *vi, const s64 start_bit,
 		folio_unlock(folio);
 		kunmap_local(kaddr);
 		folio_put(folio);
-		folio = read_mapping_folio(mapping, ++index, NULL);
+		folio = ntfs_read_metadata_folio(mapping, ++index);
 		if (IS_ERR(folio)) {
 			ntfs_error(vi->i_sb,
 				   "Failed to map subsequent page (error %li), aborting.",
diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 72edf9f2d..95a07d091 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -326,8 +326,8 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *dir_ni, const __le16 *uname,
 	 * of PAGE_SIZE and map the page cache page, reading it from
 	 * disk if necessary.
 	 */
-	folio = read_mapping_folio(ia_mapping, vcn <<
-			dir_ni->itype.index.vcn_size_bits >> PAGE_SHIFT, NULL);
+	folio = ntfs_read_metadata_folio(ia_mapping, vcn <<
+			dir_ni->itype.index.vcn_size_bits >> PAGE_SHIFT);
 	if (IS_ERR(folio)) {
 		ntfs_error(sb, "Failed to map directory index page, error %ld.",
 				-PTR_ERR(folio));
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 49a265582..9ee0dfe38 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3684,7 +3684,7 @@ s64 ntfs_inode_attr_pread(struct inode *vi, s64 pos, s64 count, u8 *buf)
 	index = pos >> PAGE_SHIFT;
 	do {
 		/* Update @index and get the next folio. */
-		folio = read_mapping_folio(mapping, index, NULL);
+		folio = ntfs_read_metadata_folio(mapping, index);
 		if (IS_ERR(folio))
 			break;
 
@@ -3823,7 +3823,7 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 				break;
 			}
 		} else {
-			folio = read_mapping_folio(mapping, index, NULL);
+			folio = ntfs_read_metadata_folio(mapping, index);
 			if (IS_ERR(folio)) {
 				ret = PTR_ERR(folio);
 				ntfs_error(vi->i_sb, "Failed to read a page %lu for attr %#x: %ld",
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 3ebcac4c2..7e00016f4 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -340,7 +340,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 		if (vol->lcn_empty_bits_per_page[index] == 0)
 			goto next_bmp_pos;
 
-		folio = read_mapping_folio(mapping, index, NULL);
+		folio = ntfs_read_metadata_folio(mapping, index);
 		if (IS_ERR(folio)) {
 			err = PTR_ERR(folio);
 			ntfs_error(vol->sb, "Failed to map page.");
diff --git a/fs/ntfs/logfile.c b/fs/ntfs/logfile.c
index 2f27ae7a3..cdc951309 100644
--- a/fs/ntfs/logfile.c
+++ b/fs/ntfs/logfile.c
@@ -367,7 +367,7 @@ static int ntfs_check_and_load_restart_page(struct inode *vi,
 		to_read = le32_to_cpu(rp->system_page_size) - size;
 		idx = (pos + size) >> PAGE_SHIFT;
 		do {
-			folio = read_mapping_folio(vi->i_mapping, idx, NULL);
+			folio = ntfs_read_metadata_folio(vi->i_mapping, idx);
 			if (IS_ERR(folio)) {
 				ntfs_error(vi->i_sb, "Error mapping LogFile page (index %lu).",
 						idx);
@@ -514,7 +514,7 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 				kunmap_local(kbase);
 				folio_put(folio);
 			}
-			folio = read_mapping_folio(mapping, idx, NULL);
+			folio = ntfs_read_metadata_folio(mapping, idx);
 			if (IS_ERR(folio)) {
 				ntfs_error(vol->sb, "Error mapping LogFile page (index %lu).",
 						idx);
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 04ea38a82..55c7240c2 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -143,7 +143,7 @@ static inline struct mft_record *map_mft_record_folio(struct ntfs_inode *ni)
 	}
 
 	/* Read, map, and pin the folio. */
-	folio = read_mapping_folio(mft_vi->i_mapping, index, NULL);
+	folio = ntfs_read_metadata_folio(mft_vi->i_mapping, index);
 	if (!IS_ERR(folio)) {
 		u8 *addr;
 
@@ -549,8 +549,8 @@ static int ntfs_sync_mft_mirror_unit(struct ntfs_volume *vol,
 	if (unit->folio_ofs + unit->len > folio_size(source))
 		return -EIO;
 
-	mirror = read_mapping_folio(vol->mftmirr_ino->i_mapping,
-				    mirror_file_ofs >> PAGE_SHIFT, NULL);
+	mirror = ntfs_read_metadata_folio(vol->mftmirr_ino->i_mapping,
+					  mirror_file_ofs >> PAGE_SHIFT);
 	if (IS_ERR(mirror))
 		return PTR_ERR(mirror);
 
@@ -1023,7 +1023,7 @@ static bool mft_reserved_is_free(struct ntfs_volume *vol,
 	if (!m)
 		return false;
 
-	folio = read_mapping_folio(vol->mft_ino->i_mapping, index, NULL);
+	folio = ntfs_read_metadata_folio(vol->mft_ino->i_mapping, index);
 	if (IS_ERR(folio))
 		goto free_m;
 
@@ -1199,8 +1199,8 @@ static s64 mft_bitmap_alloc_free_rec(struct ntfs_volume *vol,
 		 * for a zero bit.
 		 */
 		if (size) {
-			folio = read_mapping_folio(mftbmp_mapping,
-					ofs >> PAGE_SHIFT, NULL);
+			folio = ntfs_read_metadata_folio(mftbmp_mapping,
+							 ofs >> PAGE_SHIFT);
 			if (IS_ERR(folio)) {
 				ntfs_error(vol->sb, "Failed to read mft bitmap, aborting.");
 				return PTR_ERR(folio);
@@ -1387,8 +1387,8 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 	 * to us.
 	 */
 	ll = lcn >> 3;
-	folio = read_mapping_folio(vol->lcnbmp_ino->i_mapping,
-			ll >> PAGE_SHIFT, NULL);
+	folio = ntfs_read_metadata_folio(vol->lcnbmp_ino->i_mapping,
+					 ll >> PAGE_SHIFT);
 	if (IS_ERR(folio)) {
 		up_write(&mftbmp_ni->runlist.lock);
 		ntfs_error(vol->sb, "Failed to read from lcn bitmap.");
@@ -2199,7 +2199,7 @@ static int ntfs_mft_record_format(const struct ntfs_volume *vol, const s64 mft_n
 	}
 
 	/* Read, map, and pin the folio containing the mft record. */
-	folio = read_mapping_folio(mft_vi->i_mapping, index, NULL);
+	folio = ntfs_read_metadata_folio(mft_vi->i_mapping, index);
 	if (IS_ERR(folio)) {
 		ntfs_error(vol->sb, "Failed to map page containing mft record to format 0x%llx.",
 				(long long)mft_no);
@@ -2717,7 +2717,7 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	index = NTFS_MFT_NR_TO_PIDX(vol, bit);
 	ofs = NTFS_MFT_NR_TO_POFS(vol, bit);
 	/* Read, map, and pin the folio containing the mft record. */
-	folio = read_mapping_folio(vol->mft_ino->i_mapping, index, NULL);
+	folio = ntfs_read_metadata_folio(vol->mft_ino->i_mapping, index);
 	if (IS_ERR(folio)) {
 		ntfs_error(vol->sb, "Failed to map page containing allocated mft record 0x%llx.",
 				bit);
diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index cb69707c3..dcf827dae 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -290,6 +290,10 @@ static inline int ntfs_ffs(int x)
 	return r;
 }
 
+/* From fs/ntfs/aops.c */
+struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
+				       pgoff_t index);
+
 /* From fs/ntfs/bdev-io.c */
 int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size);
 int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size);
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index fcebeda01..20db3ba15 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -1154,8 +1154,8 @@ static bool check_mft_mirror(struct ntfs_volume *vol)
 				folio_put(mft_folio);
 			}
 			/* Get the $MFT page. */
-			mft_folio = read_mapping_folio(vol->mft_ino->i_mapping,
-					index, NULL);
+			mft_folio = ntfs_read_metadata_folio(vol->mft_ino->i_mapping,
+							     index);
 			if (IS_ERR(mft_folio)) {
 				ntfs_error(sb, "Failed to read $MFT.");
 				return false;
@@ -1163,8 +1163,8 @@ static bool check_mft_mirror(struct ntfs_volume *vol)
 			kmft_base = kmap_local_folio(mft_folio, 0);
 			kmft = kmft_base;
 			/* Get the $MFTMirr page. */
-			mirr_folio = read_mapping_folio(vol->mftmirr_ino->i_mapping,
-					index, NULL);
+			mirr_folio = ntfs_read_metadata_folio(vol->mftmirr_ino->i_mapping,
+							      index);
 			if (IS_ERR(mirr_folio)) {
 				ntfs_error(sb, "Failed to read $MFTMirr.");
 				goto mft_unmap_out;
@@ -1371,7 +1371,7 @@ static int check_windows_hibernation_status(struct ntfs_volume *vol)
 		goto iput_out;
 	}
 
-	folio = read_mapping_folio(vi->i_mapping, 0, NULL);
+	folio = ntfs_read_metadata_folio(vi->i_mapping, 0);
 	if (IS_ERR(folio)) {
 		ntfs_error(vol->sb, "Failed to read from hiberfil.sys.");
 		ret = PTR_ERR(folio);
@@ -1439,7 +1439,7 @@ static bool load_and_init_attrdef(struct ntfs_volume *vol)
 	while (index < max_index) {
 		/* Read the attrdef table and copy it into the linear buffer. */
 read_partial_attrdef_page:
-		folio = read_mapping_folio(ino->i_mapping, index, NULL);
+		folio = ntfs_read_metadata_folio(ino->i_mapping, index);
 		if (IS_ERR(folio))
 			goto free_iput_failed;
 		addr = kmap_local_folio(folio, 0);
@@ -1508,7 +1508,7 @@ static bool load_and_init_upcase(struct ntfs_volume *vol)
 	while (index < max_index) {
 		/* Read the upcase table and copy it into the linear buffer. */
 read_partial_upcase_page:
-		folio = read_mapping_folio(ino->i_mapping, index, NULL);
+		folio = ntfs_read_metadata_folio(ino->i_mapping, index);
 		if (IS_ERR(folio))
 			goto iput_upcase_failed;
 		addr = kmap_local_folio(folio, 0);
-- 
2.56.0

