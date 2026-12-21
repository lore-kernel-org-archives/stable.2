Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836558;
	b=KhSjhzv6eV4PwUMW+wxxuoLXc9H17hH9utWxqKVflGsDPWg5gnJsR18og9zI1mWcbcya
	 BHLAdU6inZUo96njuSFBjRVdtNYu4fRtOLda/fbJLQ3H2l7rm0LX0Oly/kyU9V/D919Up
	 BGxvc3T3Vwdq4oYEGPAE2Au+gDEhY5gooe1oLOpV9hEsu0+XiwHzD0vdtfJxvdwAp2+u2
	 hdoxBj/vy4rP1+qZKjvnYTNXlsYda9ooeVK7Lvp5VRIrmDA6ilvcpcVelQof1jH9QlJJD
	 8WhyIkagQ05PGcubdETJ8I9O4ywxzGvOflqXdEdHDd9g0R0ahhQdCGr9V8k12CwNWCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sL2dYpHr4P8I/qYTTytpd5EnmZezndbYpcpA5+3OlJ0=;
	b=Amumm7P0e9ENuTa18ZiBm8lK3Meaks3UhdwusB4wsX6YvIHnk5/tZvnL2nen8m0cDJBI
	 CPcjbYcnXF5t2h+26eLSETrF5FyhTVf6+iIVZCOxE8NstGS4oMCQCXAVAexQ+FTSzoRiR
	 RFeOJDqoZYQuT8lU49RVImQHvGA+LHSo9VCxSgDMPU58WJ0dGqeD43pAeS6IVEW23Pazv
	 zsmZmfDcXnhuHUfDP87KisBJ9R8As4cP9y3LPT/Q7s2x8mByydDJu48dZtffdXFvOVa64
	 zagvF8jOQQZzuBwptUKnb8C9yIaIVrT6DpLRjRyG2u0TO/9b3j8eEm/hwrTwNPwejzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lyXW/npr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9D7606A33D;
	Mon, 21 Dec 2026 07:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyXW/npr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836558;
	b=ZzXmITtXE8lF25xrMDXVgNDUx90S5xTRoKFzN6TKJ33ZrlREh7eDOiVxX1vuLeE5swBg
	 wrwPN5yGDgJYUoaSoYua7M9G0QaqxJvpKWm79EsOer7bPh+DHpehtq9FQZ+60ugQ1h4NZ
	 GD6Xgn3cm4UI/I4ulda8gW2+p3Mwms/ZjwxbpjiTeEhMPlYntRH9nPSWdSxrtXwD9axST
	 N4WQdC32D3l9+XKQcI55Ydlg0Q2eia9A6hgcjnYYPewy1c5hw2tjt49xiGgvvkg2SVE/N
	 BJgDq8/d6SnuqOKd7W0U0jxkrI1vZHrtmFxy9yaxMsKNSaIS703OfObMomCjLrK3UFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836558;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sL2dYpHr4P8I/qYTTytpd5EnmZezndbYpcpA5+3OlJ0=;
	b=HOmEUflIBZTHoO4LXkIhh750g/OkGbMaTywKtMdES0jTY8q9l372/4/vmkCAZjSWkbQg
	 0DPufMzgayRtjZhvgOlQLMzk2cGUdMcfblTVvQnNvHwjKGO0Uju1XcJXqPGFQnNJmeLSU
	 Mp+w6oUCCyAUHumILWyDMsHrbblLaeX3m+MAkYfxrTmCvRJL+nUFFnY2g+8+AQJt0snjv
	 lZyhrKsVfMJfBkMtL4GJX9NYaCTOAZBsBEwViw6HnaNe0zgbfL3J96iispNyWsLqsKfqB
	 r2ibqDTPsAcUVJyWUHD92eiYf2/V87Af5nmbp9R606s9rFeIO7zTO3uWRF8zorPRR2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A657B1F000D9;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836558;
	bh=sL2dYpHr4P8I/qYTTytpd5EnmZezndbYpcpA5+3OlJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lyXW/nprxOn+j1szM/JDqt2bmQaydt5n1UCAMpRN+tYASmqxVDC+D0k/qJlAoilbA
	 sUpCvxYu7V25OrzaaUWSFCUCKxL9NG6g8KT7VXelTBlOn4cIwk7pOfDUwgg9d9Seu5
	 nroj70MY491oVONE5hzxMYxAk2FTqP3sgRrvhu5ZRdtdYY6/M8OZLasFE7Zl+la+Ww
	 gEi+3baxzokqa3uRqcmyl+UAeArKZeP3p1zgFVRim8+qz9y43umFEmR/l/EatYIMbK
	 kef1dnNGuhQSbtwLGNCBHLt5ujU2SPzQGbIeeNgADXSZFwPLrPXCJi9ZHU1VQ3nIIh
	 VKBuFWormPKTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EAA4455F78;
	Mon, 21 Dec 2026 07:02:36 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:02:37 +0100
Subject: [PATCH v5 5/9] ntfs: fix compressed writes past 2 GiB
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-ntfs-compress-fix-v5-5-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1669;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=YHrasyCW/ktlFB77HmYFaYg+v5ZW6TDz276rZeKpK8s=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN85yfK5VaOU8r/C5k7by3ZN0dIbk1V+ZJ6l8Qr2tP/
 GZXfcS3o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABP5083I0LRhi/id60pRHfMO
 PTx4p2rGp8M327vDNT6fPlmfv1ho0TpGhpsplabzTL9P0XTUSNh1h2VfdlNPSCjTu03cVoeZSi7
 cYwMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_compress_write() keeps the start of the compression block
in cb_off, which is an int. A position of 2 GiB or more does not fit
in it, so the page index computed from it is wrong. A write that covers
only part of a block then reads other pages instead of the pages
of the block. These lie past the end of the file or belong to another
part of it. ntfs_compress_write() copies the new data into them and
writes the result as the whole block, so the rest of the block is lost.

Reproducer: write 64 KiB of text at 2 GiB into a compressed file,
fsync, then overwrite 100 bytes inside it. With 4 KiB clusters the other
65436 bytes read back as zeroes, and with 512-byte clusters the other
8092 bytes of the 8 KiB block do.

Make cb_off a loff_t.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index b0483b1311c..76ff1ec7e4f 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1615,8 +1615,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	struct folio *folio;
 	struct page **pages = NULL, *page;
 	int pages_per_cb;
-	int cb_size = ni->itype.compressed.block_size, cb_off, err = 0;
+	int cb_size = ni->itype.compressed.block_size, err = 0;
 	int i, ip;
+	loff_t cb_off;
 	size_t written = 0;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 

-- 
2.56.1


