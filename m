Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129872;
	b=jGabmuZjeobdufEBl8dTIreFRi7fz38udDzpywqzL3NXHYzovvuv1MlGTaY6RWwhAXKd
	 3VkxBYTIDnLGjjA7gQCHMLcMXtUN6fZrCfu4AKkOUPg7jeUIraUw+HBDmr+AqqNfCO8RP
	 CPgCWX6QuJnDL2DNkmurOLu1VIQZe9j64RYVlTWip3hwU37rfQC6xz3Nm0L4NwUx63MiB
	 5oAEG86ahrIX6tZSTm5zb23uaf3IORVUx0ZTHauIj+I/GV9sKtMmM7FM22ybMLZxHT9Ua
	 LFFK7D3Du64l0xMrMQXsZ1FIEsiGGw9KgtTgu8mp7Oc9BvGzR4do5NAQQaL0bxJhx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129872;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OFHak3FvlPGL5yUOwLWm8tcLSdGh99ml643yNXjq/8Y=;
	b=Uk9ysCM6PDnbvhsAAwD9fzL4ZA7kfcxFxSUgiG65t/zUfXHuQv6krTfNf4Sj/bRcnIlK
	 TjzIT5b/Z/0zBVE/IP1u0J86FUL7rFglWqOviMJA9kVf0Oj2+vWEvNPV1n3fLMh0WHtE3
	 I64nagD7hKUzVYKTLSDEoBZKznwqv8WGfJG81zF9dL3LsOqFOK8jCzOJmpu7I5gFOzWk7
	 yuMwXE15WrH9j9GRrANh081tXPDmxlsXgENjf6tCWR15mmO9dGuxLh2lmKwbIidR099WC
	 OWOPpuwVczsv5gYNX5kiRGc06Nk+2jjE38IEoiLRCNI1flQKWiVVWRcxDrXVZsMhUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="iEK/EJgr";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23310606A31A;
	Thu, 24 Dec 2026 16:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23310606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iEK/EJgr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OF
	Hak3FvlPGL5yUOwLWm8tcLSdGh99ml643yNXjq/8Y=; b=iEK/EJgrifweoHG6kI
	l98oYlyUo7iDK9RYeIYD/Dk5rD0Yf1zZZl7eA4OK1a4bNMLQGcYaZ/wdO+pXOEyc
	7cvfKWLXLfGV14kHP2JC4SNoUkVw05aqWPRogkdnyQeRhEoeBwfufXVzHdX3Zncx
	VSGQRe18ASl7KAimnx8A2FERk=
Received: from liubaolin-ThinkPad-E15-Gen-2 (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD318afSC1ru8uDQA--.18369S2;
	Fri, 25 Dec 2026 00:30:24 +0800 (CST)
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
Subject: [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial cluster
Date: Fri, 25 Dec 2026 00:30:13 +0800
Message-ID: <20261224163013.3317969-1-liubaolin12138@163.com>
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
X-CM-TRANSID:_____wD318afSC1ru8uDQA--.18369S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFy7Jw17Zw18Kr4Duw48Zwb_yoW7Gw4xpr
	Zayrs3K3WrJF9FgwsxKwsFgryfC345Gr4UJ3yDXw12grnayw1rJF1DKr9Y9FWvg3s8Jr1D
	JanF9w47ur93Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pilksDUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QFgK2stSKFYRgAA3S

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
Changes in v2:
- Drop the unused vol parameter from ntfs_validate_badclus(), as
  sashiko pointed out.
- Link to v1: https://lore.kernel.org/all/20261224160834.3280951-1-liubaolin12138@163.com/
 fs/ntfs/super.c  | 34 +++++++++++++++++++++++++---------
 fs/ntfs/volume.h |  2 ++
 2 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index a939484a01ae..6271fa33761b 100644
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
@@ -1627,8 +1628,8 @@ static bool load_and_init_upcase(struct ntfs_volume *vol)
 	return false;
 }
 
-static int ntfs_validate_badclus(struct ntfs_volume *vol,
-		const struct runlist *runlist, s64 *bad_clusters)
+static int ntfs_validate_badclus(const struct runlist *runlist, s64 clusters,
+				 s64 *bad_clusters)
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
+	err = ntfs_validate_badclus(&ni->runlist, clusters, &vol->bad_clusters);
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

