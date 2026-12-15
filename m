Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319902;
	b=sN9dnYDyGR0oYDsRbO08IhVVJuidP3C9Ae9OSt1J1+kz9ZlRqEAfHakayEBGxi4XGRY8
	 8SJ9SnrqxLGstYLWfSCNws463ld0ZKqjV3vn1++5hX4OvjXXYWefFcI/0bxQ5PvGu6hVh
	 TkY0SLFhCAkbg55zjzomRbso1JzhsoWcqyEgEsNAUfSH3jibeW7gxaX0QcnhsuO53WSZg
	 u6GQTPSpwtObPrrKDUYEbv8maSJ0L9LPnXeuIiGhoQcZMSTbZyON1yGx2QogHZ3+U887g
	 qG/cy0rgZmhjGhRihER+c+PZzJrL77rfi55Xnhm5Sx46LuY9EKkmcNhBTH7xlsb5U0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
	b=lGEj3veRg9nYA0m3TtNRRu6e6t8Arxai6ROG0EE641dr4ytJuhSGp8tl9/UoWJsGO+EZ
	 2ET4czs/q1OBI8dLVxtDkSIwLOwAvEqhNZxsZuwaTapVeDFqr0jKiJWdcrLYUHZtmt7DA
	 RbiB0q8tTrqVY8NzL/b7zjQ0XxF5jY86gB/pxJRvFrV/U1xXpTqtGpBFtplHfyMu2sNGz
	 8NzrLh/+TZB4M5EiBQsD47W2ETskzGzRNYDx/1HPP7spB8XcA1cMawK5l+etl2T5lkrNK
	 zXS/eaGD+KcLf/tvtFqAJfEpoO1+XAQxKLPRQCfZeS7h5RxEHU1lQGmc5LJultxYnNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCXEtHVy;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA408606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA408606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCXEtHVy
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1021893eec.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319901; x=1797924701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
        b=FCXEtHVyzTZPhLuSYwV3msZ6iyTMQf1JBJJC2ZhjPBKCthyqAwSI/q0jU/gjKaDP+7
         RoPkyszJIalNyBsyFzNXoEMSkKC+oznPCN1Kpyv68YEkOBuAj4ppQsnKrg23oFeiiMbg
         vfLMz88dA7wvT4CVNxWMnEueoFCmn6s0d/swtJsbC7vbD7SCiLx3eJPB2tVwovRUOzKl
         hOwToVtAJw8cOfnNtaJvN/uGGJ70JYlcLpPEvaRKPYBB11iD0S+5MpDTTx47RW97iOYS
         i3ZtQgoqbXSFHxFzknMi3FUafe7VbOt9+VKwlZnmtrtN2bg1ctmf70rYEpyLMz2a7AJD
         8ZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319901; x=1797924701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
        b=hdRoYE7jfmbS/27Gxrlz62q9mgjq4KzUol+ZXtpoSqCNZHfBZTN2IPlwsqq24sj+Oo
         zpKajZO7udGG9p7NDL3eNjL/YbRR2RRnm7wxe3JI2x0wzOcLwfEnLwNCjXUV1eXkCO4U
         Tn/8wJoROPBx4Kna45BStYCNXhVbvzVSkuy/JTvW0DOnAQ9pFrCYp0Pg3gi3iOztW1H+
         iX001Q0DrmPy0E8w101pfxeFNI/JxYWQWCkk2k72FC5LX2z4lLXdGn/tfUdWeLszGBGP
         Rx3Hk8RAJGSqn6o9LuWy314AhmFcLF3KNl8Snni0rrstBTHrW8uf5pLMK/yEPYQco70Z
         VtHA==
X-Forwarded-Encrypted: i=1; AL+hErEuBLQUPel1tAhLmgr6khrVuUeOtyiTn/x4m5tOZ2o90ocQW6c2cmPhdPniENgH8yd4VpkqHkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYPLZhWxb6vqkUADPSz+GPNEcMZfyQeatK3UXKrrKKXmPxzNBk
	GzebhQURVSAC3x0if59exOnYY9OL1kG2FK4J0TE5F1jhDLys22dv+ZGM
X-Gm-Gg: AZFdTZeJTJLBdodGnZF0vn3R/rzKtpKi5F0I6unGvGKSL1buGHg6mCxve2fTEhpd57E
	0Atgblj8s6ccu6WPt5oh0IngHZCEYw7jw4GG/cqbU1JBb6xIUbKnNFwqSZOQr8fBMj4XnYvIpLK
	EqZVXXeYHFJFjFR1TLG/Zea9xEkkuN4cy3PCFexNDfojgOuL6yDDupDAWj+vKgpo8B07UJmli9S
	knOQtopy2J7Nv2qW+9cVEc+HH6uSVLZegklWfRHIycWaS6gsEqpp/srlZsVqcCnOdF32rOiY3Ca
	NOkwk0ytVKKnEz/LrK92aAJ5Q/PbViTptFQy1oZpP8kbpnBv88wR+0OO/jXxKMHa4s0ur4O9e8y
	Eoa9QkhN/lnbg7dmKqBGtmEK9BY2Mcdby/A8FFdZ5dUcj0Cx9S0s++4F5EnpZOv/TNf+HvcYUkw
	J+WhBJQX+5mIpBgBP8G0plFd0rm98ODgZWXTsMaL1AGns1cmYb2dya6OnMVBMozy7yF3cqzDUFl
	xSR6prqclgv5DGHb8PyjnQVVFg6zERWTTwa17mMckNbcRP4h6bI4u0GMWNfgySv+Un+UhC9q0b8
	L42UjyPIreT2eQ1mfdi3LcHIHi4hoPU7Rq0UylAR1/ip9Tva/TfLS1+pvgVBgxyvbNu0eiLwFrm
	GOS0=
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10739215eec.32.1797319901072;
        Mon, 14 Dec 2026 23:31:41 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] leds: is31fl32xx: Fix undefined register write on is31fl3293 with 22khz-pwm
Date: Tue, 15 Dec 2026 15:31:21 +0800
Message-ID: <20261215073121.565149-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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
