Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346463;
	b=TKhfl7GnkxTqd4j/uXxrvQgVMrJAkzNid1eluttl3YogignCz+r/6ZUAtErDIVNSAfmX
	 HnTqhvIGakmoZv6XVb0h2KG+HwE4uNuUlo3ZWtsJjPGVhV1CDZOQQDULMNKoqTmayfUrH
	 o5lrSEJZJ/cR61lCaTmVSpltktSm0JpjrHk719DmT6L8wyEgGuFN9EJ23k5xpN8kan3sU
	 qQvJQVogKphoo9QGBaeN9fFY6opzmjhMfzps49x0SADtdEZObA2UaznnqI+sGTcIjRhTJ
	 7E4d6LDw1wlaqzi48indkzBXhe5u+nQ0tOYqoaugFnf3PcA+BxEhpVimX6CP3PU+/ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1hYLS4Y/KQRhZggo0dwpMW6zG6D4sYGryQmka9FqRIg=;
	b=l2y7E8t0sLF80FvKO0DkBWAYJ0LqIlD0rAk4FL677Vizi+sW8WCNhErcjoh9VECHpkc/
	 FnfIHvdHRy7S5+WzHo3tXKflmFyEpCj/C3S4H6786Wqxc78vHELzneQA7m/F8ftzmnZyF
	 q9slsbfPQMhUqF3pz9jljdxOTboi+GqQ2IyOvdEX7a9IBjvFHiuywkNqDcui4Qbr5bcCq
	 PzcKAQ+KgJv7tjesGp44UVCQ9XE3WIiKXbYA6wTmFailCniVl5iP8KF/m9rTdk2o7tHAF
	 zUrLjMfghTMZmd3Npyhs/4QfcpOYNLXmDL7OHiw+R1Ro+FpUilmF+jjogbomY7+Bt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0HxNjlo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FE3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0HxNjlo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D826B1F00936;
	Tue, 15 Dec 2026 14:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346463;
	bh=1hYLS4Y/KQRhZggo0dwpMW6zG6D4sYGryQmka9FqRIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l0HxNjloG6cegN8PaDHL8BkSTzAERPqdAUrF8hYPAFYnSZfVxZvn3F9tBYjaTRKgU
	 mqpJ2vGB9BQBeGqhnSxukRYq2S1ZPPldzBoahEYBipnPTRusjJqaBX8Y8ZXn3a6tiY
	 o4Q62/+TFvwxmBD3eDKr1id9pfAbAKnnH920Yn61nUjjGE14rdbMQ0FyhNsPwvVqIT
	 VWaxo/AaVxusUXJDfcOukebN6DFP37ZrKO4f9PWxYTmbb2cu96gpjfhpszQH/68/y0
	 v58Rq5LbZNhI69BTLhLJFBn9ii6v+OpaV5swri1/mMGAhZbj6RGSxMVomkiiPq/utd
	 gkvS5R/9svdGQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/6] ext4: add a hole extent entry in cache after punch
Date: Tue, 15 Dec 2026 09:54:16 -0500
Message-ID: <20261215145324.3238736-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121535-unstirred-putdown-7da8@gregkh>
References: <2026121535-unstirred-putdown-7da8@gregkh>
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

[ Upstream commit 9f1118223aa080021fe9751fa221590654d27669 ]

In order to cache hole extents in the extent status tree and keep the
hole length as long as possible, re-add a hole entry to the cache just
after punching a hole.

Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://lore.kernel.org/r/20240127015825.1608160-5-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: d5fd7d0564d8 ("ext4: fix extent status cache clearing when truncating inline data")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inode.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 01c6912a0f966..73718651d9539 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4135,12 +4135,12 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 
 	/* If there are blocks to remove, do it */
 	if (stop_block > first_block) {
+		ext4_lblk_t hole_len = stop_block - first_block;
 
 		down_write(&EXT4_I(inode)->i_data_sem);
 		ext4_discard_preallocations(inode, 0);
 
-		ext4_es_remove_extent(inode, first_block,
-				      stop_block - first_block);
+		ext4_es_remove_extent(inode, first_block, hole_len);
 
 		if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 			ret = ext4_ext_remove_space(inode, first_block,
@@ -4149,6 +4149,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 			ret = ext4_ind_remove_space(handle, inode, first_block,
 						    stop_block);
 
+		ext4_es_insert_extent(inode, first_block, hole_len, ~0,
+				      EXTENT_STATUS_HOLE);
 		up_write(&EXT4_I(inode)->i_data_sem);
 	}
 	ext4_fc_track_range(handle, inode, first_block, stop_block);
-- 
2.53.0

