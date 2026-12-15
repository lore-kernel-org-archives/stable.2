Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347403;
	b=lvEef81ZHfWllyj2vo86y9Gh65XSgmRdApgyqVpJ5NUed5ZyOWnPp5mXV/H2rLhHF3E/
	 A+6dKp0tv3bf96AoST3ayAcHSL1+l9bthxe0NzuULRCWsAH3C0vkcFzoh6sU0Zj46kCVU
	 BMqFdCl+5lDDV4mN/uf93RFhfUfcdRsRgYUI3mgQoGP3FBJxAELRlgsflcweZTkthsp5H
	 nZmyEIJ3OByIJQFklgJvSlo8B5T3nksUOnv4Z3hiDVjtR+HFfcTOGyPD9vxI9cg0WXK8j
	 eau/poD++AFac+6KjOwgGpV8xuzllhoRprw6ooQc5itDli6RyAi6MnDC7UXgZqhlQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=odMQVBCW9YjShlbCjywM4KRSX1TVjfQzOKqZSTbGGNU=;
	b=VORggXT+/xgyDSJf6+VPMiqavdVWajKXd9L3rNAod2EYfi2b3cBwohVRBbzr9oCy52lN
	 +W46d3H8LeaEMiUsgTLbLtAvbUPNERjpx6/Ud48p2NV5S+9nBT8QmIFGH5x52ExKuGG5a
	 fZazFPD981fuD3nReyqQNkIGai4FzHyZiWq73PfLYOtLmp2FhmsTlsPPYq29aPLv6J/bv
	 4vKPkhQr1QrVHuj9oD5hXR7qvYzbbnhrOxsyYc1GyebwfSwdkpPHOZCNmKZpQ7CHy2u5l
	 gcWjBCDkELbS39N3+n8+u9Z4Y04NdDy+uETs5oseuKreHyuYK1T3LhBICwrHbXFcciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHqbECw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEA0606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHqbECw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFE91F01564;
	Tue, 15 Dec 2026 15:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347403;
	bh=odMQVBCW9YjShlbCjywM4KRSX1TVjfQzOKqZSTbGGNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QHqbECw2YBKPb5h8TDzwL1cfbV3dncfdSAqCQ3RCC2JTKHluiOjW5wqbGA0q41qX/
	 bAj14VDtXBbcjWctZqzkZJuBmyMc6IdGbVWnVRjA1hVI/4zu333k8CfKXwhfqF3YIW
	 4PSp62QwI6s18LwIMLVWffJCXkLwQVfAp8T3Q3N3LmYfULnwAORzceYrwgDVT7+VI9
	 HipNXe+cnfR/Vw6rgmYOPYLcWJSmmm9owW8p2CM/FvIjBs3X3OXJxxo2PeSNMT1n3Z
	 q73K1ETziRkuup7a5iX+eVES2HDIUUhOmYTavhHP/L9Q3eJSyrVcF67l5LsAe7/GbX
	 u8risZwl6N+EQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: lty <781735889@qq.com>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: propagate errors from fast commit bitmap rebuild
Date: Tue, 15 Dec 2026 10:10:01 -0500
Message-ID: <20261215150930.3527981-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121511-emboss-spyglass-cb90@gregkh>
References: <2026121511-emboss-spyglass-cb90@gregkh>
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

[ Upstream commit 2c1c8c412bb801c12cd6931ff626e64c45ec9c15 ]

ext4_fc_set_bitmaps_and_counters() rebuilds block bitmaps for modified
inodes during fast-commit replay. When ext4_map_blocks() fails, the helper
stops scanning but previously returned success. Errors from
ext4_find_extent() were also discarded, so replay continued after an
incomplete bitmap rebuild.

Return errors from the helper and propagate them through both replay call
sites so journal recovery aborts when bitmap reconstruction fails.

Testing: With CONFIG_EXT4_DEBUG, QEMU fast-commit replay was run using a
temporary fault injection that forced -EIO in the bitmap rebuild mapping
call. The unmodified kernel reported recovery complete and mounted the
filesystem; the patched kernel reported journal recovery failure and mount
returned EIO. Built fs/ext4/fast_commit.o and a complete x86 bzImage.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: lty <781735889@qq.com>
Link: https://patch.msgid.link/tencent_B320F7091730E06C02BAB57D87B0CE363107@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
[ sashal: Kept per-iteration extent path allocation and cleanup because the path reuse optimization is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/fast_commit.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index f75d534821cd3..fd370e7e908c0 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1959,13 +1959,13 @@ ext4_fc_replay_del_range(struct super_block *sb,
 	return ret;
 }
 
-static void ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
+static int ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 {
 	struct ext4_fc_replay_state *state;
 	struct inode *inode;
 	struct ext4_ext_path *path = NULL;
 	struct ext4_map_blocks map;
-	int i, ret, j;
+	int i, ret = 0, j;
 	ext4_lblk_t cur, end;
 
 	state = &EXT4_SB(sb)->s_fc_replay_state;
@@ -1993,12 +1993,14 @@ static void ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 
 			if (ret > 0) {
 				path = ext4_find_extent(inode, map.m_lblk, NULL, 0);
-				if (!IS_ERR(path)) {
-					for (j = 0; j < path->p_depth; j++)
-						ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, 1);
-					ext4_free_ext_path(path);
+				if (IS_ERR(path)) {
+					ret = PTR_ERR(path);
+					break;
 				}
+				for (j = 0; j < path->p_depth; j++)
+					ext4_mb_mark_bb(inode->i_sb,
+							path[j].p_block, 1, 1);
+				ext4_free_ext_path(path);
 				cur += ret;
 				ext4_mb_mark_bb(inode->i_sb, map.m_pblk,
 							map.m_len, 1);
@@ -2007,7 +2009,11 @@ static void ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 			}
 		}
 		iput(inode);
+		if (ret < 0)
+			return ret;
 	}
+
+	return 0;
 }
 
 /*
@@ -2240,8 +2246,7 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 	}
 	if (!sbi->s_fc_replay_state.fc_replay_num_tags) {
 		ext4_debug("Replay stops\n");
-		ext4_fc_set_bitmaps_and_counters(sb);
-		return 0;
+		return ext4_fc_set_bitmaps_and_counters(sb);
 	}
 
 #ifdef CONFIG_EXT4_DEBUG
@@ -2260,8 +2265,7 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 		val = cur + EXT4_FC_TAG_BASE_LEN;
 
 		if (state->fc_replay_num_tags == 0) {
-			ret = JBD2_FC_REPLAY_STOP;
-			ext4_fc_set_bitmaps_and_counters(sb);
+			ret = ext4_fc_set_bitmaps_and_counters(sb);
 			break;
 		}
 
-- 
2.53.0

