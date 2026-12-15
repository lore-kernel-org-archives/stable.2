Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348399;
	b=V3ykDhq6jQ28FDjUUB1UhrvTY3kVa1lUzHiUMcg/1dA2nQDEjsH0RNEcXGEsucpokqio
	 sn1meWyt5ilFO3dT0sWdGzkZoxDzgTFebxTl6gjOLdybPinYZ/GN7pL5TiUM5E0flwhGK
	 jyglDIru5RWeVDOJ9er1dRoZrLOWrs4gIx+eMDwrFdpF6FuK4Z1O3129gpXzxw5x1rmjT
	 b6xuakqBMlQ977CtWiCR4mY7OAOKySjE+z8KossL33FcpD+ef8QVe0Cb1ORUw0ccaH2os
	 E1Dk0XFLAHIoaDJCPryXNkWHVT5v0v+jJ9XvZ+ea0rvgZy+UnQhlquYVvMz+itPMeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GGKkiSWgxbVm/MCS442jPSlleRfJDXxOMoV6JgfiIjw=;
	b=qkTWq1IKvPCnxo/7ZscGFQuOD1eQB0aSaMbrmawx+1eDh6UbNYlvtzG5K1GmqnSJgWjN
	 OniyWfyFBs6co8vZ2EHcW7MzohYKWwyBH0lUgDcC2j7zjmOeu3zheGqYmST2ykDeCXDLQ
	 z+0d0qmEtc7CeXmHCq4bUOEi8nevrD2wbris1I9IUAWMXChacgaxMty4Z+4rQwaY+tTwg
	 JY1P3a4B8SmSzK2xthalQKEemkEmXbt+9FV1LBJ/EtI+FL4gOkE3gf7NnC112FDrRZnyz
	 iQaUzVn29UhKYIvKVi3udeb6rA3MYL+1NsjsCihHyorqVlMV+kcE/F3aSAkaGxjzLQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7IUEVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15FF606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7IUEVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5641F00936;
	Tue, 15 Dec 2026 15:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348399;
	bh=GGKkiSWgxbVm/MCS442jPSlleRfJDXxOMoV6JgfiIjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bg7IUEVYCUHJTCvTaVF47jXFFfEXyqyDrJfHla/LkgTeSeCLYRhJxolIH25U2oo8/
	 ucTiFAeYDQIY0Rxiln/XLg4/lB9KHuHWw7AnGp1JJbEf7LR4W42J9ETp0S3wMY3IIB
	 gFxz0SqjwSo6RKhz9+0g9YJHrQAoBOANU+T4PIUW1w6I5R9ToPoGcIAxyJyJBLJzY6
	 tztqoy1RlsZBkcJpl1xp6Kk0vKNP+VDle3rUhWufOszdBf4eM0qvYLVwATWnz2KOVI
	 TntLCbQPXRBl2ZkQ6M3rrMLU9gNBUCNohurkIRHX/7rUma/kT3NfmAm/vQrMqGmym9
	 zXV7Y4ze1mqPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: return an error when a journal block is not mapped
Date: Tue, 15 Dec 2026 10:26:38 -0500
Message-ID: <20261215152613.3706864-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-qualify-rejoicing-c2d3@gregkh>
References: <2026121522-qualify-rejoicing-c2d3@gregkh>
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
[ sashal: Adjusted the patch context because ext4_journal_bmap() used -EIO instead of -EFSCORRUPTED as its fallback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/super.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 98c9580703c42..a645e852388cd 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5802,7 +5802,9 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EIO);
+		if (!ret)
+			ret = -EFSCORRUPTED;
+		jbd2_journal_abort(journal, ret);
 		return ret;
 	}
 	*block = map.m_pblk;
-- 
2.53.0

