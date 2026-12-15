Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348035;
	b=nDzZbVAHUKtG7aO/wZyDhvfcGrOl3nKxZcKjSb/0vqtEZDJphBd5YbDeM36fwkdZ3Bbc
	 NQr7VFOd4JnSc9U22eFgg9O5neH4uGoqZwH2s5CVJ+3TyGAcE/K7ehBf/5hW4tkorDvuQ
	 T5oRgaTdP5XIxMEmZVslb6UD5PD2ipawvtLJncCceuwqMWbNEjUmVbmZoo2fgmdTpExu0
	 p+noiCqvf3M179seMDIguE3TjysxkZXrPbQc+hyU4rOsi5o0WrBxNPSDi76xaO3IwPM15
	 f/aDfcyjo+MHedBZw3Uo5Ce8UKlscIdBG82y6Ol3NpOkdHKooA/sasGQwy6Net3ZwBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x5mLVgLU0U/yol9pKT+PSGG+UnwzZbzU/aHbK2TKZAQ=;
	b=cdhZSxyzUFMTvM7O8b1G6td3GkqMyxqQGLYkLs79YyB3sNK7SjNBqdbch/Pag0EP14Gy
	 qPJWK7UFc92xlysnAVZ0imNYaAq5MxZ0Z7yZII4HjWyUrhM0pJL2/6jaw80Wu2pQyW0Ci
	 M16Xt+aWYgqdcncQQgemUdV2JoRKIoXww1vnVZ4EyxxBdD4rsi5faH288yt+OahXaJsdY
	 t8rRFXQssbiyrmlu/7IjL6vdxlewwxxi3QJvYzygwg+Avq7RBNZbUUXTNMDILZnOUUCh7
	 38naScX0fca5XRPZKSfsWK9bRKBet4fuzwv++1k51vUK+hYELMHCM6rNAHQu6/i51Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrLiDh0K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1138D606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrLiDh0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6521F01567;
	Tue, 15 Dec 2026 15:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348034;
	bh=x5mLVgLU0U/yol9pKT+PSGG+UnwzZbzU/aHbK2TKZAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WrLiDh0KZMOH0Du0cuvyuMcdO6SourKbYSX++6Rh8fpQR3w9CmIOHo+bTBX3C21QR
	 FelGCHdOf3EhxU11beQfmIulaxJaL4hAYjR2Jbw2dGjfs19QJvddB0m3oodQ3WFl/r
	 SsazL4yUGqK9ZeNPk+O3fMglxPsxP4h/gyEM+sPFsKOlgxSTTWxAWZS9ehJKN7NZrG
	 BrSON0hJKEJjtW6FOaqs7h+x2O6fMM/JetnWDe01AIQDv+FAZMU36opNXmMjpxX6jh
	 yFk6jUYttDUnchZXcT8D8OD5gBY3HpazlZw8H31wx4ojVhH+Bbvjz2aMnz9FiSlto0
	 wEk8aAuM12grA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 8/8] ext4: return an error when a journal block is not mapped
Date: Tue, 15 Dec 2026 10:20:25 -0500
Message-ID: <20261215151850.3570993-8-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215151850.3570993-1-sashal@kernel.org>
References: <2026121522-rumor-showcase-c619@gregkh>
 <20261215151850.3570993-1-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 2cfcd9fa8734c1c526de8a17bda00db0a454e276 ]

If the internal journal inode contains a hole, ext4_map_blocks() returns
0. ext4_journal_bmap() logs "journal bmap failed" and aborts the
journal, but also returns 0 and leaves *block unchanged.

jbd2_journal_bmap() takes that as success and uses the unchanged logical
journal block number as a physical filesystem block number. Journal I/O
can then overwrite filesystem blocks outside the journal despite the
abort.

Return -EFSCORRUPTED for a hole, matching the error passed to
jbd2_journal_abort(). Keep propagating negative mapping errors.

Fixes: 62913ae96de7 ("ext4, jbd2: add an optimized bmap for the journal inode")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261016103726.98553-1-kmehltretter@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/super.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 264e41d7337f4..729d5e71b9b82 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5856,7 +5856,9 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
+		if (!ret)
+			ret = -EFSCORRUPTED;
+		jbd2_journal_abort(journal, ret);
 		return ret;
 	}
 	*block = map.m_pblk;
-- 
2.53.0

