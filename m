Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642290;
	b=ZTBIFnc1wbSjkAj3MRRZB1pherIVspsYdznDi46+OZ5AWzFe4V0/r2wXsgG9F3XE5+gO
	 HzLGMkqVQqWy4t7VcQHtiYebppMfFasQv84RcnwcQuR3JMQ2WUf2rcLlYLyOcOWkVHH27
	 R2czlnrFpG37tLvc54ad/ITTpAYXSkCjyaRxF745Vtfl9sftYvYTBXQMxLiiNeCsNfMOW
	 BlX5Qr9EtRphzMzhNSeHtUwrCFMpytvmlauqPJJGMunoZmEWUxQaNvFnTEChV2+0oXYPW
	 Q1RN5WD/uIyK4zpPSvw7YQPusgQF+1PHyZHnfKEoiXgMotczIoLyaHrOzbOf2WtDU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Csj2DHbVBC5+mKQzMj5rXgbVuIix53FXLKq+sDjdHrU=;
	b=MBekPjeOn6LG38xz/4pO4sCG4gIfZreGv9GiWSXv7Uxn73u6pU1EdF8bbv1XntSaEzSp
	 gxWTIjk9alMSxZ1humaWRBuLJC485sjphFioNt5GtzDNx+ZyEHy+jytP9HQNFzw4fKQU/
	 k7x+6UF61O5jO9l3pciY/nfjtD1uYTanmPtZQ9bWD/4pwc2qP/qbT8wMXTwPdQFNWFMI+
	 wKi02D8Jqi4P68IR6DlzzG7W7ao868Uz6PRG6WI6PJWKwZx2/McJI37oBL3at6umWCH9n
	 sKQrEWfMKsyEcPCC53LUZVwHbSPx6Wh28kRarhNGUqlbpPQftjDVHWyjLVPhsjgdY3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcOqvcvr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8E5606A335;
	Mon,  7 Dec 2026 11:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcOqvcvr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307501F00A07;
	Mon,  7 Dec 2026 11:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642290;
	bh=Csj2DHbVBC5+mKQzMj5rXgbVuIix53FXLKq+sDjdHrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BcOqvcvro2wKqYmVhPUCcG8DighdtXrgG56zp7jAS4Ll53QIA1nQF1+4xNewFEfCJ
	 PcIZuT78PL2up8AE2CjgaEIGncKJTbpO6pBJoY5yZeDsF7IOCcGjV3ol/j+Ql6KsA6
	 xanUh5eouF+YtVZ8dTcfDwlmvn0BwoYE9mk89GBRtVPpWJQljLfdh8sTOJF6Jl4A2M
	 cd1VRM84faOTPAr8VYcTVUp2wccQwT1NjWmVnAzSJk/WGHRTJ8lK5KZ3HymIJzxFQY
	 K5CZuuF7dK8M7D7eiZRIxG9KvGCrUYhD3CqinhlBVLWLiuGR2wL1IFQxk5tG9H/i8B
	 56AztX24jQxDg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/5] f2fs: fix to zero post-EOF data on disk in move_range
Date: Mon,  7 Dec 2026 11:18:03 +0000
Message-ID: <20261207111801.3397360-7-chao@kernel.org>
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

f2fs_move_file_range() may extend dst's i_size, but it calls
f2fs_zero_post_eof_page() w/ writeback=false, so post-EOF data in dst's
last block is zeroed only in page cache. If the block isn't cached, e.g.
after a power cut, stale data on disk is exposed:

1. write 4096 bytes of 0x5a to dst; fsync
2. truncate dst to 4080        // [4080, 4096) zeroed only in page cache
3. checkpoint; power cut before data writeback
4. after recovery, F2FS_IOC_MOVE_RANGE from src to dst [4096, 8192)
5. [4080, 4096) of dst reads 0x5a

The same happens when moving to dst [0, 8192) from a src w/ a hole in
[0, 4096): the hole is skipped, so dst's last block is kept.

Let's call f2fs_zero_post_eof_page() w/ writeback=true to zero it on
disk. invalidate_lock is held, so neither page fault nor readahead can
bring stale data back before blocks are exchanged.

Stale post-EOF data may also be left on disk by an old kernel, so it
needs to be zeroed when extending i_size anyway.

Cc: stable@vger.kernel.org
Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data blocks")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cfd5ffbfc324..b15b556f4a40 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3618,10 +3618,11 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 	filemap_invalidate_lock_two(src->i_mapping, dst->i_mapping);
 
 	/*
-	 * Zero the cached data past the old EOF of dst, such as mmap stores
-	 * past EOF, before the move extends dst over it.
+	 * Zero post-EOF data in dst's last block and write it back, so that
+	 * stale data on disk won't be exposed once dst is extended, even if
+	 * src has a hole there and dst's block is kept.
 	 */
-	ret = f2fs_zero_post_eof_page(dst, dst_end, false, false);
+	ret = f2fs_zero_post_eof_page(dst, dst_end, false, true);
 	if (ret)
 		goto out_inval;
 
-- 
2.49.0

