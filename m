Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339551;
	b=0P8ydPPx+qUWYG/XaCPTyaeCwHfpDhw8l2RTzIn7VLOwDnMFDzwi3Lb9es5NlxmrWG+P
	 Is71e3PrkRzgius4JSdnIqSJUX5bQe0mPVWKp7c0SDltnha7wuN5+J2kYfPDYJeIfU5rw
	 TRAgrUTvNVzmfEpeSzE38ptti1y5LQF1SQmGmjxAWrl8DofMRPFeSEJek8RdOutqoJpYa
	 7EQ3+s4yrJ688UoJU1b1KvuLooEskXoFeEKRD6c2Q747Iypcs80zcKZZt2ZJrShHgJ2QE
	 8dmQZrJlG4u56tjm5m/ShT2GeFcM+rA9jrjdSGD2K+1RInRP/M9a0IkQcHDOG9VKs5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339551;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UDrWvpNdNS6O8uvLyDCP1vU5NtuMKmcVwTirrlkzZtI=;
	b=qgxHu8t5n7oiSi4xt7JUctXOc26H5c6xGW6ymqyg0BWlB9MQXJUbdnuyM4mzG9kMNAbR
	 GFV24o8/Nds/IpGyIp7YWpdZ/W4PEryTxRrVAtctPC0NPsCjsX+xDhyvZahyS4hEaM2Yz
	 3xSFpkPwVocObfqVuFsPUHorD6lPAXxSl8SHN3XoXkv5EqEYezYi8JiJ+/cGBbjBYEBqK
	 uKCembB/twODH3P9+PhVhJHOmPNl79pypNt62uQ+hlckqbB0OMO5/PRgYy2a87hqF1t+d
	 hI+z77VRLrA3DUbNtpLYfjEfi6p6xGhlX7DuYY+S8xnkPayJgoC8GYowEeHLk4K2gYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nu2K5lHc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A28606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nu2K5lHc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6481F01566;
	Tue, 15 Dec 2026 12:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339551;
	bh=UDrWvpNdNS6O8uvLyDCP1vU5NtuMKmcVwTirrlkzZtI=;
	h=Subject:To:Cc:From:Date;
	b=nu2K5lHcLzmgbPwGhPD4dYXk3mPav8fQ9l7v/GCd0xpE5FHnsx4bdulpnjEx09GeQ
	 L/ckWnbQYVpsdQB4ADF1wb60VNndYnU8Ma243u0owMvg0jYdyeK6i5PJAJcIEtkocs
	 LmD2+4tulYDlwtR6ZqGWK1ioum++UV2NV+qgkKug=
Subject: FAILED: patch "[PATCH] ext4: free fast commit replay state on failed mounts" failed to apply to 6.6-stable tree
To: lukas@czerner.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:42 +0100
Message-ID: <2026121541-drippy-sliced-5263@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x f62b22b69aefa031ab65b46794a64e448edaa9ae
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121541-drippy-sliced-5263@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f62b22b69aefa031ab65b46794a64e448edaa9ae Mon Sep 17 00:00:00 2001
From: Lukas Czerner <lukas@czerner.cz>
Date: Sat, 24 Oct 2026 12:44:07 +0200
Subject: [PATCH] ext4: free fast commit replay state on failed mounts

ext4_fc_replay_cleanup() is only ever called on the success path of
__ext4_fill_super(). Fast commit replay runs from jbd2_journal_load(),
so a mount that fails after that point leaks the fc_regions and
fc_modified_inodes allocated during replay.

Call ext4_fc_replay_cleanup() from the failed_mount3a error path, which
every failure after jbd2_journal_load() goes through. Do it after
draining deferred EA inode iputs, so evictions still run with
EXT4_FC_REPLAY set. On paths where no replay happened both are NULL so
this would be a no-op.

Failures after the success path ext4_fc_replay_cleanup() call fall
through failed_mount3a as well, so set both pointers to NULL after
freeing them to avoid a double free.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: Lukas Czerner <lukas@czerner.cz>
Link: https://patch.msgid.link/20261024104407.1037354-1-lukas@czerner.cz
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 5688b487acb4..5f12449b97ec 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2413,7 +2413,9 @@ void ext4_fc_replay_cleanup(struct super_block *sb)
 
 	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 	kfree(sbi->s_fc_replay_state.fc_regions);
+	sbi->s_fc_replay_state.fc_regions = NULL;
 	kfree(sbi->s_fc_replay_state.fc_modified_inodes);
+	sbi->s_fc_replay_state.fc_modified_inodes = NULL;
 }
 
 static bool ext4_fc_value_len_isvalid(struct ext4_sb_info *sbi,
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 81c7e8812d3d..359f9d4ed447 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5854,6 +5854,7 @@ failed_mount8: __maybe_unused
 failed_mount3a:
 	/* Drain deferred EA inode iputs from journal replay */
 	flush_delayed_work(&sbi->s_ea_inode_work);
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:

