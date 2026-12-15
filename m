Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339568;
	b=s1uJTXYVle+S6G7yj9fagOvALObQzxkBruWtwIFctRjOpp+R3dEOqQwRecufxIGf/UxJ
	 sjEXuLPtQmBs8rjNVZG3afqD3OM/8Jva3aSSI++dkXzCAfz9d/gqJkj7u+Fm0Lvk6Ccab
	 LuDfxEgu856756+eq79wMrIjAPl0bFEq9vNmBm6hkjDMpZpQUiLSJWdF5dpbur98AqBGJ
	 Z5JTPmbGT4TzwltQmUpbePH6uegoyv25uhqc/0702hoq3tqbaK2ZqIX4ZbUqwSbgppgZk
	 lgaIpT/GVkr9CzMDuqVG3f/4RYCfFUjJA+xWTv5E382jUez8zji7siURV+olC16fGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339568;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/fTe1VkO17cgl58YFUMi+oN5XZOZX3hbJq2LaQvtfkA=;
	b=WjO1UhyTw+cZKfksq4MbmZ2mW9J4waCsWKho51ms7mshFoUeW4svKMHOsa2Lt/AxJ0P9
	 btHJUFOCC58EAkSQXt2at6pH7eCLXrsAPY6EjRbmNPOuV1iERb3Dnu+Bi4wxWFfthIjxp
	 1Bu16l5mxCGOWsP8/bbJ2m7R2uoq6gdtphdZmlJYmE7NXQgd5t6HS63EUHDhciFYq1cbi
	 I96RcfA2n0ev+Tk3ctAYIBzKuMBlwkKKizFDfFOS0WNS54Q2fJRpl7ZkUiPQp6AnYCuHk
	 bS4FdOdl4VZ1upOZENf+24NpVRk4uqA++6WorRf2OpB+AZ2OARJ9J96GrBCHlKy6uFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LY7RiMWg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCAE606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LY7RiMWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832561F00936;
	Tue, 15 Dec 2026 12:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339568;
	bh=/fTe1VkO17cgl58YFUMi+oN5XZOZX3hbJq2LaQvtfkA=;
	h=Subject:To:Cc:From:Date;
	b=LY7RiMWgytxW5gK982jBvTpz6uTm4vcln4llZIRPQJgI0QUn+Q61eZlX9Oy0lIiON
	 2DK1/2kJVycRQ8wxN6O9NF1au1BJBROtTCat2jr8NxxUWZ5WTjcRxQWzPE5r3n+Klv
	 eVLFniTLVErbzjDeqY2GynFOsF62OvNYv8YZm13k=
Subject: FAILED: patch "[PATCH] ext4: propagate errors from fast commit block cleanup" failed to apply to 6.1-stable tree
To: 781735889@qq.com,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:45:02 +0100
Message-ID: <2026121502-giving-femur-e6a3@gregkh>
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
git cherry-pick -x 4a5cc4d1a7f0b22fef7e42e6fbedd4c41ff7ac77
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121502-giving-femur-e6a3@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4a5cc4d1a7f0b22fef7e42e6fbedd4c41ff7ac77 Mon Sep 17 00:00:00 2001
From: lty <781735889@qq.com>
Date: Tue, 15 Sep 2026 09:58:28 +0800
Subject: [PATCH] ext4: propagate errors from fast commit block cleanup

ext4_ext_clear_bb() stops scanning when ext4_map_blocks() fails, but it
returns success to its caller. It also ignores failures from extent lookup
and replay-region allocation. ext4_fc_replay_inode() ignores the helper
result and continues replay with stale block bitmap accounting.

Propagate all cleanup errors from ext4_ext_clear_bb() and abort inode
replay when cleanup fails.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Testing: QEMU fast-commit replay with an injected -EIO at the
ext4_ext_clear_bb() mapping call. The unpatched kernel completed recovery
and e2fsck reported a free-block count mismatch; the patched kernel aborted
recovery with EIO. Also built the ext4 target objects with the expanded
error paths.

Signed-off-by: lty <781735889@qq.com>
Link: https://patch.msgid.link/tencent_FBD69AA6034FE7AF98BC3B90CB1EF012C106@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 0bb135f8b661..855d328fc7b9 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6416,29 +6416,34 @@ int ext4_ext_clear_bb(struct inode *inode)
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto out;
 		if (ret > 0) {
 			path = ext4_find_extent(inode, map.m_lblk, path, 0);
-			if (!IS_ERR(path)) {
-				for (j = 0; j < path->p_depth; j++) {
-					ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, false);
-					ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-							0, path[j].p_block, 1, 1);
-				}
-			} else {
-				path = NULL;
+			if (IS_ERR(path)) {
+				ret = PTR_ERR(path);
+				goto out;
+			}
+			for (j = 0; j < path->p_depth; j++) {
+				ext4_mb_mark_bb(inode->i_sb,
+						path[j].p_block, 1, false);
+				ret = ext4_fc_record_regions(inode->i_sb,
+							     inode->i_ino, 0,
+							     path[j].p_block, 1, 1);
+				if (ret)
+					goto out;
 			}
 			ext4_mb_mark_bb(inode->i_sb, map.m_pblk, map.m_len, false);
-			ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-					map.m_lblk, map.m_pblk, map.m_len, 1);
+			ret = ext4_fc_record_regions(inode->i_sb, inode->i_ino,
+						     map.m_lblk, map.m_pblk, map.m_len, 1);
+			if (ret)
+				goto out;
 		}
 		cur = cur + map.m_len;
 	}
 
 out:
 	ext4_free_ext_path(path);
-	return 0;
+	return ret < 0 ? ret : 0;
 }
 
 #if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 8110b01e36c1..8c24e882aee8 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1941,8 +1941,11 @@ static int ext4_fc_replay_inode(struct super_block *sb,
 
 	inode = ext4_iget(sb, ino, EXT4_IGET_NORMAL);
 	if (!IS_ERR(inode)) {
-		ext4_ext_clear_bb(inode);
+		ret = ext4_ext_clear_bb(inode);
 		iput(inode);
+		inode = NULL;
+		if (ret)
+			goto out;
 	}
 	inode = NULL;
 

