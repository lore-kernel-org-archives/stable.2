Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676006;
	b=X6WaZW+PUIXDZyS4l8GvLPmHgu86IVqYngSOkGnV24dIRPM90JG2dPtK28b9DCudkt3k
	 UvXpEOFGt9Z91nRD1zc53SF2qENyEQ7IZIkM8lMC2bEFSxTQsI8+0h/ieoPc89SS2WZf9
	 2WjUTzZqmuS5RJ7nPwNjo5SFiGu29/knBDlBkLay4wfECfOLWEonyj2+GZqIsLPTOatKg
	 haDWzwP+Niy4mgZY0Dne4pIwz4zHtxalv1ZFZyMhkQAMTu9uWm1DEdr+2675uflsD4KaP
	 pq+N6jqtDhJh1ExDCG/+TitV8yDWTO+FesFM7yUHQ7b/lNKUZTy/CDi1ns1BexMEjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
	b=FwJlOGKEG+VTtCE9qRK4Krr92ymrwuYozSs8rq5uIJEfTbPKk006k2oJu6pHEf01LkkS
	 61VApNfItiM44ZYR9dwLrV6oo7SDQceSf4WUfHY7176y13dOCjS7Ud3qTv76MUWVar1rb
	 D6JTUShjLY0EzhdbeFkz74vxTIEYdMpBlP9aJFQZ/ZKlE1PrGALOmt1xrl2Gck6hawVCk
	 6YdWxXkf8YuiGRn3TkgyOMjTke+tN8wpWIgKAjog6k0emL4THprtBBxVaFHMAStPnSbZv
	 ZWS8imjMnFimnFdBeCVMvDAivgjQsGn/wdedeE2JuNgswFzBm6lnAAQAhcrzHAkwHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO1eBE+d;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD03606A33D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD03606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO1eBE+d
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so106800a91.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676005; x=1798280805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
        b=MO1eBE+dYssR1tQVPGpqFIaEhDnu2pnFbDhmaxlbysNg8Sq4NTRDCgTprVt6RoChP+
         GD/IatKTddY3bknARguWHFBQ9t2kq86CiWZ7EHyizUI3YQ1m8CHloQ4eoiTZ1imuL5Oi
         sPP6S2cq6xSEJL8NX88nM4zRYRkriIQpGZbyQXVB2ZCI72fIEDF3y1uDeCq2Yqq/1coX
         kxosfOI2dFtcZ1rKhFX8pGtIBcOGNUaKvR6rhuWF3JEzwF328R5awMVwcQoh3YnqgCko
         XHbBsmN72rwDZZPkW0EZHmJhdst/lz5huvk422dpcppEfOYKYxcR77IE1tztzhTNNrBp
         Puug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676005; x=1798280805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
        b=kHpyoMjR/MUF88en68l4/dn+oPKncotiAgxH+T0nlVboq1sy3OmKOIUAym0Zzb1oRy
         TrRTAahgXLMoH3Da3x6SGhxYUzkAj4cSCb3Fnnm2aLtjg0erV4R1vMR6UqDS+2YkqmqX
         uQOyN4DGK6e8/kQCYTVH18Pb9yufQOmLL3Lqm39wnnyjh9SGhsrc1HgOrYyTjRln3w9e
         k1BbbYH12SqehjzCIeeODbjr7r+8r1uK1QqNlFGsTuKL22XSXgE1yMQ7tflPXY3Fo17r
         Sa3B4oxZoZ4Ptnmo8bUi9uAotS7aQvK/nVoXPsqYlwRr5ZvutrJj4gJ6XsluxvqsDjOx
         DWNw==
X-Forwarded-Encrypted: i=1; AL+hErHt6bievEbh+A6DPhxV0GuxrkdU6jAZBQ7KBTxZ4X4/sVHkzQgASftYhf6n4z1KMcR08ltWwIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1dgoB0QVZwTc8iQXL7WLmccM/RZSWvIvIZh+ofhneJrNN/Qqt
	bKnY+HetfWerHocrHTS0kILN5hsbLpJTd3m28iMZzb7f1ijrmvF9k1aZQTFq7Ryn9E3q1Q==
X-Gm-Gg: AZFdTZetd8vNaxBXTJM3mjoJ9a5RUGOkNS1xJr98H1z6xkWlKxzgp+QHUTXu78IPP7Z
	VOXTGZKmWPcWNYsww7PjUAHItSB1vr/ZY4K8C5n8pr64hlM4MYZf8Fuq2gdkSETKJ9jso1/aiND
	bdJ8HrbN8BQayH4lUCiBD6syu6YOqcIR7SCot1H1JquhaaelCHov19oM5e2AFyXEjyCOy3FDFfV
	vPjsNrMhqLJaiuzoX5+hnhJ5+P/VJ56JEwoJ9vzWrVvP6AgImFdBUltzg4Td7QsYsB0g1QxzWVH
	GSDNbgZLTRnLo4KN4nCejNJ6kVMjZd7r4O0PMSx5eqdN//eS55+2VduKrXPfKwJNFC7+PKJpLA0
	3XvqhsffZSQW2P1oPC69PXkfyPTYk4VoVJFErGpydG4mdb/yL9Cvmpl3uxgAcQxyLECN1nIbtOG
	OSnLE/drakQLvnlx9S6N+RYsB7h1ifm60ghtTh0HYIMagNUPivF+4ZztciAff2BPCqJ94gTG6v5
	4vnjZVIPxrxHVz6D83ADm/yQX/nVzwzUl9Zw6JRVxrBAm+mmhwf98KEjE9zp5xGZeUNA4fVCz0D
	zt8/J2DsH3H/6YL4s2xUVf9+w1lmIorO7V7k6grnaUW31jcf4Pf65F6MjpZVbSXP/rvjS/mllj2
	wPeh1V4zWl4lNcTiFZkVS/r8V35LwPYeGGwdLe7y3Vblkh/b69wLpxY6IhBSjyK+nJ1rVd3o9Tc
	Q=
X-Received: by 2002:a17:90b:3c8e:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b9b424852bmr1059139a91.45.1797676005036;
        Sat, 19 Dec 2026 02:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] leds: is31fl32xx: Fix undefined register write on is31fl3293 with 22khz-pwm
Date: Sat, 19 Dec 2026 18:26:30 +0800
Message-ID: <20261219102632.120327-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

is31fl3293_cdef left output_frequency_setting_reg uninitialized, so it
became 0x00 instead of IS31FL32XX_REG_NONE (0xFF). With issi,22khz-pwm in
the device tree, is31fl32xx_parse_dt() passed the REG_NONE check and wrote
the 22 kHz setting to undefined register 0x00.

Set output_frequency_setting_reg to IS31FL32XX_REG_NONE until output
frequency adjustment is implemented for this chip.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index a07f853c3b0f..934028925cbb 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -555,6 +555,8 @@ static const struct is31fl32xx_chipdef is31fl3293_cdef = {
 	.pwm_update_value			= 0xc5,
 	.global_control_reg			= IS31FL32XX_REG_NONE,
 	.reset_reg				= IS31FL32XX_REG_NONE,
+	/* Output frequency adjustment is not implemented for IS31FL3293 yet */
+	.output_frequency_setting_reg		= IS31FL32XX_REG_NONE,
 	.pwm_register_base			= 0x19,
 	.led_control_register_base		= IS31FL32XX_REG_NONE,
 	.brightness_steps			= 4096,
-- 
2.56.1

