Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339547;
	b=JDO4eIdUu+Wj/Tl8vPxrnN9BkbfWij/M37OChUatsF9GZZdykumoFxsvwD3XrRTLBr+x
	 fHbGTARIEdIeqOP33tdmcUvOpSDIu3er3GCNV8LI2WQ+h/Nv6h2QtxzpAl8Z8Fyd3OmJJ
	 bxHIAH3ubQYNW9mXwLuFb33sLfYF8cLkMEMbnJetYJ9LU0kfJmleLrFHev31CdS5QNWs2
	 +oLGcmXEHKpiU99b37CcdYjDiQ1j/io6OM5p3s1c45RHYg/Dmd6gmqCrR+YqG90i+yKSt
	 ajTcIuq3bcyBOqxndyLox+fe6BMfDtYHpgha9OogprOh0/aBZ2X6HusyIx2Lf30xIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339547;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SRXCELERWrvl33HsO8ikKl1PEPD5h5mvLOtr5wzcVkU=;
	b=QX/TV+OaP5pea18xLR4bzTFNw33c7OSSZO/MWrMCTxi38vEdWrv4QFZHtSMdFxaJQKI4
	 0xvw6LsNZWh1hmtaBrCmZ8xGx4BlAMuXHhfBI3FqE4NZd55EyNz1myd1P0GwSozap0A4x
	 dNC72sPlQ7Xtj15xAyaSlkQCLIPxe3fPdKGo7gTdm3KNjkeQcYgg3xLt3vsjTPA2CEfin
	 jr6h6PNk4GuweJroqRVHDdygroSxi3Xun9nXv8oyJcvzaGTkHvhZzSxd3baZjeGIZwqzX
	 CxyUE9ctY0+rycvyaqO3X8kEAwFU28EdaIZ8ojr7zSa/faJTCPmE3Qf3RWe522u8rKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n7Zdl55V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288B8606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n7Zdl55V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DBF91F01566;
	Tue, 15 Dec 2026 12:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339547;
	bh=SRXCELERWrvl33HsO8ikKl1PEPD5h5mvLOtr5wzcVkU=;
	h=Subject:To:Cc:From:Date;
	b=n7Zdl55VKCllR/naE7Mx9Qn3u8DSVgIguaGoXHiOCUPax+nehvAqht/kwSFdE7Swa
	 5RDex77j2Yk15/cN3+YLpBuvWmE2lRaH3sgRjtYgZFdzHTBanUDnjn2jN1P6v4UNWg
	 IIehClTG8lWi9/AcTuYws0pl9ErEf4eIqbj42iaY=
Subject: FAILED: patch "[PATCH] ext4: free fast commit replay state on failed mounts" failed to apply to 6.1-stable tree
To: lukas@czerner.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:42 +0100
Message-ID: <2026121542-grinning-roman-e31b@gregkh>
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
git cherry-pick -x f62b22b69aefa031ab65b46794a64e448edaa9ae
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121542-grinning-roman-e31b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

