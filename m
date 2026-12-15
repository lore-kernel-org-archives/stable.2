Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319897;
	b=1TfizXPFOG1R9BNxEOixdJz8S2WLWOnh31NvNXr7WzftR4SaJLB6WXzg4lkPoBAn9Cik
	 WygeG5Q9hLmclI6IFqn+MQ+sQPKGOymOZRIvjPRZkclUZq05eub2JpBe8HnYy1EFRnEN5
	 +PKKELdIoMnH2yacogPomMGuSheAOm3BsL6xPdknB6ATTHZYEa6UBERoJJ7BdzrOyVJ0v
	 jX7aImZ7huAIXaXf5ju7zOT2NqJRlqwkNS+4kRe6CNPyt5HU3gDnHn7S/EX1KeWrQrcuI
	 EAUmdrBOW2KUyChGtLgZ5JsPH1zMjcxmG0bMMPHsHN32etI1j5h7/b4aQxfR0ElwV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
	b=Ss0t9MJJ2MPJjTIkjlty4AJtQzdqyCYOrrsDAzs1PBGm2OtW38YHHpzwe8wZwxXq8ljs
	 kJqIXkhp6mfSeGpISiQUU2SFrfeZcHe319YFn9xD0Uj/huNqV6EMJUlAxyZYoNHS7MAT9
	 ah9d2W8fnkyX4/1UASznOFBeXhzvinoQkEij5AtCx5vuSx0SkUK90IId5ILidt/KWHS1J
	 Ab2KV/5A0Jzm1lWfGm1P5k6yPAEz4gIJy6CS/WcVUAKtyCeWFUdtw4Lq3AjGpN4srti9Y
	 Jefl9Ya835NXK2CCpPjd+4TUN/Mnkazl/s5wsRWOQMUiAEYCgr8rtLY9tVbuVc/RGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcsUZj22;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9431E606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9431E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TcsUZj22
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso787800eec.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319897; x=1797924697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
        b=TcsUZj22cnpPYg7Afz5Q361qn+p3HCmiRHdKRAyTHNqNlpSk8H9FbAPER4z0Zr22zh
         qAr0s28xGt8cHLxxJgeyOGw2fNThg9UnHpb8LF0kV2ieL1Z/y3unlNAwKnhK3dzqzi8M
         CmNR3bBl3da56Jo+0NRPL8NRB91dZP7Ygp+EXRetbEKjvvvRZrQmgGIZIIIY7oW7iC7Z
         3G/fDUqstlltXm6uR7pteGhsurIq+ePW453VBQ0VXC+XKaZvE5/XFVOOv3NUL3ebqPKL
         Bh8U2fuW0QpSKO8qzWNqXCtspqR55lZRTMavlUoYCNvxaBCIpdUZiWaCEYwy7CH1VPlC
         /3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319897; x=1797924697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BtRggYrEsm7RzcyEbjTA1tS+hswIOLu7toFfi27/LOY=;
        b=eSm1PDSpiry5HD7ZCga9Z838p3ntn44eUK9YScsJcr2txpie9dHTL+A0jfxsAeigKS
         E286ErZsKSIyHQ7G1g77/UqN49luLF0BPmwsi4C+G9+oPB+NjPU8bfVMxJGy7vKC9UhE
         zKQh90jCrX2lp3oFQwpPL6APEG8DtpebR4xdHy3U3Fxmn0PjZHFMecdjyIIcHrEPo7q5
         j/aaV3/4raukKHWutwAIrDGaPmKRaXIIKX/w0jEAHGH6fwiinUUNxahHmtooHVU8V0W/
         lVkR4Dot7RFjUioOYtjIQcTBY6l94zf/6sHC3UucRYLmmEcQ0XQ8ktL7lVPriKcu0Iwc
         G1DA==
X-Forwarded-Encrypted: i=1; AL+hErHokPyLLfNRU67za/UgtcyX2omhahpUmzJaDORYyZHoEvncqpUfmkBxUUbl8xyn2NBa5Nebtjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI/bHfzhAZ9pp7tM801SfUw6o1iPkmKZzU6uiPiEu1qPVEJvjC
	3OXperyp/50aQsDFtfQ8etSprxPdyV5S9Jt+Nmnf2BTxilSJsiEHMSKj
X-Gm-Gg: AZFdTZdGrkwvIJv0Q2PwAQzD/8NnGDddiWNpqXOVINLbADdB+Br5waXvm2sDwx/iJgV
	5IfkCkzF4cLEVH6llw3cEVXGBtxigVHC5owsDU0+7P+ViMqdnt4YT2ym/A7aWKoa01E9F++5UJh
	5gNsRnLS7e5fPwPw8SVN7CfImpqSE1gnxaKBs+2feLAJ3ZIAqAiOrCOFI+vXdwo/OTudOlkalNl
	t+rFENmFa2Os2uPVZVg/rRRfeznsA8XvV62DhoLFYoGClWHQ/ys8aG/p5S5WysDNsBuRsGmrGe/
	8TrR/NsTmerfOFUKIftTceLX8leP+hg7aOqTQxHzVJyLjQLh4aHpEpECBMt+9sPt5MqlLXZy/4Z
	98acGfRnYGa8IZnTqr/JwIfi2HM4sNwhDhY3tCduokG+jtXwrgqMbq8dg/2R4g78JiywGBAgVLv
	Az1RqVV0fKA68CkFL+NGPLoawdOYA3F65dyijh3mh3SA9ANS2/h2gcUJTRaqShuTddxvghRQClB
	Gl7cdOTyfxk03j+KgXPicO46E3d85nrzQQTcdNqu0J1IJobL4Mv4jSqDTR4Ob26L5Fg//CkhbRL
	rNmWrX7dFcfu4Zz+nVkh285cHleUpjIl92QH4ASKdm+p49hB9pm0GneoOp6xc1a9WmkSYor81Qt
	x/g==
X-Received: by 2002:a05:7300:2146:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38a40b6a3d7mr1732596eec.21.1797319896557;
        Mon, 14 Dec 2026 23:31:36 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:35 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
Date: Tue, 15 Dec 2026 15:31:20 +0800
Message-ID: <20261215073121.565149-2-jerrysteve1101@gmail.com>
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

is31fl3236_cdef missed brightness_steps, so it stayed 0 instead of 256.
This set max_brightness to -1 and made is31fl32xx_brightness_set() skip
the PWM register write, leaving brightness uncontrollable.

Set brightness_steps to 256.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 513ada8445b4..a07f853c3b0f 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -490,6 +490,7 @@ static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.pwm_register_base			= 0x01,
 	.led_control_register_base		= 0x26,
 	.enable_bits_per_led_control_register	= 1,
+	.brightness_steps			= 256,
 };
 
 static const struct is31fl32xx_chipdef is31fl3236a_cdef = {
