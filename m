Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339558;
	b=Ay9n+IdixhbwPYvVa+F3fBlUpGKRODbIETd2u6DQHbizMLvjBJOehzsFIzAMahs5+SnG
	 1/mNariHA7eFHZfmF4to35UFt+nMjhaJlDRKJlygxVdNeKg8rm2MLGepWx2b2mb1VujuU
	 4TA5w6kmSVBc8VUXf1S/6uP9s6eIV7cQpupMMKXeX46v9i8HBxfuL9NyCSi8PuFBHaTkp
	 XbEX+b0yv5KJlttrCCPJk3jc63ksUxhkzcrFtB7WO54vHkUn/kA/1w3Cziic1Tdezz4Du
	 Whbj2bm1X6qh5N6qimv3dPSEti27EHEPb+tSctO0EMYAc3fpstpSMi2QYIPhdabw2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339558;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B69gNvaCk30lfhBQ10PF/g3jUzYjTrrzUW2mWcIrhOo=;
	b=u1Zt9C8zt+Kf3oaE5yzNwt21QCsCKJB8PjnGPBCY4SGoCMDk7B+jbLAnX41rCNzENb0Y
	 qPLyuqG5zJWPm7dV4dclLY4sjrqSohXHCm9InNBlvayck6a0myuQ4Wa3n/GMZS3nl/Iu8
	 jy2cb7EdBIYJtW31xeTo41jqGsn3VfpAcw767ABhSPKaH21RQ1FSOCGnZVcHXDc2ih6uS
	 LwQRlbiaoAk5zGeF9StshfgT16RbSwmyrnoKEcJzJ0ALL6jbjD1aTPlKqSMrHsfw0cPaT
	 gEps8q00RYufTHalbCguf/3KR4LAHvG13+3Bdz0KCumhkg+b57UAYrVhPncAe5HpSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="n/SEZac4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0F9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n/SEZac4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2431F0156B;
	Tue, 15 Dec 2026 12:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339558;
	bh=B69gNvaCk30lfhBQ10PF/g3jUzYjTrrzUW2mWcIrhOo=;
	h=Subject:To:Cc:From:Date;
	b=n/SEZac4W8C5QWeSDRQG/kyOPmWyijuQ/MbMNihjYq8QC+3DFVGtVTCQRrvcVO60J
	 zrxeOusLwqALV4Rc1Vmemy/5apAdWNT1WKbNKPDCuFisoiZdV19SHJghDaJ19nPJev
	 9QXqF16X++8mTPO/spXwnrBw4MxumetBgbHiSo04=
Subject: FAILED: patch "[PATCH] ext4: propagate errors from fast commit i_blocks replay" failed to apply to 6.1-stable tree
To: 781735889@qq.com,jack@suse.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:44:33 +0100
Message-ID: <2026121533-coffee-amaze-42e1@gregkh>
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
git cherry-pick -x b28443aa879b2b5aefe8fb5b3f9b65c31233f5d7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121533-coffee-amaze-42e1@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b28443aa879b2b5aefe8fb5b3f9b65c31233f5d7 Mon Sep 17 00:00:00 2001
From: lty <781735889@qq.com>
Date: Tue, 15 Sep 2026 09:57:46 +0800
Subject: [PATCH] ext4: propagate errors from fast commit i_blocks replay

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

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 3fa93db7e7ee..0bb135f8b661 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6322,7 +6322,7 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			goto cleanup;
 		if (ret > 0)
 			numblks += ret;
 		cur = cur + map.m_len;
@@ -6338,15 +6338,19 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 	cur = 0;
 	ret = skip_hole(inode, &cur);
 	if (ret < 0)
-		goto out;
+		goto cleanup;
 	path = ext4_find_extent(inode, cur, path, 0);
-	if (IS_ERR(path))
-		goto out;
+	if (IS_ERR(path)) {
+		ret = PTR_ERR(path);
+		goto cleanup;
+	}
 	numblks += path->p_depth;
 	while (cur < end) {
 		path = ext4_find_extent(inode, cur, path, 0);
-		if (IS_ERR(path))
-			break;
+		if (IS_ERR(path)) {
+			ret = PTR_ERR(path);
+			goto cleanup;
+		}
 		ex = path[path->p_depth].p_ext;
 		if (!ex)
 			goto cleanup;
@@ -6355,11 +6359,13 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 					ext4_ext_get_actual_len(ex));
 		ret = skip_hole(inode, &cur);
 		if (ret < 0)
-			break;
+			goto cleanup;
 
 		path2 = ext4_find_extent(inode, cur, path2, 0);
-		if (IS_ERR(path2))
-			break;
+		if (IS_ERR(path2)) {
+			ret = PTR_ERR(path2);
+			goto cleanup;
+		}
 
 		for (i = 0; i <= max(path->p_depth, path2->p_depth); i++) {
 			cmp1 = cmp2 = 0;
@@ -6380,7 +6386,7 @@ int ext4_ext_replay_set_iblocks(struct inode *inode)
 cleanup:
 	ext4_free_ext_path(path);
 	ext4_free_ext_path(path2);
-	return 0;
+	return ret;
 }
 
 int ext4_ext_clear_bb(struct inode *inode)
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 0cac890cf370..8110b01e36c1 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2002,8 +2002,11 @@ static int ext4_fc_replay_inode(struct super_block *sb,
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

