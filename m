Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339555;
	b=u+YqqwGZn53AO4brKl9w5c4FjgQhsi2DdIov3bJ+7kENm2DxhrEgpwA+pI+Fm885SX6E
	 F1hMVD83CryOupIhO56KAJI71vXnbVpw4q6qssMjBUE/ypRnPs08wuAC8K8SMc5X7Yvk7
	 1V6fmScvS7gudEXyspHi+5HQccFCrOkprZlCIO+yk9BECsVG53eZ37UxDO+K4MimC6mw2
	 xpHaUXEjFTKngA+O42t2xdPfARTjdKjLBOxVOJ7sOs/tBOvs3MiIi/N3GYk1vZmMBRzyJ
	 r+yxObJ02eRK5Wx93TmVx7z6Pz5ewl0fe/gKX+UzCbEMcTmoqDnh0L2UhqXv45lgEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339555;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wgcaZbykm9gpbecaZqNL3aynUXperrqDsrm3Cyl5iVE=;
	b=JXUxC5k/J98cYwOoKbOhqPaoA/WuXue4OhWH6jKtJJwyXtMbf65tsdiuyohuuluQ3m7F
	 0vXVaPiH7ybbkGqinb5C6rgeE6/molDbYoeMdeD7Vw8xEq4L6kthwVayWSVUVMdiQxAhh
	 qGMTvJevKfmri7SeYyKkO3CtS9f8luH4gL49chobS/nXRSljtk6ozdNa/IexBB6Tgol+J
	 lLCD2ggJxgP4LfPdTyHl1DEBwxLqk0YaSa950wzj1POoNJk3sVR4y058TUfI9lVCDVfEb
	 v1Be0lhzi96Do01urqFxyx77PDXFN6ISNf6x+wmsVzT3ByKztP0HwvxG+og7WV+DYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hWDA/4OQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF0606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hWDA/4OQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500D21F01568;
	Tue, 15 Dec 2026 12:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339554;
	bh=wgcaZbykm9gpbecaZqNL3aynUXperrqDsrm3Cyl5iVE=;
	h=Subject:To:Cc:From:Date;
	b=hWDA/4OQBEJceOvLMApt48JAhXkzV+P3isVuQJEZArSfdz4pOb5zf7jzA7iR+fzug
	 BF0aEM3dytzCymfqkYd3F2cZn73bqRB8jrvZXrEBKnf/xTEvj6B4l04GR0BXusLNbO
	 UgIlQ5mamzUEuXCXLTD9ikAQloZ5Z5RyhTHAn7RI=
Subject: FAILED: patch "[PATCH] ext4: propagate errors from fast commit bitmap rebuild" failed to apply to 6.1-stable tree
To: 781735889@qq.com,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:44:11 +0100
Message-ID: <2026121511-emboss-spyglass-cb90@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 2c1c8c412bb801c12cd6931ff626e64c45ec9c15
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121511-emboss-spyglass-cb90@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2c1c8c412bb801c12cd6931ff626e64c45ec9c15 Mon Sep 17 00:00:00 2001
From: lty <781735889@qq.com>
Date: Tue, 15 Sep 2026 18:29:22 +0800
Subject: [PATCH] ext4: propagate errors from fast commit bitmap rebuild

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

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 8c24e882aee8..1fbc86519d19 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2320,13 +2320,13 @@ ext4_fc_replay_del_range(struct super_block *sb, u8 *val)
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
@@ -2354,13 +2354,14 @@ static void ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 
 			if (ret > 0) {
 				path = ext4_find_extent(inode, map.m_lblk, path, 0);
-				if (!IS_ERR(path)) {
-					for (j = 0; j < path->p_depth; j++)
-						ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, true);
-				} else {
+				if (IS_ERR(path)) {
+					ret = PTR_ERR(path);
 					path = NULL;
+					break;
 				}
+				for (j = 0; j < path->p_depth; j++)
+					ext4_mb_mark_bb(inode->i_sb,
+							path[j].p_block, 1, true);
 				cur += ret;
 				ext4_mb_mark_bb(inode->i_sb, map.m_pblk,
 							map.m_len, true);
@@ -2369,9 +2370,14 @@ static void ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 			}
 		}
 		iput(inode);
+		if (ret < 0)
+			goto out;
 	}
 
+	ret = 0;
+out:
 	ext4_free_ext_path(path);
+	return ret;
 }
 
 /*
@@ -2595,8 +2601,7 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 	}
 	if (!sbi->s_fc_replay_state.fc_replay_num_tags) {
 		ext4_debug("Replay stops\n");
-		ext4_fc_set_bitmaps_and_counters(sb);
-		return 0;
+		return ext4_fc_set_bitmaps_and_counters(sb);
 	}
 
 #ifdef CONFIG_EXT4_DEBUG
@@ -2615,8 +2620,7 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 		val = cur + EXT4_FC_TAG_BASE_LEN;
 
 		if (state->fc_replay_num_tags == 0) {
-			ret = JBD2_FC_REPLAY_STOP;
-			ext4_fc_set_bitmaps_and_counters(sb);
+			ret = ext4_fc_set_bitmaps_and_counters(sb);
 			break;
 		}
 

