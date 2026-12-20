Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772656;
	b=BB1le99u9t22kzKQ79p2H6K5uHGJPzTIgSGe/eo9nXgj9UkieHvfeCb6GdFRbvZymhjT
	 +3eOrd3ldNvF+rFgIgzMG3DL2cXhRJtoxRvryVRgUxbsR/hoLfvN0KpaZak6aJpq0bnbh
	 ckFr8zMfR/um1nyghg/BQBDWCMXnbE/+6PIITog7lS67yOr3UAJXyAouvBfQOAkUKnYdx
	 4dATHazg5CuREyHwr58uoFSzoBREnP/8Ar5jd0j1asfm3SPVMdoV1ujMXqisYPrNEMi/V
	 iQShclX8QkVXv44m09evoxAQlspYQ77gGIipR5kv0jUeeubN9Q11pdcIQTRZ+xGCIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772656;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=vjt+NRCAF2x3l7B3FpvqBqVBpg5Jf8ds9uYnnupPiGQ=;
	b=vn1HoXq5dIFbSoCkWWn34Ob7B+FHhllCHYa6fcZ2VWA+7bk3FlOtMlYNSjEoyh03Cug/
	 XGD/9R3NZl5AhuLCOxlsUZk3+AyMFfRHx9rzHWP2tmkOCIgWxFFIGjR4FHSZUkAP6l/P8
	 oIS/E1qzGCRbpVTvJNu/clIABK8YdUI2Yd4iBcVKtcS+vyrmF4eswZjUyxaC+vnOillcL
	 4E6IH7xVoFrADBRe0NkrX+ikzk6ywUztNdjEJcTKJ7Lq3eSJtRTbG9lK5KhtEXKp+Q4dY
	 00OTR/6sitd4Bu1RVnMKX3/CV7J/0xvHa2j5O/SMsJodwVfQaTX86PHlMBg3nSFmUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hh8e3sf3;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4952606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 13:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4952606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hh8e3sf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vj
	t+NRCAF2x3l7B3FpvqBqVBpg5Jf8ds9uYnnupPiGQ=; b=hh8e3sf3PS8S2MNDU7
	dhiFXSbqa1rqRuSfHIc0tziW5KKg6BtJ3t9mLhgfTSI91n4cnCU8iKGOQWy8cuJT
	GM3vHMkC7bD6vjUjD94KtP/xsi33oU+u3eWd3FiRS245efvWAh3M317HEXKFOU4l
	NHI0xk/EwqeVQ2MwTPGI8IE7Y=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3HxdW1SdrgGMwQA--.8691S2;
	Sun, 20 Dec 2026 21:17:10 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: stable@vger.kernel.org
Cc: Bastian Germann <bage@debian.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 6.18.y] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Sun, 20 Dec 2026 21:17:02 +0800
Message-ID: <20261220131702.2498160-1-hsyysy@163.com>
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
X-CM-TRANSID:_____wD3HxdW1SdrgGMwQA--.8691S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyfJF1UXFy3Zw4ruw4DArb_yoW8uw1UpF
	s8Jr4rAFZ5Wrs8Cr4UZ3yxZFWFva1rKr4UGrW8Ca48uw43XrW5try5K3WYqr4DArW8uayY
	vF47JF1xZFyvyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDHUgUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hYvY2sn1VaD0AAA3o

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
This applies to 6.18.y.  6.18.y uses __of_reset_control_get() with
of_phandle_args instead of the fwnode version, so the hunk is adapted.
6.12.y is not affected: the bug was exposed by 73bf4b7381f7 ("mmc:
pwrseq_simple: add support for one reset control") in v6.13.

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 22f67fc..6264367 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1044,7 +1044,16 @@ __of_reset_control_get(struct device_node *node, const char *id, int index,
 
 		ret = __reset_add_reset_gpio_device(&args);
 		if (ret) {
-			rstc = ERR_PTR(ret);
+			/*
+			 * The GPIO provider may just not be available yet, so
+			 * EPROBE_DEFER must always be propagated. Any other
+			 * failure means that the fallback cannot be used,
+			 * which is not an error for an optional reset.
+			 */
+			if (ret == -EPROBE_DEFER || !optional)
+				rstc = ERR_PTR(ret);
+			else
+				rstc = NULL;
 			goto out_put;
 		}
 	}

-- 
2.56.1

