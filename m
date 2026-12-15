Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348512;
	b=rPPqw1e2taFyEP8qS1ugfaTZjj/E1su3GknKBRFLRdCaP5jks3b7gnMzdEganY9ASEJq
	 RVM1M1fEC6OiGI2Si63iecYoaR7QXhnA8O0jaccyZ2NtHO6GwHvuU17bfaVlW2VwkHaOk
	 aokwh0IEeNR58bObeEmh3iG6hCvJw79nBpkw2Xxi3fRmNWy9LEQ64kvPz7ZK1yaOb97FO
	 Wt79U9Mz2C1BHXFv0cbJ8exJjlRt49hff1QPodO06BTlmrJH9RwWDQiN9A8kGAsnIbMyL
	 C706kMcPUZEMcynYV7HDOofdyzDTX5o5X9LLQg7N/ayNf4OiZbtJY01zEpigtGHOSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sB4/UEkfuK734sGajX4EsG9SNruODP4soVHpHF+wzlo=;
	b=5CDaVMUW24evpt67u0dvvKwpIUxmXeDfWaJ5CClcqFPFrxUCKThW4387m36YiBDHYqo4
	 WxKxWN8IaP2Y4mULHOWRMGTFdlP8rRqqJW3s8iSbhtmWol0sphWpP0gsu544W/vnPesNI
	 d3JkgSUPjugKRU20yEaAE3AxjFN1uLV7oOgRWPkPCof1x5O/fgQOjt8eAeyexeH4FWbry
	 dvY6Qj7s/+NtLVFoWFEdzcMU7KRbv9JMJnItBBW3wAW4/wtJJejhru1fw6f2E0W2pkZd2
	 2m8pHAl59Mb3uUBtdKNXH/Z5tGFa8HGYGe/jg8HjNb+Lb0GCzS7qoQSjoBGdMhdKp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKD0+jTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A938606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKD0+jTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FF01F00936;
	Tue, 15 Dec 2026 15:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348512;
	bh=sB4/UEkfuK734sGajX4EsG9SNruODP4soVHpHF+wzlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKD0+jTkQfn8SznZPepSAqwT7kI64n6gqRzWV0v1hwmE9eiByYjIpig3GfFnXBl/B
	 ems6AEgP/Tt+eIiWEMHEYxV3+KZKFMt4b5kp8zU8PccNpkLwAdzbswBeg3Wmg+pTW/
	 r7bv4tf6uzTavFFwjEKXXnF+Jz2zXYYFzMNo39ZlYvCl8TFN/tuwvNRmd6ym03ly3T
	 zL4SdubUl1v2MEVpuIl4TLerDb6F08pC/dHWFeHqm+WZUrYBcXLULNEV0hlU95134s
	 CQxZRIpwulbBcZkLDfbLQCoCZW3P7cM5NPWOJ2S1nFE9pHM/9kSVOv96tM/omHlTch
	 JeCZ0yUjZdvNw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: shuo chen <1289151713@qq.com>,
	Jan Kara <jack@suse.cz>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: fix WARNING in ext4_journalled_invalidate_folio
Date: Tue, 15 Dec 2026 10:28:30 -0500
Message-ID: <20261215152809.3711125-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121545-heading-overtly-f194@gregkh>
References: <2026121545-heading-overtly-f194@gregkh>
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

From: shuo chen <1289151713@qq.com>

[ Upstream commit 263f338d312a7a57ce50591142e743e5782c628f ]

Call the ext4_wait_for_tail_page_commit() helper before
ext4_truncate_failed_write() from ext4_journalled_write_end(),
which avoids invalidating the folio while it is being committed.

Closes: https://lore.kernel.org/linux-ext4/CA+0ovCgxFN3TLpdS_O_Z48sARuQ-WR-JLDCqQWEmd9ELtkzddA@mail.gmail.com/T/
Suggested-by: Jan Kara <jack@suse.cz>
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Signed-off-by: shuo chen <1289151713@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_87F5A404ED65B0B1349C60E830C485716705@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: Placed the ext4_wait_for_tail_page_commit() declaration after the includes because the adjacent folio-based ext4_journalled_zero_new_buffers() declaration was missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inode.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index af2f635285780..ef29627d4dd67 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -49,6 +49,8 @@
 
 #include <trace/events/ext4.h>
 
+static void ext4_wait_for_tail_page_commit(struct inode *inode);
+
 static __u32 ext4_inode_csum(struct inode *inode, struct ext4_inode *raw,
 			      struct ext4_inode_info *ei)
 {
@@ -1496,6 +1498,7 @@ static int ext4_journalled_write_end(struct file *file,
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be
-- 
2.53.0

