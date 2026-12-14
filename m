Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255933;
	b=touc46WwBcTwcQk9aVNrndeUZqjvL3Qe6t4lrTeYUSAO7Twg6FEAUFru8m68bWrNLoth
	 hmx+UAmyKWZF6eX793GJZ6Tqi4JvW+jKxCqA1Y2602CGBWBY4HDieXJ3ya9dDKP4CCKh7
	 iddncenKIVM0AXyvSh/R8jU4FVbldwX1aqI6LYE1sbXCjxzndJWqJonirHaYQAP8mbbeB
	 3cVi2oGP7EvMDF4gaoDBIVD74TCOUtjSRZag61IGUAzOrk173lhdmryBFXDm6vF2O/A6+
	 Qi9VyaLiWmdaLjpyU0UM/PzP1J+s4Muh+Ry9Q36/YR9oTgjmOHknQyZrDNjdjyLBpEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255933;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=zUJdTHX9rr25adet0Y2mxcA/nlDzF7j7vb0wOdFqwGo=;
	b=tf9BqM/Lc+LmkKzLfxDV29OSLSNto1vVP3iLbH5dZ73n/hOacq1d7Bw5d1l8NqmODJCr
	 wwTG8MSv6hLBVaDevVMkg56O05T7Fo2qiJ35Eci9QJkPTdh9NDCMZHhv9lpdh7bFOmqgC
	 /aCv3pi5bO6q9zoxpuh5VJuWm2Gx6r7FB5BINAkxLFj9iN/j63ZL1TqMeqf8bsABDtoBW
	 8d2G83iRj+cPXpcaIKSzAE8yQWNr+7Ov488siyzEKf6p4r4cu/vTKqJ1mMJQPRLkS1bb0
	 Xj6kJ0SLlv51G1YEy73Q8oeog45xPG/Re3+G5SciV0VEgjKI4VafjgC12sSvWbUDMOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=K+jJrdAS;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3003606A31D;
	Mon, 14 Dec 2026 13:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3003606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=K+jJrdAS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1797255921;
	bh=s6sUCvPcSUBLc14I8PZ5u09SCQYle4AZwAvzoQ4sj+Y=;
	h=From:To:Cc:Subject:Date:From;
	b=K+jJrdASdoAr/CVNQIAMP0utospTS6mxJ6pthATF/ncG+4l7YoFh1DE5Pjay3OE0f
	 2zGhSW1nae3htduA0a4KOtyKL6G+2FQJ4cieUb9xYiQ2Ii3/FhQOXP/pilf21i6u74
	 GQqcI5FWPWpLQETXLRqYOafIUn+TFwLU4SgBA3Kq/fqoRRIJPmV/974ibPcqZ1Dsif
	 JCrXnrN+I/8oDoNn3ZmA9/CtaAVkdy3idtEq6owH3Ft4+i0xlnc2+v7NhkOL4nkcaC
	 AJqpokk0yeczvhe3qw0HIf4QpEOxUVdMDVbBkn6u7ssiIwD6YGK5lFbg+iUvw3rvSc
	 /9Y4jEn4+xfdA==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 70C7C2600E;
	Mon, 14 Dec 2026 16:45:21 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:45:18 +0300 (MSK)
Received: from DESKTOP-D46TNHI (unknown [10.198.50.191])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jp1dp2863z1T6M;
	Mon, 14 Dec 2026 16:45:18 +0300 (MSK)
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
Subject: [PATCH 6.1 v2] minix: avoid overflow in bitmap block count calculation
Date: Mon, 14 Dec 2026 16:44:53 +0300
Message-ID: <20261214134454.1373-1-mdmitrichenko@astralinux.ru>
X-Mailer: git-send-email 2.54.0.windows.1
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
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/14 09:29:00
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: mdmitrichenko@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 138 0.3.138 1cb7477389d6c54661f6462440612b22bd165dc4, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, mail.astralinux.ru:7.1.1;patch.msgid.link:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;lore.kernel.org:7.1.1;astralinux.ru:7.1.1, {Tracking_test_seen_ips_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208403 [Dec 14 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/14 02:56:00 #29104564
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/14 09:29:00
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
[mdmitrichenko: Include DIV_ROUND_UP_POW2() from b16510a530d1
 in include/linux/math.h as part of this backport, since the
 helper is missing in 6.1.]
Signed-off-by: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
---
Backport fix for CVE-2026-72369.

v2: Include DIV_ROUND_UP_POW2() in this patch as a backport
adaptation instead of carrying a separate prerequisite patch.
The resulting code is unchanged from v1.

Link to v1: https://lore.kernel.org/all/20261207164913.893-1-mdmitrichenko@astralinux.ru/

Build-tested only, on v6.1.195 for x86_64 and i386.

 fs/minix/minix.h     |  2 +-
 include/linux/math.h | 12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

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
diff --git a/include/linux/math.h b/include/linux/math.h
index 439b8f0b9ebd3201b48cfe82c134e379d398dc3d..a0f943e145eb41a207ab1b6696863e34dbb6c9e0 100644
--- a/include/linux/math.h
+++ b/include/linux/math.h
@@ -34,6 +34,18 @@
  */
 #define round_down(x, y) ((x) & ~__round_mask(x, y))
 
+/**
+ * DIV_ROUND_UP_POW2 - divide and round up
+ * @n: numerator
+ * @d: denominator (must be a power of 2)
+ *
+ * Divides @n by @d and rounds up to next multiple of @d (which must be a power
+ * of 2). Avoids integer overflows that may occur with __KERNEL_DIV_ROUND_UP().
+ * Performance is roughly equivalent to __KERNEL_DIV_ROUND_UP().
+ */
+#define DIV_ROUND_UP_POW2(n, d) \
+	((n) / (d) + !!((n) & ((d) - 1)))
+
 #define DIV_ROUND_UP __KERNEL_DIV_ROUND_UP
 
 #define DIV_ROUND_DOWN_ULL(ll, d) \
-- 
2.43.0

