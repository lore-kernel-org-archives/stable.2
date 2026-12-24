Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128541;
	b=lKK+zcKS7hu2AFvgGJ/sdKomW4zs/4zpzfPM3+sIFVXwbWkOFhOqM/feXGhJMiVWHPmB
	 lCq0mHlraSzM6N3pNFoYjmIjI4Zr8h22iwYf4r8Y3qEzZiAQyMKTMxm1PINEvikTSGrDj
	 D9Bo7YXDlePwIMhzpQe60E6vWEeC/1N5nSruRKldVbKLKjrRho4Zzj/VWQPi0TboECfSp
	 y5n3r+/VeaQ8qYdT6qtUo/RAok3APmWj8/OFVV0O8/BTm/2nUNqunF6IulZsWJ8pV2/sn
	 Hpm31c17tBa1QbyhTImvtnLJMQC/aZAGRAMBrkMI8FkMRcFCHVTj/KmPypz3bP68pQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128541;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lL7AXGHA2Vdke5hbbPcVzlwCJiuvZdXfcZvJht+xSa8=;
	b=xMmui90tl73MSNPwNdW1a8jAlgidUUEwClOvLVudQ0+2kAoNHWkKfb4ZQDgcVf2p5sbv
	 Tw9bCYQ7alXzVF9068NJxByb+MmUQm9++CmFKjd27dEVJSM1CGS2UgPLJtHDVQSlceHv8
	 qt/Q5skIhjDpa2nZkaP60gQAN5xUlC6hQIOj3ICYsCMNi80pXxWEhqWRJce7IOnWgNKQb
	 xDxtePvxLAqW321B+Vj99xjU7i5f5yz08KkOcyHgv1GFK47CcYiH/aI0OQXdvn6rmcX8I
	 JNuyvSbYARq19AcKPTHG6NG8s5ihPPIPOCroDQZspNoqn7oBkbpgm8qZAsNAzco8Cdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b4Ls9P2X;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B91606A31A;
	Thu, 24 Dec 2026 16:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b4Ls9P2X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lL
	7AXGHA2Vdke5hbbPcVzlwCJiuvZdXfcZvJht+xSa8=; b=b4Ls9P2XNAEo+XlFBf
	+fS1/+vbIG9h5DobcBIbUC1evTFGgRRVCcZGK1/NhRIA4I2z2yg7dW8No+z+6EBC
	vaT1xuwJVPLCUTyBvrJGqacvSopQDnoCPT60UfkGIeSmZu7k0Jhgc5B0j3V/S37N
	U9JU3g7rMaffcCnnIhXgPcwW0=
Received: from liubaolin-ThinkPad-E15-Gen-2 (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v8+EQy1rztogQw--.6875S2;
	Fri, 25 Dec 2026 00:08:37 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	d3nchk@outlook.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Baolin Liu <liubaolin12138@163.com>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1] ntfs: accept $BadClus:$Bad covering the last partial cluster
Date: Fri, 25 Dec 2026 00:08:34 +0800
Message-ID: <20261224160834.3280951-1-liubaolin12138@163.com>
X-Mailer: git-send-email 2.51.0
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
X-CM-TRANSID:_____wD3v8+EQy1rztogQw--.6875S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWry5Ar1DJF4xGw1fCrW5trb_yoWrKw1Upr
	9ayrs3Kw1rJF9Fgws8KwsFgryfC345Gr4UJ3yDX3W2grn3tr1rJ3WDKr9YvFWvg3s8Jr1D
	Ja1Duw43ur93Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pimsU_UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QYY4mstQ4bLhQAA3Y

Windows sizes $Bad to the volume in bytes, so on a volume that does not
end on a cluster boundary $Bad covers one cluster more than nr_clusters,
with its allocated size rounded up to that cluster.  Since commit
8506a8031ebf ("ntfs: validate and reserve bad clusters at mount") such
a volume is mounted read-only.

Accept this layout when the volume does end in a partial cluster, and
let ntfs_validate_badclus() take the number of clusters $Bad has to
cover.  Mapped runs are still limited to the volume when the runlist is
decoded.

Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/super.c  | 32 ++++++++++++++++++++++++--------
 fs/ntfs/volume.h |  2 ++
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index a939484a01ae..77a67e2ff4d7 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -995,7 +995,8 @@ static bool parse_ntfs_boot_sector(struct ntfs_volume *vol,
 	 * Windows currently only uses 32 bits to save the clusters so we do
 	 * the same as it is much faster on 32-bit CPUs.
 	 */
-	ll = le64_to_cpu(b->number_of_sectors) >> sectors_per_cluster_bits;
+	vol->nr_sectors = le64_to_cpu(b->number_of_sectors);
+	ll = vol->nr_sectors >> sectors_per_cluster_bits;
 	if (ll >= 1ULL << 32) {
 		ntfs_error(vol->sb, "Cannot handle 64-bit clusters.");
 		return false;
@@ -1628,7 +1629,7 @@ static bool load_and_init_upcase(struct ntfs_volume *vol)
 }
 
 static int ntfs_validate_badclus(struct ntfs_volume *vol,
-		const struct runlist *runlist, s64 *bad_clusters)
+		const struct runlist *runlist, s64 clusters, s64 *bad_clusters)
 {
 	const struct runlist_element *rl = runlist->rl;
 	s64 next_vcn = 0, bad = 0;
@@ -1640,15 +1641,15 @@ static int ntfs_validate_badclus(struct ntfs_volume *vol,
 	for (i = 0; i < runlist->count; i++) {
 		if (!rl[i].length) {
 			if (i != runlist->count - 1 ||
-			    rl[i].vcn != vol->nr_clusters ||
+			    rl[i].vcn != clusters ||
 			    rl[i].lcn != LCN_ENOENT ||
-			    next_vcn != vol->nr_clusters)
+			    next_vcn != clusters)
 				return -EIO;
 			*bad_clusters = bad;
 			return 0;
 		}
 		if (rl[i].vcn != next_vcn || rl[i].length < 0 ||
-		    rl[i].length > vol->nr_clusters - next_vcn)
+		    rl[i].length > clusters - next_vcn)
 			return -EIO;
 		if (rl[i].lcn != LCN_HOLE) {
 			/* Each bad cluster is mapped to its own volume offset. */
@@ -1678,6 +1679,8 @@ static int load_and_check_badclus(struct ntfs_volume *vol)
 	struct ntfs_inode *ni;
 	s64 free_bits = 0;
 	u64 size = ntfs_cluster_to_bytes(vol, vol->nr_clusters);
+	u64 volume_size = vol->nr_sectors << vol->sector_size_bits;
+	s64 clusters = vol->nr_clusters;
 	size_t i;
 	int err;
 
@@ -1695,17 +1698,30 @@ static int load_and_check_badclus(struct ntfs_volume *vol)
 		goto iput_base;
 	}
 	ni = NTFS_I(bad_ino);
-	if (!NInoNonResident(ni) || NInoCompressed(ni) || NInoEncrypted(ni) ||
-	    ni->data_size != size || ni->allocated_size != size) {
+	if (!NInoNonResident(ni) || NInoCompressed(ni) || NInoEncrypted(ni)) {
 		err = -EIO;
 		goto iput_bad;
 	}
+	if (ni->data_size != size || ni->allocated_size != size) {
+		/*
+		 * Windows sizes $Bad to the volume in bytes, so with a final
+		 * partial cluster $Bad covers one cluster more than the volume
+		 * holds, and its allocation is rounded up to that cluster.  The
+		 * extra cluster lies beyond the volume, so it is always a hole.
+		 */
+		if (volume_size == size || ni->data_size != volume_size ||
+		    ni->allocated_size != size + vol->cluster_size) {
+			err = -EIO;
+			goto iput_bad;
+		}
+		clusters++;
+	}
 
 	down_write(&ni->runlist.lock);
 	err = ntfs_attr_map_whole_runlist(ni);
 	if (err)
 		goto unlock;
-	err = ntfs_validate_badclus(vol, &ni->runlist, &vol->bad_clusters);
+	err = ntfs_validate_badclus(vol, &ni->runlist, clusters, &vol->bad_clusters);
 	if (err)
 		goto unlock;
 	for (i = 0; i < ni->runlist.count - 1; i++) {
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index 911a27983e13..d43d6038916c 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -48,6 +48,7 @@
  * @index_record_size: in bytes
  * @index_record_size_mask: index_record_size - 1
  * @index_record_size_bits: log2(index_record_size)
+ * @nr_sectors: Volume size in sectors, as recorded in the boot sector.
  * @nr_clusters: Volume size in clusters == number of bits in lcn bitmap.
  * @mft_lcn: Cluster location of mft data.
  * @mftmirr_lcn: Cluster location of copy of mft.
@@ -125,6 +126,7 @@ struct ntfs_volume {
 	u32 index_record_size;
 	u32 index_record_size_mask;
 	u8 index_record_size_bits;
+	u64 nr_sectors;
 	s64 nr_clusters;
 	s64 bad_clusters;
 	s64 mft_lcn;
-- 
2.51.0

