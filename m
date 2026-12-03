Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342212;
	b=vwJjRbPHTYyMsZQif9RcEYlxJ+DlZ1jaAoDAeJHG+t3KzV+wcBLfsVtds+Y6S5yiehb5
	 gKk5jMOXCK+63O/2iSTqSU6pHc9l7iA22KUBmlj9T+CSY2xeAQl1XsE3XcM9Lsva5XV51
	 MgHSD7Nxg6NGgcQ1CdS+jy41XSIm+3SW//47OIdRgBGT+0dV2mNu3XbQwMcJVT+WvCJYS
	 Sm0xkQuspQ/NsHXMDEQdwJQuaw0NAd/iDTDLuF8Q839lZrpkJVC+Aa5i0YlSEedJDUmfY
	 M95aRfNlhOA7LXgWDzV8St19DQNnh1gWhNr0PvkhJxF6hZxSOVxb5xqxJF8PMkSfWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cLpFgR0I9hHLov8p32a73qoIlrLNT5yMV5A4njTgnbc=;
	b=cgWKOsAoZr9sjEeDt3+ZAkVJYyl+g4GJmr+PezGB02IFPoA3vKUh1q2jRnLWP43L9Eql
	 iNn/01vHJDHsfNCHp+exubbwifQBj5awVsXio/OcVJLh8zI3AHP/I5Q51V5S+P2cV8vGO
	 c5DMg6gx7FeTcc8EyySkO8pg730+bBxPEs0pDFb8H0HefhZ3Svbg7Aybeu5m7S5gpGsA+
	 EM/JbFb/43avsS+1S/ENUrFIew2RZ7FYh7TJL6IrU8W3pnnXArzXlUkhRqifz8nKUKD2L
	 CkNiJZDsmq4ctN05XqKKTfzwJ7TsgsndmzMa7esqnOPGz5X2uZ0Xs7MDVwEzZwCdYDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeNUpJlC;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72BB606A336
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 23:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72BB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeNUpJlC
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dadb25d08so164559d50.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 15:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342211; x=1796947011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLpFgR0I9hHLov8p32a73qoIlrLNT5yMV5A4njTgnbc=;
        b=SeNUpJlCX22m+3bXpsyyD8U3d3uC7GN9+Xe9SNKglXABf7TNDujUBA8nsWw540+UtI
         WF2JoPkYbMCkEc2B03WtGI35kVRBTC9nfBbNshnE1SeXenE1DsQ8MVTEQw3jY+NLfaWS
         7ZC1avGQZgcInoSEsx1uxOn6SWP22hdztDx2sd+hKG4S+8iVJ/yNBvdQzABUJNoIacS0
         3Xr3dmC8Y1J8g6a9qbjR6tTs3wmohVkHb5bJTfqjesVGCuJoIqioXKc7tqxhRc+dqPah
         oxrhAQy6BVIf+G8+Py7o2tL8rdsum3hag0W1EokPv9OVFr2LxHampunC1gggtNkS4ocq
         KNVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342211; x=1796947011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLpFgR0I9hHLov8p32a73qoIlrLNT5yMV5A4njTgnbc=;
        b=feqfLz7NlnMueCwyhDTrGS6nLyHlaV9cgJKFYCzOknbvdAQhkjwjRXVFe5HHE61DJr
         238iX1KaJavbC13K6AqD7Z8Su2yVrDOY3RI0q00ZGW/btRojDu+KBNFVfMDKfWLiQES5
         Z/+Y5F1P3KXvYEkyuV9ZVOUMY7HXdiVW6W9oaZpP/2UtEIgnvfpE7ieK65L0fDTQP3Zc
         eS9JAzppjnLyZwpuFZus2wdrhclUyAbRcnsNKAHJNXIxTj8G5uMZm4yfca5FfIFNntNa
         JkBW3vMHqRuwW4gCdqvH+8X75+B9PPok+w17dp5RH+xB0fMMmh1/Rg8T37IsIOmSriIr
         Fkcg==
X-Forwarded-Encrypted: i=1; AL+hErHnM9dWpU7z6cWqBsEI+s9FNnU8fl09gl7WzwPb63hbYyJlANPU4EJd2EKQ+KD3KuY/XvGlm/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q/ZmocdRJsyOoj6NaWZTzFIotIMfyTs+bg1cedXDObn2hgqV1
	sC4yESarIvuZjKEyx8RL8/wyLO06tY5QQFzehkdcejN3avt0nr3iclJe
X-Gm-Gg: AZFdTZePaId4gvi+Jj8MVM2P/lvrJCRgarFm5VeXf4U0fqQXAYyBwE9JK/72C0wZsII
	MCQBf6kx3Im9QoCRcsPMyhVzdgAoEZafnrMx1l83jpdFwPp9OQQs/CZwdOMLkgNOb7P8faBVhEA
	WuGE3n5NoNCBin7xX8DoHq4yo2SjDiEWmbuDNIOQzUa5I9Xzm6/Mv6m3cxClOOoRTiadJBBwV1d
	x3n+KuIXFTndgcciaG53Hi5FEQe++mMyph6gK/of6Ygubhnhj1l8Da09fh7njfPEGzwkF74TA3G
	GUcVPaW75Y82aseoWBCzNHm1cXVoRT8l74Y5I4HhUJ36rxGVtKRr5dBLoHcq5fzbSXoCoNMaPW/
	ib3awjas+2w4iXObqcy/GPaF2W73mfECoWJbXK1P2afn6B/PbgSmumCvxMrMjh9Pm1kitbT0tEi
	JJP7Z0n/vPH2MZHiKj8I7/wYQEeIA+sgQoRD5WaOLBiL8qXj+bpG0YuaK/ev6n+uE3eyaISBp74
	ZYTKenB28xzDhsvHQaT9XAIEcLsVQ246QKLKKGO945MeMG3w20cQqgT6If5+vPYvpaa7OkZiald
	8Oirkkah/R97cBcBrMce6Fw3
X-Received: by 2002:a05:690e:d47:b0:67e:dd17:2d3e with SMTP id 956f58d0204a3-67f6ec9d1b8mr132727d50.46.1796342210852;
        Thu, 03 Dec 2026 15:56:50 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2da22sm366134d50.23.2026.12.03.15.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:50 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] btrfs: fix loss of fsynced data when ordered extent completion fails
Date: Thu,  3 Dec 2026 15:56:45 -0800
Message-ID: <892505f71250015b3278f457266c49d7565e51ec.1796341585.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796341585.git.loemra.dev@gmail.com>
References: <cover.1796341585.git.loemra.dev@gmail.com>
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
both commits, which go back to 6.10.

Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
CC: stable@vger.kernel.org # 6.10+
Signed-off-by: Leo Martins <loemra.dev@gmail.com>
---
 fs/btrfs/inode.c    | 75 ++++++++++++++++++++++++++++++++++++---------
 fs/btrfs/tree-log.c | 26 +++++++++++-----
 2 files changed, 79 insertions(+), 22 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 402bbba0b11a..c31b96082686 100644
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
+			const u64 disk_bytenr = ordered_extent->disk_bytenr;
+			const u64 disk_num_bytes = ordered_extent->disk_num_bytes;
+
+			if (logged) {
+				keep_logged_extent(ordered_extent);
+			} else {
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
index 2a014087dd83..1a4367ce8202 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5456,19 +5456,29 @@ static int btrfs_log_changed_extents(struct btrfs_trans_handle *trans,
 	 * before it commits and wipes out the log trees, otherwise we would
 	 * lose data if an ordered extents completes after the transaction
 	 * commits and a power failure happens after the transaction commit.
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
+		spin_lock(&inode->ordered_tree_lock);
+		if (test_bit(BTRFS_ORDERED_IOERR, &ordered->flags)) {
+			spin_unlock(&inode->ordered_tree_lock);
+			return -EIO;
+		}
 		set_bit(BTRFS_ORDERED_LOGGED, &ordered->flags);
-
 		if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags)) {
-			spin_lock(&inode->ordered_tree_lock);
-			if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags)) {
-				set_bit(BTRFS_ORDERED_PENDING, &ordered->flags);
-				atomic_inc(&trans->transaction->pending_ordered);
-			}
-			spin_unlock(&inode->ordered_tree_lock);
+			set_bit(BTRFS_ORDERED_PENDING, &ordered->flags);
+			atomic_inc(&trans->transaction->pending_ordered);
 		}
+		spin_unlock(&inode->ordered_tree_lock);
+		list_del_init(&ordered->log_list);
 		btrfs_put_ordered_extent(ordered);
 	}
 
-- 
2.53.1-Meta

