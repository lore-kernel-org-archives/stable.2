Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642291;
	b=UERga5LLI+Dbit3YNtt34mOrCRvSdf27qsYyzZr3D7OzY9ZIfytMDwNPCpnwYO0aN23G
	 BfXBN1hFkpAD2eiAU0BHMOOC9qjZXc4YotbS93iaU10tht/GTjjI3fR48mf43k7Gq8ofu
	 EA6Hu/dwVJA+hmmI1GRC6s7AhRK5+6jhQjBii7RiILZWNsv0iyv4Q0sFNFBW5vPbhrK3Z
	 A/0dVqjOqtgSTVAuQGHPydDwSOjaxPhkjaM35MR2Lh/Nps0CjJVJEc37mvSy8z9gvSmUE
	 Khlm5b5p96+4IUqE23KL8pD7DS7B4kPc2dcAsIKrov1tXuZ/BdPilQAVC0hEGdHBLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pacAxRYBqQseqJEI+kXclSbv4wn1gHnbA+88brVgcp8=;
	b=SqYpcgjPl6HqA7IJSxPqRn+plOBgTxgAcwO8hXvwN1NTT5fwd8MfMdjLFe0YI4QeXSQ1
	 ey3HkaQawvwKS+J1NfQZqAhVzzoj9Ini2Li1Iu9Zlq0aPC9xDUb1EPqn8QonjrUNkHVyy
	 GenfiLBzplRLBrWUyc8Cj/YNtjrfgLqSclIUS3S7T7RMh9sWbwsA4UJiw+TYqX2Sks6p7
	 b3o9ATWVYzyK7nqARppEr5FQS5g5GbXJDn5FqYm8GtAGe4AHVUCmCUnh79fJMlT/pvegU
	 txQ7ehdss5pYHGh5cz0OsN26FKMx8BmdvcxUrf3ytA1auyBWwn2DMzP4PyzEm2aB/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YogPVC/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B614606A336;
	Mon,  7 Dec 2026 11:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YogPVC/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D281F00A12;
	Mon,  7 Dec 2026 11:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642291;
	bh=pacAxRYBqQseqJEI+kXclSbv4wn1gHnbA+88brVgcp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YogPVC/rotO2KGoLmYiNzscs1nDav5ROyXOoz+jqpFa4yfXEftyzx4meANPuWWiUJ
	 mwvdkmucDqMbw/PHrY2LH4R7tnqUxKGuPJVrJaCW1qvvj4SwA8wLyoebuurVnwhXuI
	 oTrZDfSAo1s+MUH884xCv2KabeduyD1jU7e1F6bo/C5HzPtezIZG7ZHZIwDN63YZYD
	 iybfs7lF2kXWZr6ndb4SosBWwHUalpiwS1kDrwiVkQ/Ouflc9HDUmSDJlZvCDSn2xV
	 ol4MYFROlutYmcl3k13YJYztwAdZ8fofJrpH3XGhgTmheHGiF8Q0sQTmt0MLvv5c8R
	 ouD8V/qCXOwGw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/5] f2fs: fix to avoid zeroing post-EOF data of atomic file via original inode
Date: Mon,  7 Dec 2026 11:18:04 +0000
Message-ID: <20261207111801.3397360-8-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
References: <20261207111801.3397360-6-chao@kernel.org>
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

From: Chao Yu <chao@kernel.org>

ftruncate(), fallocate() w/ mode 0 and write past EOF can extend i_size
of an atomic file, then f2fs_zero_post_eof_page() zeroes post-EOF data
of the last block and writes it back via the original inode, however:

- once the last block was written back to cow_inode, it loses its atomic
flag, so its uncommitted data is written to the original inode, which
can't be rolled back by aborting the atomic write.
- fill_zero() reserves block for the original inode outside the atomic
write.

e.g.
1. create a 4080-byte file w/ 0x41; fsync
2. ioctl(F2FS_IOC_START_ATOMIC_WRITE)
3. pwrite 16 bytes of 0x42 at offset 0
4. sync_file_range() writes the block back to cow_inode
5. ftruncate(fd, 8192), fallocate(fd, 0, 4096, 4096), or pwrite past EOF
6. ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
7. [0, 16) of the original file is 0x42

SQLite may hit this w/ 16KB blocks: its file size is aligned to its 4KB
page size, not to the block size, so appending a page in the atomic
write zeroes the partial last block via the write path.

Atomic data will be committed from cow_inode, so let's skip zeroing
post-EOF data via the original inode for atomic file in
f2fs_zero_post_eof_page().

Cc: stable@vger.kernel.org
Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Fixes: fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index b15b556f4a40..376576c1d283 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -86,7 +86,12 @@ static int f2fs_zero_post_eof_page(struct inode *inode,
 	if (lock)
 		filemap_invalidate_unlock(inode->i_mapping);
 
-	if (!writeback)
+	/*
+	 * Don't zero post-EOF data of atomic file via the original inode, its
+	 * last block may hold uncommitted data, and atomic data will be
+	 * committed from cow_inode.
+	 */
+	if (!writeback || f2fs_is_atomic_file(inode))
 		return 0;
 
 	return do_zero_post_eof_page(inode, new_size);
-- 
2.49.0

