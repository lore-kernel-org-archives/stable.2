Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346466;
	b=AYQYqSMkwrshfChwK0+/eIccHF9tRwSXbaRX/KoNvqkuGDtN9+8Bmb9vtxmNV+xB84l8
	 C7SLqOhjbuJvwqkwCpxYD1z6xNmKDcxr4qHz+ns4P+pHgL43R/6mn5Yhh3Pq5iw6N6dE5
	 U01Yxrue21hE9fbQIW4vd43tcefL4i5pE9ePAXSbGqPJXmx4MEqvkh1+dyCPeDCr1w+Sh
	 V382TzaikVaidyqiRoIbuAPQTl9iJd+ECX9rM1c0OvrMVJbvcsed8YWjLlyA513KpYFX5
	 Z91G2Ix3G8nBONg/8ZfZHYfyrJ9YZ5/Vnotg+J5VJNPdosbt4n8KKNJd2krkv8HPJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YKbBCE7FdjiSXlSPqYI8weKRF3eynJmnqygBXPuzhAA=;
	b=U/8N2osskORnHfQRhy+6n+hs46cEm7BFi/1ZUz8jMujfsmd2hRJ6EFk8XUsL1nzRFpN8
	 g2Gdq3u4bvOjgV/j90ulR6m3qaO7dC1rk/MTo9bsPVTI3v/Rsv4YyFYlAH5yrviEb11sp
	 H/lTlnlQSK8fMkqU55ZQmBAA7s7orn03Hza2OwpjHqeWvBX82fo4vvs20yPj/0aNNYeq0
	 t5tI0ifCyCEVoiC9rq4PkrWFln3J/xWjSC06SPtWzZHryoS0RnDYlpZVvxk+BhT5/S9bu
	 B/vjJachLL0Z4w/swLO493J9RSa0wmhqA8h6qHACsJQkQJQ8WOPTwGgcbz1LRVEc2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWf2PWVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EB7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWf2PWVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B031F01565;
	Tue, 15 Dec 2026 14:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346466;
	bh=YKbBCE7FdjiSXlSPqYI8weKRF3eynJmnqygBXPuzhAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nWf2PWVdFIObCrfNveLUIwx6r2AIWtn50W0gvNJH9GXn2A/rDNTSwvVkERe3kI6i5
	 Fc/1/+5DOJPL9EqDbZAnRExaihItI6snzMF4arfNfPGm4TmneDq9hlDDqGsp1AUMBv
	 K45M0aLaQHlNRiPDcz+3ua85zjzPa1z6bnvM8ilbIV5MAm9KnHbmyHGIpWQCKq2/g2
	 NmE9BCu6aUaXjO7CQ7/9Q2m0k8ni1c2FhYmKt0ZLnw9jb0265ugA2x5QovOgu2ZPvW
	 q1mxCsiuK+iM90xzZZmbKmEdxB+Z8a8+GcKsyyxgiLP8IL/iaC2OIQg5SE8gyQ/KAY
	 2vKM1LDfKEgAQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/6] ext4: don't explicit update times in ext4_fallocate()
Date: Tue, 15 Dec 2026 09:54:19 -0500
Message-ID: <20261215145324.3238736-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145324.3238736-1-sashal@kernel.org>
References: <2026121535-unstirred-putdown-7da8@gregkh>
 <20261215145324.3238736-1-sashal@kernel.org>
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

From: Zhang Yi <yi.zhang@huawei.com>

[ Upstream commit 73ae756ecdfa9684446134590eef32b0f067249c ]

After commit 'ad5cd4f4ee4d ("ext4: fix fallocate to use file_modified to
update permissions consistently"), we can update mtime and ctime
appropriately through file_modified() when doing zero range, collapse
rage, insert range and punch hole, hence there is no need to explicit
update times in those paths, just drop them.

Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20241220011637.1157197-3-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: d5fd7d0564d8 ("ext4: fix extent status cache clearing when truncating inline data")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/extents.c | 5 -----
 fs/ext4/inode.c   | 1 -
 2 files changed, 6 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index aab264550aa3d..7958f2054ec7a 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4766,8 +4766,6 @@ static long ext4_zero_range(struct file *file, loff_t offset,
 			goto out_mutex;
 		}
 
-		inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
-
 		ret = ext4_alloc_file_blocks(file, lblk, max_blocks, new_size,
 					     flags);
 		filemap_invalidate_unlock(mapping);
@@ -4791,7 +4789,6 @@ static long ext4_zero_range(struct file *file, loff_t offset,
 		goto out_mutex;
 	}
 
-	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	if (new_size)
 		ext4_update_inode_size(inode, new_size);
 	ret = ext4_mark_inode_dirty(handle, inode);
@@ -5523,7 +5520,6 @@ static int ext4_collapse_range(struct file *file, loff_t offset, loff_t len)
 	up_write(&EXT4_I(inode)->i_data_sem);
 	if (IS_SYNC(inode))
 		ext4_handle_sync(handle);
-	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	ret = ext4_mark_inode_dirty(handle, inode);
 	ext4_update_inode_fsync_trans(handle, inode, 1);
 
@@ -5633,7 +5629,6 @@ static int ext4_insert_range(struct file *file, loff_t offset, loff_t len)
 	/* Expand file to avoid data loss if there is error while shifting */
 	inode->i_size += len;
 	EXT4_I(inode)->i_disksize += len;
-	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (ret)
 		goto out_stop;
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 39f122c929f37..bf8c79d32c0ff 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4162,7 +4162,6 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	if (IS_SYNC(inode))
 		ext4_handle_sync(handle);
 
-	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	ret2 = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret2))
 		ret = ret2;
-- 
2.53.0

