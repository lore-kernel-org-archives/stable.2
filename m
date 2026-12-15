Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346465;
	b=WdDy7itj7yIcZy4ea5xbPkcQMChZ9vmDUDEnm3As1hzA4pM7ElIzp83W8ulq6Ke8qyLQ
	 YmSdhT8ttO9CLK7x/zx3sG4EmRQ1ydH8ggA4McI1se0j8ulD91UvVJHd0rZXU7w7iKTyr
	 jk/Aee5aivCqUuPynpxg11n/VYI9zHe98kF49i9iEQulL7kBB4X8rytSp7zujDpg00oVZ
	 j06YJVhorTbIJg+4Xfs5cEggycM+5x0He5YNrGNvawH8T7swIEzib4Z35EzlZdMIh/bAM
	 AgC7fjBJo47g34xb/pqGxFGOjhWZbWMezrzFSmfsvTiTI3upfD8X09e9j2lAKR8PVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2sQL/MR2DThOwFBNY+NFmill/f6HJ86wWclSa+8jXc8=;
	b=1tyygHZlTxnAFEIuWD77VELJGRYPVSEdbVXQEFST7Po08lePm/Ya0I6e1hrYDfpZ7bs0
	 yNDkv05qgWUvwu2FMI4Gx1QLOF/Fdb/9ouqIPMV+ewgWh8+tnLpToosLQdeo03KHtlIhD
	 cf2bSNJ/ghBm4OYPjFk/HvD/2wkU6MZz5/t7tzSqxYRB8nkSmfk0pOYAAa8cBqP7wABvY
	 MQDvy8sK6d5lSq3kg0Ee97tMqy6iLygIURKb34dDkjYIr/F7rS27bavWrPRfJgiH21W3V
	 QrfOY4sNiA4Pcjz95xn5sTFpcZmjthq0oQpVN8fikgxCo7rcNnBxZ2Prpw0rCDwq/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsihTlMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB99606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsihTlMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4871F01564;
	Tue, 15 Dec 2026 14:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346465;
	bh=2sQL/MR2DThOwFBNY+NFmill/f6HJ86wWclSa+8jXc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XsihTlMltYRXmVMZRQsyMrOpmJNqXwxojh6cpcEbJfempI0RqQaeWjg7ShdQfGo4a
	 b8V4yooZJp30O52jXt/DwA62r0jnslyYYE6sn2mtvXVQgH/TrFbEYQISE7h/cU60tu
	 kZiD1clN0DKUXx33ThnKkNZP9+FxyeR38Q8N+ULkQqTUbnGa988PCe7aoJAoryVpwL
	 JvWhGnwfQCCO8HF+LBxcKnnhOa+01oPLorW/r7Up/yvCmmBFCWIT9cvUaprI5s6pyl
	 ps3odO39tLAGWXy6uQby31YaSgvEaCYPbiFnbYFDETeQmfUFSdQJY3VbHfskr/xxHO
	 xMsicvdv2hAug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/6] ext4: passing block allocation information to ext4_es_insert_extent()
Date: Tue, 15 Dec 2026 09:54:18 -0500
Message-ID: <20261215145324.3238736-3-sashal@kernel.org>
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

[ Upstream commit f3baf33b9cae0e00fe1870abca952d5dfea53dc6 ]

Just pass the block allocation flag to ext4_es_insert_extent() when we
replacing a current extent after an actually block allocation or extent
status conversion, this flag will be used by later changes.

Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20240813123452.2824659-6-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: d5fd7d0564d8 ("ext4: fix extent status cache clearing when truncating inline data")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/extents.c        | 5 +++--
 fs/ext4/extents_status.c | 6 +++---
 fs/ext4/extents_status.h | 2 +-
 fs/ext4/inode.c          | 8 ++++----
 4 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b1efe5fc5dcba..aab264550aa3d 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3155,7 +3155,7 @@ static void ext4_zeroout_es(struct inode *inode, struct ext4_extent *ex)
 		return;
 
 	ext4_es_insert_extent(inode, ee_block, ee_len, ee_pblock,
-			      EXTENT_STATUS_WRITTEN);
+			      EXTENT_STATUS_WRITTEN, 0);
 }
 
 /* FIXME!! we need to try to merge to left or right after zero-out  */
@@ -4208,7 +4208,8 @@ ext4_lblk_t ext4_determine_insert_hole(struct inode *inode, ext4_lblk_t lblk,
 insert_hole:
 	/* Put just found gap into cache to speed up subsequent requests */
 	ext_debug(inode, " -> %u:%u\n", hole_start, len);
-	ext4_es_insert_extent(inode, hole_start, len, ~0, EXTENT_STATUS_HOLE);
+	ext4_es_insert_extent(inode, hole_start, len, ~0,
+			      EXTENT_STATUS_HOLE, 0);
 
 	/* Update hole_len to reflect hole size after lblk */
 	if (hole_start != lblk)
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index da7e63a73c785..936c7a9ed0944 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -848,7 +848,7 @@ static int __es_insert_extent(struct inode *inode, struct extent_status *newes,
  */
 void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 			   ext4_lblk_t len, ext4_fsblk_t pblk,
-			   unsigned int status)
+			   unsigned int status, int flags)
 {
 	struct extent_status newes;
 	ext4_lblk_t end = lblk + len - 1;
@@ -862,8 +862,8 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 	if (EXT4_SB(inode->i_sb)->s_mount_state & EXT4_FC_REPLAY)
 		return;
 
-	es_debug("add [%u/%u) %llu %x to extent status tree of inode %lu\n",
-		 lblk, len, pblk, status, inode->i_ino);
+	es_debug("add [%u/%u) %llu %x %x to extent status tree of inode %lu\n",
+		 lblk, len, pblk, status, flags, inode->i_ino);
 
 	if (!len)
 		return;
diff --git a/fs/ext4/extents_status.h b/fs/ext4/extents_status.h
index b2c6579b2c9dd..b5e64bf0e9ab5 100644
--- a/fs/ext4/extents_status.h
+++ b/fs/ext4/extents_status.h
@@ -129,7 +129,7 @@ extern void ext4_es_init_tree(struct ext4_es_tree *tree);
 
 extern void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 				  ext4_lblk_t len, ext4_fsblk_t pblk,
-				  unsigned int status);
+				  unsigned int status, int flags);
 extern void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
 				 ext4_lblk_t len, ext4_fsblk_t pblk,
 				 unsigned int status);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index bb6aac7231a73..39f122c929f37 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -483,7 +483,7 @@ static int ext4_map_query_blocks(handle_t *handle, struct inode *inode,
 	status = map->m_flags & EXT4_MAP_UNWRITTEN ?
 			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
 	ext4_es_insert_extent(inode, map->m_lblk, map->m_len,
-			      map->m_pblk, status);
+			      map->m_pblk, status, 0);
 	return retval;
 }
 
@@ -562,7 +562,7 @@ static int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
 		status |= EXTENT_STATUS_DELAYED;
 
 	ext4_es_insert_extent(inode, map->m_lblk, map->m_len,
-			      map->m_pblk, status);
+			      map->m_pblk, status, flags);
 
 	return retval;
 }
@@ -682,7 +682,7 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 				       map->m_lblk + map->m_len - 1))
 			status |= EXTENT_STATUS_DELAYED;
 		ext4_es_insert_extent(inode, map->m_lblk, map->m_len,
-				      map->m_pblk, status);
+				      map->m_pblk, status, 0);
 	}
 	up_read((&EXT4_I(inode)->i_data_sem));
 
@@ -4155,7 +4155,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 						    stop_block);
 
 		ext4_es_insert_extent(inode, first_block, hole_len, ~0,
-				      EXTENT_STATUS_HOLE);
+				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
 	}
 	ext4_fc_track_range(handle, inode, first_block, stop_block);
-- 
2.53.0

