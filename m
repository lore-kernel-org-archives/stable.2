Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662181;
	b=jnracBmiS8//RX7UsVbH0kZLboXDRf6JRlF7lJEH5gGyFfaL/tjRCjriLiwWYrLIiDe+
	 42hLiT4Ku15diUNNG7W2vMjQwvqxnCKj5yNTTY9Eybo/YKEqRPuTitERk8d9+yTTsrATk
	 FH6I6PjPldnoAsRGBh0fzw4CLRmWa0Xmmn1hkHsfvD4jWZXhlYg3buqcgEYaAE5MKlmVa
	 +ArgB0KaPmOKkEa72Xoi81JptpOpCkgYg+bUC5usOnsrWPIC/AmbL8izo4JxhyJMRojOM
	 rbBdrqiQb7/fno282pSont5l7s8eBNqpYpcSLIgVjjO5rWKC4VGwErAGpjVYXwRMjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662181;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=BiPvhAYGj44ffbTGGe6tscF7No2H0ra3r0IsceP3ll8=;
	b=Jtn30vQ3hxq2QJBkwZWB0fv76CSGlmzHv9nKsX1oGPZLpq2II3+ORVS2gh/7gGRAKW7z
	 SzCxJ9wQP/43JhikbWao6zIDgWoRtxSruH/Tcq2BHs83pQd4LmYf5CoRa2AJAxKP26Anj
	 S3E8Lb6LlO26ERKXfQzv4xjHoZCfpIvk96tDIt8O+kbyhWVy7n3iJhKQ/xZQ07BftcxiM
	 /P7RhjjZZHffo3inyWeyQlbq4MnDXmpe8BS91hbkx+YBEaTugXEGHGCTzTNL4Qhu6KyDt
	 SF+XmuciLvg5jvTiKEYycFfP0Z0jT9G431hv2v7CWWE56oQFMXYf9WXb2XsxC4DGhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=DyG6LoVu;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E54606A322;
	Mon,  7 Dec 2026 16:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=DyG6LoVu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796662178;
	bh=G0+VigUFjhenJu79ZmFR5GWtMMinXaEIZhigW9/+cr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DyG6LoVu0dBFEBBmEUhgjc3NWIErhqAJoq88cU821Ptjml6f9bOjlCVi5O7rb63k7
	 nxtBNvJOvmRO6c/E5zeUKhq+sFrAR/WH+UKmHCwWsXEUA6e22KubXuWzg/DrQ7Dhi9
	 kJ0HVJZGVeA3zl6ZFEIpxPkPoKyMZ52ZlLoT3uUi+TRWXWCxcM6Sdz3XRy94RVlJm0
	 ZhZYzh9CvhmbJzWlHt9TRRXe8h2L8h70l6I2m0dqka1zCPFgKsImbyw2qDgUmpCu5a
	 J7XYn0V3If0h35aMfWy3SycoafcIBmuDsq8b/nknxy1NpYSHbWBDDdRANT8U2fPyf1
	 fU4fhijFWKUYQ==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id AD97E26229;
	Mon,  7 Dec 2026 19:49:38 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 19:49:36 +0300 (MSK)
Received: from DESKTOP-D46TNHI (unknown [10.198.23.253])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jjp3h1Ks5zdM2;
	Mon, 07 Dec 2026 19:49:36 +0300 (MSK)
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
Subject: [PATCH 6.1 1/2] crypto: ecdsa - Harden against integer overflows in DIV_ROUND_UP()
Date: Mon,  7 Dec 2026 19:49:07 +0300
Message-ID: <20261207164913.893-2-mdmitrichenko@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, 127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1;astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;lore.kernel.org:7.1.1, FromAlignment: s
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

From: Lukas Wunner <lukas@wunner.de>

commit b16510a530d1e6ab9683f04f8fb34f2e0f538275 upstream.

Herbert notes that DIV_ROUND_UP() may overflow unnecessarily if an ecdsa
implementation's ->key_size() callback returns an unusually large value.
Herbert instead suggests (for a division by 8):

  X / 8 + !!(X & 7)

Based on this formula, introduce a generic DIV_ROUND_UP_POW2() macro and
use it in lieu of DIV_ROUND_UP() for ->key_size() return values.

Additionally, use the macro in ecc_digits_from_bytes(), whose "nbytes"
parameter is a ->key_size() return value in some instances, or a
user-specified ASN.1 length in the case of ecdsa_get_signature_rs().

Link: https://lore.kernel.org/r/Z3iElsILmoSu6FuC@gondor.apana.org.au/
Signed-off-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Stable-dep-of: fb3e566cafc3 ("minix: avoid overflow in bitmap block count calculation")
[mdmitrichenko: Only backport DIV_ROUND_UP_POW2() in math.h. The crypto
 changes use ecc_digits_from_bytes(), ecdsa-p1363.c and ecdsa-x962.c,
 which are absent in 6.1.]
Signed-off-by: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
---
 include/linux/math.h | 12 ++++++++++++
 1 file changed, 12 insertions(+)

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

