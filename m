Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836559;
	b=h29EmRL9hB4/Q3G2Lj4Oc4AEPtuCryd35/JRiXJD411ao3PwYagwOXyHYe88qlXTSpgb
	 nvtAnVyFpS18lonH/yxR8rGx6H3u4fxWBSjqMjXj0TEmnRTxbNjqq/V7mrv+9S/zGFPOn
	 dm69GvOPPlfjePjEAmJrZBym6TzSKbvLsYoDdSjWDuV/SYTHkoQXi9q9dM6Lh1NIuPbiN
	 uemCt2lEDN5pbK8dRBq7ZaONh66SXFR4n1ernoQPTiXtlC3psMibrpryTZYy05eVbnFuK
	 gtZx4BbDkhRRRsiveFo8+YhM/Svcrkd1wXOTxBH3pE8ez4aYzaQ1ZTWPe7PFxsTq3Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836559;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KGtrBnLcY36wTMkoE7ZlvH94x2behIpZgHaB4OuZ5ZY=;
	b=jXFvdAOO5VWR0yF6WMpprxQP6sRbAWzx3pfVEtiyPIOD0c28yCjSFifPBHycm+TFnWqt
	 gsBiVrs9dWB/bH8Uwo9/eB4wxcEMpb+SBou6Dn5LQS6YB/fXC5ubzgWJ70T8UVij1rMBd
	 kutJsqIz5RI3SyDOS4Z9q8OEYpnY4uCEtA1R+KYU3hP9RV3LUphdGU9YEbzXCnm0XySh5
	 /8F9MaPdwNWewC6gC3/shNikcDLg0Fzj0v0B/ATkc2x4N5/UrfNzqy5xOkHJk2vBqoHmj
	 lSt9QsCas1PdEohoimYL/OZQ8ceT7+78jwJiirVg6XDVjV/N9HaGuRugV7E+S3FRErg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3MPunLn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54862606A335;
	Mon, 21 Dec 2026 07:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3MPunLn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836559;
	b=Q+44UZlUeMf55qhac5ys+CfQAOSQo+ArIYYf2KrPbDpTLZZPI1I953N0p5ZbHxb2+LMk
	 CDD6hHB8XqhIZ6f48yoAL5aWmAyXPQW9bMg7NV93SQ2mAg90ejAN8A19huQIToa1DFiXw
	 wHwfiv6kFB5GaPDXlgNMzRuxSCp6Hj33zeTQDj5oVka8gWs87otOs1evQdbvuJJsmkLz3
	 FXxiVNzdD8a7gkPrNO2uy/iEq+FqGlzgPPEEHgoBGbxW+0VoZQcqeZPiwPQjXLS1LhnOu
	 3H3eWffTXrVk/n2p2QWfkAP6LZbhJ+OibGpkbegWkOQoNLUn1Wtg+PfX7AqZGd2a3hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836559;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KGtrBnLcY36wTMkoE7ZlvH94x2behIpZgHaB4OuZ5ZY=;
	b=wNFBMEVSiP4EwMhS8cqFAIyAtRtj6j3cf26h3qmHmZxd3nyra3JdGS0uihow7Zc2Zh4h
	 X6bXlbpe867Cu47pVoZX+qc7AlA4qJR2Gx9lSV8zrJwNk6/2ksNbbtkHcws+I0nr0qxq/
	 YwYWG0otoX7A0zvzWw8larpgvu1uJgpqLp2a4UAhVH+LzNEwS/GfLqgE7m/cpj1PMMc05
	 56sPjssKnp2qWWOZk0TEh6BY43xdsDvRXx6xeksnGxD9KbVL4LjziJGQ5YzHt6zpdH9+F
	 6/183zf605Pqzn6eXpcIbZo8klTAPF9VYYOrb00+q+SN0i6U477GSq1tj38WfvDd6AA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C7501F008B3;
	Mon, 21 Dec 2026 07:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836559;
	bh=KGtrBnLcY36wTMkoE7ZlvH94x2behIpZgHaB4OuZ5ZY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c3MPunLnjh3YGZRCMW+erACtbJ4t5WcYeL5+cuAj8QpEOik00tTSVSlP3lMfjZZqo
	 FdTwfBSfaVXRfW55ksSghgtJgBfqrptkNLBeVqIYCKjWOGeMOGyhz5Sh3XEBVp2VwY
	 E5To6+WZELaE9qnMg034lDUkJjxAlbIkxHoW6VbnblDdO2MJihrZly71bUya828pEu
	 KPzFdEEiMixdy8fBTQcVtXUYoJcr/MoNuM+HSxbKLI/5GVoh9ktTm9M1upER60cP1D
	 OSzPwPnkJg6dQNAwM4lVThfbILpXBzHpwfi0v/w93EXS2Fg0KjNboFsHwFp7DG5oE9
	 XvkXagKmkpPOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E158D55F86;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:02:41 +0100
Subject: [PATCH v5 9/9] ntfs: restore the runlist when a hole punch cannot
 be written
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
Message-Id: <20261221-b4-ntfs-compress-fix-v5-9-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6664;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=kDvyKfYeHCCTkDnkQLfVnGeEhSM5+W3mKk8KoqWflPI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN81xp53WDsgzr+SMdoxXyV29WXX7L1qrO+/ivFTHG2
 SYWuVs6SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJFN0gz/Uxtjl3s+++pVI2x5
 W8P2we+PLT92dfrlmn8/ujP6QdfNfwz/U16oXfaaFK4m5NJ/3fxinL6Vx0Frp6+JNz+eFLpm5Lm
 PDwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_non_resident_attr_punch_hole() punches the range in the in-memory
runlist, frees the old runlist and only then writes the mapping pairs.
When writing the mapping pairs fails, the runlist keeps the hole while
the MFT record still describes the old runs. The caller gets the error,
but until the inode is read from disk again the range reads as zeroes.
After that, it returns the old data. The same happens when
ntfs_write_cb() writes a compression block of zeroes, which it does
by punching the block.

Reproducer (fault injection): punch 256 KiB out of a 1 MiB file with
fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE), or overwrite
64 KiB of a compressed file with zeroes, with /proc/thread-self/fail-nth
set to 1, 2, 3, ... and the file kept open. Then read it with the page
cache dropped and again after a remount. On ntfs-next, the punch has one
fault site at each cluster size tested (512 bytes, 4 KiB, 16 KiB and
64 KiB) where the first read gives zeroes and the second the old data.
The compressed write has one such site with 4 KiB clusters. With
512-byte clusters, where it covers eight compression blocks,
8 of its 41 fault sites leave the file different in memory and on disk.

Use ntfs_attr_replace_clusters() from the previous patch. It keeps
the old runlist while writing the new mapping pairs, and frees
the clusters of the range only after that succeeds. If writing the new
mapping pairs fails, it puts the old runlist back and rewrites
its mapping pairs. If freeing the clusters fails after that point,
the error is logged and the volume is marked with errors, but the error
is no longer returned, since the hole is already in place.
ntfs_rl_punch_hole() has no users left, so remove it.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c  | 41 +++--------------------------------------
 fs/ntfs/runlist.c | 26 ++++----------------------
 fs/ntfs/runlist.h |  3 ---
 3 files changed, 7 insertions(+), 63 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 573a15520ad..c7c23bbe531 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6138,11 +6138,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
-	struct runlist_element *punch_rl, *rl;
 	s64 end_vcn;
-	int dst_cnt;
 	int ret;
-	size_t new_rl_count;
 
 	if (ni->type != AT_DATA)
 		return -EOPNOTSUPP;
@@ -6151,45 +6148,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 	if (start_vcn >= end_vcn)
 		return -EINVAL;
 
-	down_write(&ni->runlist.lock);
-	ret = ntfs_attr_map_whole_runlist(ni);
-	if (ret) {
-		up_write(&ni->runlist.lock);
-		return ret;
-	}
-
 	len = min(len, end_vcn - start_vcn + 1);
-	for (rl = ni->runlist.rl, dst_cnt = 0; rl && rl->length; rl++)
-		dst_cnt++;
-	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
-	if (!rl) {
-		up_write(&ni->runlist.lock);
-		return -EIO;
-	}
-
-	rl = ntfs_rl_punch_hole(ni->runlist.rl, dst_cnt + 1,
-				start_vcn, len, &punch_rl, &new_rl_count);
-	if (IS_ERR(rl)) {
-		up_write(&ni->runlist.lock);
-		return PTR_ERR(rl);
-	}
-	ni->runlist.rl = rl;
-	ni->runlist.count = new_rl_count;
-
-	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
-	up_write(&ni->runlist.lock);
-	if (ret) {
-		kvfree(punch_rl);
-		return ret;
-	}
-
-	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
+	ret = ntfs_attr_replace_clusters(ni, start_vcn, len, NULL, NULL);
 	if (ret)
-		ntfs_error(vol->sb, "Freeing of clusters failed");
+		return ret;
 
-	kvfree(punch_rl);
 	mark_mft_record_dirty(base_ni);
-	return ret;
+	return 0;
 }
 
 int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size)
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 9bf3d8fd50e..2815989a7cf 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1867,9 +1867,10 @@ int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
  * @punch_rl: on success, set to a new runlist of the runs the hole replaced
  * @new_rl_cnt: on success, set to the number of elements of the new runlist
  *
- * Like ntfs_rl_punch_hole(), but @dst_rl is neither modified nor deallocated,
- * on success or on error, and remains the caller's to kvfree(), e.g. to
- * restore it if a later step fails.
+ * Return a new runlist in which the hole replaces the runs of @start_vcn to
+ * @start_vcn + @len - 1, or an ERR_PTR.  @dst_rl is neither modified nor
+ * deallocated, on success or on error, and remains the caller's to kvfree(),
+ * e.g. to restore it if a later step fails.
  */
 struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl,
 		int dst_cnt, s64 start_vcn, s64 len,
@@ -2020,25 +2021,6 @@ struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_
 	return new_rl;
 }
 
-/*
- * ntfs_rl_punch_hole - punch a hole into a runlist
- *
- * See ntfs_rl_punch_hole_keep_dst().  On success, @dst_rl is deallocated.
- */
-struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
-				    s64 start_vcn, s64 len,
-				    struct runlist_element **punch_rl,
-				    size_t *new_rl_cnt)
-{
-	struct runlist_element *new_rl;
-
-	new_rl = ntfs_rl_punch_hole_keep_dst(dst_rl, dst_cnt, start_vcn, len,
-					     punch_rl, new_rl_cnt);
-	if (!IS_ERR(new_rl))
-		kvfree(dst_rl);
-	return new_rl;
-}
-
 struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, int dst_cnt,
 					s64 start_vcn, s64 len,
 					struct runlist_element **punch_rl,
diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
index ece661f03d7..5cae67b1088 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -91,9 +91,6 @@ int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len);
 struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl,
 		int dst_cnt, s64 start_vcn, s64 len,
 		struct runlist_element **punch_rl, size_t *new_rl_cnt);
-struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
-		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
-		size_t *new_rl_cnt);
 struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, int dst_cnt,
 		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
 		size_t *new_rl_cnt);

-- 
2.56.1


