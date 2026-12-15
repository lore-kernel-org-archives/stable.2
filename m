Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339540;
	b=3jjMKhz/O7eshBXIk0UL8jqs5Gt/fQ4TdkB0GpSC/9AexviRRP3/PWo1oF9Kw+Lau1TT
	 G0Ws2BLXD/H1NWwjiItyYb+fL01j/VfIlAaxxlzUnuQP/O/lL6ovodtZOatGjeuNF254h
	 252bUtcW52WqpWciATD/M09O5ZqWZyS67fj/8OY2N46ADs9dtL8QKZ4JExO6HQ2D9mcmO
	 9xXdjnmYxKcdn391dK2cstP8hPMSipbEOqjF80T4gcPcIgKhlmN2WdkuD549JlPqfIUIh
	 tRlPUAEkZXhxLYJAnmZSS4wEDkHUjU2/a43jt9NMz/ICMifFtGIPAL7gblEvjT6ammg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339540;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zKZHVfvuLEYKoLbV5UDOfleWiRc5MUUaOGBBiEBS2dI=;
	b=G2gRvHeUrGmCW6EpoxQztpcSSLe755fnUEi3kDKJxz4y+7D6AWD+x5Vw/XSCzXsAYiU2
	 JHG3jJxBo8WBAggfpEJfhAbGaB5IQT0pj2WjSLlF7WOJbm37mjFeiB1A0XHkxGRqbkwJ0
	 wwVts16043eaTOaRA5Fp19+St1dE+upR3N30IHZEcnmpJT4VsRCvcwAX9T/oxSh7/MeaR
	 S7a5+CTC7cIp3vOXANhqNiH06Tl9xifx+pUM/CgmDcbGVa1wS7+0YiJbfptYX5yN/Q8rJ
	 vqccZb7lFtmZj8oll6edo/a5xe1Fw/nxaJjH+j1CahgSlquAMf8fGzQKMPgTVJRsnfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQyRSmdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9225B606A688
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQyRSmdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939DC1F0156C;
	Tue, 15 Dec 2026 12:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339540;
	bh=zKZHVfvuLEYKoLbV5UDOfleWiRc5MUUaOGBBiEBS2dI=;
	h=Subject:To:Cc:From:Date;
	b=rQyRSmdb5e5J9Az0K+L1mntZsnqocDNMGQi6Io3zruNOLxvzC6RupRwu4e5SYiVED
	 zcm3/ZqsEEnegsK8647fPAT1ntAbn4fJ0P4DbKUEJ3MZ6qFfqC7qAx0npr/mn+e3gV
	 hB0z9BJj5xo34N3Nl/uW9U5j9Bn1JwaLcV0iSm/k=
Subject: FAILED: patch "[PATCH] ext4: free fast commit replay state on failed mounts" failed to apply to 6.12-stable tree
To: lukas@czerner.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:41 +0100
Message-ID: <2026121541-neurosis-tingly-7d3f@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f62b22b69aefa031ab65b46794a64e448edaa9ae
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121541-neurosis-tingly-7d3f@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

