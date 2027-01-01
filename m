Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803653;
	b=P3e86mZKLBvLa9jZ/L7CV7dyATocmroDjBIcdWBxVILbryeJoM0lgx2aMFOWVPlqYQrQ
	 oDsr2B8VJiw4mrwJOnBTArB+CYmdbNusOQkGgeAsBjDLctVBGeUCuEq6zG+ziHmuoRVSG
	 ptCyx4PxKaHwzvN/SUOb3J0/4Fr2JzMcnrGBJXUGALQKSL+zC+zf3pyFtLtT/4ii4BNP7
	 STOonhcXCDQzOU5VBTORDJk3COMLMJRzwKo7rThgbs213x5p+oEODx5/fci8KD8DY5VBk
	 FN0x5LXjYJ5AK5PKrcnfrtVqb8wyHLrexvK0p64Fa2DncA6Bak1VWafLhxqu9YkijhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H1DL+9X0RkVNzBp500BfkEiNR3GO1qppw2IDM775Hb8=;
	b=Bx9doyo3SAPdHSn9HLFsHI1J2Uikp18cs7QyoxavUyu+675SCICPfgscX6JC2DUDrJhT
	 +JQP3S7d8zcXlaXMFkzadr5qfjRKILhrTJiOVyBFNWbJqU3V+eAydYKq/NJ6gCJgGNDOA
	 xzXw70dX0+YaSE8Tq71pS+igOIIfXze7W5CM2zoXUb6zaAi4k9xniiP48AziOszwINJlX
	 1dSmPmR6umPyzPL45mVFdn6BMmGE8ddIxWWNfm+D7xI3HGVlSPRJtY5QUgsl5l5liAbbf
	 mkWqvC/AlKhoMWydFfFRh1AuYpcLP8LCW7A/k30Gk8UqAn0GV0nba7KDPVNpx+QMKew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3hrPNfj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B03606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 11:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B03606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3hrPNfj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so55830065e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 03:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803651; x=1799408451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H1DL+9X0RkVNzBp500BfkEiNR3GO1qppw2IDM775Hb8=;
        b=k3hrPNfj+9UQF9rjSIBzXQhKHiPdhZiNRMmaAzhDkPPBIHbwV3CZ0vrUr86ZuLOxT2
         uUDWc0PSSRnb2lCTex7xFve+za2+mvnU57nub7EQBHK6EqJNNA8sCbMcyflF7q8gjWef
         d7FoGlC6D2H2ElYNJKOsOIaRbMERqyy9KoZbMDo5uJHCq/JQ7/hMlqCVYhYHTc8VULG0
         FozE+hGgymU25vpt3FglmXXBpcn87+uAOurQJ4+fWmIzgzn15HyhQZ2cSSzH9KZDMX5F
         1Bm6oyPokflYFEPkB5bEvFA7PQI+krQB9F5QhjuVp9+H9yexTdgQD2i3Zqme/BU3Ef2b
         uC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803651; x=1799408451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1DL+9X0RkVNzBp500BfkEiNR3GO1qppw2IDM775Hb8=;
        b=GoeuhspfNLGgjG368tr6lhMUdxQvW9sAzumkQ1X3TEOCLnRaG7ImlMm9fg+GaD545V
         hC2ndpJaJUJIMQ4OFh50TAlwTC8LyW8gRZW2fyQNViEeyfjMxUp0DNKOITaKiZ9UU934
         xwQHBMfwWSsMfrGSdAIhZtDed93WtSVtIA0pY64naoNN2ilR8v38V48a2a+CakJsACzI
         4+o5Nz8zWpHWiAE907c9nIJCp9qLkM1C4395ehtVqEDSby/WT5yJWT0K+HIS0e+lrNHw
         Kkjr7Q6HqXQiqFPF7V1PmQUIkVCoSt7J9iFq3A4L3ErNHQgOfUT7A7I+E0uiAJYey0G8
         HYog==
X-Forwarded-Encrypted: i=1; AL+hErFVwmDUrjxXtrLEoIOEDlerM3mbNr1oq3cvF1jhhlk6pV7tC02M/+DxiIDJDXwUW9uVmXuNhEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+cB1cMe6DEmywJWOceJcfwXhPAVB6rYGtZwZ+vEoWMjbbphc1
	biap9BZXp3SXaqsPxixwp0aAQ/V/qAYUhxj3M+UsL4K1q5HeEhHb864W8JJJ+lQy
X-Gm-Gg: AZFdTZemX+CPqyyhl784vkGtdg/DNeLWv9WeZbieZwd0lLObvSZ2Foi6VjBKaso0Iab
	ylyHw6iMwMgz3CesufmTLDZ4vxspuHQBda4qZZA0duW6ceIcHr+ElaLuoXK7vvgU0ZIXaUUcbUm
	lLeQ5F+qZLFpUI6Q3wwqr9JP6X4D06tL+RG23sSwriqoB03FyELG22BohcbBxEJ5lYNq+b2GqE/
	UdYp25EUuK8NC4dR1fC31vvNwBMWGsQeyc5jXm1YaB+Iaa7dw7OqCYygmgbO/LIaABkKs2zGMjr
	mtdUkAH/yBrt6QgStDGk8AB+CkVAp0mf424o9SegxiGQ/6gnbAE/QQDmejwrRvjTlGPrDfswOgS
	OC2WpyJmcIamI2ECBSqHOxD0xttLZSJmB9KZRtbL7A+60j3BcJ5pA1g1bPuxDHodBJthpBdlv5i
	yI70i2vnuVYs/WGKiRxRUHLV0oDm4/M1vWml0iOK6Le7b3Di3DLNqkT9U2gJU8RrUB3DcoEHKS/
	CZzWzSrorSXuKQZi4E42FB2wICNWkmjJZA1W2lRVL6gQRuFSI+nSuWd/dtzalmfBLKcHggzfn1f
	mu58v2eHUztDOpxqkSCLgTklVZCnY5p6csVNL5uolH96qSKl8qMCcmo7
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr504536415e9.22.1798803650716;
        Fri, 01 Jan 2027 03:40:50 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm656109465e9.3.2027.01.01.03.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:40:50 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Wang Xiaojun <wangxiaojun@vivo.com>,
	Daeho Jeong <daehojeong@google.com>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: write a checkpoint in fsync after a node block is removed
Date: Fri,  1 Jan 2027 13:39:45 +0200
Message-ID: <20270101113945.455091-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Roll-forward recovery replays the node blocks that were written after
the last checkpoint.  For every block address in such a node block it
looks at the address that the checkpoint has in the same place, and
frees the old block if the address is gone.  This recovers the data
blocks that a truncate took out of a node block.  It does not recover
the node blocks that a truncate removed as a whole: they are not
written again, so there is nothing to replay.  Recovery keeps them as
they are in the checkpoint, with all the data blocks they point to.

If the file is extended again before it is fsynced, the data that was
truncated away is back in the file after a power cut:

  # mkfs.f2fs -q -f /dev/vdb; mount /dev/vdb /mnt
  # xfs_io -f -c "pwrite -q -S 0x61 0 8M" -c fsync /mnt/f
  # sync
  # xfs_io -c "truncate 0" -c "truncate 8M" -c fsync /mnt/f
  # od -A d -t x1 /mnt/f
  0000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  *
  8388608
  # xfs_io -x -c shutdown /mnt; umount /mnt; mount /dev/vdb /mnt
  # od -A d -t x1 /mnt/f
  0000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  *
  3575808 61 61 61 61 61 61 61 61 61 61 61 61 61 61 61 61
  *
  8388608

The first 873 blocks are addressed from the inode block, which fsync
wrote, so they are freed.  The two direct node blocks behind them come
back.  The same happens with fdatasync, when a write beyond the old
data extends the file, and when FALLOC_FL_COLLAPSE_RANGE shrinks it.
A 64M file got more than 56M of its old data back.

If the file is only shrunk, the node blocks stay attached beyond i_size
after recovery.  Their space is lost [1], fsck.f2fs does not report
them, and the old data is back as soon as the file grows:

  # xfs_io -f -c "pwrite -q -S 0x61 0 8M" -c fsync /mnt/f
  # sync
  # xfs_io -c "truncate 4096" -c fsync /mnt/f
  # xfs_io -x -c shutdown /mnt; umount /mnt; mount /dev/vdb /mnt
  # stat -c "%s bytes, %b sectors" /mnt/f
  4096 bytes, 9424 sectors
  # xfs_io -c "truncate 8M" /mnt/f
  # od -A d -t x1 /mnt/f
  0000000 61 61 61 61 61 61 61 61 61 61 61 61 61 61 61 61
  *
  0004096 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  *
  3575808 61 61 61 61 61 61 61 61 61 61 61 61 61 61 61 61
  *
  8388608

generic/101 tests the first sequence, but with files of 125K and 253K,
which have no node block besides the inode.

Recovery cannot find out which node blocks are gone: a direct node
block below an indirect one is removed without a trace in any block
that fsync writes.  So remember the inode when one of its node blocks
that is on disk is removed, and let the next fsync of that inode write
a checkpoint.  The mark is kept in the ino management, like
XATTR_DIR_INO: it does not depend on the inode staying in memory, and
the next checkpoint drops it.

A node block that was never written cannot come back, and recovery
releases a removed xattr node block since commit f5924de8867c ("f2fs:
release a removed xattr node in roll-forward recovery").  Neither sets
the mark.

Writing a checkpoint in fsync after every truncate was proposed for an
earlier version of [1] and turned down, because truncate followed by
fsync is common [2].  Here fsync writes one only after a truncate
removed a node block that is on disk.  A file whose blocks are all
addressed from the inode block, which is up to 873 blocks with the
default options, never needs it: 100 rounds of "truncate to 0, write
the file again, fsync" wrote no checkpoint for a 1M and for a 3M file,
and 100 for an 8M file.

This also gives back the space that [1] is about, and it does so
without freeing blocks beyond i_size in recovery, where they cannot be
told from blocks that FALLOC_FL_KEEP_SIZE preallocated.

An AI coding assistant (Claude) was used to write the power-cut test
that found this, to find the cause, and to write this patch and its
description.

[1] https://lore.kernel.org/linux-f2fs-devel/20250820075444.378907-1-wangxiaojun@vivo.com/
[2] https://lore.kernel.org/linux-f2fs-devel/20250807084442.422751-1-wangxiaojun@vivo.com/

Fixes: d624c96fb324 ("f2fs: add recovery routines for roll-forward")
Cc: stable@vger.kernel.org
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
Notes for reviewers, not for the changelog.

Earlier report: [1] reported the cause in 2025 as lost space and was not
merged.  New here is that the old data comes back inside i_size, and a
fix that leaves recovery alone.

Why the mark is in the ino management and not an inode flag: on v4 of
[1] Chao asked what happens when the inode is evicted before the fsync.
I tested that: truncate, wait for writeback, drop_caches (the trace has
f2fs_evict_inode for the inode and no checkpoint), extend, fsync.
f2fs_sync_file_exit shows "cp_reason: node is truncated", and the file
is right after the power cut.  Without the patch it shows "no needed"
and the old data is back.

What fsync pays.  Checkpoints in 100 rounds of "change the file, fsync",
without -> with the patch:

  shrink a 1M file to 0, write 1M         0 ->   0
  shrink a 3M file to 0, write 3M         0 ->   0
  shrink an 8M file to 0, write 8M        0 -> 100
  shrink an 8M file to 6M, append 2M      0 -> 100
  overwrite an 8M file                    0 ->   0

In the third and fourth line the checkpoint is not needed for
correctness: every node block that was removed is written again by the
fsync, and recovery replaces the old one.  Telling that case from the
one with a hole needs a record of which node blocks were removed.  I
kept the rule simple.  If the cost below is too high I can add that.

What such an fsync costs, on an NVMe SSD behind virtio-blk with
cache=none (a 4K write with a flush takes 2 to 5 ms), cp_interval
raised so that no other checkpoint gets in:

 - one more flush, and 20K to 50K more written for files of 4M to 16M,
   50K to 160K for 64M.  With four other tasks that each create a 16K
   file every 5 ms it is 200K to 800K.
 - the fsync after "truncate to 0, write 4K", two files in turn in the
   same boot, median of each pass:

     3M file, no checkpoint      3.7 to  6.0 ms
     4M file, checkpoint         7.8 to 11.3 ms
     64M file, checkpoint        9.4 to 13.4 ms

   With the four other tasks it is 5.1 to 6.9 ms against 10.8 to 15.3
   ms.  Without the patch the files do not differ (-0.2 to 1.0 ms).
 - the fsync after "truncate to 0, write the file again" took 17 and 25
   ms for 8M and 99 and 101 ms for 64M with the patch, and 18 and 29 ms
   and 89 and 153 ms without: the device varies more from run to run
   than the checkpoint adds.

I have no phone storage to measure on.

SQLite 3.45, synchronous=FULL, checkpoints without -> with the patch:

  journal_mode=TRUNCATE, 300 transactions of 10 rows        303 -> 303
  journal_mode=TRUNCATE, 30 transactions, 5.9M journal       31 ->  61
  WAL, journal_size_limit=512K, 300 transactions of 10 rows   3 ->   6
  WAL, journal_size_limit=512K, 30 transactions of 5.9M       2 ->   2

With a rollback journal there is a checkpoint in every transaction
already: SQLite fsyncs the directory after it opened the journal, and
f2fs_sync_file_exit shows "cp_reason: non regular" for it.  The patch
adds one when the journal that is truncated at commit was larger than
3.4M.  In WAL mode it adds one each time the WAL is cut back from more
than 3.4M to the size limit: 2 of 301 fsyncs of the WAL in a trace of
the workload of the third line.

Tests, on f69035c81d74, QEMU/KVM, x86-64, 4K blocks, default mkfs.f2fs
and mount options:

 - nine sequences like the two above (fdatasync, a write beyond the old
   data, collapse range, 64M, two controls): seven are wrong without the
   patch, all are right with it.  The same on v6.12.124; the patch needs
   small changes there, I have that version ready for stable.
 - a random power-cut test (write, truncate, fallocate, mmap write,
   direct write and fsync or fdatasync on files up to 32M, then sysrq-b,
   mount and compare with what was synced): 17 of 120 runs are wrong
   without the patch, all with old data from offset 3575808 on; 200 of
   200 are right with it, and 300 of 300 with the hole punch fixes on
   top.
 - fstests: the new test (sent separately) fails without the patch and
   passes with it.  Of the tests that fstests has, I ran the 147 of the
   quick group that are in log, shutdown, punch, zero, prealloc,
   collapse or insert (generic/101, 104 and 483 are among them),
   without and with this patch: 132 pass and 15 are not run in my
   setup, either way.
 - PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and F2FS_CHECK_FS: the sequences, 3
   x 3000 random operations and 40 power-cut runs without a warning.

Not tested: zoned devices, compression, encryption, 16K blocks.

Not covered: an fsync in one thread while a truncate of the same file
is still running in another.  That fsync can write the inode block of
the half-done truncate before a node block is removed.  This is not
new, and the fsync that follows the truncate writes the checkpoint.

A test for fstests follows as a separate mail ("generic: test fsync
after shrinking and extending a large file").

 fs/f2fs/checkpoint.c        |  5 ++++-
 fs/f2fs/f2fs.h              |  2 ++
 fs/f2fs/file.c              |  2 ++
 fs/f2fs/node.c              | 10 ++++++++++
 include/trace/events/f2fs.h |  3 ++-
 5 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 8a21c7141..a5c32d77d 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -834,7 +834,10 @@ void f2fs_remove_ino_entry(struct f2fs_sb_info *sbi, nid_t ino, int type)
 		__clear_ino_bitmap(sbi, ino, type);
 }
 
-/* mode should be APPEND_INO, UPDATE_INO, TRANS_DIR_INO and XATTR_DIR_INO */
+/*
+ * mode should be APPEND_INO, UPDATE_INO, TRANS_DIR_INO, XATTR_DIR_INO or
+ * TRUNC_NODE_INO
+ */
 bool f2fs_exist_written_data(struct f2fs_sb_info *sbi, nid_t ino, int mode)
 {
 	struct inode_management *im = &sbi->im[mode];
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index cd66ac626..e7e9d1933 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -399,6 +399,7 @@ enum {
 	UPDATE_INO,		/* for update ino list */
 	TRANS_DIR_INO,		/* for transactions dir ino list */
 	XATTR_DIR_INO,		/* for xattr updated dir ino list */
+	TRUNC_NODE_INO,		/* for ino list of truncated node blocks */
 	MAX_INO_ENTRY,		/* max. list */
 };
 
@@ -1321,6 +1322,7 @@ enum cp_reason_type {
 	CP_SPEC_LOG_NUM,
 	CP_RECOVER_DIR,
 	CP_XATTR_DIR,
+	CP_TRUNC_NODE,
 };
 
 enum iostat_type {
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 52d645c3a..ff209e81c 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -369,6 +369,8 @@ static inline enum cp_reason_type need_do_checkpoint(struct inode *inode)
 	else if (f2fs_exist_written_data(sbi, F2FS_I(inode)->i_pino,
 							XATTR_DIR_INO))
 		cp_reason = CP_XATTR_DIR;
+	else if (f2fs_exist_written_data(sbi, inode->i_ino, TRUNC_NODE_INO))
+		cp_reason = CP_TRUNC_NODE;
 
 	return cp_reason;
 }
diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 3ddf5d7ad..f1610758c 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1016,6 +1016,16 @@ static int truncate_node(struct dnode_of_data *dn)
 		f2fs_remove_orphan_inode(sbi, dn->nid);
 		dec_valid_inode_count(sbi);
 		f2fs_inode_synced(dn->inode);
+	} else if (ni.blk_addr != NEW_ADDR &&
+			dn->nid != F2FS_I(dn->inode)->i_xattr_nid) {
+		/*
+		 * Roll-forward recovery replays node blocks that were written.
+		 * It cannot see that a node block which is on disk was removed,
+		 * and would keep it with all the data blocks it points to.  Let
+		 * the next fsync of this inode write a checkpoint.  The xattr
+		 * node block is released by f2fs_recover_inline_xattr().
+		 */
+		f2fs_add_ino_entry(sbi, dn->inode->i_ino, TRUNC_NODE_INO);
 	}
 
 	f2fs_drop_cache_dirty(dn->node_entry);
diff --git a/include/trace/events/f2fs.h b/include/trace/events/f2fs.h
index df4cd346a..3f0e35dd8 100644
--- a/include/trace/events/f2fs.h
+++ b/include/trace/events/f2fs.h
@@ -143,7 +143,8 @@ TRACE_DEFINE_ENUM(CP_PHASE_FINISH_CHECKPOINT);
 		{ CP_FASTBOOT_MODE,	"fastboot mode" },		\
 		{ CP_SPEC_LOG_NUM,	"log type is 2" },		\
 		{ CP_RECOVER_DIR,	"dir needs recovery" },		\
-		{ CP_XATTR_DIR,		"dir's xattr updated" })
+		{ CP_XATTR_DIR,		"dir's xattr updated" },		\
+		{ CP_TRUNC_NODE,	"node is truncated" })
 
 #define show_shutdown_mode(type)					\
 	__print_symbolic(type,						\

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

