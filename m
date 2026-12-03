Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280418;
	b=mA3Jc66BB+GlLDKReJpHF47X39gd3zu77K/gkOjtePO8pB0L6oMVc3nKx7oAWo9kxXtU
	 7zpSKUUhBRf4L/rS8vq5faoIc/E7oratn+wwoHlX80FyiZfUsvkOkwEopz7S80QtcCBHF
	 PgwgqA1tm0kPbmDLPRcIbx1Or4EL92HUNFMWdkje5m5Ae9Q8JvR24Ivv5NA+VhBnJFgPT
	 6WL7TyvIZw4NWmg8rswgt1ubvLGEtEp8WfXjEm/z25aYIPSSJMJ2qtTB4zQW7ZTVKkRsL
	 yPJ4QVHSGdYJMK9B39cGYDQqeZVuqthBtieg2dSum9DBkzQPN7mzI51IgCxfpnOW7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
	b=YQQ+AFRp2snazowLVS5w2z0cBoTtS00FOmUS31xbf4RrPIU4b/IWUPowXEsT7ElTR7xM
	 S9UUZVJBtcp3rTjvPvg7ZLPC0FT+xVTrNIjVc26ssxUcIN2/l0wpUE/vyR7bauwMG8/YI
	 n1hb5brdmDJ+DvUugRQdghkjFcqgk2r+0nR+r6vGDuvExexzn4lhzgi+rpdAeXEGRhhd7
	 yoy0di/UojGAxOrC66QcNkxpnfPv50LSCD9zo8O6Z/EkVCeuEtSbfMsfDoRdv/4WUX+Mv
	 gdlNLN6fKVbEp/TLpwP5iJNfvpGpWNScRW1ZJsaWMdc84fh2Hs1YxZxRTYcrs6QacqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEQlHGb1;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6351606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6351606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEQlHGb1
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded3aee68bso337580a12.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280417; x=1796885217; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
        b=YEQlHGb18SVOdbsYxpkfM4MVB34GlvV62D4x1Kh6098/CClm7LuooypZhjvX9BeDA0
         oL/pV+JHqPm6G5Iwo3eOQLEM01oynE2etBJGEClS1BXV9cZYsvUDnmq5PY091ZEzbqc9
         nPT5cfvIreSrx2b5omgBsSrorNvhsNxVfUw59cyNhsztGwndp+8JkAloJ73CbE+J/8sB
         HdN2zXcKQCGwk+V62O/Q0qTLsXuy70+YEjB7OMzaKYBKwLudHfHLgwCsS2SolcxbGyqT
         wkF+XZ5071JADT2NWm6i62BIr+H4EX8cfEqBgtvQ8umqcbKoaXStPYarDy6WjUwqj+nM
         R6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280417; x=1796885217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
        b=vR4sJuEQ4jrtR1xBxCpizTtnyz3Dz2aUtOCjaCd+QCJttl9Mjw3r0G/4w4ZNX/TpnW
         WeyNkUXecuBK/aGME4klh2mCWSing9BgAWpKAYE5AjEiDOOtfY8dmI3UuulPDwj2YxXh
         Ei8c6EHRFB/hXd5WF60TmW413scBhkPAhVO05/gPyv2u1n5skW9LcMo9kNoTuDhWCZSL
         NVulnIAmL289gKaQvTt9+l/DSAZM7GS8TYLJfm7n+1QzZyM2zlFyzVxWlSNTtBl2/805
         0crAXlsCBs9TgP6yjtJFMyItU3iZFayZ0igVfL5rQRmZqfsv1Qggz+pw/hPMaVirMxNs
         EN+Q==
X-Forwarded-Encrypted: i=1; AL+hErGF+oPVDI5x2cmtG9yXydsWdNysGE33R+Y43mLv2WFgC0wOOr1g9zIyA/apCA4HIkHI+3cKaPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z80em5/eABYz/J+Dr15+fjFU+vWYhgv+bAy1ycmarfas3e6k25+
	Nk+92CRMfmLRSva0/BRoVU72AfahVMxtPnkIocRr2UnDiDnITQkA6GgC
X-Gm-Gg: AZFdTZfZi80UgaXLVM2irqjYRbQRFyOf9dWVlqZw5YOEQz9EpkS+Vmmf0dv4BeLAxYS
	Gxasf7dQKK20x7VklOzu/19wxVSXDBX+ft/NcNd5YeyzjKROTTBqjs7BS/A1Zo5EO3ZH0gufyLo
	JggUeE/4rQ6PHHlqznaigbPA/k+y6aD42LxBmA9Xg/nyJ/CHUwkozxDJGkHdowF1GLoL/K9VNPr
	beHC0dBZHCmZByNt/H2DFBNu3A41yMojTyMmDHMjqQHLrSRikGBusnqw5suaNKCTa9ksr3sULH/
	jterVHXXHziBpgMl32FYh0d7hqzMmHZQAre8h6iElmjBgLzYn8sniy4begdTtlNVNWetS6i/0gd
	RIPxh2iVLZ14LuAdRfQiDNQDXVmfyaGRUbK1wVyvSLNI15dmXkOV+fY9ZjsWDNxnt25RR75rO8b
	9gQYhgkJtpmFTJp/6y2h2fUm7ecfMkVZ2PfCtNUqGBBfG72mMR+R505QE2PKje+OgAutD9UJO2K
	8VcX7knwSOiB3FlAehbH3ilFRO9H0N+I/j7WddBG6RlQL4CkR1/0gWgjFnyKkT8yn5tuVp96dLV
	NqxfbC9wbr4h++WZrxUx+dujBFtrDok/U8MY0G2ljs8ArMciTf4hQWknALkVuL+5/pJXS8fTHwH
	YuUaUDuePCkJQJBbF
X-Received: by 2002:a17:90b:4fc6:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b5cb6ee7a7mr730090a91.26.1796280416878;
        Wed, 02 Dec 2026 22:46:56 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:56 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:49 -0800
Subject: [PATCH 4/6] gpio: twl6040: Fix firmware node reference count
 underflow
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-4-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

gpo_twl6040_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent. This avoids
mutating the registered platform device during probe, preventing
re-probe reference leaks and platform_device_set_fwnode() warnings on
software or secondary nodes while remaining backportable to older stable
kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-twl6040.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-twl6040.c b/drivers/gpio/gpio-twl6040.c
index 4ec9bcd40439..5d64d03344ff 100644
--- a/drivers/gpio/gpio-twl6040.c
+++ b/drivers/gpio/gpio-twl6040.c
@@ -81,8 +81,6 @@ static int gpo_twl6040_probe(struct platform_device *pdev)
 	struct twl6040 *twl6040 = dev_get_drvdata(twl6040_core_dev);
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	twl6040gpo_chip.base = -1;
 
 	if (twl6040_get_revid(twl6040) < TWL6041_REV_ES2_0)
@@ -91,6 +89,7 @@ static int gpo_twl6040_probe(struct platform_device *pdev)
 		twl6040gpo_chip.ngpio = 1; /* twl6041 have 1 GPO */
 
 	twl6040gpo_chip.parent = &pdev->dev;
+	twl6040gpo_chip.fwnode = dev_fwnode(twl6040_core_dev);
 
 	ret = devm_gpiochip_add_data(&pdev->dev, &twl6040gpo_chip, twl6040);
 	if (ret < 0) {

-- 
2.56.1.915.g69d5ec7298-goog

