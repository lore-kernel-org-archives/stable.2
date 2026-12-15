Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347522;
	b=rOetaBGN78/RyGXoz43/8STCUHMMGx7tbOjGWJu088ZyajQaHJ8oRQdxRnF5e7TgDkCh
	 a3ra8NhYIdCjCGJNdWi9MYerKVs0nmux8oCD29TjfxhtiwYezyi0JNifSgpVs+VWCzvLC
	 Z7lK1sjoRRatPqOjWW0+1b+A5Mlw6dK4g+NzTZfl+6L4ZgZF3bOwr7/9hHU/JI8XMilUL
	 bPz8Ns3UnAFtKkdsqU5WGuQ9cqGENkC8X76KEzItmR2YbpZ2uw5A0y0Ns8dQyRN6W3Gf2
	 xn9G2DqgL65iC14zFHuD3kmwwP0HhYcM+9kTzhHncprDN5EUkBG1WUGQ0JY+qp8MwCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qgCW2vj9rY05SPBU6swmRQqToMBeQoVQ8FjEobCTBNw=;
	b=OP0tDt1NaxR5fwl9ZdzFavrPpCNcib2e0vNQt6iYi8EGkakVA9WYq+fvwFUIPF81oJV3
	 f57zJFFJk6hU/lJxYPLs0+pns9StkOMwl9P+eenxqV3LmbVkLN46gexzVbgLIbArYaQoP
	 K9/pMcoEt5I7/RLJcgBEkTMIph22oUtWK0Ti/ClEf+y0hVOEFEAzlenPpKtT5T3VdBJH2
	 on5oYXTtC9NhlI5jBnVTa215QJGmaGx7zgOm0tduV0/oikLUXkzOSssCzrhfS/5LLI/fO
	 0I/C0Bk9TZ3qKXo8VG5liPVPksVBSpXxaKV4Pg9r8VUjm+RtrPFN6q0L4BKM9iYnRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB3DQv5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D72606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MB3DQv5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90571F00936;
	Tue, 15 Dec 2026 15:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347522;
	bh=qgCW2vj9rY05SPBU6swmRQqToMBeQoVQ8FjEobCTBNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MB3DQv5hD2A/69qq0dJ25P8JBywV++FS9Yk69meuvfT4spOcNJ8pEx68Rb742caUP
	 jejo/yFzqgWujX/fekOnR2nkA7NSvaqo6aC4tIDSkF0N2v23v1vhj0yJKtMs0QBWA7
	 s/ocu0rApK3i93aErcJZh6QiHHmCXrVu9AqqHpWym9IoUzpHuocA9JvSY95527FO0o
	 L5IFPGr9u8bDVUQLcJ9dtKV4ktmEF7wr5Ym6DwSmNAxF/XRiZOMcWnzI3tXQ0BYhNW
	 uFrqif1KdGEqNvqalf2+/HCLv9aBIchyCYAB2HgzjqsVfi5Um3ogRYS8VQBsfFX1F5
	 yzzLywUiAnISA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lukas Czerner <lukas@czerner.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: free fast commit replay state on failed mounts
Date: Tue, 15 Dec 2026 10:12:00 -0500
Message-ID: <20261215151139.3569180-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121542-grinning-roman-e31b@gregkh>
References: <2026121542-grinning-roman-e31b@gregkh>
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
[ sashal: Adjusted context at failed_mount3a due to the missing flush_delayed_work() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/fast_commit.c | 2 ++
 fs/ext4/super.c       | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index f75d534821cd3..7b7395722212a 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2039,7 +2039,9 @@ void ext4_fc_replay_cleanup(struct super_block *sb)
 
 	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 	kfree(sbi->s_fc_replay_state.fc_regions);
+	sbi->s_fc_replay_state.fc_regions = NULL;
 	kfree(sbi->s_fc_replay_state.fc_modified_inodes);
+	sbi->s_fc_replay_state.fc_modified_inodes = NULL;
 }
 
 static bool ext4_fc_value_len_isvalid(struct ext4_sb_info *sbi,
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 98c9580703c42..12e73dcd3327c 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5646,6 +5646,7 @@ failed_mount8: __maybe_unused
 		sbi->s_journal = NULL;
 	}
 failed_mount3a:
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:
-- 
2.53.0

