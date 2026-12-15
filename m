Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347148;
	b=dfAPUyu1JICONOs+BtTpPThB0HALdzSSH89SheFS7r+QQML9KxPrAZ1qRWfcrpX/H8Aj
	 jppW37PtF0lh9N6s58HtoroPncxAt/LofmY9vK94juvGb+XRvs2tskG1YSBPEYXf/Mg6p
	 jBYGTz6meXBlwjVZoZSQxKsBMjdlrNx0pCFLKc2VK/iectVC1wdlrat9iIAjIbhF6WGfI
	 QCRFjzB1foz0EzDeESRZbRDIvXqkqGYWzbki8Q188NQ+9evq4CV09xuevVJ1p2jEQ9A/+
	 mCrFDx9ryUVxkUoRBUbK2WgBeKcr9RfYo1jn7EAMEHO/Ki/tGJ/xFsQ46m5k6JMVF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D1wgLA6526dLoYeu5FYo4mt2rmoTbAmvvj+WKsLWchI=;
	b=0KSiFpoOB/ZS4jP3YrMbJA3MQcIuK6mX+aBm87GlfNaB8EuaUrD78RIiGQmvjboZBvh+
	 ymSgcg5turQtCaUt6uSTZw+7v0EcwWXO+wJqeMPqD/bkdHmzqPcSfxgXnh2rYxvxSSaYW
	 Rohbluzdpwq75P92xNi1STifenKOVg7VnDFrl5ATwNH7ZAeWmAA3DOuKK7PTjoPkFl3qM
	 fcybx3XOhshwyk37OL7X0k6NuJvZpQ5UMt2F8gENytlPOm1WHRuVaHSNi78YCvpTvK/LT
	 kAWxzVmOquSC9TWgdIbEPuw+ZD8iPm/SUlOmh8fJ9MD7tgq2XnWXzsMb1yIThJultiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUAFj16a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C72606A338
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUAFj16a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72B51F01566;
	Tue, 15 Dec 2026 15:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347148;
	bh=D1wgLA6526dLoYeu5FYo4mt2rmoTbAmvvj+WKsLWchI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EUAFj16aZG36FMVtmuYWLjXnt/RCuKzJQYrR5k9IMOmbm9qzf/rx5xSR9MaWdhF/N
	 aHuBg+YZz9PXPhoSdrujYz6G10Y3fSD4KA3YyHbAKqDhsJvOeLybVJitrIvhkfuz3d
	 7wbZu5qe5nG/HqELquyZF+Pa0O8IMQO3aiMi/13+mUbE6pUBXAIjbkPm8L8NsOLrUs
	 JP1yz14vub62iS1VoKLRhW+Od/AKMk7oxkKFFCl7BTk8V7tml1zxkL9fKNvD6um47i
	 nnSDqJRNi7dVotzP+RG1P74a6ryF/pGRIFZxXlgfLmjgX5WFKKPsXjH02xv5ZiY9kN
	 iTBwjFk5vrwPQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lukas Czerner <lukas@czerner.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ext4: free fast commit replay state on failed mounts
Date: Tue, 15 Dec 2026 10:05:46 -0500
Message-ID: <20261215150520.3511026-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121541-neurosis-tingly-7d3f@gregkh>
References: <2026121541-neurosis-tingly-7d3f@gregkh>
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
index c8b8e90f24b06..de848695a0003 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2036,7 +2036,9 @@ void ext4_fc_replay_cleanup(struct super_block *sb)
 
 	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
 	kfree(sbi->s_fc_replay_state.fc_regions);
+	sbi->s_fc_replay_state.fc_regions = NULL;
 	kfree(sbi->s_fc_replay_state.fc_modified_inodes);
+	sbi->s_fc_replay_state.fc_modified_inodes = NULL;
 }
 
 static bool ext4_fc_value_len_isvalid(struct ext4_sb_info *sbi,
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index a43a66d7f41c0..4125dfcc3ed12 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5675,6 +5675,7 @@ failed_mount8: __maybe_unused
 		ext4_journal_destroy(sbi, sbi->s_journal);
 	}
 failed_mount3a:
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:
-- 
2.53.0

