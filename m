Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348173;
	b=jIA7kbJSl/2sqCA1XL5Fs5IGQugXKrc6TbM3W7k1OVDa+dBj1MSSCjg5lrKjB/G83CI6
	 YMTeEBcyvMPkPLmKK4ZXBxv9lF1IutBYUC26XtZhF9Aca1q2c2UPKXsgvH1QwSaDa4yLn
	 m6ndVpNI/hmNUXrvzAJUZuDXFWpvin8YyrYB8/I91MO+h9KXuPaBsALr42O0iz/FGXad4
	 yBoTX6EeP2weayjs6FYVIkSBPAI06ypUndLaJ9dTkeIq9m9f4w9aev3n9iiuPRUr9Kvzy
	 bDj/F6OHTnTsJqOCejtez3pw8Qfp0+eUhQrf1Dev2iKMCSpyWhMjCeGaCHshhkCNSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vKEgIiENLnu2ak95X4y2Et+p1UxpD5DGDK4Iblun6/Q=;
	b=Ca+QcLBM5HWKDBCjzSuLoC/1hhUwQikamQdQmOVwUFJReNFMS3dxWU00ngaf/thkZrXu
	 3NYJhFFBTCtBa5ZbbmfNZoCLtBTB0lll9jy1hvRMrdSnAueJU1m7S/NVjNIfCUFt0V31g
	 DRyq50LYCQG5cOQTRDGITNHW2H+AMQ0x7f7GtN0kQut16k+muOxMFOTRtE3FrJhh1luEX
	 +SLCytdnW9UL+YUCWvRc6fxg7dkt9hSmBgEfQsnJWw0rd1UkBrRoKfpyLRPSCB77XjX9g
	 ArQqhicXW8ntHRdqZ3RMgvp/9RUlbIUvYiiwwi5dAUACLhQ9EPAYG859jtO30kqhEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F7/7S8XZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F131606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7/7S8XZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3591F00936;
	Tue, 15 Dec 2026 15:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348173;
	bh=vKEgIiENLnu2ak95X4y2Et+p1UxpD5DGDK4Iblun6/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F7/7S8XZ6n80mvjP2NLNNIep+iKaE24XZSHYOIVMl8km+tmQje6ZmEIIltA/pwNTG
	 8cH0Hdfo9evpbzv+qwPoohYt6cpgf2SLCISovjSQy9JLAqe2qogLvlHMU3whtdsETr
	 lLICh+YJck8z0RrvwRtJvsB1rYBrN802wEv8KXHhvVLM6EDui1c//RsT6ZD1N5+h6i
	 i8MwU26xTRZwHa/Z05Bc1HwHy8rfca2UAW2IwkRCSy2KfJyPP8co39M8xbOrjwwOSP
	 JzUJYZ+JXb2HuNKkcVHwYeL1UHdOHXU1yKS46mQifT9SGxIQAPkZCqY+AU1yJIR5AH
	 a5tcfHD7ERejw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: lty <781735889@qq.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: propagate errors from fast commit block cleanup
Date: Tue, 15 Dec 2026 10:22:51 -0500
Message-ID: <20261215152206.3643768-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-giving-femur-e6a3@gregkh>
References: <2026121502-giving-femur-e6a3@gregkh>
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

[ Upstream commit 4a5cc4d1a7f0b22fef7e42e6fbedd4c41ff7ac77 ]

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
[ sashal: Adapted error handling in ext4_ext_clear_bb() to preserve per-iteration extent path cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/extents.c     | 28 +++++++++++++++++-----------
 fs/ext4/fast_commit.c |  5 ++++-
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index ef031c90d6160..907fe7b8554d2 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6198,22 +6198,28 @@ int ext4_ext_clear_bb(struct inode *inode)
 		map.m_len = end - cur;
 		ret = ext4_map_blocks(NULL, inode, &map, 0);
 		if (ret < 0)
-			break;
+			return ret;
 		if (ret > 0) {
 			path = ext4_find_extent(inode, map.m_lblk, NULL, 0);
-			if (!IS_ERR_OR_NULL(path)) {
-				for (j = 0; j < path->p_depth; j++) {
-
-					ext4_mb_mark_bb(inode->i_sb,
-							path[j].p_block, 1, 0);
-					ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-							0, path[j].p_block, 1, 1);
+			if (IS_ERR(path))
+				return PTR_ERR(path);
+			for (j = 0; j < path->p_depth; j++) {
+				ext4_mb_mark_bb(inode->i_sb,
+						path[j].p_block, 1, 0);
+				ret = ext4_fc_record_regions(inode->i_sb,
+							     inode->i_ino, 0,
+							     path[j].p_block, 1, 1);
+				if (ret) {
+					ext4_free_ext_path(path);
+					return ret;
 				}
-				ext4_free_ext_path(path);
 			}
+			ext4_free_ext_path(path);
 			ext4_mb_mark_bb(inode->i_sb, map.m_pblk, map.m_len, 0);
-			ext4_fc_record_regions(inode->i_sb, inode->i_ino,
-					map.m_lblk, map.m_pblk, map.m_len, 1);
+			ret = ext4_fc_record_regions(inode->i_sb, inode->i_ino,
+						     map.m_lblk, map.m_pblk, map.m_len, 1);
+			if (ret)
+				return ret;
 		}
 		cur = cur + map.m_len;
 	}
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index f75d534821cd3..a8ae7f1a56825 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1588,8 +1588,11 @@ static int ext4_fc_replay_inode(struct super_block *sb,
 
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
 
-- 
2.53.0

