Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346946;
	b=l6FnUebIJoQcBep+vPr1csbTCfyAARaWqcxpo0BKcy3H3KPIHoaQjpeYy7mS+G8YKhqF
	 oSMKLVumuARa4cQAz2/zwsjlzawEaPcBJ1JAwxUmuxzaWI625iekIEKt6wpwNBeZoVhqu
	 H9a+YQUEsjO89hrAyea2JluyFmD/RzbYUqpDzLC+ckj8/Yhq/CdF+UpHJRhNFBt5yk0Hm
	 ulNo79naENn/CqO8RSOXINfUhdqZZS2icQtPer3P2ztzqoG2DDlnWMviOp3+Fql/qV/x5
	 ngdzXPmgGRuWlb49g3Lw6f8KaVsAlNgQNRlGk3kSIf1lBoLWvdlUJi8n2YoQXE5AqDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lc8DM16uIPgHyMI7gqsz54Evj6JA6pv2bB0qM6oXhJ0=;
	b=dTWTVkkSkahMVIh63jpwBsjAvL+DGCnpmsK3hhnRkhxNqWRr7l8/XJxm5+OOvP/pySqD
	 5LYeOdLEEY77rCpcYUrKuP7GMXllJfoIZ5mB/l2DiDqB601NUWkJzLSRFmH3jaxX5f0bs
	 oR+C4jo9dG14Uq1ASgQFm9gXwfEfaalo4SdlML0PKJtzLTPzwiUTZnER/Kh6OUs2YksNO
	 39GiJo79eMRi/34IFPDMAqpTJj3hUoCYQ3XRagC4wO83xn6OYKQ7rbYyKIY0tqf5Lpv5w
	 en1x1Wq5FqarRt702NiiQ5X4VB8bnMCDBaU5WsCtn984TI22lTSqftywmFI5pEee/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNaMQfxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E8A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNaMQfxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92FAE1F00936;
	Tue, 15 Dec 2026 15:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346946;
	bh=lc8DM16uIPgHyMI7gqsz54Evj6JA6pv2bB0qM6oXhJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jNaMQfxzi5Kk6vmRAPX4TlcGzd7C+XkJ5tebLplNER9a9WfP3baM1tRFA0qA2dQXx
	 Egq34eq7E6r5dOQjCJI/FjfaQ1VpfzDZh6MIIQCde1YwTT4r4OUZIYirFyNxdek9Yy
	 Fu0z56u8THHBuL9NbFZvKQG1o4k5tPeNMfm0QeBDfM8oA6dnR1atltq54ND/xyynLx
	 Rqb2FhU0prCgGbdioY9XTWPH2pi3t5xrFH+le4jHX8774KVTuVTdp7E1vCV+Vc/mOh
	 0ZIeUzYwooToWKCk+OJro5FFv2a8PSpD3JWPkTcz3+5DYQsAJ2kRuOgHJARGCskFEB
	 M7c8Ni9DEPPgw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lukas Czerner <lukas@czerner.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ext4: free fast commit replay state on failed mounts
Date: Tue, 15 Dec 2026 10:02:24 -0500
Message-ID: <20261215150144.3445494-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121541-groom-turbofan-0b99@gregkh>
References: <2026121541-groom-turbofan-0b99@gregkh>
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

From: Lukas Czerner <lukas@czerner.cz>

[ Upstream commit f62b22b69aefa031ab65b46794a64e448edaa9ae ]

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
[ sashal: Adjusted context at failed_mount3a because deferred EA inode cleanup is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/fast_commit.c | 2 ++
 fs/ext4/super.c       | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index a6e86835c906a..f2d0a96c15db4 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2034,7 +2034,9 @@ void ext4_fc_replay_cleanup(struct super_block *sb)
 
 	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 	kfree(sbi->s_fc_replay_state.fc_regions);
+	sbi->s_fc_replay_state.fc_regions = NULL;
 	kfree(sbi->s_fc_replay_state.fc_modified_inodes);
+	sbi->s_fc_replay_state.fc_modified_inodes = NULL;
 }
 
 static bool ext4_fc_value_len_isvalid(struct ext4_sb_info *sbi,
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index def6baeb6506e..357ada2de1faa 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5716,6 +5716,7 @@ failed_mount8: __maybe_unused
 		ext4_journal_destroy(sbi, sbi->s_journal);
 	}
 failed_mount3a:
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:
-- 
2.53.0

