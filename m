Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662186;
	b=iDvL+/Rha6DzvDoTKFUxfV1AXJzTb0uniSZsf+Z9r9j1mznqgUMkI5PadcKBI1fJ7HJC
	 yKcODlKCtv3D8vyzag1F8mpNwqYWbhRc5i+nOHhu8KnIr4QrLTDixW8lrL9B8l5NLEFbd
	 8GhxlTgbr9Cv7U6RCJ/3QpoIpf3SgZoILLeodG8b2YjiZ/5mapYsS+L60Nj2G0fkLpNca
	 RmpMR1oFx7xhTVUCt1RYSGj2c3rxq62piStAI2XtnyjUqjFB5Tj2RtGw7/Yucwo0PzXOB
	 PH7pBs1mXfxyaN5ej+v1VglcBArPRpyVN84Dajhmf9cyloaaBlfiGeAc84TTpYP+ggA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662186;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=r5Qk6nubJUddtg/JkbBIRhpFceFgWXd3jvmxQm7kHXc=;
	b=ENyv1g2KpRatQ19B0s+PhayhNpA5554ufpf0Kgrn2fn4tUTCa3c60C2rU1Qb1tuJOFGa
	 AHjrYtFUIgOU2YjB3b5ptDs9YK9tcbvO/O/StQYVPFnDybWSAgv5Lw5EN0xPu1kWfdsPx
	 nZ8wqYIRX3XP9akhxf4fXBE7DjkAkRUWriJ8gAE25fYEXG+buYs/lnwWa9nxUVaq5Y948
	 BamsfjUwiJCNA+YqmxICcxTR1nMOhHHYGeAFXBY1RtAMgBxofMmf1q0ldH10fryQOgwb6
	 /43p/BkwvT4HawZjAQuZU20oioi0aHUFLnG3V5KV5DEIIL4ZG1FJ/4xQ5YdbRZja5Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=bu9meVtx;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE21606A333;
	Mon,  7 Dec 2026 16:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=bu9meVtx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796662183;
	bh=+MMDkyJ6EPaqyLqqzYdSxOtcmyBVvKs2HNQjyxNCc/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bu9meVtxXBGq5FSME6adzlypCAGholN1dk4MMplA/AJz7LHLBmlZpZibTekG1hzCZ
	 VT/7Dm7mNZDlzXRDnRxfu1KqfePdSIuA4t+FBNfmgu0VFNDG2a+1zAb9RrMT8120ym
	 fbuJ5vop8dT/FtYaw7CtLntH8pZuUsDa6FRjjKNhh9qr6vlzBv6g3YDJyZXuy/W2fa
	 RF//3dU5/5+nkPQDrk8anEFTWopHxRvDweosW8OwMKRjptwSydVbOOvlUq6Ks3SFtg
	 UVNakGyNRCZjZpBZt0CwwzH4x/M3moPo+Y+Y8ylS+QSgS2oBLhv6EyYDpNXZFlRbzz
	 B7Bdjjz2s8Uvw==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 9A52C26328;
	Mon,  7 Dec 2026 19:49:43 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 19:49:41 +0300 (MSK)
Received: from DESKTOP-D46TNHI (unknown [10.198.23.253])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jjp3m4brgzdM4;
	Mon, 07 Dec 2026 19:49:40 +0300 (MSK)
From: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 6.1 2/2] minix: avoid overflow in bitmap block count calculation
Date: Mon,  7 Dec 2026 19:49:08 +0300
Message-ID: <20261207164913.893-3-mdmitrichenko@astralinux.ru>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261207164913.893-1-mdmitrichenko@astralinux.ru>
References: <20261207164913.893-1-mdmitrichenko@astralinux.ru>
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
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/07 16:03:00
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: mdmitrichenko@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;mail.astralinux.ru:7.1.1;127.0.0.199:7.1.2;astralinux.ru:7.1.1;patch.msgid.link:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208216 [Dec 07 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/07 14:09:00 #29052452
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/07 16:03:00
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

From: Michael Bommarito <michael.bommarito@gmail.com>

commit fb3e566cafc38fe3ba35e6843a2d529a3748870c upstream.

minix_check_superblock() uses minix_blocks_needed() to verify that the
on-disk imap and zmap block counts are large enough for the advertised
inode and zone counts.

The helper currently performs DIV_ROUND_UP() in unsigned int arithmetic.
A Minix v3 image can set s_ninodes or s_zones near UINT_MAX so the
addition inside DIV_ROUND_UP() wraps to zero. That makes a zero imap/zmap
block count look valid, after which minix_fill_super() can dereference
s_imap[0] or s_zmap[0] even though no bitmap buffers were allocated.

Impact: mounting a crafted Minix v3 image whose s_ninodes or s_zones is
near UINT_MAX makes minix_check_superblock() accept a zero bitmap-block
count and minix_fill_super() dereference s_imap[0]/s_zmap[0], panicking
the kernel.

The divisor is the bitmap capacity in bits, blocksize * 8, which is
always a power of two: minix_fill_super() obtains the block size through
sb_set_blocksize(), and blk_validate_block_size() rejects any size that
is not a power of two. Use DIV_ROUND_UP_POW2(), which divides before
adding the round-up term and so cannot overflow for a power-of-two
divisor.

Fixes: 8c97a6ddc956 ("minix: Add required sanity checking to minix_check_superblock()")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Michael Bommarito <michael.bommarito@gmail.com>
Link: https://patch.msgid.link/20260618143922.3066874-1-michael.bommarito@gmail.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
---
Backport fix for CVE-2026-72369.

 fs/minix/minix.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/minix/minix.h b/fs/minix/minix.h
index 20217336802570e024dc6837c2f67742198877c6..fc612af50e607b958168b8e64e501309277eb706 100644
--- a/fs/minix/minix.h
+++ b/fs/minix/minix.h
@@ -90,7 +90,7 @@ static inline struct minix_inode_info *minix_i(struct inode *inode)
 
 static inline unsigned minix_blocks_needed(unsigned bits, unsigned blocksize)
 {
-	return DIV_ROUND_UP(bits, blocksize * 8);
+	return DIV_ROUND_UP_POW2(bits, blocksize * 8);
 }
 
 #if defined(CONFIG_MINIX_FS_NATIVE_ENDIAN) && \
-- 
2.43.0

