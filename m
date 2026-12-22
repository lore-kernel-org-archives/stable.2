Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797899135;
	b=FJrHZL9DvH/cuTTuuiXm/Fo6FSPRZMnyl0CBJUyvIJcz/RAgTm3ISpoBtmYUM7ZZtty1
	 UH8TBMvALm/tTYLq7edmpDQCX+1BqILb/Q67WHsqhYiD91qfi31JhUty4GjxdxvK4oRw6
	 /nuMh7OnZiLU6C9t39k071poqvnXWfkoN3dH07S/RocdEeFejUlBEUzVhUyG41ULq/z6l
	 jdq2tEV1HhKwq5dv8hxmvfOBEmnqMISeEkDUB8pd5jbbjgJheGIw3GP22/JP8U5CJMFXM
	 35ahb8PtQOHs6S0s9MavBgvpPWOBfd+J+5uWo/ZCLICNIcjGqUD1kubOsf0mFjvDNPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899135;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sL2dYpHr4P8I/qYTTytpd5EnmZezndbYpcpA5+3OlJ0=;
	b=DNQ5UMYhUasZk9G1DGuNLkJrMYBoyv0iDsxajRVdT5fQRW0WX068rgbv4Nd45l8By3XX
	 /tN/ieXaIFx6v/17TsB4Q3OnTEFmddezhrbFl6cOQZVhmsKeGBF9Iiv7kE1yV3dPdJNeM
	 fflGXOeIzQ3hdYgfN1+e4Fvv/Y7fk0UBita6o4To4vJnfZloTa94AK0GeJP6rlYUlZ5Lj
	 7XmwCuCiDhZlaYO3PUchvFvfFVx/I0cA66hneA2HESBY/vRs53mxaHANtdfl5teqcZ2V1
	 EnDS8LMbvc1TNxVODFcS1486fB6wGPBZitI5h+DRz+GnGGr6IN6kz5B29xVquA6aTuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/jDcHL3";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90099606A31A;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/jDcHL3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899135;
	b=BUCoNCFO4B8QjthnQnCWvt7tahiM0oYvYBYMDbcY+bCRxIWnda9PLyOeaK7agWqO8HHQ
	 eD5LgU8euGLp5/cRUo8NDMQ80pKbAX4Tu66wJ04S7vuvzg0gL58+JdDww/ziMPq41NO3O
	 kHwadf5A6RqQIlCoMezBoATS+4suds4YD6hGs1MJgOR2IQMzKmL3TI+Vq98cBkH39W7mM
	 RwnVbyrNgubjLUVkwi9Y90XfhNpdtYnKDsBFhkQcJMBaH1k2HIzb3yxpDVaHso7ZiuUti
	 5Il+fYqAnZ2u+BsjY5YrPnVeXoYtkN3hPluyZ9fReVjlJI8C/LOjOuVSRZOArOcFT1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sL2dYpHr4P8I/qYTTytpd5EnmZezndbYpcpA5+3OlJ0=;
	b=LN4j58MhkFU4NSAhi0pffGy2rm0nZ8M9wFbbuzeNj/Dr2SGKHdFm47+tCH2wv73fw0FY
	 mIGL2xqu+Hl5NAEWXI9NodDQrwGvzLTzSgEmVFzRDXWec0HbTfYLb1X9R4LFhCjI+dGbe
	 Zs3NMbbvIMCavXZQD2Zh4JZ1Yw3tIvAxj+J1ENTHStKvpRLnkWMnZttyETucAGlWaayJM
	 iGItaWtIMjFFv/sOxK6sZXxY8Jkan/sQCDrvHS9BNUVwsQCY4KmAHXIRO5ePNj+cOxIyV
	 oGFmBDqcOx9gTawaErTMEdTVJnFDgudGz8znyrSMfkc48T2UbTIyA1GIJnEn01gG7pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C97DC1F000DD;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899135;
	bh=sL2dYpHr4P8I/qYTTytpd5EnmZezndbYpcpA5+3OlJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K/jDcHL3P9comUEf0wKCMF3LquGCFML8xtXWZC5ALGvYIbOD/NGHfR+IJeDXWusSr
	 RGBjbi7zsn3j+15CDBRW+5XoZvrmMqNXvYC/1vdyqAiYN9ruDiDLO3PPZpWmsLxTat
	 C43OEJH0vEAmXfpLMAMHtgUGtk7aQTqDx+2RW2oADuVLNKhJAHr50qUHIJQ7F0Zjqi
	 9AAH08DF/T0KRjiaRwnqFgjLi8RE2l4Dev2l8LzPJnaEe9Bdc9fsutyaFFLPsmSrYd
	 jVuR2fbci0ZiydOqvtGEJ41MxFwlzaepQcZZIjIJ7z6363hMYanQWruu4ksnPmjP2K
	 hQCfhHa2bu+6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E7C356530;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:34 +0100
Subject: [PATCH v6 05/11] ntfs: fix compressed writes past 2 GiB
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-5-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1669;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=YHrasyCW/ktlFB77HmYFaYg+v5ZW6TDz276rZeKpK8s=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1U2hke2qqyRi8nKqw8oWHF16gY1+5VS31N27Lidb
 5fi+1a1o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOxDmZkOH/w9d87e47se+qw
 98TWPuMtZbfWiYlW7v0YWn1HIfiw1SKGf6ZXt1yz3OB5c3vw39p5xcmbUznnF8obrV/588cx26U
 qfzgA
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


