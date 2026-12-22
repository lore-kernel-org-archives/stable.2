Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910455;
	b=jqZi/rIdjq7I+14Y2XkVrFavBx+yo1iGO8FoyuMMjCw9EYdCZjNFA988gG/HAv8saFLG
	 vTvVGwDPi88VVXDdLRULV4Naq1awF55V87WaF/wazgyjuVPd/1JPjaMQqxUZLzV0kTo2d
	 O6dxWU/aLdK6JuszOU5YElqdRHYSPJzuVmFJSfQXY5O0ehZnFi9V7uXSeZd/eWSeJ1X2c
	 j/Dqxxw+lqlcik/l1olO3MM2cnWxRwuJQpVqK1wTdl7xduRSfnZfka6YWPzzuLntfIEoi
	 1d9fsgFAp8RWPkpQtb2zOrUKkhErODSi1NVuUbrxz0HFlsqSeYerPkXhOkyJBbPsDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910455;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:To:Message-Id:
	 Mime-Version:X-Lms-Return-Path:Cc:From:Subject:Date:
	 Content-Transfer-Encoding:Content-Type;
	bh=fp73mQptn+7/MFC2LkFeJdr4OpyO6N5/3ARIlBvhzCs=;
	b=N5zZUryOnf7MjqI2iMtZfHHAHo969oifSCC0VJgA+lVt9abNdpWVrHwZEeOT11vC17nD
	 8/jULm9rjxQgzxpzCeZUtTNfDFYifLqCLmpHqLOn2kkztgLNKcmstFDRMP03MHwfr97Ns
	 wHFLf3xLrSrMb80VCdx9+xYJFCGPyZFbzbtqly620kedq79il7BiuttmjCr9PX/Yc0QxQ
	 /vc478wSQ5fsQ8lnr0tra4DGWy73c549B961fVJkdAYSSUhW9hTcI505R1S2LqMUePm+k
	 bghb1KZn5LnQ1zKKRKVwLhUIVwnpQSm3bkhnrkNRcNmepsZ3eoXmHS+gsUPWArOPZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=S47wwtcj;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FEA606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FEA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=S47wwtcj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910449; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fp73mQptn+7/MFC2LkFeJdr4OpyO6N5/3ARIlBvhzCs=;
 b=S47wwtcjlaHdwlNI7Ga1QZSa+IqSeSqjBz/iXtVLX5K/Yqrkzc1mOnH9Nd6RpYOAGDQ/Rv
 +TD0bllvAfpzSHtUoW2xz0QGDNzCEPihwT3F7GioOaTyxTtDZq73fo+OPxEklRjgy1XcOD
 shx1PPMzVCyyGZB5mhMYcsPzYg1fWns+lCY3h6bE2R1WIPvW691IIzMq7rIbW7B9QDd42A
 OcwHrXNs2xPZovnpk8CokUY2IMrWhuT+1G3/0safUe3D37XtEuqehJ58yd1Gw1MFrH6P0k
 V6Ps3bs13J9Z+ENNmdZGLUCVBFhFCtGJrmxheHJzpFPIJ70EElKWvRofc2GB8A==
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Message-Id: <20261222113355.1448910-1-maxing.lan@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b29efb0+0d1396+vger.kernel.org+maxing.lan@bytedance.com>
Cc: "Jan Kara" <jack@suse.cz>, "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, "Ye Bin" <yebin10@huawei.com>, 
	<linux-ext4@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH] ext4: bound online discard scan and keep WAS_TRIMMED in FITRIM
Date: Tue, 22 Dec 2026 11:33:55 +0800
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

Commit 68da4c44b994 ("ext4: fix inconsistent between segment fstrim and
full fstrim") changed ext4_try_to_trim_range() to extend each free
extent up to the end of the block group (last + 1) for segmented FITRIM.
Because ext4_discard_work() shares this helper, online discard scans
past the freed extent into adjacent trailing free space, amplifying
discard I/O and temporarily marking unrelated free clusters used while
discard runs.

EXT4_MB_GRP_WAS_TRIMMED also belongs only to FITRIM, which pairs it with
s_last_trim_minblks; online discard does not maintain that state.
Leaving the flag update inside ext4_try_to_trim_range() would even mark
a group trimmed on a bounded scan ending at last - 1, where
mb_find_next_bit() returns last without inspecting cluster last.

Separate these two responsibilities: pass an explicit upper bound
@limit to ext4_try_to_trim_range() and move EXT4_MB_GRP_SET_TRIMMED()
into ext4_trim_all_free().  Online discard bounds both start and end
scans to the freed extent, while FITRIM keeps straddling-extent
extension to group end and owns EXT4_MB_GRP_WAS_TRIMMED.

In a 5-round non-debug KVM benchmark on memory-backed null_blk
(-o discard, deleting 24 MiB of 64 KiB files across 6 block groups with
90% trailing free space), this reduces issued discard volume from
4106 MiB (171x) to 24 MiB (1.0x), cuts block-layer discard ticks by
3.7x (zero-latency) to 11.0x (200 us, 2 MiB discard_max_bytes),
eliminates the 100% cross-group fallback (median 0%), and cuts max
fallocate tail stalls by 4.1x during concurrent allocation, while
keeping full and 64 MiB segmented FITRIM byte-identical with no
timing regression.

Fixes: 68da4c44b994 ("ext4: fix inconsistent between segment fstrim and full fstrim")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/mballoc.c | 52 +++++++++++++++++++++++++++++------------------
 1 file changed, 32 insertions(+), 20 deletions(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..48251d8e497c 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -430,7 +430,8 @@ static int ext4_mb_scan_group(struct ext4_allocation_context *ac,
 
 static int ext4_try_to_trim_range(struct super_block *sb,
 		struct ext4_buddy *e4b, ext4_grpblk_t start,
-		ext4_grpblk_t max, ext4_grpblk_t minblocks);
+		ext4_grpblk_t end, ext4_grpblk_t limit,
+		ext4_grpblk_t minblocks, ext4_grpblk_t *next_cluster);
 
 /*
  * The algorithm using this percpu seq counter goes below:
@@ -3676,9 +3677,12 @@ static void ext4_discard_work(struct work_struct *work)
 				}
 			}
 
+			ext4_grpblk_t end = fd->efd_start_cluster +
+					    fd->efd_count - 1;
+
 			ext4_lock_group(sb, grp);
 			ext4_try_to_trim_range(sb, &e4b, fd->efd_start_cluster,
-						fd->efd_start_cluster + fd->efd_count - 1, 1);
+					       end, end, 1, NULL);
 			ext4_unlock_group(sb, grp);
 		}
 		kmem_cache_free(ext4_free_data_cachep, fd);
@@ -6926,36 +6930,37 @@ static bool ext4_trim_interrupted(void)
 	return fatal_signal_pending(current) || freezing(current);
 }
 
+/*
+ * Trim free extents starting in [start, end], extending each extent up to
+ * @limit.  On completion without error or interruption, store the first
+ * cluster past the scanned range in *@next_cluster if non-NULL.
+ */
 static int ext4_try_to_trim_range(struct super_block *sb,
 		struct ext4_buddy *e4b, ext4_grpblk_t start,
-		ext4_grpblk_t max, ext4_grpblk_t minblocks)
+		ext4_grpblk_t end, ext4_grpblk_t limit,
+		ext4_grpblk_t minblocks, ext4_grpblk_t *next_cluster)
 __acquires(ext4_group_lock_ptr(sb, e4b->bd_group))
 __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
 {
-	ext4_grpblk_t next, count, free_count, last, origin_start;
-	bool set_trimmed = false;
+	ext4_grpblk_t next, count, free_count;
 	void *bitmap;
 
 	if (unlikely(EXT4_MB_GRP_BBITMAP_CORRUPT(e4b->bd_info)))
 		return 0;
 
-	last = ext4_last_grp_cluster(sb, e4b->bd_group);
+	limit = min(limit, ext4_last_grp_cluster(sb, e4b->bd_group));
+	end = min(end, limit);
 	bitmap = e4b->bd_bitmap;
-	if (start == 0 && max >= last)
-		set_trimmed = true;
-	origin_start = start;
 	start = max(e4b->bd_info->bb_first_free, start);
 	count = 0;
 	free_count = 0;
 
-	while (start <= max) {
-		start = mb_find_next_zero_bit(bitmap, max + 1, start);
-		if (start > max)
+	while (start <= end) {
+		start = mb_find_next_zero_bit(bitmap, end + 1, start);
+		if (start > end)
 			break;
 
-		next = mb_find_next_bit(bitmap, last + 1, start);
-		if (origin_start == 0 && next >= last)
-			set_trimmed = true;
+		next = mb_find_next_bit(bitmap, limit + 1, start);
 
 		if ((next - start) >= minblocks) {
 			int ret = ext4_trim_extent(sb, start, next - start, e4b);
@@ -6980,8 +6985,8 @@ __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
 			break;
 	}
 
-	if (set_trimmed)
-		EXT4_MB_GRP_SET_TRIMMED(e4b->bd_info);
+	if (next_cluster)
+		*next_cluster = max(start, end + 1);
 
 	return count;
 }
@@ -7019,10 +7024,17 @@ ext4_trim_all_free(struct super_block *sb, ext4_group_t group,
 	ext4_lock_group(sb, group);
 
 	if (!EXT4_MB_GRP_WAS_TRIMMED(e4b.bd_info) ||
-	    minblocks < EXT4_SB(sb)->s_last_trim_minblks)
-		ret = ext4_try_to_trim_range(sb, &e4b, start, max, minblocks);
-	else
+	    minblocks < EXT4_SB(sb)->s_last_trim_minblks) {
+		ext4_grpblk_t last = ext4_last_grp_cluster(sb, group);
+		ext4_grpblk_t next = 0;
+
+		ret = ext4_try_to_trim_range(sb, &e4b, start, max,
+					     last, minblocks, &next);
+		if (start == 0 && next > last)
+			EXT4_MB_GRP_SET_TRIMMED(e4b.bd_info);
+	} else {
 		ret = 0;
+	}
 
 	ext4_unlock_group(sb, group);
 	ext4_mb_unload_buddy(&e4b);

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
