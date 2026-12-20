Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772644;
	b=1ekCoF4iAwnsjOn+y9BtisS+jiphU9qkVCDeHXsfNCUAEvdTgH19tD2iNZexk6/mpw+w
	 w8eXDyFuUXWaiXeks5Twh/Z0wOm29dwKyRDCrE/baJgWcXOQhyqy+bapvYPX5YOhXFU9+
	 F/JXSSSXtMibA9WKXOdiD/AyGaGP4Y82XRQ6NnVtL5FGhnF8evoIujNBsxYK/cSdD+pA0
	 +2qYQImfnqo/ZBpfpCIHRatA2WQRxCBghCoq8v/9ge7kiLvWWNkZM7rDw3P7bS/tR1hAi
	 0wiFQDYRm6nN0jBV+tqgD8QV5yF+YeMRj2grw1KZZL+HObt0l7G5kzgpYdIOcNEyHMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772644;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LUGByErlh3QxDgHkNioFTXZx4szM2HtUW/o9vci+3+w=;
	b=iOFVxzi9N3VEfZ5VS4xEw/R6XSDTlIQF+qA71vfh/afk14dxZHDvnmG3MFCS+hhojMRo
	 EHKIpgo2je6JSBO/abJzAFJRw0kwg0kaGN82wrnvL8dZsvP4+bo43678F2gk4MAJjTiWr
	 hSpPZq09USb3rYRBIWMUGm+/z2PETfPLO+apwvG9Jx6jXQf+iLJn/u5NIaxP6zUiy48KW
	 i2+XsPlHIlk8Fho92+AGrAUBIKHjwy60uJfeyweNOmC4/tsZENQcliHZAXBV+Fka1sBQ6
	 Fp8yPaDaTFn+25iR1DcFuKHtNeXtUMBJWE765Ys5c+Se6nqHc5F/HB7PYj/RuTV2Qxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bmN2NrJY;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4976C606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 13:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4976C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bmN2NrJY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=LU
	GByErlh3QxDgHkNioFTXZx4szM2HtUW/o9vci+3+w=; b=bmN2NrJYSvsqsfVEuJ
	SdRXP5AUfD21g+GtdjB2e//1HYpJSImzn1GyqzS1gSAUqYJ7e3I+3VHPn7Hd4TDx
	h0D2POKRYFQ5OkFJ9PpcowUuXujxDpDx8BEEOnfMJ+Tl0H3M6lOF+eMnzLEaMBvW
	EA4AHzpD19ivF+/ARx0xQCa9Y=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXH4VN1Sdr2WyBQQ--.59550S2;
	Sun, 20 Dec 2026 21:17:01 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: stable@vger.kernel.org
Cc: Bastian Germann <bage@debian.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 7.3.y] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Sun, 20 Dec 2026 21:16:53 +0800
Message-ID: <20261220131653.2498068-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wDXH4VN1Sdr2WyBQQ--.59550S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyfJF1UXFy3Zw4ruw4DArb_yoW8ur45pF
	s8Jr4rAr9Ygr45Gr4UZrWxZF1Fva15KFW7GFW8C348uw43XrW3try5K3WYqrWUArWkuayY
	vF47JF1xZFyvyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UqAp5UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7g4tYWsn1U6C9AAA3N

commit 586a87701101ba11477c8b5cdc1528413318ab77 upstream.

__fwnode_reset_control_get() honours RESET_CONTROL_FLAGS_BIT_OPTIONAL by
returning NULL when the requested reset is not described in the device
tree.  The reset-gpio fallback breaks this: when
__reset_add_reset_gpio_device() fails with -ENOENT, the error is returned
even for an optional reset.

This is reachable on Allwinner SoCs, whose pinctrl uses three-cell GPIO
specifiers.  The reset-gpio fallback only supports two cells, so it
returns -ENOENT and a consumer asking for an optional reset fails to
probe instead of falling back to its own GPIO handling.  mmc-pwrseq-simple
on the Anbernic RG35XX family hits this: its wifi_pwrseq node has
reset-gpios but no resets, so the SDIO WiFi adapter never probes.

Return NULL only for -ENOENT when the reset was requested as optional.
A reset that is described but cannot be used is still an error, so
-EPROBE_DEFER and all other failures are propagated.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Reported-by: Bastian Germann <bage@debian.org>
---
This applies to 7.3.y.  6.12.y is not affected: the bug was exposed by
73bf4b7381f7 ("mmc: pwrseq_simple: add support for one reset control") in
v6.13.

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 4a58272..6a9c318 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1216,7 +1216,17 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		ret = __reset_add_reset_gpio_device(fwnode, &args);
 		if (ret) {
 			fwnode_handle_put(args.fwnode);
-			return ERR_PTR(ret);
+
+			/*
+			 * The GPIO provider may just not be available yet, so
+			 * EPROBE_DEFER must always be propagated. Any other
+			 * failure means that the fallback cannot be used,
+			 * which is not an error for an optional reset.
+			 */
+			if (ret == -EPROBE_DEFER || !optional)
+				return ERR_PTR(ret);
+
+			return NULL;
 		}
 	}
 

-- 
2.56.1

