Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347660;
	b=Ry9H5qQd1JqJ/k4caCTKCvYffm3edDLwwSCm+n2G5Rcek+a2E6jhELLzN0kwikv0vtd4
	 2EoA/R50UpT4PZvOQ2x1wfg9LL56/9Gaze8emwWAGPE604pj4Kp9ZUosXxBSmrDjfFo1O
	 gHIedgejWl3W2CQ6Rhqrql7yK+o6UefU9b4n5q5ygHeYIeDNYdp8XYAEq3GTV8qixDkyW
	 OJ1Axhe8Rz0HMUjZetoHGK/nN6fIWaK+vVoKZZnOGaqrHzwo6G54XIGKf4HhIZ4BOryV4
	 B6xb3wwqD6vXcVFnbCXIvUv+eIjhhmaJ+UalLGihRFjV5J9nenQkf3vSrtEmfhMvhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WqfuX6D/d6I3y6UrotRTwZdn1K0J8azQn8ijp4drwRY=;
	b=0yB8AV1YZo4fCgyz2F25b5ei8W2/JBNiv52YzRpXxb7QpghmcBTi7N2A7bU4H5tJ2j+F
	 VSlEu6d84b/GD4nVeBTETPvRHsvRs2OXALvJ088M4V04/PbWK41PwQPBi9OjD+PUlc1/u
	 trp0EhWp8BnI/reytvFliII15BSDe6pkKna30ImnPSmIMKG1F/CO7k5T9WIPmQLoubMVo
	 YElbFZ7BrQv+jw8pQZXdHzWaSQOkrzXiIr9KL7rnn2jxyXuKmIZ9EyZvzs8c8AwWdKVyV
	 RQCbbvThUpB9A2lWIZ6e97UpO6STAxkHrfgv0DjbBJWUIx4Joo/0fGWk8HrVc0SG/Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6FDhpUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE10B606A33B
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6FDhpUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AACF81F00936;
	Tue, 15 Dec 2026 15:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347660;
	bh=WqfuX6D/d6I3y6UrotRTwZdn1K0J8azQn8ijp4drwRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6FDhpUNEQR5H4CM9QWMY9/Ex3D8rCqgQR1EpRB9M2NxH/N/bVGhi0lBzxygcgwHZ
	 jJWbkdZd2eaS3fP3aIR6KWA1hB+evBxq5nMuKTfnMe+CFzmXjHSlINcrN08553V4X1
	 K+3xru8qVCEbgY1ptMSaxy2U/XU7TC+dYjjmP9PPyStLpYrp5l2tFuXupfGZ7kT0W2
	 a5WopapRNtM1VwWUrJXG4a+tyGpUtkn28uGlGKTWTbMxxu4nGCaKCshDA7F3+wBn3t
	 +CF+VhExitQHrVFFG5WN6eeGNEIIsSjdlSUoRI6cZhzWoVbRh3Ihj+b4vF7ubQ9Pmo
	 eGGgvh/fKe8Zw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: propagate errors from fast commit i_blocks replay
Date: Tue, 15 Dec 2026 10:14:18 -0500
Message-ID: <20261215151344.3579575-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121533-coffee-amaze-42e1@gregkh>
References: <2026121533-coffee-amaze-42e1@gregkh>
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

From: lty <781735889@qq.com>

[ Upstream commit b28443aa879b2b5aefe8fb5b3f9b65c31233f5d7 ]

ext4_ext_replay_set_iblocks() breaks out of its mapping loop when
ext4_map_blocks() fails, but then continues with a partial block count
and unconditionally returns success. The fast commit replay caller also
ignores the helper return value.

Stop the count immediately on mapping errors, leave i_blocks unchanged,
and propagate the failure to abort inode replay.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: lty <781735889@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_ECF4DA918377A7A0D8863B860B0F3025C106@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
[ sashal: Replaced jumps to the shared cleanup label with direct returns because extent paths are freed individually. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/extents.c     | 12 ++++++------
 fs/ext4/fast_commit.c |  7 +++++--
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index ef031c90d6160..59a09b0d21501 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6104,7 +6104,7 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			return ret;
 		if (ret > 0)
 			numblks += ret;
 		cur = cur + map.m_len;
@@ -6120,16 +6120,16 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 	cur = 0;
 	ret = skip_hole(inode, &cur);
 	if (ret < 0)
-		goto out;
+		return ret;
 	path = ext4_find_extent(inode, cur, NULL, 0);
 	if (IS_ERR(path))
-		goto out;
+		return PTR_ERR(path);
 	numblks += path->p_depth;
 	ext4_free_ext_path(path);
 	while (cur < end) {
 		path = ext4_find_extent(inode, cur, NULL, 0);
 		if (IS_ERR(path))
-			break;
+			return PTR_ERR(path);
 		ex = path[path->p_depth].p_ext;
 		if (!ex) {
 			ext4_free_ext_path(path);
@@ -6140,12 +6140,12 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 		ret = skip_hole(inode, &cur);
 		if (ret < 0) {
 			ext4_free_ext_path(path);
-			break;
+			return ret;
 		}
 		path2 = ext4_find_extent(inode, cur, NULL, 0);
 		if (IS_ERR(path2)) {
 			ext4_free_ext_path(path);
-			break;
+			return PTR_ERR(path2);
 		}
 		for (i = 0; i <= max(path->p_depth, path2->p_depth); i++) {
 			cmp1 = cmp2 = 0;
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index f75d534821cd3..a92d6502b7952 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1649,8 +1649,11 @@ static int ext4_fc_replay_inode(struct super_block *sb,
 	 * crashing. This should be fixed but until then, we calculate
 	 * the number of blocks the inode.
 	 */
-	if (!ext4_test_inode_flag(inode, EXT4_INODE_INLINE_DATA))
-		ext4_ext_replay_set_iblocks(inode);
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_INLINE_DATA)) {
+		ret = ext4_ext_replay_set_iblocks(inode);
+		if (ret)
+			goto out_brelse;
+	}
 
 	inode->i_generation = le32_to_cpu(ext4_raw_inode(&iloc)->i_generation);
 	ext4_reset_inode_seed(inode);
-- 
2.53.0

