Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346934;
	b=kRDQ8UgzpRkpBNlTgjgm++dwt+jnhfIHvTZZDZSfI9NCEeA9amLHWniRODbXTwTA0sXM
	 aqbnnMjSdjhN0tn5Yxpz9ALFQ7mkrIgg8e30D1l5tEbkNoGj1oEHPxl9ckwhgg89mgfmr
	 QulnhybvR7VLOhYcF+GkSAayhJyH9FG5khP58Xz8G9UrrheGBZ7W1GsOjldVNFx1xOYyL
	 OIIIbhAVmZJMAX4mqQnnvlrJiM3I06eIVv4DP6FQn1HkMqcYrjZINJO5Kqgmk9aRdS7h5
	 O1/XjeU/jRvpqGohMgFyZv8X0iZ3gOHbMSBDg6No0JkzOUrgMmutBXHJJ9Sbc4cPX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DACVKPY1SxMD1m5ymmqWcezC8GVIUlWnwIgor2/pT6s=;
	b=NQN5nAlST7CgLYj7qFJMXajsJEdY37YyV4t4ElbeH9D1jtyLs4hXKPYSXPC7ulGzrSsW
	 Bu8LvrucWCKKZ019/q0SC/E0kdEw9IcbcXwd+SNMVWsekpNolYky+1FLRmXs0IN3vINGp
	 Z39Alt7WA2pDFZ+cv62UkeYU10+QFYyGOU4CoPIRDQ/8NRDS2pGUpzxg74keYdz9RUw8i
	 iImjHCdTlvjDlQR5dQYWjKmlvz5VBJRkec7ndgSmQUg1IbHUE5NvT9xP81hu4eoQ6z3TT
	 hjVlz3GkKc1lbHe8dz2jKN5WLLslQws8ugKBNWp7OaeCStT2BMBr8Ug1xtap0PcCD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSL3VlRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83181606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSL3VlRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607CE1F01565;
	Tue, 15 Dec 2026 15:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346934;
	bh=DACVKPY1SxMD1m5ymmqWcezC8GVIUlWnwIgor2/pT6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NSL3VlRvo5mA3uc4qIsSmZs/CegAsvG92dlfe8JQTESRsh5XZ0p9D+MXTu7Ip08Sz
	 E9mfl+eONF5M4uT0IlaJNHl7HgH/7F259KbDPhQVg6W+kKh0usfZFwVImig7irdgGj
	 0kubJoRsdzHHDuBgqxm8D0BlVU0bzfuJXRvcnzQaBNLgqv95gtjzSUYX5rsDkujZd0
	 t5t8YTCgcIeePf0mXg3USOv/Lmtm4bFMRTEgEFWTkh8qzGJPDtRGCFK8FUM7th7XO7
	 eCbz+tqcWsRjQ8thjIbOCXO7x9wDnuo+QFbW/I8qzAygQRQfNbtv2sIjnscAker+cP
	 MEpkGwMoJCGFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] ext4: return an error when a journal block is not mapped
Date: Tue, 15 Dec 2026 10:02:11 -0500
Message-ID: <20261215150156.3438477-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215150156.3438477-1-sashal@kernel.org>
References: <2026121521-pulsate-unreached-34fb@gregkh>
 <20261215150156.3438477-1-sashal@kernel.org>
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
index 4946c87e23a9c..3b4f0d9e723da 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5874,7 +5874,9 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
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

