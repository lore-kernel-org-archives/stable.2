Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898501;
	b=KGL/8pOTpMG6ZT6jjNbBU5pvH1e56q3FPFm4vLwV16nvI5JWJQm4VB7gw2deUsvg9sZq
	 AHookRHSsrZwtjDsaQQZD0RTdrUcUF+q5LvijlaTrqrCl35jqgcjlCocPCaKN42z/6SD+
	 zAGfxYdQULV810ewvP0eaWMC4XoHXS+epDlSv2oGWzNzyb6/7blixCoACVy4jlPbFgf1W
	 HuL6cgrFBq5KsC6SUsmBoDYXR/TlFnEgYtLu8f/WraE/7KSUaS4XFkts2exwj32gfcFQm
	 ZRs+Ys5GPEe8l6ZSHVDtPcdndWM6KDQcA0Mb06dhaJH+vPiTW40MvtnWZ1B6lpnWeMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898501;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h+QKczjfGNQVXtPeN2FCBPUWpeiOU8SCazmhuaCJz9s=;
	b=yQ5ekNVx/aHNjbGzO4uMWNeP5lA4qYfq5IwujxYjTxIMx1lQvH7IyAt6sHF33vFsWmfA
	 GLPn2DDlk0HstX+UsDnoJyuJ9fN8bLCmGo0psEyvct3hS2cl3u+/I8FTTkgvwoI/uwv8G
	 r1h7wR9arXhdmDx5c5idbJe2Yxotpmx9uFdZXR74gKf18wKjF1Ax3Evy4jJEYUEkuxZiB
	 ScH7j1n6aePumUexwQ7Ute0ernaEFvkdmOlaxsfkxQOPwEwtn2nADjeIkXqLafhnigXLx
	 Vx8otsqWR/wi6PevmEQAOUq6TPvSd/UxHbZH9e+ENG9DQH4be9b7Zicy+uzrKtKSQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w4o0sBny;
	arc=none smtp.remote-ip=91.218.175.127
Received: from out-127.mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E84D606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E84D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w4o0sBny
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jsINdxyhOycdcUZ8VwM636wB4mHyDv0NKintnnaHVWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798898499; v=1; x=1799503299;
 b=w4o0sBny4MxPQDhApe4nZU2gbW2ybj8FZLvlDIBL3N0szVr9c+co8m7wkbIMBLkgVoGwEzHX
 UXNu3SqiiehWFg4JsF42ld4YFRMouHtu5yATKwLU2QUDZ2a1fgrwVlP+Ns4ex4RA4rFZWdqjjnG
 wzeoYT8niPSgUrdebEI08nik=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e92a412a06e92cc;
	Sat, 02 Jan 2027 14:01:39 +0000
X-Mizu-Trace-ID: 6e92a412a06e92cc
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3] ntfs: report physical address of resident extents in fiemap
Date: Sat,  2 Jan 2027 22:01:28 +0800
Message-ID: <20270102140128.4170384-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102112752.3930769-1-baolin.liu@linux.dev>
References: <20270102112752.3930769-1-baolin.liu@linux.dev>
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

Fill the extents of a resident inode in ntfs_fiemap() without iomap:
the on-disk offset comes from the $MFT runlist, an extent ends where
the clusters of the MFT record stop being adjacent, and a failed lookup
is an error rather than address 0.  The extents are flagged
FIEMAP_EXTENT_ENCODED as well as FIEMAP_EXTENT_DATA_INLINE, since the
update sequence fixup replaces the last two bytes of every 512-byte
sector of the record.  They are copied to userspace after the locks
are released.  The read and seek paths are left alone.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v2:
- Flag the extents FIEMAP_EXTENT_ENCODED and fill them in ntfs_fiemap()
  directly: iomap has no way to set the flag.
- Take the MFT record number from the record the attribute was found
  in, which is an extent record if the attribute was moved there.
- Do not hold the MFT record lock while copying the extents to
  userspace.
- Follow whole runs of the $MFT runlist instead of single clusters,
  which also fixes the adjacency check for a value that starts at a
  cluster boundary.

Changes since v1:
- Look up the address for fiemap only; reads and seeks no longer take
  the $MFT runlist lock.
- Split the extent where the clusters of the MFT record are not
  adjacent.
- Return an error when the $MFT lookup fails.
---
 fs/ntfs/file.c | 146 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 145 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3f304f3d47de..21e84317f4c0 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -18,6 +18,7 @@
 #include <linux/fileattr.h>
 #include <linux/file.h>
 #include <linux/filelock.h>
+#include <linux/fiemap.h>
 #include <linux/list.h>
 #include <linux/overflow.h>
 #include <linux/rmap.h>
@@ -1361,13 +1362,156 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 	return 0;
 }
 
+struct ntfs_fiemap_extent {
+	u64 logical;
+	u64 phys;
+	u64 len;
+};
+
+/*
+ * ntfs_resident_fiemap - report the extents of a resident value
+ * @inode:	inode with a resident value
+ * @fieinfo:	extent information to fill
+ * @start:	offset in the inode at which to start the report
+ * @len:	length of the range to report
+ *
+ * A resident value is stored inside an MFT record, so its extents are ranges
+ * of the $MFT data attribute.  With clusters smaller than an MFT record the
+ * record can occupy clusters that are not adjacent on disk, so end an extent
+ * where the clusters stop being adjacent.
+ *
+ * The extents are flagged FIEMAP_EXTENT_ENCODED: on disk the last two bytes
+ * of every 512-byte sector of an MFT record hold the update sequence number
+ * in place of the value's data, so reading an extent from the device does not
+ * return the value verbatim across sector ends.  This is also why the extents
+ * are not reported through iomap, which cannot flag them as encoded.
+ *
+ * The extents are collected under the locks and copied to userspace only once
+ * the locks are released, as the copy may sleep.
+ *
+ * Return 0 on success or a negative error code.  Nothing is reported and 0 is
+ * returned if @start is at or beyond the end of the value.
+ */
+static int ntfs_resident_fiemap(struct inode *inode,
+		struct fiemap_extent_info *fieinfo, u64 start, u64 len)
+{
+	struct ntfs_inode *base_ni, *mft_ni, *ni = NTFS_I(inode);
+	struct ntfs_attr_search_ctx *ctx;
+	struct ntfs_volume *vol = ni->vol;
+	struct ntfs_fiemap_extent *extent, *extents;
+	loff_t attr_len, i_size;
+	u64 cur, end, mft_ofs, size;
+	int err, i, nr_extents = 0;
+
+	/* A value lies in one MFT record, so it spans at most this many runs. */
+	extents = kmalloc_array((vol->mft_record_size >> vol->cluster_size_bits) + 1,
+			sizeof(*extents), GFP_KERNEL);
+	if (!extents)
+		return -ENOMEM;
+
+	base_ni = ntfs_base_inode(ni);
+	mutex_lock(&base_ni->mrec_lock);
+	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
+	if (IS_ERR(ctx)) {
+		err = PTR_ERR(ctx);
+		goto unlock;
+	}
+	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len, CASE_SENSITIVE,
+			0, NULL, 0, ctx);
+	if (err)
+		goto put_ctx;
+
+	attr_len = le32_to_cpu(ctx->attr->data.resident.value_length);
+	if (attr_len > ni->initialized_size)
+		attr_len = ni->initialized_size;
+	i_size = i_size_read(inode);
+	if (attr_len > i_size)
+		attr_len = i_size;
+	if (start >= (u64)attr_len)
+		goto put_ctx;
+	end = min_t(u64, attr_len, start + len);
+
+	/*
+	 * Offset in $MFT of the value, in the record @ctx has mapped, which is
+	 * an extent record rather than the base one if the attribute has been
+	 * moved there.
+	 */
+	mft_ofs = ((u64)ctx->ntfs_ino->mft_no << vol->mft_record_size_bits) +
+		  ((u8 *)ctx->attr - (u8 *)ctx->mrec) +
+		  le16_to_cpu(ctx->attr->data.resident.value_offset);
+	mft_ni = NTFS_I(vol->mft_ino);
+
+	down_read(&mft_ni->runlist.lock);
+	for (cur = start; cur < end; cur += size) {
+		struct runlist_element *rl;
+		s64 vcn, lcn;
+		u64 run_end;
+
+		vcn = ntfs_bytes_to_cluster(vol, mft_ofs + cur);
+		lcn = ntfs_attr_vcn_to_lcn_nolock(mft_ni, vcn, false);
+		if (lcn < 0) {
+			err = lcn == LCN_ENOMEM ? -ENOMEM : -EIO;
+			break;
+		}
+		rl = __ntfs_attr_find_vcn_nolock(&mft_ni->runlist, vcn);
+		if (IS_ERR(rl)) {
+			err = -EIO;
+			break;
+		}
+		/* Offset in the value at which the run holding @cur ends. */
+		run_end = ntfs_cluster_to_bytes(vol, rl->vcn + rl->length) - mft_ofs;
+
+		size = min(end, run_end) - cur;
+		extent = &extents[nr_extents++];
+		extent->logical = cur;
+		extent->phys = ntfs_cluster_to_bytes(vol, lcn) +
+			       ntfs_bytes_to_cluster_off(vol, mft_ofs + cur);
+		extent->len = size;
+	}
+	up_read(&mft_ni->runlist.lock);
+
+put_ctx:
+	ntfs_attr_put_search_ctx(ctx);
+unlock:
+	mutex_unlock(&base_ni->mrec_lock);
+	if (err)
+		goto free;
+
+	for (i = 0; i < nr_extents; i++) {
+		u32 flags = FIEMAP_EXTENT_DATA_INLINE | FIEMAP_EXTENT_ENCODED;
+
+		/* An extent ending at the end of the value ends the file. */
+		if (extents[i].logical + extents[i].len >= (u64)attr_len)
+			flags |= FIEMAP_EXTENT_LAST;
+		err = fiemap_fill_next_extent(fieinfo, extents[i].logical,
+				extents[i].phys, extents[i].len, flags);
+		if (err)
+			break;
+	}
+	if (err > 0)
+		err = 0;
+free:
+	kfree(extents);
+	return err;
+}
+
 int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		u64 start, u64 len)
 {
+	int err;
+
 	if (NInoWofCompressed(NTFS_I(inode)))
 		return -EOPNOTSUPP;
 
-	return iomap_fiemap(inode, fieinfo, start, len, ntfs_read_iomap_next);
+	if (NInoNonResident(NTFS_I(inode)))
+		return iomap_fiemap(inode, fieinfo, start, len,
+				ntfs_read_iomap_next);
+
+	err = fiemap_prep(inode, fieinfo, start, &len, 0);
+	if (err)
+		return err;
+
+	return ntfs_resident_fiemap(inode, fieinfo, start, len);
 }
 
 static const char *ntfs_get_link(struct dentry *dentry, struct inode *inode,

base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.53.0

