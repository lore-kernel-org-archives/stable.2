Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297161;
	b=0WP4uyjzMF9YN8vX1U+bex0Mc5SUL7p2TdcLUD79uB9psQdxqYMUhrmh1W3G+b4EOcI/
	 eUcqwH7QH+ZOsGRNNWNldEuZ4F9EvOCAhnl2ZI2POjQR7w0uwoFJYpGi1D3FVDdffq9FM
	 AbUUHlB0OahkmZV/gaeSPcEP5aX/Tvb+ZL4RYTrZoNXeFTjJrbYWgAUv0Wj/1ToexJQ3u
	 7MdEMkB9kfDCBSNH7MZVgDcRgje9t5QFMpGRN9cysrrGDvUUusY8G6JY4zBtx+TArBl8C
	 xl9c/pfVgP5r5obXTs35cv4/9q95vs+it756d9PbP0ljlpmx2YbDVYuBTKsxMQW15BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XUt+AGzTiuy8qZ4ucxrcYd35m1mRRN3o4PAlQAas+vI=;
	b=HwSJTUT7LzZjFsYQ5xUuglNChQos2R6CmoUNsD32bYzXNMT9DDoAuQ5oB7oYuYIGfRZQ
	 M0jXeF43efX5NFhFdZeUnpJ9zNi0LeB4WJ7hW0JPEyT2pBaCZqXsrAFW8+AXQTgfHumfL
	 PFaBzvnPLLh3STlsCYJlMU1xgMIQfddBstUkVhRUyBhqv4ySTyodXoOo8tjpvVaaZfoPj
	 zbslAh59z2n2iXaq+wQgxZOdhiKlxVhSLFE0i78pzSqHMhNL5viHe+sIrMSJgxRqn/iLk
	 HuOC01TI7ytnHB0CBYztCtCZ/DpmCf87AvS2NEN++ZdBmnuoyLfPulewgbVOhc3opEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FSNjDtW/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982F8606A334;
	Tue, 15 Dec 2026 01:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSNjDtW/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297161;
	b=bsC7tuHinh8XMP3HlCMOEoDIJXS9nOeWj4HMcZ+VYG9u8ICfutJzm7XOFXHVvdGg05F9
	 uiYjXhyaxSLHjPdwUjcb3nTNZG6yX3FGk+USH2jm9P3YuGIVxlpMGkv+TaGeEXVtMjvhk
	 teFA/Ea/5+I99AZW0E4LzhxugMy7rYshrVADnSt5pZmjt0jGBj0tJO+Igu4/cIkcGM/GP
	 848sgDstrJcmgPPwPOOUL2W3idHFS9celbP4miWXVrNj2CgtaDNad21F/WFd+wr5Qi8u6
	 YoJNiuta23EfsEN9xxBrspuVavdo3N9+kbuSl83sdn5Cc5JLXD41chKVES2lJjoJAbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XUt+AGzTiuy8qZ4ucxrcYd35m1mRRN3o4PAlQAas+vI=;
	b=CWn/HjmRJbYKpyJ+UQpquaBSdo81OoDsVPSHGFHOVG+1zKwpR7UbSn1ABYZfgXtbhvnK
	 6QwT2tgIptlKe7FDDT6mlozqyxetcY6gXRyCBYBmNqsijqSXUOdOluU3/QxaNFwvsGPUG
	 7p26RsEZZwCF8Ihk1mAWnEfdCrwrL0tm3TwXD7pZv/cFq4ziwMIOsZ+LEn5Yqt9oRWgMU
	 5yB1eeVmRy4q2oIlHaLDSzjhwrMtWDD4QP9cCRud8Ns9R0DRegaRmrMX8Nl+EJ+f2mq2D
	 mzWHUzV0p4yjh+HVdAmucGTM6/H/k5/QF0Bqi/Xccf8sEuOiix5LsFiGlz6FwKRWa5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11B681F01564;
	Tue, 15 Dec 2026 01:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297161;
	bh=XUt+AGzTiuy8qZ4ucxrcYd35m1mRRN3o4PAlQAas+vI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FSNjDtW/ozuzPW1G41fFvfWRuK+dVAqkLFaRZAXak02OJ5yFqrMB8p5bw0M+QESz6
	 PFqm1kD8RiXJmQGpjUKLFlbSCPU8UmKVt1HQ+XyXEQ6CqeI43Bu67D9kUIafYz9Pug
	 I1OGuD65aHh+y/z/9ouU+K7uneHgkGKopQzx4e/X6naYfKu5nJG4pBp3k3sMD+km1u
	 xWm0R5qjfSWYUd0VQ005kYWKMo8mJmusSOe5kHQzS3t+qG3m7TEDXZENk9mGHgD7KJ
	 5ZRJejUdaQpKZpTaKgv+rRNgSBuBqc1xFjw7sB9pp15UEEd9k1wWcsPyKBRKCOkXJx
	 ds75W7r/4cWOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9294B53E8E;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:42 +0100
Subject: [PATCH v4 8/8] ntfs: restore the runlist when a hole punch cannot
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-8-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6643;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=92VPlKm7FKIDPGzRx8pIFbLpcVPveiznbvn3avkZ/DY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSyztB5c4f332GPN0m1h3ctk1jNsVdDjOm+8tH9q0
 d7ECqfdHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhI3l5Gho92B4I/z1vNIf7i
 +c1zZgtPe0QdXik777/VHMa1iQZunjIM/3S2T+Pamq53eQ1zvdxWjadHH72eVb60uEFxe88yztI
 pOxgA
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
---
 fs/ntfs/attrib.c  | 41 +++--------------------------------------
 fs/ntfs/runlist.c | 26 ++++----------------------
 fs/ntfs/runlist.h |  3 ---
 3 files changed, 7 insertions(+), 63 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 0e2290efd69..b9e972966d6 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6166,11 +6166,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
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
@@ -6179,45 +6176,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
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
index 0f107d75c19..c9d8a801001 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1917,9 +1917,10 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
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
@@ -2070,25 +2071,6 @@ struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_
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
index c9ff6a7a1fc..6dabbd99f4a 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -92,9 +92,6 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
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


