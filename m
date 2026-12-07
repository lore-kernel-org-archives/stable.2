Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679732;
	b=f/wXWUvYjoVs2QVst7xEPGEmTvG2f0rIymhsEhpwqjaJin+7Ru8W49k0oO5kLnzVScdJ
	 7nfFsavis6Rs2d6iuDtW7uwhGnOU9ZmLSHiUEgJHF7KXeSoMAoZyfSY+i0+1/u0chP2rA
	 ugtDFcRUt5bhI9ycXgUCRuFcvjHTFRwDEolVatSrK6uhaj1yveVFjnrsO4zgy0UOIk0bt
	 /CxrswZFrHkOID8ENcJtvB7mFDkRvsS2TWo4dLmy1pDl0AtHWiieD+yvQoV1OSl1JlOQ+
	 /XqiE0OPZxCnpnZCUIwkWNIVJQI9ADmtMLe96lSu51GU9iWCal5WPZaplt0+LLos7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
	b=R0PPPhvG9nnA13hpSo045pwwg5P4VSzqCq4hiBsYBdQ2I20/SlkIoXxznTJ7Y3E7sBc6
	 NRGZlfJbSdF6HFgeKcjK8WXjXT/XymuR07Rp96MIaFWwS8D28uI54GhGtR0KsDJpuIO/o
	 GTxDkUVSxC7Sagn/QDNFf3YJSfCENx1uu1m84od5eZoqxGOaYpurTIjtmTIrfqiqd/6lE
	 JfAzojaqDZ77t8H5Id3gXD800DDvnk/QybvZ7dMgpgvbQAakQMMwvkQwnTDh4gCbuCoHk
	 5+sR+KayYpTOdkEN+8LRyfambmkj/vYHl5MSi2WdGF/Krs4cls9TdNCSdJSOXEW3jsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJlcf1ur;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32754606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32754606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJlcf1ur
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so26870005e9.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679730; x=1797284530; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=NJlcf1urInezxL6lICZgeGu9a5CEKEbXbR05eF6ZyBnqkhQNKZJDyRDwMY3VC1z8Ug
         tWe5NP/MMa6jpapfw2P9a7tcQ2Bik4l8bE17qGYbj1eiL9oHkWSNj+aa4OZKfseepH5F
         i3jwOWqlirBotd5/Y0Va2QrK2X5VFdC8Qa8xPi18btcifrVxuNenFOdKvF5n+GtaEsip
         EvmgFMWIgAT7wWknv5Ibo6vc+I0/4EETGLuq5h3FQNGIdSrJKcPvi7ZRHofD4LupyFT+
         AbARdabN4U6UpklO8yxV2veyv2Bu+3uXjXMEovMX4QAHI2Fb3qO+cJAXjO13Txa8rXS/
         cQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679730; x=1797284530;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=kFbq8nZHHDzHJbues6Ail+daxCDpeA0mi+KckGKPArxVTJ6+Vwq3ricipY+/nhODJZ
         PomNxRFi9Mu9bZQSf1raiEXe6MrlZSNJGP6Ldz4KHxU0fQk9YrnsnFxDnhO9KuZ88A5O
         LEs98gWbXrNMIXhgQHwavLN6KmOE0orz2LohJhV5gaz6+x+iRbVkV8bP5vqdoU3T0qWN
         JOj9BBqUpx5PCMo0hCYy+2qtogPuscDZWn0rXlZELXE2sVE8dG2uyr5n3vunwKg4Fabw
         WqMwTw7pXzmFmqA7VQOOeD/VvrbbtJj5E4zfdrCd60ik6gKLigtxelYBxhz2eG4rcIIg
         uLeQ==
X-Forwarded-Encrypted: i=1; AL+hErHjfjU25L/ZkMKikv+wPeCJ7k0goF4WpoZk8jF8j44o/vYG/RO7T2U1O2yup7lwBcayH1LTmeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z94di9lkZxmEj4ed2fdS3y7xONsQzBp4HZeBDmKo7cF86ufma7c
	uxvd67VE/IDRs/2ZD+2uLYo9vnf6ZT+UdzNRFVvrIpjXE/GrWvi9vVRX
X-Gm-Gg: AZFdTZeD+R7llsmcVmYgmXArG9NnYAYrpXo7cRRCDKGat0LeJtRLKzG3LhAcRmzOB45
	L8vUuJPgRKWdldbrzvV3nPxDPAuQmJwzM6tkDQ7/9cASqk0g+zRiEy6R+YwIuORgQxx1fo6eE4L
	WqBV/MQAibKz0n7S/hfj9dOOKmoA67gQ6/FepIwoIu6t4klodQNMK/BJ0an6aZH/1jsoIf/2f/u
	4I1xScwjGU39+LGPzvZg0p9osunqDgAdwxzdUM3ovrAhCBwH/D9v4tgSMiN+EBPgZB6TbCUVam+
	mScAU59LLeZEJL54rzdq8h7d3atW40RFIzXGVb593BckNp9ejZyJXSqeniu6SOMjh9IUO/RXcw1
	tYC0yn/XubIy73Ntf5+E7Ay20CY2s7qeFXkqcFJbVmuwc2ObN3fCZxkfZ9w+2UWyMvG/CKYeJ3h
	UsDba3In8LDjRlAl2PxZ0r60OcgiFgP/BCyxBFiVXpfMCXFAjAjsK2aNdEnZi1XuTIfhvj1gTiF
	hhkgPL1O6Xa9L//KP0SS5higdy8AtG/UoM9/6T+QVcExYhLBSfOb1F21oiyuRX6XU0ssPap0FWT
	wZLEEJkpJyR1vLlmzHMm6I+H0AGLkRdOk2220LdMxjwSb9PN/FIDJ9B/v8FBN5Fk1+vzjM7J
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr247441775e9.17.1796679730368;
        Mon, 07 Dec 2026 13:42:10 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm19507385e9.10.2026.12.07.13.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:42:09 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:42:04 +0300
Subject: [PATCH] clk: mediatek: Fix memory leak in mtk_clk_register_mux()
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
Message-Id: <20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eScbN3cEiAurdDNSU3M1rVMNDAyMjAwtTA3NVACaisoSk3LrAA
 bGR0L4ReXJmWlJpeAzFGqrQUAKKOZ3HQAAAA=
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

