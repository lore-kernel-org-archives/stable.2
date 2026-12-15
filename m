Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348077;
	b=ROPRVtQhmw/cnUx003h7aP2LIGYisEvRd2MWPqJTC08W/I1I6kvNNtoHwOxDPdUQ467y
	 83vVSHMNjuuxyg7qFkjLXZtL/THk4I6bQj7NY1nsrhp+KCX7DxXzOo4f1//KjsUHuHrZT
	 9YRhtqX7gQfLo0RR2leqCZFuSjCVuaoDLGVj0SUIrA/eQleIHA6eOl6u+S3FLk8+9ylJ1
	 0CZ5Zb87r9HKCk/4shSIb7CKvz1eQBwbqGAY6bA1Xmsoz3724MQY1bnyfOXt2caXSJ1V5
	 bVQzdiLfmmh8QT5APpon6TZfZH2DtAzu9wsaRW+rZCgvohDxOfA+FI5FfHC3MrFkMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pVvdo73EVqWSHEo23fEBxgHNPXLxZvVmzNEGHVp67Kc=;
	b=m71d7lLmHjpGINasiVoi8E3CO7WwIKobHsu//tvKud3L38Gi4P8Np/Xcd/t+uppawxMA
	 DH2logvgzLqGeZuzTSQ+Kyqf7DkpauGVSVEBvjZdJ6rpyhtk0qHe9nEkHFYJ+SFfZfJ7I
	 QDUnleVsXGrUk8E5eOcTUill0RSOLE6lDo50CiTMUHW1VF+GM1a6fDa8Zsp2mRZWbZt0L
	 DE5v3W5VNGO60cEmsQWADJGfkC9U+yR5HjPzTLpNdAMyp74vuZ28/3DkdRe/fjzDiwsBB
	 c4nSv7EuauRZEPH9hG70tpfQIcpjeup9C5H5OcXhWGnBCA7CDkTAyqTPpbyozc6bRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doMAYhx3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7B9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doMAYhx3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723A11F01565;
	Tue, 15 Dec 2026 15:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348077;
	bh=pVvdo73EVqWSHEo23fEBxgHNPXLxZvVmzNEGHVp67Kc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=doMAYhx3+klwLCGGX+0N/e+xiQmx9QJ0tY0cfzxl9TW2AD9MMRPjOf1qTcT4PhfU6
	 G2/IF3L35iikmHc80tOmZgWpkuJNEZ9RqvAzC6zNIXFe9NZD8+LG4R/qB46ciXERWn
	 dkQNKwX9HAdZXedUKs0KoNV7xHvgfH7mdlIOfeEN5aPR6cPULXk1vgRpMKLFiT/D+0
	 yW5zC7XoBFa8KnfbuMfvwDM449WE9LFfwieiXjQq2JlTs0VuVKRx/++2YADszUMfbd
	 dCYbsaoKG6vyAJ0zwb7yg4uvj6Rx9Uj87WOORbjJ/mbkJVLMKhDynznPahSr8+BCMV
	 R3dxI17jnk7zw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: shuo chen <1289151713@qq.com>,
	Jan Kara <jack@suse.cz>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/3] ext4: fix WARNING in ext4_journalled_invalidate_folio
Date: Tue, 15 Dec 2026 10:21:12 -0500
Message-ID: <20261215151831.3612578-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215151831.3612578-1-sashal@kernel.org>
References: <2026121545-falcon-pampered-8037@gregkh>
 <20261215151831.3612578-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inode.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 4ab089501fe79..f9d1dd2e1357b 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -54,6 +54,7 @@ static void ext4_journalled_zero_new_buffers(handle_t *handle,
 					    struct inode *inode,
 					    struct folio *folio,
 					    unsigned from, unsigned to);
+static void ext4_wait_for_tail_page_commit(struct inode *inode);
 
 static __u32 ext4_inode_csum(struct inode *inode, struct ext4_inode *raw,
 			      struct ext4_inode_info *ei)
@@ -1494,6 +1495,7 @@ static int ext4_journalled_write_end(struct file *file,
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be
-- 
2.53.0

