Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720305;
	b=nHoggYl6RKV/Ki3/Fu+J4TId9m+35+VkU4sDSuZzQWS5qO+o6pAoMkB3PkTHTQrzAIim
	 7sFBWRDg+e4rfCu8bbUzChT8ESv/U08H9D3XXkDPnep2Iu1omncDBq9mjZwnDsQRUkJRc
	 wuxDC8vGZsjA2d/DDOWCUf3Xs6rTwrCrd2BEsLR0ZLWFGVQEynNbdvru+1Pz8x2Xdy3wE
	 hLhJu9KoHoYMrbBOhbT3EbM6L7wodou3GQtwXoVn/TZ+bj25wA/O3Gln+EA8V0lQJ7yQo
	 VBZPW+0Aoz6hJHJeA43vVhOFrbWhbVyXB92945Ivo5mXUdyVmbn1FpfcCdCEp8slnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AivY+jH7IsmQH057Q/kmSdopR8B09bcy+akaQiDO/yA=;
	b=2W/tQFWJZsjwg3KlGXTbg05wcNlkhEYYfEHwlYU+VMYBBeLxPqeMUWZuaEzehtaUEhEv
	 n5PFjsIQ4FgThcYAit4yJP69ASJIZAlxTgQTq1e7caUzWmRTtmz7S5mRROS+uXxbbYDAF
	 tsFEFZ+mAY7yLQdhEWKNc/Wy01gaykDqHx/jPjipW/0LrYBO3UIiFQv9HcF3b/bAYF2AY
	 VJYkPn6gKyFtzhbR8QgCDS8+Ui3iK0luUNemGUZJVjQAkRh/cSr4QjKpJDXVLr1OoxhcQ
	 JxhWGKt6Za3xOcTVD98hxg7QE18oJO6d4JUOV49wiAyyjqoOokmfzrZYOkfF4fTaxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1POLymo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4BB606A686;
	Tue,  8 Dec 2026 08:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1POLymo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560F81F00A06;
	Tue,  8 Dec 2026 08:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720305;
	bh=AivY+jH7IsmQH057Q/kmSdopR8B09bcy+akaQiDO/yA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i1POLymojyRF+EGbR/D+5htscnYKiu8EtPFGahOlYx8cjZbhfLzH+TSWwVrV5V48k
	 SqQFF7uGYZJfPDGfCExsdDfHVMsj9Q6j4WYtVL4FbXZtDM1R+zbelxX2l7rqwJUgkb
	 DwnDRW4thudg16CWO5pjZTrnqbgy3KShxqEQgLHNW5O1FbSvxhsQtGri1OU80JntC6
	 BnjztAazxtWsE1Mc29Tizav8ILbDFAz8UB4lWZwZ5M32VIrQAbGEociCb3TgwfC94q
	 e1+trmfAPHqgQBkPP58WPoNvWYT57G5G5N1snfjKOAXfNnGwjTRx13UYeZPDI6e78a
	 6sbqON1sSm6+Q==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Daeho Jeong <daehojeong@google.com>
Subject: [PATCH v2 4/6] f2fs: atomic: fix to avoid preallocating blocks in original inode for atomic file
Date: Tue,  8 Dec 2026 08:58:18 +0000
Message-ID: <20261208085814.1779213-10-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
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

f2fs_file_write_iter() preallocates blocks in the original inode via
f2fs_preallocate_blocks(), and calls f2fs_truncate() to free blocks beyond
i_size if the write fails or is short. However, blocks of an atomic write
are reserved in the COW inode in ->write_begin(), so preallocating blocks
in the original inode is useless, and causes two bugs:

1. In atomic replace mode, i_size of the original inode is reset to zero,
   so f2fs_truncate() after a failed write frees committed data, e.g. w/
   4KB blocks:

   write 512KB, fsync                     committed blocks 0..127
   f2fs_ioc_start_atomic_write(truncate=true)
    original_i_size = 512KB, i_size = 0
   pwrite(0, 100000)                      written to COW inode
   pwrite(600000, 8192)
    f2fs_file_write_iter
     f2fs_preallocate_blocks              preallocated > 0
     f2fs_buffered_write_iter
      f2fs_write_begin                    -ENOMEM (FAULT_PAGE_GET)
     f2fs_truncate(inode)
      f2fs_truncate_blocks(inode, 100000) frees committed blocks 25..127
   f2fs_ioc_abort_atomic_write
    i_size = original_i_size (512KB)

   After the abort, 103 of 128 blocks of the original file are zeroes.
   f2fs_write_failed() truncates the original inode as well, which will
   be fixed separately.

2. In non-replace mode, blocks preallocated by a write beyond EOF are left
   in the original inode after the atomic write is aborted:

   write 64KB, fsync
   ioctl(F2FS_IOC_START_ATOMIC_WRITE)
   pwrite(65536, 32768)
   ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)

   st_blocks of the file grows from 128 to 192, w/ 4KB or 16KB blocks.

Fix it by skipping f2fs_preallocate_blocks() for atomic files, then
f2fs_truncate() is not called after the failed write in 1., and st_blocks
stays 128 in 2.

Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org
Reviewed-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- add RVB tag of Daeho.
 fs/f2fs/file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 10c198117f57..5ad772a41f9b 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5747,6 +5747,10 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
 	int flag;
 	int ret;
 
+	/* atomic write reserves blocks in COW inode in ->write_begin() */
+	if (f2fs_is_atomic_file(inode))
+		return 0;
+
 	/* If it will be an out-of-place direct write, don't bother. */
 	if (dio && f2fs_lfs_mode(sbi))
 		return 0;
-- 
2.49.0

