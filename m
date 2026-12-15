Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297160;
	b=q8WQa+jKDglcK+FN1qXLWqyzDhrUECsB2j6kuSPhHN4YAlPamSeyJ0OwskMZHk2YJbIf
	 +BK6HzofZrE2cHcx6WEpKXICAW9QmSpFIW+mYdo2NP2MNX9Sejf75OT4u38crfBAXFBHX
	 9OEmaCVTwHOTVTbzaVonxzwuws782PFi01q3fsrGWT2eIvB11Y0Qf3CH+3zeNF5Gz80Fv
	 2/o+vswFc6kAHzlqzpXinWxadMOcY15WmWb08JffaGzUBye2j0C53foNUXO9mK15uPazk
	 Z2n5zwENylfBMon4L/UYCCVbbDgm0wAY9UwbFT5iI3b2xYYx7ZvZgF4jd73RPI2aJsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hyKmGRyTlBzxMXkwcfycB1jKg50yu4COHObCCQ5Xtag=;
	b=f7aRcg/RHMm+AEjDyFlK3xCwZuxCwMJWpmPbeYDycPbmSjRCG0En6ZN8b0vB/VjOOFx/
	 XqN+IEMUN6o+A9MMdNdV+Uf9i84lXvrMUiQIq8DUbeGPpJ7HpsNBilYRkoOKXs6OKd9zJ
	 ZcVifChzzkg9QOM/N2A+wAOQBZDqMRD/xziMoBU2ioQXXdzTJNtM2qqEBVBKdXN3VTKzX
	 6S0gALd/ri9xNvHqBiG4MD9Fg0cBbztSONiIoqMe42y9RjGg4D0wuJDQtvjBL0W3LK5Di
	 /zUl6/eGW6M5llS0nKLFDQHFRqD0fyPLJj5Qre4PXvn+W2SI6waphe9/NZaLqcJA79Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi8Y7Sdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CF9606A331;
	Tue, 15 Dec 2026 01:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi8Y7Sdf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297160;
	b=AuywqBitgiQlWK8d54/pNodM/LugXqSsAaSdiL9vOilI0hiQbEUtlKtyEXdG5TVxR262
	 TCJmw4MeIzdVWUvGKXf4fw5tYB8aSC0lBbEWjsCQkdzlw8y0qoSYywNEao7/SifNgQJNL
	 UQBULiIGitop+pZbKb3ywsEwO1CxGVVFXHN8w6mudbCK0atp8ypEoHG0ghUVPKxN058Ig
	 DRF8dGTNGmgf/lHcxTibfLbQErzLgsZ7/4x9GRWOzENMc/eQiHnf4Kpteu/za7+GsnJZa
	 Lfzfho0rCwm+PaUBcuo8CaIaBpGKMJ8viFen4J4m3qwN5v4cjuO/AbXC+lpdqkZNMpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hyKmGRyTlBzxMXkwcfycB1jKg50yu4COHObCCQ5Xtag=;
	b=3kqAj0cCJU4vMJj9SJX31ISkouzX6KvT13sUUVeCucpsUK7NDREhPX2/cHzqC1iSikjN
	 YLQ49dhqkCzqRnOa2LLiSokX338GHJhAeyHaxlMhcGC1apmz1xIlL8Dh+XpM4cICH3zmW
	 N6Rib3j4FK/kXRmRK+xgv8ABXG/rHZvo1d4o4geZsW2iR306UaVPGIy7my1cRTqnbFCEh
	 oCF1khGljzc5iYh/5NgEhaMnEW8zWIoqhUAxsYApTHTJfLRbKGVRRPhP7V52aRG8vQi7o
	 GHkQvvEVUvrrntsnjcKpNobaddK6bu/7t/enJ5DeS/e+OG78BLqIYVhVwYPgtqg4RBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 781231F0156B;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297160;
	bh=hyKmGRyTlBzxMXkwcfycB1jKg50yu4COHObCCQ5Xtag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bi8Y7SdfslfC6pYyrcvPYYDGTaSuC7ZTa/vzHb95PFa3y7L2I6RTVMYB67GRUfrCC
	 vokRLE6T22MAfyHIpVadasr2htYAbH8aiUTbAkj+LnktxuyrCoY9qKjKcoHShLkZNL
	 HaOoKSLzR9br9GAnf5vspalxfuu8UhooC9e1crbRfJWJxLO5i84T/er152fXsQQm5D
	 1TaGrjnupAkSLl1fGLMIpFK+Et39E8VCq+Ex4Ejbkokh5RY/OgONQf9lVsauDm7IYe
	 H+8Zeh/g8h7Bden5hBECeLSPQUiinrnu7UqAZAgwCHeF1Ld71LqKjNi5tzSxti/Bwl
	 uM4Q8Hp0odd+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE53153E83;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:39 +0100
Subject: [PATCH v4 5/8] ntfs: fix compressed writes past 2 GiB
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-5-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1575;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=D2MOvnkHL952XJO2JrE8qHBqflCN2ALxa31LouYEyfE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSzrtHumhv2q4ljVtPjouz/90wwdykWsNuk5xFrPs
 zRP+ujbUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIl8nsrIMGn+ZPfH04XvSLvO
 uDhTJXjlu6ePl00K7M29ukfhhMPuX6EM/7T9mbyCT31SZe58YHo22FfSsPHj0cLT4oVzTixYyKm
 5gRcA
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


