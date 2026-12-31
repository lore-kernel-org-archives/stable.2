Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715723;
	b=5mUpP8NRoswWViX0YxLlNAaEQk+Y+L9zFfcznWdO6CQoQvB9MHnyz+GendrlpC0eHTqk
	 TZsjytuyFl3V9EDGlKNNHeVACMFY89p+ut1HnmiMizA2tpzl+MBm4Fx9I3wXs+NnO9dc/
	 spk/U0tooAAWILsuDp5kEe42v5fXavfGdmZM/WYN/1/g3i/f5oRrjgm2t1s9E0W2z/ZbW
	 rVPGx5p6e7Mo47pC9S3r0npn9NwZt9p0pzp3/+DnAsLZ7k36iWV0hZpd6rrTyOlEjlnrb
	 AcNGs+P8uBDZ+rf7C3Zv2UAw5Z4Jz935aE+HHH0fYS61eeoOL7LLumD4rlwUWW7dTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GjkuhMr0K50zH9PovcihkHw/QJFP9ZzZWbzNKbV/lxs=;
	b=smiJ7NjD5PtWVEV4fcsqhEfv2oyA4HpSyKkSZuFqB0klfS0CDIuMbsRM7GP2RTfEKmUQ
	 MJOWAvBBxvLhzyzJo21rwYGhVVDBRy4rVIg+bDC3vbiaYh/X69MGSMxXqe5lcf4eVMuZO
	 I6z+zC377t1rk/QRsuOVXsacReJdXnS2E3vaC2nN6wJdNm23i+akgruNliLL9ccGIQQ1c
	 2cP1/0mdWg8pPhRAeHrewK/HlMxmHNcPz1+PrF6wZx+/znm7X9s3+STJqesfgP6VYuypX
	 0ic47JCCdoC3NzgsJiTxvIh1UkfzH8z5sQ7LuxIcE4dTUQ6ZLlPlA5kKGB2onf9pGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbN8rNEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607BE606A31F;
	Thu, 31 Dec 2026 11:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbN8rNEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10D321F000DA;
	Thu, 31 Dec 2026 11:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798715723;
	bh=GjkuhMr0K50zH9PovcihkHw/QJFP9ZzZWbzNKbV/lxs=;
	h=From:To:Cc:Subject:Date;
	b=FbN8rNEszvbwXqH8Kx/FEtZHoME92bV94eG32I4XsXCYzywpSmM5L782zJ2Ue2XWl
	 mi9/HnoiP5XB3drz04o4NxH7oWr0Gl8C1f7ZGoT9+6/VPY8qm1AvGxQEFg692pRxoI
	 phmO+DeoejEOIKp714TF8wIUbW+YRcnf0Ks5LXsvfJGeaBBO3B/1QWt1C4qkVoo02M
	 BNklja1fz2Lly49sLyLwtSjU/H6clgZ5I86v25hgPyFSjcytawS8qyUdvxztV0CzmK
	 ENvL79UB8vNqKlE/dUolod0cjHBEUiMj8tehpsvYozWm1L3Uh8EMy0jhk1yRHb3PKm
	 e4G1SuoR2DOqg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: fix to initialize dquots before converting inline dir in rename
Date: Thu, 31 Dec 2026 11:15:14 +0000
Message-ID: <20261231111513.2257101-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

From: Chao Yu <chao@kernel.org>

f2fs_rename() converts the inline dentry of old_dir w/
f2fs_try_convert_inline_dir() before it calls f2fs_dquot_initialize()
for old_dir, new_dir and new_inode.

The conversion allocates a dentry block for old_dir. If dquots of
old_dir were not attached yet, e.g. the dir was evicted and looked up
again, dquot_alloc_block() only updates i_blocks and charges no quota,
so the quota usage of the dir's owner is one block less than it should
be, then fsck.f2fs reports:

[QUOTA WARNING] Usage inconsistent for ID 320062:actual (4096, 1) != expected (0, 1)

- echo 3 > /proc/sys/vm/drop_caches
: old_dir is evicted, its dquots are released
- rename(old_dir/a, old_dir/<200-char name>)
 - f2fs_lookup
  - f2fs_iget(old_dir)
  : old_dir is read again, i_dquot[] are all NULL
 - vfs_rename
  - f2fs_rename2
   - f2fs_rename
    - f2fs_try_convert_inline_dir(old_dir)
    : no room for the new name in the inline dentry
     - f2fs_move_inline_dirents
      - f2fs_reserve_block
       - f2fs_reserve_new_blocks
        - inc_valid_block_count
         - dquot_reserve_block
          - __dquot_alloc_space
          : no dquot attached, only i_blocks is updated
    - f2fs_dquot_initialize(old_dir)
    : too late, the dentry block is not charged to the owner

Let's initialize dquots of old_dir, new_dir and new_inode before
converting the inline dir.

Fixes: b06af2aff28b ("f2fs: convert inline_dir early before starting rename")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/namei.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 4a8170c7572b..be81dc8c15f8 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -1023,6 +1023,20 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			F2FS_I(old_inode)->i_projid)))
 		return -EXDEV;
 
+	err = f2fs_dquot_initialize(old_dir);
+	if (err)
+		return err;
+
+	err = f2fs_dquot_initialize(new_dir);
+	if (err)
+		return err;
+
+	if (new_inode) {
+		err = f2fs_dquot_initialize(new_inode);
+		if (err)
+			return err;
+	}
+
 	/*
 	 * If new_inode is null, the below renaming flow will
 	 * add a link in old_dir which can convert inline_dir.
@@ -1051,20 +1065,6 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			return err;
 	}
 
-	err = f2fs_dquot_initialize(old_dir);
-	if (err)
-		goto out;
-
-	err = f2fs_dquot_initialize(new_dir);
-	if (err)
-		goto out;
-
-	if (new_inode) {
-		err = f2fs_dquot_initialize(new_inode);
-		if (err)
-			goto out;
-	}
-
 	err = -ENOENT;
 	old_entry = f2fs_find_entry(old_dir, &old_dentry->d_name, &old_block);
 	if (!old_entry) {
-- 
2.49.0

