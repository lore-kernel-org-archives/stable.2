Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347377;
	b=Mr2ypyn7u7sFcvBjBh9bqm/Dvr5iKmvqbttST5B8wT+Zg5GUohPKeG2c9Zm07toLYHdW
	 NapJMp6GlCgDMwf0H0a5/ALGdDfYyeje8C8OcA1/drQqgCg0t10MaHvZ2h8ICOwE51CVh
	 aPM4GxaF8/NGwinog563bZrZ/aH4F+U/qO5tNS4wx19wvMtoVGk/25kyPfT0An0y913R8
	 ZXA1utxK0I8DG+DrNmvc5P/jpSVS6JOlpKPv7bzF2nw4jlBI7VAzH6TAKhO/dn6SmT9qu
	 QfJyRtZwPpL8J8dJNKA6PRJNQD0Hv7jxO3CxvCelNwh4/SlMe6WVAnq/fuFxzfs8onQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1zJJOYoRiRgX8ka308hSK6o09HWURuTdZpy85RWJX18=;
	b=PwtGGLIb/gZwJ25mqiC07i8MgsJg1/1ky0kkJ1BGbiSkBTj36RmOvOiLvmFYWw3Dmehh
	 SGlCkjNYH6yg2z2rCTzAM5QmvFu8eA8oFWPE6gBw/gjRmtyEf68K1hsTOcad1ps8MKbR8
	 Ktys41m7a4CK79EpT+Z9gGpAso052wyyKzgdtCqctfxJiVbsR6vPP3zSnoDqe+7TV90ys
	 +keIjKSi7tCAPLMYpkxm51dFPuZN2vswpPm3ug4OgfQABAFllHMz8X1f0j/N+o+ZmjcBc
	 Ky0HLChh9V2P+LVs5G2SD5RO3c9aFgZ8MSZVlgjRmbrh9qpZUM32nCSpFmnGK+EZ2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4mFMHZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEAF606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4mFMHZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552911F00936;
	Tue, 15 Dec 2026 15:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347377;
	bh=1zJJOYoRiRgX8ka308hSK6o09HWURuTdZpy85RWJX18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4mFMHZn7gjGGaClneqGSWjIWeQ/41IcgxHgoxgczIiRB7/OuQDmRxvYyAh5yxUqF
	 Y3BBJvWBLFBtfELChiFr5hd8caqFM6UHmF1jilSa5MBRpKhaSuZR/K5l5BbwVzkh6i
	 yu0GujbuLsMk0ogLiTV5fADstxvkDK/ktPSLV1GPvmz7HON2s9HQZQtGQsrdari0Wn
	 +WEceE5gVfgk2zDEqWIs2DIo3tXG33xJxvPQRAlIZE6RGkkBaBADlD6ftyGydkSplK
	 Qyj77K4bp96HtNn8gQFrrOefLIjk4M8Dz9QX4igQP56cajqjDXj6St60FktaHwLtbP
	 J8QCZBfjn9eIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 5/5] ext4: return an error when a journal block is not mapped
Date: Tue, 15 Dec 2026 10:09:31 -0500
Message-ID: <20261215150909.3507829-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215150909.3507829-1-sashal@kernel.org>
References: <2026121521-subpar-depose-0eb2@gregkh>
 <20261215150909.3507829-1-sashal@kernel.org>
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
index 23b40077a2570..04dcb5e99b5b4 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5837,7 +5837,9 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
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

