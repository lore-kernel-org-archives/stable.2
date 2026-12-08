Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692000;
	b=pkM1/VhKvb1liGxj6OZBHC02jhqsSntzvvSFEqxa4Zen3pkkEnbjK+v8ZwJPZcJl7JpB
	 u0ywn4M+G109bFuhOSxRFsruLIu8aiuNLYAuRQtGuvPyvCXJmMnuFvxxW5ACm/8yIGk6n
	 CzaXBPnHcqLRBRzuZEPFUC8QLLD/KE5sf33ZpNeRx4KA1w6ngkh46C5Wc1Z9ADsDxDteq
	 LWx9xutGa9pdLhLvdvhtat8xDkAdxIpYoXLWJSrEcqcwlQFRNKLsEmV8B+m1zFbQhfdkU
	 Q+G/WomG9/9fS3eu4DdoRH49wkJLSudNpVVhuKYvp0g5+NkbbVu6oMPRhZI+nJlWMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bw8cqBrAbESZGaKNMSdrYDaCdawoZZDFGG11kGu7NVs=;
	b=KA8ZpbyuwpaLmQ6okU3WM4OClR4dKT4RKQX17lVwLpATxcvfitjbGS6j2CQdchOTV/j/
	 DzUjlctyTerlyFBv42Bnm9gaSu37kWVqZ06Tv1e+fgyXlt0bqWJb7VTv0W2n6wMseyubx
	 9vH4W64TH9x7hNd23xmOpeEzUGe+OjzItB4H/muQF9aceQc9A18MR2UBcbmJ8jaCoK0QV
	 +Xz6DjySMmdW/HChxuWQksq+shcLb0OMVNhhzSYEOo+CaNqc3J+JZpKdI1kJ98c/KJP3h
	 oScH4W6hSbT0v20Htd+DkWb11IHZmJOakz/2fWYy0bc/kY4V7K3nFLvBFTtetfzq3BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V00XN/9c";
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD40B606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD40B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V00XN/9c
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso1289820eaf.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 17:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691999; x=1797296799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bw8cqBrAbESZGaKNMSdrYDaCdawoZZDFGG11kGu7NVs=;
        b=V00XN/9c/wdwHVIjfWGcN2E3qENtNXgulImGr1n8AwSGacesQijI7lxm5UPBB/YCss
         brVosa53ZXNVxv555le/TaoxaFPe0BXR72LtEz44KUeCu1BkbMpVtbHHs2Sv0N0Fh9m3
         XfrEYt9JYDtrebWhTJWPCRJ52DxUAPX31ghr2eVkWwZ6V+YWvE2vs4ic5EbpmJjot9PV
         4qWj+IwZw64DIHgjplkx2Sw3aYGJXxTeuCLqCXv34WCsgdaeMBxKuBbucU3S5KJxKVf7
         psnY/Yj49RWv5ittFodYblhZuaD0nBAGP9CWNc6p5OSngfBIfTASvlc9mZKYj3WepsER
         rxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691999; x=1797296799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bw8cqBrAbESZGaKNMSdrYDaCdawoZZDFGG11kGu7NVs=;
        b=0+u84xKOZIS7xzK0lC/fZQn2rmVjbh8Z7CnZq9CDSiAIUww7UlakGNMGL894fZ3NFF
         bzbl/JQPa5Xd//YDssu1l+FkIumeDjAaiOgeUOuEWTS4hOZ3jj+nfhxcudW341+v8mfg
         nM0CmiK3hfrt5CASDLHhh+8/n9h5g0EHfdAUVVQwuAydJLiGIF6siPIDTHAPYHSoh2fb
         WgbWaK4qvR1IUW3cBg28799waxQ619QBq5BC0R+kKQpmMU+WnA+xoP16ZCi0ToH6Nqdc
         77pM/x73nXS2NeDdfE13VmPBkZF/p6IUmmBWdy17/rnmaGAbAgNUVUhiR1qDoueo9aH5
         lAZw==
X-Forwarded-Encrypted: i=1; AL+hErF9J9B3Cc6BNg00vqVT6uciJQU4uVQOMwVlDD/l4Tx9+tc3vrXHCXJF/ADEFSPv0EWba0lqdIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rmBZpB70aINSdJ/W6aSpvDL/2p7gTEAA1WoURGBWr5pswpp7d
	5Ia9g8IQK4E0uOkR8CQ/Wrp/76DIf+JGZ4ikhlf1yy68v+QhpYhfzy2z
X-Gm-Gg: AZFdTZfz+7DbSOQmrohTBl1X/eRSr1Z/W1XEjQxWTeEsKmetBkHEe4Vo4IzVhRHfCA9
	NrRjE/OOEbpHQObicQPdQr9qCxZGiw7M49vGaZ41grUqoPMI5q34Yeait28p5c+1c5Nq4+Q83Qo
	7ypTC7+OMeDhZA6SS2wiscPQBkdWa/UJB1goiUxlVn/Dok+SOKNU/oakpNe46yETNq5w8CTgoVg
	mGa3dX3ZcZ+GTyJGuagyKYGypxc0RtK953kZo/PIeW8AgijkiX/tSljObhuvQY44BNUeZrsobmo
	392XlZiSADFZzTwTOqXsThy4AnyrCXHoN0dnx0cVtLutneg0uQ258a6APamxSfv9oFg31qA/4Ep
	crqC52ZDDk5/HCTUyV4zNG+77rfeOQeUEx1yv1hOE2epHKyFoq8hkmt3I7YDnDLNRpDlXg8k83I
	5jZHTO7I4vPQKn8G9986qbExGVMhhzGiebHvwyXYzx+TPfzMHAfppD05mTEkn68nGrl1ex8lKgh
	Dbey4rq/BbwqZ/JkfndMJrDuIh2vI++dYz9mpBudpnqoY4f9XBQbSia2xBy5z3QhpkCv7bZsFKv
	qi4VrbM6/EWrxxbYu3jcB2K8
X-Received: by 2002:a05:6820:2226:b0:702:31a1:9049 with SMTP id 006d021491bc7-71bf20874ffmr10563656eaf.36.1796691998447;
        Mon, 07 Dec 2026 17:06:38 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c0973d43sm8162395fac.11.2026.12.07.17.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:06:37 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] btrfs: fix loss of fsynced data when ordered extent completion fails
Date: Mon,  7 Dec 2026 17:05:59 -0800
Message-ID: <e6101b86abf4462a909abf2d54691f4ba93d3780.1796691770.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796691770.git.loemra.dev@gmail.com>
References: <cover.1796691770.git.loemra.dev@gmail.com>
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

A fast fsync waits for the data I/O of its ordered extents, but not for
them to complete. It logs the new extents from their extent maps, with
the checksums attached to the ordered extents, and syncs the log. For a
COW write, the file extent item and the checksums are inserted only when
btrfs_finish_one_ordered() joins a transaction to complete the ordered
extent. Until then, the synced log is the only on-disk record that maps
the file range to the new extent.

If the transaction aborts after the log is synced but before
btrfs_finish_one_ordered() joins it, the join fails and the error path
returns the new extent, X, to the free space cache while the synced log
still points to it. Writeback keeps running after an abort, so writeback
of another dirty page can allocate X and overwrite it:

  fast fsync            ordered extent completion   writeback

  wait for I/O to X
  log file range -> X
  sync log, return 0

  ------------------- transaction aborts -------------------

                        join fails
                        return X to free space
                                                    allocate X,
                                                    write X

At the next mount, log replay points the file range at X again, with the
logged checksums, and reads of the fsynced range fail checksum
verification.

Fix this in btrfs_finish_one_ordered(). If a COW ordered extent that a
fast fsync logged (BTRFS_ORDERED_LOGGED) fails, release its space
reservation, but keep X out of the free space cache and skip the
synchronous discard, as clean_log_buffer() does for a log tree block
when it has no transaction. Log replay allocates X again at the next
mount. Until then X is neither free nor reserved, which is fine because
the filesystem has an error by then, as described below.

The transaction that logged X must not commit either, because its commit
drops the log. It can't commit before the ordered extent completes,
since the fsync registered the ordered extent as pending and the commit
waits for it. Any failure after joining the transaction aborts it. If
the filesystem has no error yet, for example because allocating the
transaction handle failed, call btrfs_handle_fs_error() before
btrfs_remove_ordered_extent() wakes the commit. With the filesystem in
error, the commit fails to write its tree blocks and never writes a
superblock, so the superblock written by the log sync keeps pointing at
the log.

A logged PREALLOC or NOCOW write needs the error too, although its
blocks are never freed. Until the ordered extent completes, only the log
records that a PREALLOC range was written, and only the log has the
inode update of any write: the new i_size of a write that extended the
file, and the new mtime and ctime.

Ordered extent completion can also fail while fsync is still logging. If
the error path checks LOGGED before fsync sets it, it frees X although
the log tree already points to it. To close that window, have
btrfs_log_changed_extents() check BTRFS_ORDERED_IOERR and set LOGGED
under ordered_tree_lock. The error path sets IOERR before it checks
LOGGED under the same lock, so either it sees LOGGED and keeps X, or
fsync sees IOERR. In that case btrfs_log_changed_extents() returns -EIO,
which makes btrfs_log_inode_parent() mark the transaction for a full
commit, so the log is never synced and fsync returns the error.

The failed ordered extent keeps LOGGED clear, so its error path doesn't
force the filesystem read-only. A failed NOCOW write relies on this: a
fast fsync doesn't wait for it to complete, so without the check a plain
write error would force the filesystem read-only. Ordered extents that
fsync logged before the failed one keep LOGGED, so if one of them fails
as well, the filesystem still goes read-only, although the log is never
synced.

This relies on "btrfs: make fsync wait for all incomplete COW writes"
and "btrfs: wait for ordered extent IO in fast fsync". With them, a fast
fsync waits for BTRFS_ORDERED_IO_DONE, which is set after IOERR if the
write failed, and when a write that isn't NOCOW fails, it waits for the
ordered extent to complete instead of logging it. So a plain write error
can't reach the new error path with LOGGED set. Stable backports need
both commits, which go back to 6.10. They also need "btrfs: don't hide
logged ordered extents from fsync", without which a later fsync can skip
the ordered extents that fsync logged before the failed one and return
before they are durable.

Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
CC: stable@vger.kernel.org # 6.10+
Signed-off-by: Leo Martins <loemra.dev@gmail.com>
---
 fs/btrfs/inode.c    | 75 ++++++++++++++++++++++++++++++++++++---------
 fs/btrfs/tree-log.c | 26 +++++++++++-----
 2 files changed, 79 insertions(+), 22 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 402bbba0b11a..aa3888a896aa 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -3173,6 +3173,23 @@ static int insert_ordered_extent_file_extent(struct btrfs_trans_handle *trans,
 					   update_inode_bytes, oe->qgroup_rsv);
 }
 
+/*
+ * A synced log may point to this extent. Release its reservation, but keep it
+ * out of the free space cache, so it can't be reused before log replay at the
+ * next mount allocates it again. The caller has made sure the filesystem has an
+ * error, so no transaction commit can write a superblock that drops the log.
+ */
+static void keep_logged_extent(struct btrfs_ordered_extent *oe)
+{
+	struct btrfs_fs_info *fs_info = oe->inode->root->fs_info;
+	struct btrfs_block_group *bg;
+
+	bg = btrfs_lookup_block_group(fs_info, oe->disk_bytenr);
+	ASSERT(bg);
+	btrfs_free_reserved_bytes(bg, oe->disk_num_bytes, true);
+	btrfs_put_block_group(bg);
+}
+
 /*
  * As ordered data IO finishes, this gets called so we can finish
  * an ordered extent if the range of bytes in the file it covers are
@@ -3192,6 +3209,7 @@ int btrfs_finish_one_ordered(struct btrfs_ordered_extent *ordered_extent)
 	u64 logical_len = ordered_extent->num_bytes;
 	u64 unwritten_start;
 	bool truncated = false;
+	bool logged = false;
 	bool clear_reserved_extent = true;
 	unsigned int clear_bits = 0;
 
@@ -3352,10 +3370,32 @@ int btrfs_finish_one_ordered(struct btrfs_ordered_extent *ordered_extent)
 		if (ret)
 			btrfs_mark_ordered_extent_error(ordered_extent);
 
+		/*
+		 * A fast fsync may have logged this ordered extent and synced
+		 * the log, which is then the only record of what the ordered
+		 * extent should have added to the subvolume tree: the extent of
+		 * a COW write, the written state of a PREALLOC range, and the
+		 * inode update of any write, such as a new i_size or mtime. A
+		 * transaction commit drops the log, so if the filesystem has no
+		 * error yet, set one, which keeps any commit from writing a
+		 * superblock.
+		 *
+		 * IOERR is set by now. Testing LOGGED under ordered_tree_lock
+		 * pairs with the end of btrfs_log_changed_extents(): either
+		 * fsync sees IOERR and never syncs its log, or we see LOGGED.
+		 */
+		if (ret) {
+			spin_lock(&inode->ordered_tree_lock);
+			logged = test_bit(BTRFS_ORDERED_LOGGED, &ordered_extent->flags);
+			spin_unlock(&inode->ordered_tree_lock);
+			if (logged && !BTRFS_FS_ERROR(fs_info))
+				btrfs_handle_fs_error(fs_info, ret, NULL);
+		}
+
 		/*
 		 * Drop extent maps for the part of the extent we didn't write.
-		 * On error the written part is freed below as well, so drop
-		 * its maps too.
+		 * On error the written part doesn't make it into the subvolume
+		 * tree either, so drop its maps too.
 		 */
 		unwritten_start = start;
 		if (truncated && !ret)
@@ -3371,23 +3411,30 @@ int btrfs_finish_one_ordered(struct btrfs_ordered_extent *ordered_extent)
 		 * If we made it past insert_reserved_file_extent before we
 		 * errored out then we don't need to do this as the accounting
 		 * has already been done.
+		 *
+		 * If a fast fsync logged the ordered extent, keep the extent out
+		 * of the free space cache instead, see keep_logged_extent().
 		 */
 		if ((ret || !logical_len) &&
 		    clear_reserved_extent &&
 		    !test_bit(BTRFS_ORDERED_NOCOW, &ordered_extent->flags) &&
 		    !test_bit(BTRFS_ORDERED_PREALLOC, &ordered_extent->flags)) {
-			/*
-			 * Discard the range before returning it back to the
-			 * free space pool
-			 */
-			if (ret && btrfs_test_opt(fs_info, DISCARD_SYNC))
-				btrfs_discard_extent(fs_info,
-						ordered_extent->disk_bytenr,
-						ordered_extent->disk_num_bytes,
-						NULL, true);
-			btrfs_free_reserved_extent(fs_info,
-					ordered_extent->disk_bytenr,
-					ordered_extent->disk_num_bytes, true);
+			if (logged) {
+				keep_logged_extent(ordered_extent);
+			} else {
+				const u64 disk_bytenr = ordered_extent->disk_bytenr;
+				const u64 disk_num_bytes = ordered_extent->disk_num_bytes;
+
+				/*
+				 * Discard the range before returning it to the
+				 * free space pool.
+				 */
+				if (ret && btrfs_test_opt(fs_info, DISCARD_SYNC))
+					btrfs_discard_extent(fs_info, disk_bytenr,
+							     disk_num_bytes, NULL, true);
+				btrfs_free_reserved_extent(fs_info, disk_bytenr,
+							   disk_num_bytes, true);
+			}
 			/*
 			 * Actually free the qgroup rsv which was released when
 			 * the ordered extent was created.
diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 3ce497e2db4c..0f60560f9d5f 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5460,18 +5460,28 @@ static int btrfs_log_changed_extents(struct btrfs_trans_handle *trans,
 	 * An ordered extent that an earlier fsync logged is already pending in
 	 * this transaction, which can't commit before the ordered extent
 	 * completes, so count it only once.
+	 *
+	 * btrfs_finish_one_ordered() sets IOERR and then tests LOGGED under the
+	 * same lock. If we see IOERR, its completion may already have found
+	 * LOGGED clear and freed an extent we just logged, so this log must
+	 * never be synced: return an error, which makes
+	 * btrfs_log_inode_parent() mark the transaction for a full commit.
+	 * Leaving LOGGED clear also keeps a failed NOCOW write, whose
+	 * completion a fast fsync doesn't wait for, from forcing the
+	 * filesystem read-only.
 	 */
 	list_for_each_entry_safe(ordered, tmp, &ctx->ordered_extents, log_list) {
-		list_del_init(&ordered->log_list);
-		set_bit(BTRFS_ORDERED_LOGGED, &ordered->flags);
-
-		if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags)) {
-			spin_lock(&inode->ordered_tree_lock);
-			if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags) &&
-			    !test_and_set_bit(BTRFS_ORDERED_PENDING, &ordered->flags))
-				atomic_inc(&trans->transaction->pending_ordered);
+		spin_lock(&inode->ordered_tree_lock);
+		if (test_bit(BTRFS_ORDERED_IOERR, &ordered->flags)) {
 			spin_unlock(&inode->ordered_tree_lock);
+			return -EIO;
 		}
+		set_bit(BTRFS_ORDERED_LOGGED, &ordered->flags);
+		if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags) &&
+		    !test_and_set_bit(BTRFS_ORDERED_PENDING, &ordered->flags))
+			atomic_inc(&trans->transaction->pending_ordered);
+		spin_unlock(&inode->ordered_tree_lock);
+		list_del_init(&ordered->log_list);
 		btrfs_put_ordered_extent(ordered);
 	}
 
-- 
2.53.1-Meta

