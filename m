Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642292;
	b=XP/HgiFrXhvqfqsbtUqLJyyfxj91dzwj2pXhkAj2oVr4oRv21HbyvGy2ESxGKNuNMWaH
	 pHPVVfMPdTTpUgYzmdyu0Yc2UmywFjVZeP8pqenQbg1vTQAACRNN95Ppnn1bwqd5TDanY
	 sxgc7O457MGis3hBZeIjLJPYf5CNUEmdtQj8+2Ngo2fQQhDZvvibfdHYzd6nUCgbzaPAF
	 V5K0wKyIDrXsF3e5zk+ZjLfcs8ctBH5OsTJL6l44SOl/wCzK27xvu5FXJjdmnubrnDmTV
	 POBnDDLYPeJFycJP/cNqbbxOD4C3VxtwtaN80FwSxr3/fxijq9v+gIuQRDwCmXemjtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0Odf20+oEuykZ/5q5tTUQY0EqdCeca9EXVG8RDNFovE=;
	b=JMgZo86NoagH2qhHSbOVpJR9uUMAWtZI2FjnWh8X7yS4lamfKtl6cVvP+nAE5BWgkZmg
	 It1ID503pP9ulPNFV8rz0dMsixSHEyHAl0YpqRlvgdKxbh25fSky3ySAbrHLOaJPz4W6O
	 OLNtGb91U0583AARzmUZbKVttrGtDXY03wvxUZdayMv9tFExZPmuMoLvfsQQRhbu6ieok
	 pp9Y0n3hHKi8jRj2xUEhWuB9R68F6/zgiOKG/Qqusbx6H+qrt4XAEwRPWhdGseZzU8z3d
	 gOvocbCC0aQMGLXwwbys90qerkYFYWFmBU3lspvnlA+5yrCVDReIsnNgDf+V6WTu9ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTjPcNHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B77606A33B;
	Mon,  7 Dec 2026 11:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTjPcNHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5091F00A10;
	Mon,  7 Dec 2026 11:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642292;
	bh=0Odf20+oEuykZ/5q5tTUQY0EqdCeca9EXVG8RDNFovE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MTjPcNHiyb2WG6LgyWpZoK5dyX7mzMbM0hFXavd0eWK92EHW+YdU9U6/EjHPZTVjb
	 /+1sxXmNwl/ORqC2g1T5ETkTdd+HWBUffzi2ZCOO3O/2lUTRgkjFtYUFEhwLohodWg
	 HQYbpteDRh5ahZDz7FVHAxb3ayoE9g82WoV/eaVy/BCgrkcmbBO0hRCiz6VlCQEk2l
	 K/BSlxUlFgig5tMrJ4Ghbd5g/LmFVMgq1VnTDlk0kPkZ94ksNpDVXSwdPdcNlEi61i
	 vXZAXQR2bvNcYyL8pN2SBBx5BPERvkYAlxGti24SpFETJ7MsYPBr0qbrlHRrCv6oFG
	 I0J5U/bbfesTA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] f2fs: fix to avoid blocking in f2fs_write_checks() for no-wait IO
Date: Mon,  7 Dec 2026 11:18:05 +0000
Message-ID: <20261207111801.3397360-9-chao@kernel.org>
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

For an IOCB_NOWAIT direct write which extends i_size, f2fs_write_checks()
calls f2fs_zero_post_eof_page(), which takes invalidate_lock, and, if
i_size is not block aligned, zeroes the last block and writes it back
synchronously, so it may block on foreground GC, checkpoint, and read
and write IO. Before commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page
for all the time"), it returned early if the file had no page cache, and
only wrote the block back w/ fsync_mode=strict, e.g.:

  xfs_io -f -c "pwrite 0 4096" -c "truncate 4080" -c fsync /mnt/f2fs/file
  echo 3 > /proc/sys/vm/drop_caches
  xfs_io -d -c "pwrite -N -V 1 4096 4096" /mnt/f2fs/file
  pwrite: Resource temporarily unavailable

The write returns -EAGAIN, but only after the last block is written
synchronously.

No-wait direct write can only overwrite allocated blocks within i_size,
see f2fs_dio_write_iter(), so let's return -EAGAIN for it before calling
f2fs_zero_post_eof_page() if it extends i_size.

Also call file_modified() after zeroing post-EOF data, so that a failed
write won't update timestamps or remove suid/sgid.

No-wait buffered write is rejected by generic_write_checks() already, as
f2fs doesn't support FOP_BUFFER_WASYNC.

Cc: stable@vger.kernel.org
Fixes: ba8dac350faf ("f2fs: fix to zero post-eof page")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 376576c1d283..4d7e59408308 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5743,15 +5743,24 @@ static ssize_t f2fs_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
-	err = file_modified(file);
-	if (err)
-		return err;
+	/*
+	 * No-wait direct write can't extend i_size, see f2fs_dio_write_iter(),
+	 * so back off before f2fs_zero_post_eof_page(), which may block.
+	 */
+	if ((iocb->ki_flags & IOCB_NOWAIT) &&
+	    iocb->ki_pos + count > i_size_read(inode))
+		return -EAGAIN;
 
 	err = f2fs_zero_post_eof_page(inode,
 		iocb->ki_pos + iov_iter_count(from), true, true);
 	if (err)
 		return err;
-	return count;
+	/*
+	 * Do it after zeroing post-EOF data, so that a failed write won't
+	 * update timestamps or remove suid/sgid.
+	 */
+	err = file_modified(file);
+	return err ? err : count;
 }
 
 /*
-- 
2.49.0

