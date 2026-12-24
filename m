Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125484;
	b=FRbyV0sOeDgpk4/Ukf0kr4BFoPQXiQHDSLgBTQ5sRA2nOMPGT95LBkickHWtVmNMxjdD
	 Uy7yKOoPLZq5Ix9kiOlOr3Y4GtfeS8X2UJrdGy+ERxUYmA3nFbAHCz31vvvlv/SYP6loQ
	 gElIjF+U0VtXsyt4o5Pwf9kre5nBU7akZgQks/wI8j3cq8Z57iyA1NzUPXSQC8RcJcZWX
	 XKhP6iYWxyJAEm5dn2n7mhvtXe9KArlqHNgoP30WLtzqS/zdluElBQ33LbvxiluU0aFCP
	 iktwYJfV+W38jJCtKa8ze+kSR/62XQhhvO1gwzVA1h4hFjXH3bWDLQWdPEJw3vDcIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125484;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K6gsjl39ZGkC0r1epnH5JnjxcRszvOeouhciiM79kxA=;
	b=ovsFfE0oyAYtU7WOJ5d4/sQg7up3eEt8opF7GY7dDFZhpAdUUMFHeiPkdgF7YBdajfL2
	 5kXFzPshqN5it5qgUSgC7VHqsG6+zC8AdXhSGsYe/q310nwX6u38mHi71d9ce6e6AMvMX
	 9Y/xSyC/QNsiGDcPeOKftZH1OGjybz0q427f7FN0gWMQZsvSjbrQUd8WcfEGd2brgALQ8
	 /aJGDdTJedlo48VtXpHtrcYtEfxy3hXPobyxEsA8E01lnstGIyJUwUVqLh2s6YCAz454i
	 Omkod1hhNUlZELJZQ0PqFJiDGXQXaSDjOycn1FWjYQ7XTKRiP4NlFckUJN6MpdXYQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MNKSfsTt;
	arc=none smtp.remote-ip=95.215.58.226
Received: from out-226.mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7490A606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7490A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MNKSfsTt
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w9CxuB6x+EH7XGXLZd1iBVjoHdnUwMIDvbS3o62737Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798125481; v=1; x=1798730281;
 b=MNKSfsTtGJvOoKx5ccMG6tZOkmjSd8ZfLLDQc003SMq+SxtPz9Z7oRNaVFT4//FJymKmFhFX
 kni9cC6iEihfyFNjV9KedqEvClPa/9Rtywa90GXVuHOaoKnBBjIbMoPtjKmaowktmosYPt/5SPP
 UT1BwfLBg82qqfG90LsT4sbI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8b79775429f1ab9;
	Thu, 24 Dec 2026 15:18:01 +0000
X-Mizu-Trace-ID: e8b79775429f1ab9
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: report physical address of resident extents in fiemap
Date: Thu, 24 Dec 2026 23:17:52 +0800
Message-ID: <20261224151752.665884-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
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

ntfs_read_iomap_begin_resident() leaves iomap->addr as 0 for IOMAP_INLINE
mappings, so fiemap reports fe_physical = 0 (the boot sector) for every
resident file. With 512-byte blocks a 512-byte resident file then looks
block-aligned despite carrying FIEMAP_EXTENT_NOT_ALIGNED, which
fiemap-tester rejects.

When IOMAP_REPORT is set, derive the on-disk byte offset of the resident
attribute value from the $MFT runlist, as ext4 and gfs2 do for
IOMAP_INLINE, and set iomap->addr to IOMAP_NULL_ADDR otherwise.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 616a40a7925a..ca95f2431c76 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -132,6 +132,25 @@ static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, lo
 	iomap->inline_data = kattr;
 	iomap->offset = 0;
 	iomap->length = attr_len;
+	iomap->addr = IOMAP_NULL_ADDR;
+	if (flags & IOMAP_REPORT) {
+		struct ntfs_volume *vol = base_ni->vol;
+		struct ntfs_inode *mft_ni = NTFS_I(vol->mft_ino);
+		u64 file_ofs = ((u64)ctx->ntfs_ino->mft_no <<
+				vol->mft_record_size_bits) +
+			       ((u8 *)kattr - (u8 *)ctx->mrec);
+		s64 vcn = ntfs_bytes_to_cluster(vol, file_ofs);
+		s64 lcn;
+
+		down_read(&mft_ni->runlist.lock);
+		lcn = ntfs_attr_vcn_to_lcn_nolock(mft_ni, vcn, false);
+		up_read(&mft_ni->runlist.lock);
+		if (lcn >= 0) {
+			iomap->bdev = inode->i_sb->s_bdev;
+			iomap->addr = ntfs_cluster_to_bytes(vol, lcn) +
+				      ntfs_bytes_to_cluster_off(vol, file_ofs);
+		}
+	}
 
 out:
 	if (ctx)

base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
-- 
2.53.0

