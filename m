Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797957455;
	b=DMDl/V7AnGm18sxcFwq13AEYTXqn1+N4k/2J+WdjVJB55f2DrzhDM/6B6/+KXi0xplBk
	 mq+t3klPyRsXjwnPqWV0LKIdGS7tqrcO4nAJ6789TRoOByj1vZJA0I7Ps5ebwII/E2XJZ
	 7nJ78c/QDQBEZu10d5hOybmWHNU5mM1T5xQY3H4FxMRoMZrTSkkiSuIOIhWZNPkHKVKOg
	 WZvsNLadTJj8MzhJGSNYjb5l/Yoehw/l4qFLb5uJea41H6gRlv/YwTFxUpPf0vLWWcc0K
	 RKNPQ7OuXg6+pdocCfhsLIhqUNW3LjKUHW1RLdoR9u+3rPdtSxOHXcsjojlCGbbTwLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957455;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0HETtxb47ag/UzH7MW+W6k9shrqGanGlOmTTUqwfRPw=;
	b=zMN8zFaGO8K6pc7eovrrXdyyGyMVinICRfF6eqVHAtLx3fOhQBIoQXUZfTW89l6mRy20
	 QA1aZrHuQBqiBuJahwfMQj+n8BYrBo51f9uD/hFOA5iJf30WV6HtQuU0x96aUNDNRXyFD
	 uiCbE0e8XALf/MUykZM8IWIHj64bhdAv3bSrDcUO67Fo4FuTjd+vIRe3SljMaS9tPzrbg
	 C3gcp7Vl7O8hvo6L3jnd+ZIzciD8gvG4yd5wRy3BqRWl9D2C//TG71HcESECnMTHB+bFD
	 wVXYIP+BxSCdSBwbeqc/FmvFk0Wysl6WyKLhr5cNjTOeWEdpKAz0yHNYyjKgOIPsHIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtopaQJ1;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA43606A682;
	Tue, 22 Dec 2026 16:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtopaQJ1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957455;
	b=Le2TqrpGhST9H7mrjYfmoF38FyMa7OKM94QTl+K5CpCGslG+Z1KVfkmGWyp93iOOPp/2
	 YsyetzrQWFqLww4g6zXoYA5x9T3BW6UDEYqaNcGF8LrgY6XWuKI3JK9nqt1o0dHC3qYN2
	 B13PQrEPVPhOyFwAandsZTOcM1zKn3d+vWRPl9BTxzGmpTT1NVkOteOI2UkoldRZB+5Wx
	 4kbSkWvCQTPCjL9F99bBS2CXSVcStlY/08zMtoArBUFxgtVUKfkCdH3RZOgf+mqkmFZm4
	 nTzlL0FBuk8jttTE2rAKkwcDdH1WapUM5YxscPYNyJLzqI+aHoggGS2SI20y7oRQw/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957455;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0HETtxb47ag/UzH7MW+W6k9shrqGanGlOmTTUqwfRPw=;
	b=WL1ylTQdSKeMGC4milriXHsOBJHz/5STJb2U9ipAYUMu73tzq6mwcta473bmEN6vAOQ7
	 aS2lra3aQCTcdPjzEqzkhUQv2yUH1v/ix8yQClGdF7kS41hlya0Vm5fTvS5ZET1P2Dqmx
	 PXczulCwdC/O9gS5W9fIX7kL2IFTRjTq4v7KBngBONVZOWK1pbzrKXktfmPHqqYYvkmv/
	 9Yom8FTf4/MusTFTG/C3yXBVL7mxNgOGo5WZagkZsDQWOBsWvXFyK8Y5d6edx2gaaLR5a
	 PNzBs36oS1igxNX0h5ZcgJC7SSEA4cjs/hBcWVJTilEjdje5STgqkM4bjqNu1WmeHgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A450C1F000DE;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957455;
	bh=0HETtxb47ag/UzH7MW+W6k9shrqGanGlOmTTUqwfRPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jtopaQJ1nQSDnVeaLYSFb/7PQoUUUwm3SX0OKgCyFRnoiTphI4ipoqTfb/KH1ewY/
	 rGVGUBLsv7maRyYmMqezOcAaoXVpf/bU5sscq7o2KiLTpUBZcQP4cxgRVyyWE1VVvD
	 /NO7P5hODrEx26IswzyCoK/mF5TJbi27eqUt+PbY2xnXE0xErSdi0tIrJLYT6D7l5T
	 CMLHwlLypniuYTjkO78UTu3mGPR+sboxu9fNYj+vy/GFXFE+NKg7Neqt5iHZPF4P4z
	 LFYaq5kk9FecpvN7EoeHnaP6sI0Klv2LqrBUpP2YscuFzVDKnbTnY1HwevmabfpoY0
	 OKRwJYcy7id3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C7DC5691C;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:35 +0100
Subject: [PATCH v8 09/16] ntfs: keep the old compression block until the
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-9-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10784;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sjdFoSBs1bPLmby0MtVIrJTE/Zl2HTM1nLFWe8gfXsk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R5TbofdkBJR09N7rbFUbM7eMtbfqZeK1ScWO3+zr
 LJnvmraUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImI1TH8j5QxWLlTZlLer8CV
 qY6rr25l9iv7zrfBRcWxh7H8XGn6Oob/ji3ce/1/vp6xPeUS/57khEumvziCN+gdyBPJWGOgdvI
 uAwA=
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
one hold of the runlist lock. It keeps the old runlist, for which
ntfs_rl_punch_hole() leaves its input to the caller now (and
is renamed), writes the mapping pairs, and frees the old clusters only
after that succeeds. On failure it puts the old runlist back, writes
its mapping pairs again if needed, and frees the new clusters.
If the old mapping pairs cannot be written back, the MFT records may
still point to the new clusters, so it leaves them allocated and marks
the volume with errors.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c   | 100 +++++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/ntfs/attrib.h   |   2 ++
 fs/ntfs/compress.c |  37 +++++---------------
 fs/ntfs/runlist.c  |   4 +--
 fs/ntfs/runlist.h  |   2 +-
 5 files changed, 112 insertions(+), 33 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 3ba1b9f87e8..7dd6a71334f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6036,6 +6036,101 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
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
+	struct runlist_element *old_rl, *punch_rl, *rl;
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
+	if (old_count < 2 || vcn + len > old_rl[old_count - 1].vcn) {
+		err = -EIO;
+		goto unlock;
+	}
+	rl = ntfs_rl_punch_hole_keep_dst(old_rl, old_count, vcn, len, &punch_rl,
+					 &new_count);
+	if (IS_ERR(rl)) {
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
@@ -6069,12 +6164,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 		return -EIO;
 	}
 
-	rl = ntfs_rl_punch_hole(ni->runlist.rl, dst_cnt + 1,
-				start_vcn, len, &punch_rl, &new_rl_count);
+	rl = ntfs_rl_punch_hole_keep_dst(ni->runlist.rl, dst_cnt + 1, start_vcn,
+					 len, &punch_rl, &new_rl_count);
 	if (IS_ERR(rl)) {
 		up_write(&ni->runlist.lock);
 		return PTR_ERR(rl);
 	}
+	kvfree(ni->runlist.rl);
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_count;
 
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
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2399f4b0853..f4fc3d6eb7f 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1858,7 +1858,8 @@ int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
 	return 0;
 }
 
-struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
+/* The caller frees @dst_rl, which stays as it is, so that it can go back to it. */
+struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl, int dst_cnt,
 				    s64 start_vcn, s64 len,
 				    struct runlist_element **punch_rl,
 				    size_t *new_rl_cnt)
@@ -2005,7 +2006,6 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 	/* punch_cnt elements of dst are replaced with one hole */
 	*new_rl_cnt = dst_cnt - (punch_cnt - (int)begin_split - (int)end_split) +
 		1 - merge_cnt;
-	kvfree(dst_rl);
 	return new_rl;
 }
 
diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
index a61b73d736b..9a288ca9419 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -88,7 +88,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol,
 int ntfs_rl_sparse(struct runlist_element *rl);
 s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element *rl);
 int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len);
-struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
+struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl, int dst_cnt,
 		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
 		size_t *new_rl_cnt);
 struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, int dst_cnt,

-- 
2.56.1


