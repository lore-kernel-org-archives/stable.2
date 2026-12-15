Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347367;
	b=UxLOZqJ0qWWBS4ICBH9YlWPuYSdkThtBRdiujY8pkS8uNGK+KqpZjLdqWqcuC6wQakWA
	 Ud5NyOF4mEv6oILTfUbNFEM4K7LYeCowjIbU/VuhgDEiko8GwfYDcqvOCmPL0Ct9zUuHO
	 pNluGfcCQS/11Ue8dCvq/M9bOVC6ISt7lzzx1uaKCVr9J1DQLk7cH6qaIicteAdjK4ObW
	 7ZnA52wr2sFZ4ARzJL8GLR/KUCdgGsce/Fa8NfQ322xetVHaLm5DFcpGjzlYdFK+QV/p6
	 WRO5laXpyfzQIHqNOl6PqyscLFDI/nsCDEMzJlBKT+pxfZXvy7jQI1vTZfd+hFKCkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cBYvd7EgYRt3uqovF2W5R7QSJNuhOw/PZHmnLymObaA=;
	b=4P5Nr3pSNRJLMaqfy6YACbFXoM3RVrMJcD63pl+9QL84bXaFJ6JeA9G+jXJUFW0mX55q
	 OcuLpZZ18pRowo4OkUkSpWVdFgZZIuI3EeowvAhVKkZcIP3DO3MOy40o8meHtKF0oM6fw
	 ZRMLE79QJdUansUmxwpGiBc1/0aOiZCZPwFfyyv4JudDy9M7HfT2VYvMjliGblBWo62RX
	 VI06E1uFqJMBTca0hNcPQyLFTo6JVfJQQdwgoBHxwTxde9GVmj9Zp/lu8X58ir2MSJLq/
	 PkM4he+VpEie7PC8ybCL7T0IYVrHipit2cKuuunLZ4jPBDdilEL4avs/oqh8XmiS+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bV0/cDxF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69328606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV0/cDxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4EF1F01565;
	Tue, 15 Dec 2026 15:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347367;
	bh=cBYvd7EgYRt3uqovF2W5R7QSJNuhOw/PZHmnLymObaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bV0/cDxFNtx0DDnAW8W4N3mG94NSQxhDRa/hpKAfrmuA9cFyB9Qho5jITfFbTGE4x
	 DrmBEWJyy6br8/y22EL7orRaT9pQHD0B39T6c+0Prj1i+EE/FpPXVKnAiCNGyMce1q
	 ckhDtTtfHL8YBkA/GjtrEnw+UqtX20aSLw77l5qoKKr9sFJEE/Ovzci8vz2qnyKCMj
	 k+I72CUPM7tNB7IMvOhy5j4dqwbo9QPHmSZQFsK2NBDwx9J0AAf/IlQfz8A+QOeVSx
	 8iAAqdqY4H1Zpt9HcuIJ2wF5l8bKdEcubEbHSmOxrbMKZCjcrmZWvk1lCThGujXzcG
	 b8jR/0Sxa+BXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lukas Czerner <lukas@czerner.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ext4: free fast commit replay state on failed mounts
Date: Tue, 15 Dec 2026 10:09:25 -0500
Message-ID: <20261215150846.3534346-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121541-drippy-sliced-5263@gregkh>
References: <2026121541-drippy-sliced-5263@gregkh>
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
[ sashal: Adjusted context at failed_mount3a because the deferred EA inode work flush is absent. ]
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
index 71d7bdaf81bec..9d674e501c4ed 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5694,6 +5694,7 @@ failed_mount8: __maybe_unused
 		ext4_journal_destroy(sbi, sbi->s_journal);
 	}
 failed_mount3a:
+	ext4_fc_replay_cleanup(sb);
 	ext4_es_unregister_shrinker(sbi);
 	ext4_es_destroy_stats(sbi);
 failed_mount3:
-- 
2.53.0

