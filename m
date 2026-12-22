Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944369;
	b=V15W/y6cj8pOW97iUORL4vaERfhUdXZhyMGpifXNxbWOEOcJfBbvj9JhWPvCikKZ7DQR
	 lTWuaKW/dZS2Fi/HU5DUKRKIsKnxQL9LrQADGgWBPFACfToRWCeEu01yTAteivgSODB2q
	 34ik8uPB63dipkpWGJjKz/2mfPH3OFgnbwDn360/lJehPfeLxMJylJARnwEqd026XG6r/
	 96QcfiuMtudwURjr/+vI+PKViSjbN6h6Cn+HdV9fd0ROS7nTg7Ge/2sXVvqC/JKUhJgNn
	 64hYpvtl0dJfjF3xe6c6z/gNm685L0x8VSVvZtgx0ps0v30shDHnHI85QgfW1eYkKmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944369;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t6pzHqHFmlWdi1YbMNGhh0YOfNy1PWcKj08FHEtuozY=;
	b=Rrqwv2gLoFWbLCGrFK9IbvEKTo3kE/nyThVsC+ojC5fVhyT2sAc2Mb258pY1VpgZDesx
	 FHWg8EoyWCtFWDDm3d0T+CH5TZGR9tU1qQ47XbJrBYWp5u3shnOe+MKobLRDwh/4w0wrP
	 3Xeu6vXMZkfywOEXP2ecOX6UUFn2sW62hTTXfiyX/0s8ruLn5fGcIDiV42EM3oOCjMuwt
	 UJ/c9BTpVcujc0WIlFybEcxNIVr4Z/FUvDX0bcJfp2E/z+poiHGPqUAkeCAeLPO4NTiZD
	 hsyWYxE8XG4fftfSvoIcOl2w3Z7kScPGhzjl9gkb5IK8JBNG4PNq8Rlz1MWaZ3ugE8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHggD4JA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD33606A33C;
	Tue, 22 Dec 2026 12:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHggD4JA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944368;
	b=S+159a8maiT25LkFw1L4sxdKUaltjOCtPqbb5QhJPagZYnXrw8XQromkhdRGeXXCFCOa
	 XXJtGwN8njo18BhASPpY9a8Kb3o9cAgmsv9idQ8Pn+WVlyVASHO1stHR/mQ6/yxinrNXX
	 39eb4PZT6jFxpyqhSvVZFng6DNVKJLrniWYtr3xt3OFi5ERKpuPfwiBuhWSJ/QstLDUMY
	 t+dZixWhwMuSU174CIVOihopF8Wx8J7YAlfJ/DWJcn1f3aYnepMCwHMe7IG0WxH2aUIbN
	 B4Et/2LKMcHqzAehJFqPM8yu8KWXOH4SrpgGFLIxIHwcbav2TiCYrnCf95rcRHHHGbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t6pzHqHFmlWdi1YbMNGhh0YOfNy1PWcKj08FHEtuozY=;
	b=glXnnHM3foROhZR3v/jx5oH9ROCdRLFLZ8mQy8SC8favFq1kgmEF30P7bhIUdaDCrUIP
	 r0ayXJrBO+cohluL4Gvf3b6WgsnSTWBKtCG0D+InNmtVRn4B8f7dJfdknbN4/Fgbi1J7E
	 ZQHW/o10USvGuohAwHI7NuFHfCpw1a9TUL0g2hAPlT2K6v0EKKGaRIriqhu2Mab2Zn7y6
	 bvIZmYa+N2VwSt4VRVmgX3vt9f9FUNla0ZkUMGAhvNozL7Ua6L8bXWjAAeeTzUyGKgCRE
	 +FT8Kb4pTiZpqMa/aWhJwTdcbWDkuEMitGM2AI1XHhB9MJVbXMFGWMGQb8emagx9jqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4F721F008B5;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944368;
	bh=t6pzHqHFmlWdi1YbMNGhh0YOfNy1PWcKj08FHEtuozY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EHggD4JArDWgJUWxMldpSqN85X7MHyC18StFBsdH/L59LawiRRXIx/8Uh+IqfHSM7
	 UqS6Sd8XlP6EEmNfy8gqfJ4nLFwZFu1mRmnt3QqF5N3DmTFMIrQ5TCdmItZfSVVjfQ
	 VBGr9y5/VlTGXlkYXNmMu8Cfkk8p+v5i/1TXBYB17airIVMikzN74z2KMcx2MwyKLb
	 arSn/bXsZHLgC1Fu6AXHuzAerM0yaaYiUDLI/Vycx9V6CRU52aA8HP6OtznZPRUWBe
	 2nv1tVNebsn970hmItK0oarHmfy7CAwAiEVYp4XlJCEhIACXl8BCsTG4MggoQ5sA8T
	 nolW18dsGXsjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76576567F6;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:26 +0100
Subject: [PATCH v7 09/14] ntfs: keep the old compression block until the
 new one is in place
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-9-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8481;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=mi1G5WDkco/KVCrJr28mdia1LaFA6onrBLhFTCIB6zQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEvXwwv2RyXX1DvvmHBR/emZh9B8j3llCFw6e3i0cv
 5551cGEjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzkny/Df9+zc959ZTyl3fP1
 K6/nPc0NkQfk3n66/De2e9LZb9tq515iZDjlMKf9gSZjeqWUlLnd6d+W22e1BzPOKE1Omf2Gq/f
 ZJ0YA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Commit eb67671cd814 ("ntfs: write compressed data before replacing old
clusters") moved the write of a compression block to new clusters ahead
of replacing the old ones. However, ntfs_write_cb() still punches a hole
first, which writes the mapping pairs and frees the old clusters. Only
afterwards does it merge the new runs into the runlist and write
the mapping pairs again. When the merge fails (-ENOMEM), the block reads
back as zeroes, and when the second mapping pairs update fails,
it is lost once the inode is read from disk again. Between the two
steps, a concurrent read can also see the hole.

Reproducer (fault injection): overwrite 64 KiB of a compressed file with
/proc/thread-self/fail-nth set to 1, 2, 3, ... and read it back after
dropping the page cache. With 4 KiB clusters one of the 30 fault sites
leaves the compression block reading as zeroes. With 512-byte clusters
(8 KiB blocks) 8 of 69 do, one per block, and ntfsck then reports
an inconsistent bitmap.

Do the replacement in a new helper, ntfs_attr_replace_clusters(), under
one hold of the runlist lock. It changes a copy of the runlist, writes
the mapping pairs, and frees the old clusters only after that succeeds.
On failure it puts the old runlist back, writes its mapping pairs again
if needed, and frees the new clusters. If the old mapping pairs cannot
be written back, the MFT records may still point to the new clusters,
so it leaves them allocated and marks the volume with errors.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c   | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/attrib.h   |  2 ++
 fs/ntfs/compress.c | 37 +++++----------------
 3 files changed, 108 insertions(+), 28 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 3ba1b9f87e8..d6523785399 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6036,6 +6036,103 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 	return ret;
 }
 
+/*
+ * ntfs_attr_replace_clusters - replace the clusters of a range of an attribute
+ * @ni:		ntfs inode of the non-resident attribute
+ * @vcn:	first vcn of the range
+ * @len:	number of clusters of the range
+ * @new_rl:	runlist of the clusters to put there, or NULL for a hole
+ *
+ * Replace the range in the runlist and in the mapping pairs under one hold of
+ * the runlist lock, and only then free the clusters it had.  On error, both
+ * describe the old range again, and the clusters of @new_rl are freed, unless
+ * the MFT records may still point to them.  @new_rl itself is the caller's.
+ *
+ * The caller holds the mrec_lock of the base inode.
+ */
+int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
+			       struct runlist_element *new_rl)
+{
+	struct ntfs_volume *vol = ni->vol;
+	struct runlist_element *old_rl, *copy, *punch_rl, *rl;
+	size_t old_count, new_count;
+	bool mp_changed = false;
+	int err;
+
+	lockdep_assert_held(&ntfs_base_inode(ni)->mrec_lock);
+
+	down_write(&ni->runlist.lock);
+	err = ntfs_attr_map_whole_runlist(ni);
+	if (err)
+		goto unlock;
+	old_rl = ni->runlist.rl;
+	old_count = ni->runlist.count;
+
+	/* Punch the hole into a copy, which this frees, to keep the old one. */
+	copy = kvmemdup(old_rl, old_count * sizeof(*copy), GFP_NOFS);
+	if (!copy) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+	rl = ntfs_rl_punch_hole(copy, old_count, vcn, len, &punch_rl, &new_count);
+	if (IS_ERR(rl)) {
+		kvfree(copy);
+		err = PTR_ERR(rl);
+		goto unlock;
+	}
+	ni->runlist.rl = rl;
+	ni->runlist.count = new_count;
+
+	if (new_rl) {
+		rl = ntfs_runlists_merge_keep_src(&ni->runlist, new_rl, 0,
+						  &new_count);
+		if (IS_ERR(rl)) {
+			ntfs_error(vol->sb, "Failed to merge runlists");
+			err = PTR_ERR(rl);
+			goto restore;
+		}
+		ni->runlist.rl = rl;
+		ni->runlist.count = new_count;
+	}
+
+	mp_changed = true;
+	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
+	if (err)
+		goto restore;
+	up_write(&ni->runlist.lock);
+	kvfree(old_rl);
+
+	if (ntfs_cluster_free_from_rl(vol, punch_rl)) {
+		ntfs_error(vol->sb, "Failed to free the clusters of a replaced range");
+		NVolSetErrors(vol);
+	}
+	kvfree(punch_rl);
+	return 0;
+
+restore:
+	kvfree(ni->runlist.rl);
+	kvfree(punch_rl);
+	ni->runlist.rl = old_rl;
+	ni->runlist.count = old_count;
+	/* The mapping pairs may be half written: write the old ones again. */
+	if (mp_changed && ntfs_attr_update_mapping_pairs_locked(ni, 0, ni)) {
+		ntfs_error(vol->sb, "Failed to restore the mapping pairs of a replaced range");
+		NVolSetErrors(vol);
+		err = -EIO;
+		new_rl = NULL;
+	}
+unlock:
+	up_write(&ni->runlist.lock);
+	if (new_rl && ntfs_cluster_free_from_rl(vol, new_rl)) {
+		ntfs_error(vol->sb, "Failed to free the new clusters of a range");
+		NVolSetErrors(vol);
+	}
+	/* The runlist does not have the range, or overlaps: a damaged file. */
+	if (err == -EINVAL || err == -ENOENT || err == -ERANGE)
+		err = -EIO;
+	return err;
+}
+
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len)
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 0415f817dcf..ced79b7869a 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -109,6 +109,8 @@ void ntfs_attr_close(struct ntfs_inode *n);
 int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size);
 int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
+int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
+			       struct runlist_element *new_rl);
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size);
diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 8b43f50e291..41de7f5b7a5 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1391,8 +1391,10 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
 			down_write(&vol->lcnbmp_lock);
 			ntfs_release_dirty_clusters(vol, count - got);
 			up_write(&vol->lcnbmp_lock);
-			if (n && ntfs_cluster_free_from_rl(vol, rlc))
+			if (n && ntfs_cluster_free_from_rl(vol, rlc)) {
 				ntfs_error(vol->sb, "Failed to free hot clusters.");
+				NVolSetErrors(vol);
+			}
 			kvfree(rlc);
 			return rl;
 		}
@@ -1507,10 +1509,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	static char twozeroes[] = {0x02, 0xb0, 0x00, 0x00, 0x00};
 	/* more compressed zeroes, to be followed by some count */
 	static char morezeroes[] = {0x03, 0xb0, 0x02, 0x00};
-	struct runlist_element *rlc, *rl;
+	struct runlist_element *rlc;
 	int err;
 	u32 cb_clusters = ni->itype.compressed.block_clusters;
-	size_t new_rl_count;
 	loff_t cb_pos, new_length;
 	s64 new_vcn;
 
@@ -1596,36 +1597,16 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	/* Do not discard the old compression block until the new one is safe. */
 	mutex_lock(&base_ni->mrec_lock);
-	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
-	if (err) {
-		mutex_unlock(&base_ni->mrec_lock);
-		goto free_rlc;
-	}
-
-	down_write(&ni->runlist.lock);
-	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
-	if (IS_ERR(rl)) {
-		up_write(&ni->runlist.lock);
-		mutex_unlock(&base_ni->mrec_lock);
-		ntfs_error(vol->sb, "Failed to merge runlists");
-		err = PTR_ERR(rl);
-		goto free_rlc;
-	}
-
-	ni->runlist.count = new_rl_count;
-	ni->runlist.rl = rl;
-	rlc = NULL;
-
-	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
-	up_write(&ni->runlist.lock);
+	err = ntfs_attr_replace_clusters(ni, new_vcn, cb_clusters, rlc);
 	mutex_unlock(&base_ni->mrec_lock);
-	if (err)
-		err = -EIO;
+	kvfree(rlc);
 	goto out;
 
 free_rlc:
-	if (ntfs_cluster_free_from_rl(vol, rlc))
+	if (ntfs_cluster_free_from_rl(vol, rlc)) {
 		ntfs_error(vol->sb, "Failed to free hot clusters.");
+		NVolSetErrors(vol);
+	}
 	kvfree(rlc);
 out:
 	NInoSetFileNameDirty(ni);

-- 
2.56.1


