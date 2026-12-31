Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737101;
	b=o64FYtbJCQrE1k+py9SIWC8YsW7E0nBwkxDxBI6pcC0EqNok74rH53nSaepOEfaGjGvd
	 WP2qGbDQ/0SQB1NjPTZ1Kagm4KjzEd8fMak00fZNvvoRwsZGaZWCQHStcA6pLK8JqA+Lw
	 m1eM86faFvPWepz1U26gMpOVICzfSmPApwhZrUWXmJI2jQhsbQ/OGhMQQ9P3nPfqb7UJZ
	 LnBFRpmGKu5Tr0wANA8JrkV2eImSbav+KfzxNH9h38FxK+ydnKuBCql0lvRTMJnm7vl0R
	 bQdoA/mSZAg+p2rLd3L16r52RpzpxR5mW1pn2B0//dwrlemmCkwewbRFaaPjYIx5dOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dD539sHCMgNkA7KP2t/rcGoGQnt3mPkasFFwY3Hpw6M=;
	b=yqG8SylyC5TT8+Tt79Ag5UqPN9qmMzXQNxXTAZWJyQHUJkq69lyptHRACxeJEnDRtoIx
	 A7dLF4p4y4NZf/71OYefpKOSu8cD+27ch+xBrYKfeT1vqg8JMmpJtX4WAaKn5z+YyES2O
	 OW5Vtc4gNU/261jWQ/snhzldWqDczZ2bVsoEBjTSvedRoSwyHW4FooI2UJehuTRCwFtqL
	 0ftMxastnhqE0r4RDMLklMt49W5YRC4hSEeBfnPhlu30XblXQdDZSJUi+2u/ATOxW6hKT
	 fVPRWw5UZaxMaXzkk2oaYb/n1Jn7dZcYD0nLlT/HSl1gj73hekyo3XDeTZ6zKzDYJoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKejVFaa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D02606A688;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKejVFaa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737101;
	b=uDp5bFXaYeu7Nxw7B/+LhbQq2Qoz1SfgW2KkvIz14Cos9k7uvbO/yX0zLKm0nFWNPp0O
	 nTSjk9hB2wm85seZh0nbBWxq7zo1yuqX4ZNVtmo2ZD2jmzVdgwizAVCFi7V2d4dcoy7zx
	 6DGRq1keRPqWcZAv37MG4dSPiCmLGX2kREforWy1q4xyKIh9bvQt8ByKi1v+ZZkm2THgG
	 joagZUW9OUqm4agEDiv/ZjXkpQPwRuzwDUXygz9tcI2WpiqwYqbrmLC3YDK1QJd1r+UMC
	 Ts/fqZBEcpyZ8istXGeDv5IPSnW+V1PVJQJwkSHN55RU2sIEtg6H+olGuYW+bUU62zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dD539sHCMgNkA7KP2t/rcGoGQnt3mPkasFFwY3Hpw6M=;
	b=ljFYSMweOo5LdJN45dmS0LqGPszmwXVVcGGZrChyq7eWYYtXZluZB6y/RKJvvTUI0zpQ
	 h7f7yd7ARowXMV4lhhxEEKaiEaUJo3gkwef7FSYXoSGrZGqgA2diNyNf9m9nPClOacfXO
	 S7ZYbNEBnikihKrPVNF/y2lO0NZjkxnE1jhghEjqd4kFFOX2E4BOhz9eYnRXxwNVwy1Ke
	 8S/AncNwJ0N/DnR2NXVEvijJq0DWm6b81K2bp0YpMI6mj6DNk6P7TUJ86Q1xmD13uGFGB
	 41iVhfIicatHum9YqSeCApK3f5WWvwucnipQN1zHL1mO3P+ld0chVncXFQhn898cdgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1AFC1F000E0;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737101;
	bh=dD539sHCMgNkA7KP2t/rcGoGQnt3mPkasFFwY3Hpw6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jKejVFaakXad7FfF6m2fmADf8WxqNkxw4fJfAQOWR/EWKjI4+Is60GOwdTvX20qId
	 cDMqtZmsbl6GxQBp8PSPNaOhoAEmzyG/NQjtzHHWwC94kGKq8dEh92cioULwfdeZUk
	 WO0EDjEbaUeWxzJrv4K4CIp6HdVpGlDI9kozA6J8eir0fPBqhRCfNMf+fEe1Djpf54
	 +IMELM6Xd4PCkW9+IVYIPB+HYEH9PVgdG2MTb0DUWarxXVwpgZZPg2e0ADyu6rr0bP
	 1L5X5Yy3d5TrVj5iwKlRxa4bnTAsyj9/3WLYFf1ePWl/IQQpoa4J/xP/Df6XOHqcJg
	 1FvpXUzMDFFjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C6E354E1A;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:39 +0100
Subject: [PATCH v9 07/16] ntfs: fix compressed writes past 2 GiB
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-7-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1669;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zjsSX5shwYu3AuHCCaHdGd0fl2fROXQwG/UZxU02ZVk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznmMvg9YFf1bhf3o1fuYuNbHdzqIn+WZmrvV/8qHh9
 HyPr+eedZSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiEpcYGTbp3xL2kHzWWK3C
 t0B91vf6Lb+anr18eErmRPBioWN/49sZGa5+/b7CxOhzkLiNueTs7QlXVSIZbjht7ePIPy4V/vz
 sTw4A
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
index bd8dba3f615..94c91dae88a 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1634,8 +1634,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
2.98.0


