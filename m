Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642289;
	b=qbR7DDvrFv7nc1YdY+QArrVt4OMgjJQGHa5Lch9vgZwf2P1QDgnt/ZhFA8gGMiTsavCP
	 aKQUVfzAjs/ckgTg5FWs5XacoT55y/NJuLzSS8nHqywLVENwBMQ7XBRLlGMxGRAEe+FmK
	 aZzTH/nRS1Gfx8FoiLknqrlakMyzMUUe0sOSI9LISWPksLbB9J3uyros0gU1rXcS3MzPn
	 liHDDqFdz+0syf8LGoQd6kNh30h4ZZMeI0zhVOWumVU3JoSS+xVwgEjbKE/1JBDJWq4hc
	 LrZbkpMszLhWwOK7dpHedx2nUMpI5SszDE/eEGZGESQXQ2L3nN7Gdjju8cWj2uYRuPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f4+v26/JxWZ9BjTmWcrdpOrR/CnTN9xD/J4gVhge9GM=;
	b=SqdEpuMcETYgOaBR1IOHxGj3M2Tp3WGpgXiEKZ+SWX4gcADiVGtUb6G5MKqGPCTYuWbh
	 +u416VPAcpXJ9xwW61v+NjDDl9s3YrhtZMP6vy59cIzOl/cyTCDud0au9oyhFGvfFk9dT
	 kuXgFWLDV/jBYIwhSgyaCflageoOhUB87M1lMjMuU6rnbgSuXtECrT+huxHOeE0Sohwno
	 LbErSjjO8m4Cr8jE4uKnPdMFiasWd+MOwOyysvzgk4xeVvg1BurU1KawJpfEvK5OwyCzl
	 9KoBIc2w5RZZfOOtpwz4gIqd8d4GPfYFqGULG4clUUDNP4eydAkJ6Z+rvJFimenBf8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P237HRtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11671606A321;
	Mon,  7 Dec 2026 11:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P237HRtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC29E1F00936;
	Mon,  7 Dec 2026 11:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642288;
	bh=f4+v26/JxWZ9BjTmWcrdpOrR/CnTN9xD/J4gVhge9GM=;
	h=From:To:Cc:Subject:Date;
	b=P237HRtCCOYNFTmGAeHrvGDyiyVKnuBaBJRaZp8uqYCu42cfzQn8VLb0hXjnWR4KH
	 32v8dNMqfc73vF6epwDrqIlDovXd9NlZkGA+uJ4350UfwrjcX99AsOrJpBavEp3UD4
	 T9i8VxC83rkVpTQSjjmkNDiVY64JMlentSAx9Vnz80qgQNkoDTvAimxXR0TZmx7CBv
	 DtKnY+9j1S+mmjf/fdn+RaBKZX8XEFNyHrtoZC/o5MkZo9Ageam/D8UHc1LKcuJhED
	 o1JEkQYCRUAZMKjXE+Y54wvedAbjPvEKkWSt475BeniVD5rLwFxGkK9OE2a3y0qxel
	 tqZEIzLX1uhUg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/5] f2fs: fix to zero post-EOF data on disk in zero_range
Date: Mon,  7 Dec 2026 11:18:02 +0000
Message-ID: <20261207111801.3397360-6-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
zeros and writes back post-EOF data of the last page when extending i_size
via truncate, fallocate and write, however, f2fs_zero_range() w/o
FALLOC_FL_KEEP_SIZE still calls f2fs_zero_post_eof_page() w/
writeback=false, so it only zeros cached page, then it zeros
[offset, offset + len) and extends i_size, but [i_size, offset) in the
last block was never zeroed on disk.

So stale data in the last block can be exposed after i_size is extended,
e.g.:

1. write 4096 bytes to file w/ 0x5a; fsync
2. truncate to 4080 -> tail of the last page is zeroed only in pagecache
3. checkpoint (i_size=4080 persisted); power cut before data writeback
4. after POR: fallocate -z 4096 4096, or fallocate -z 4088 4096
5. [4080,4096) or [4080,4088) exposes old data

Let's call f2fs_zero_post_eof_page() w/ writeback=true in
f2fs_zero_range() if i_size will be extended to fix this issue.

Note that even if truncation zeroes post-EOF data on disk when shrinking
i_size, stale post-EOF data may still exist on disk, e.g. it was left by
an old kernel, so it still needs to be zeroed when extending i_size.

Cc: stable@vger.kernel.org
Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index fcf326e3d19b..cfd5ffbfc324 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1971,7 +1971,13 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 	if (ret)
 		return ret;
 
-	ret = f2fs_zero_post_eof_page(inode, offset + len, true, false);
+	/*
+	 * If i_size will be extended, zero post-EOF data in the last page
+	 * and write it back, so that stale data in range of [i_size, offset)
+	 * won't be exposed after i_size is extended.
+	 */
+	ret = f2fs_zero_post_eof_page(inode, offset + len, true,
+				      !(mode & FALLOC_FL_KEEP_SIZE));
 	if (ret)
 		return ret;
 
-- 
2.49.0

