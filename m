Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889295;
	b=RfVwKgDiqI0J0Wbiw8/DeCopaxFcMVYwL7wxoGFsWggUbgcdrDtswX5c9x8INddF4c3D
	 MerkdMGCx/Q4WBKub6xOYtCVxVDS/9pJPfnuB3kQ6VuI9pYEzCMemdXs3RiSFjW5JN7so
	 mh68XL6UOzGxd9PXUsPCh7pDR1WJUUZT477N3O8HpVg24N2xpaaoVlqSGKhHzucjK+x1p
	 11kxBhAohPKBtcuX71S2Rqx1xhS3ueNlDHgVnNOD6llUEKmCgtNCkXm6wCXrHJx9RI2H3
	 NbeAG5tPDebDFa9Ufm+/+MjW2Byp8kf1JBC6HwjNNFRTJmCSQE5m72i7rATvA6BNkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889295;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=O4oYmmAqLqPJkjlPqOGGBcZVSeSj6V/Uk7nXiEHAzcQ=;
	b=bN9oqy0zfdcytO6KJ73h0plPNeP/uJ0fVrzhH2VBaN8O9FYZEU2zrCtyFL8u/cuvT1Fd
	 90y8O5maZBYpq9F1trl3lxUolDW6lpqogasLAsBDcU3VrxTJg7AZjNFM36yvhpwx7dyZZ
	 crEDfbj0f4z8gT2ARGfnkhQFsBTMW7m00pgvSl661bpsdQ/96Iv2jDYr7+iYmpbH1AJ9V
	 WhC7rtStRzp6RBsCJpj0IjlAJ0saikVgAe+ff4oT08NBkXZc2vtUtpUVtD4EVst4vpjX6
	 HpxHE4KUSlV0r5HxcaSvkCNChHXBRMbLcSLE4VN2JbVMlSIo4CKvNB8eHLQCaiCGoOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.88
Received: from out-88.mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67366606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67366606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: stable@vger.kernel.org
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 131a7273ab515084;
	Sat, 02 Jan 2027 11:28:04 +0000
X-Mizu-Trace-ID: 131a7273ab515084
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: report physical address of resident extents in fiemap
Date: Sat,  2 Jan 2027 19:27:52 +0800
Message-ID: <20270102112752.3930769-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151752.665884-1-baolin.liu@linux.dev>
References: <20261224151752.665884-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

iomap->addr stays 0 for IOMAP_INLINE mappings, so fiemap reports
fe_physical = 0, the boot sector, for every resident file, which
fiemap-tester rejects.

Give fiemap its own iomap begin, ntfs_fiemap_iomap_begin(), that derives
the on-disk offset of the resident value from the $MFT runlist.  The
mapping ends where the clusters of the MFT record stop being adjacent,
and a failed lookup is returned as an error instead of address 0.  The
read and seek paths are left alone.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v1:
- Look up the address for fiemap only; reads and seeks no longer take
  the $MFT runlist lock.
- Split the extent where the clusters of the MFT record are not
  adjacent.
- Return an error when the $MFT lookup fails.

The two bytes the update sequence fixup puts at the end of each
512-byte sector of an MFT record are not file data, so the reported
range is not a verbatim copy across sector ends.  The extent is
reported as FIEMAP_EXTENT_DATA_INLINE; iomap cannot set
FIEMAP_EXTENT_ENCODED.
---
 fs/ntfs/file.c  |  2 +-
 fs/ntfs/iomap.c | 94 ++++++++++++++++++++++++++++++++++++++++++++++---
 fs/ntfs/iomap.h |  1 +
 3 files changed, 91 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index a947b25ece95..c4d01596e397 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1346,7 +1346,7 @@ int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 	if (NInoWofCompressed(NTFS_I(inode)))
 		return -EOPNOTSUPP;
 
-	return iomap_fiemap(inode, fieinfo, start, len, ntfs_read_iomap_next);
+	return iomap_fiemap(inode, fieinfo, start, len, ntfs_fiemap_next);
 }
 
 static const char *ntfs_get_link(struct dentry *dentry, struct inode *inode,
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 5a1a51e1c795..226398cca3ec 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -80,8 +80,28 @@ const struct iomap_write_ops ntfs_iomap_folio_ops = {
 	.put_folio = ntfs_iomap_put_folio,
 };
 
+/*
+ * ntfs_mft_lcn - look up the cluster holding a byte of an MFT record
+ * @vol:		volume the record belongs to
+ * @file_ofs:		byte offset into $MFT
+ *
+ * Return the logical cluster number, or a negative LCN_ code.
+ */
+static s64 ntfs_mft_lcn(struct ntfs_volume *vol, u64 file_ofs)
+{
+	struct ntfs_inode *mft_ni = NTFS_I(vol->mft_ino);
+	s64 vcn = ntfs_bytes_to_cluster(vol, file_ofs);
+	s64 lcn;
+
+	down_read(&mft_ni->runlist.lock);
+	lcn = ntfs_attr_vcn_to_lcn_nolock(mft_ni, vcn, false);
+	up_read(&mft_ni->runlist.lock);
+	return lcn;
+}
+
 static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
-		unsigned int flags, struct iomap *iomap, bool keep_mrec_lock)
+		unsigned int flags, struct iomap *iomap, bool keep_mrec_lock,
+		bool fiemap)
 {
 	struct ntfs_inode *base_ni, *ni = NTFS_I(inode);
 	struct ntfs_attr_search_ctx *ctx;
@@ -132,6 +152,59 @@ static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, lo
 	iomap->inline_data = kattr;
 	iomap->offset = 0;
 	iomap->length = attr_len;
+	if (fiemap) {
+		/*
+		 * A resident value is stored inside an MFT record, that is in
+		 * the $MFT data attribute.  Report where the part of the value
+		 * starting at @offset lies.  With clusters smaller than an MFT
+		 * record the record can occupy clusters that are not adjacent,
+		 * so follow the clusters of the record and end the mapping
+		 * where they stop being adjacent on disk.
+		 *
+		 * On disk the last two bytes of every 512-byte sector of the
+		 * record hold the update sequence number in place of file
+		 * data, so the reported range is not a verbatim copy of the
+		 * data across sector ends.  The extent is reported as data
+		 * that is inline with metadata.
+		 */
+		struct ntfs_volume *vol = base_ni->vol;
+		u64 file_ofs = ((u64)base_ni->mft_no << vol->mft_record_size_bits) +
+			       ((u8 *)kattr - (u8 *)ctx->mrec) + offset;
+		loff_t len = min_t(loff_t, attr_len - offset,
+				   vol->cluster_size -
+				   ntfs_bytes_to_cluster_off(vol, file_ofs));
+		s64 lcn;
+
+		lcn = ntfs_mft_lcn(vol, file_ofs);
+		if (lcn < 0) {
+			err = lcn == LCN_ENOMEM ? -ENOMEM : -EIO;
+			goto out;
+		}
+
+		/*
+		 * @len starts inside the first cluster of the mapping, so the
+		 * cluster at @file_ofs + @len is the one after the
+		 * @len / cluster_size clusters that follow it.
+		 */
+		while (len < attr_len - offset) {
+			s64 next_lcn = ntfs_mft_lcn(vol, file_ofs + len);
+
+			if (next_lcn < 0) {
+				err = next_lcn == LCN_ENOMEM ? -ENOMEM : -EIO;
+				goto out;
+			}
+			if (next_lcn != lcn + 1 + (len >> vol->cluster_size_bits))
+				break;
+			len += vol->cluster_size;
+		}
+
+		iomap->bdev = inode->i_sb->s_bdev;
+		iomap->addr = ntfs_cluster_to_bytes(vol, lcn) +
+			      ntfs_bytes_to_cluster_off(vol, file_ofs);
+		iomap->inline_data = kattr + offset;
+		iomap->offset = offset;
+		iomap->length = min_t(loff_t, len, attr_len - offset);
+	}
 
 out:
 	if (ctx)
@@ -273,20 +346,21 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 
 static int __ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap,
-		bool need_unwritten, bool keep_mrec_lock)
+		bool need_unwritten, bool keep_mrec_lock, bool fiemap)
 {
 	if (NInoNonResident(NTFS_I(inode)))
 		return ntfs_read_iomap_begin_non_resident(inode, offset, length,
 				flags, iomap, need_unwritten);
 	return ntfs_read_iomap_begin_resident(inode, offset, length,
-					     flags, iomap, keep_mrec_lock);
+					     flags, iomap, keep_mrec_lock,
+					     fiemap);
 }
 
 static int ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
 	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
-			srcmap, true, true);
+			srcmap, true, true, false);
 }
 
 static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
@@ -302,6 +376,16 @@ static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 DEFINE_IOMAP_ITER_NEXT_END(ntfs_read_iomap_next, ntfs_read_iomap_begin,
 		ntfs_read_iomap_end);
 
+static int ntfs_fiemap_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
+		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
+{
+	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
+			srcmap, true, true, true);
+}
+
+DEFINE_IOMAP_ITER_NEXT_END(ntfs_fiemap_next, ntfs_fiemap_iomap_begin,
+		ntfs_read_iomap_end);
+
 /*
  * Check that the cached iomap still matches the NTFS runlist before
  * iomap_zero_range() is called. if the runlist changes while iomap is
@@ -339,7 +423,7 @@ static int ntfs_seek_iomap_begin(struct inode *inode, loff_t offset, loff_t leng
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
 	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
-			srcmap, false, false);
+			srcmap, false, false, false);
 }
 
 static int ntfs_zero_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
diff --git a/fs/ntfs/iomap.h b/fs/ntfs/iomap.h
index 726bd3e5f0f1..dbd62a568174 100644
--- a/fs/ntfs/iomap.h
+++ b/fs/ntfs/iomap.h
@@ -13,6 +13,7 @@
 #include "inode.h"
 
 DECLARE_IOMAP_ITER_NEXT(ntfs_read_iomap_next);
+DECLARE_IOMAP_ITER_NEXT(ntfs_fiemap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_seek_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_page_mkwrite_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_dio_iomap_next);

base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.53.0

