Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225272;
	b=4/+/mlWb1oacuchFDf5OhPK5/9vJan2n2hLOCDSOIziO/AGSOZiwwSzwSJ9JVeL5HVAO
	 EVcLNhditcNMqvP3IHLv0YNMxNxUJtbpfhLxHGPufoiUjuRd/kbLgxMqzkCHcy9DmXO+M
	 ogrSwICnDuFVei1bi1+lICPlKyIZtQiV/P/xHPxFlYZ3SndG0V1D/1yX9Vm60hCD6ztE5
	 YAhddYYXCeoieiDbersBtrJCrU3882CywuCQdLaqzPy/5SD/3xYK4E+rDlzReUMiPpqjk
	 BZljluUayyH1/CqPlCCwJ0kyRpu46Ufzgr5DDUq+Aeo7dGIdZmXDg8qMxJf0EwK0NYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x+rxLmHm2E3qKYmwgCdyfkeij35Fww9WSn6QIuCpp40=;
	b=cKNovVQGLlubuHCSW/yZNLh5LsQ4jO35MKHvA9HDpPD+IZEufOX7mRRuAfXAJgjd2uti
	 QYIxrNYdrzZ9gYpxqix3gtbHwfPWXTO8034JYPmAlZ6x5U24gupFnfq4Vt24UAi7LK00u
	 jQgxyjp3UdoZOpTpz5Q5WyZpqX46yR4Evo/zMnD1Byrhq1kX80xO2rI1TMW6P5U9slncl
	 K70PA9nZnc+q3EXstph9CRj9CXC04ilwggew+AG8rQTYkmLkS3tSm9dWbnUZFtNTYRfoG
	 PHZshabw8+uJovLauSgYDxY9hjVPN9jCa5PBG/ldONF2KoW4+yu3B/mVmrHdmWSmRHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htz1Nn6T;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5184F606A339
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5184F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htz1Nn6T
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso5285024b3a.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225270; x=1796830070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x+rxLmHm2E3qKYmwgCdyfkeij35Fww9WSn6QIuCpp40=;
        b=Htz1Nn6T7rbZjt+9SIwV6fZLzBdu1PS44e7q+M8yvp8j8vZnrG6xR9MKGUEwvmn4er
         7wPXAsRRPfTeUWfGKIk55brDN473RSbM2NAVY4dqOxP9ZWVmuZUIqFhTtC2jG00LlYpb
         UQHZbLzEAxe4+J1Q22+LBCgJzgMYY/ugO5XCM9DEYfyQq7jgJEJIAAAVLWKPi0m6GzJz
         u9rXxr/JV56EjfllcjJWVz6QTxT35AmAE2JfL0w5SdTZkfZcVqpk+ofOYyUd0z8FgL/g
         maUl2dbdBlC8YZgXDZ5a0s2XIuUn67aDq0MoV/TSjHE7mYY5piyB7hrDeA/QuLiFzdWG
         Fuhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225270; x=1796830070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x+rxLmHm2E3qKYmwgCdyfkeij35Fww9WSn6QIuCpp40=;
        b=IrhSi7VajtRdRdHcrU3JZW36IVxWBVeOm/DWp3oW9Pd0Jv1ayAfkBNLciqrtsPamQj
         0AyTWhaM8LA69KjeeMnl0dFEfGeyYTdB17k60HXcnaLMhQhTQ89abSoOEMRQk2QC8a2z
         Ac1WuVcpfdUNrBcwOz+jMHhaS2B48GbpFMSeIhhwP07XXKp9D7aUHf0Q035GT6DHTGGH
         npUhPU7Lzr11onAvsrd8o7C9zcwJh1OG5f9wAs0H1VTqU+IUHzihW9AGHL65zyop1a9R
         cPBkMzPkYGkNZpLF80tvyav8ynQYYwCIiyIilOH46koTCiJUntNoNOxJpR5izrb2xadv
         iiww==
X-Gm-Message-State: APuU4Z+45t1VUDnbnwcQUQpAVQNvrEBQXJflP4MjATAi2mArnUNiPcw5
	ptKl0ND0I7PGl03XIHeW8phYMEjPjIb5Pd8JsFp4RzywECwh4xVIpNZjniuq/okS
X-Gm-Gg: AZFdTZcymLI94/9FE/5hkulgHPRHCyEEQtjGE5Oo54qMcjU+1f+YbWLNRTqiDl/sT23
	lWKyKmKczohxfu1GpzkH5caY+4kH42lB0F7akJRTsXgjmJRWOmCTtEuJihoZMHMxDF9TLYTwUQc
	w0bEWWgimco1sKyvqWnvAvL4aK1SbwS7VaSgkSSHcunidPzXwWwbNGM9GnZBSPwNnCaefcxeEn3
	1EIYXD6/rS0iHeK9x1aoJuiY9GumBaKsEesbvN4QKoa/OIEhYL5gcG6G08aQTP8UtHnX861Gp0o
	RFoYJVqs0p/sgRqeCW8Y5xG5iaLwWdo1XT/81bx7npks7V4VEMslAeynGOIHn9RZs/yNX0siEDh
	lA3oXJztuvSZZR7J0NLs5iAgBCykdXKiaM2puhiM/l9P38kItwuvAJAzYdNviMTTVqweBFAvAT9
	5p2v//wrDUHEogJh4EvZBMGMC3bw10HU8Xag16G3pmKvAaSB37VMu3cAs86BysT9KFytR118ZyX
	Hg1BFHTHDpDjxUOmbMZpiqpm3ZXqKxBEQ3St8iOxm9UG1X5yXxZzhbQQ6zuML1Rp4jYmQDiebdC
	MfFtUVsCVPyHx4y8A0PV4YaiKLA7h9ZVcqwm
X-Received: by 2002:a05:6a20:7348:b0:3de:94b:7e68 with SMTP id adf61e73a8af0-4014a379d3amr46303272637.8.1796225270464;
        Wed, 02 Dec 2026 07:27:50 -0800 (PST)
Received: from rigel.home.arpa ([203.206.255.89])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm22129343b3a.56.2026.12.02.07.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:50 -0800 (PST)
From: Kent Gibson <warthog618@gmail.com>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>
Subject: [PATCH 6.12.y] gpiolib: don't overwrite the entire flags field in gpiod_free_commit()
Date: Wed,  2 Dec 2026 23:27:33 +0800
Message-ID: <20261202152733.137813-1-warthog618@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120234-hazing-ramrod-aee2@gregkh>
References: <2026120234-hazing-ramrod-aee2@gregkh>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Use set_mask_bits() to clear all request-related flags in one go
instead of risking racing with concurrent users and overwriting any
changes they could have done between READ_ONCE() and WRITE_ONCE().

Cc: stable@vger.kernel.org
Fixes: 35b545332b80 ("gpio: remove gpio_lock")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-4-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
(cherry picked from commit 63d7aedf6add8a24415af4c010588f63fa7296ab)
Signed-off-by: Kent Gibson <warthog618@gmail.com>
---
 drivers/gpio/gpiolib.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index c9dae5cf4db3..ff17237924e4 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2427,24 +2427,23 @@ static void gpiod_free_commit(struct gpio_desc *desc)
 		if (guard.gc->free)
 			guard.gc->free(guard.gc, gpio_chip_hwgpio(desc));
 
-		clear_bit(FLAG_ACTIVE_LOW, &flags);
-		clear_bit(FLAG_REQUESTED, &flags);
-		clear_bit(FLAG_OPEN_DRAIN, &flags);
-		clear_bit(FLAG_OPEN_SOURCE, &flags);
-		clear_bit(FLAG_PULL_UP, &flags);
-		clear_bit(FLAG_PULL_DOWN, &flags);
-		clear_bit(FLAG_BIAS_DISABLE, &flags);
-		clear_bit(FLAG_EDGE_RISING, &flags);
-		clear_bit(FLAG_EDGE_FALLING, &flags);
-		clear_bit(FLAG_EVENT_CLOCK_REALTIME, &flags);
-		clear_bit(FLAG_EVENT_CLOCK_HTE, &flags);
-		clear_bit(FLAG_IS_HOGGED, &flags);
 #ifdef CONFIG_OF_DYNAMIC
 		WRITE_ONCE(desc->hog, NULL);
 #endif
 		desc_set_label(desc, NULL);
-		WRITE_ONCE(desc->flags, flags);
-
+		set_mask_bits(&desc->flags,
+			      BIT(FLAG_ACTIVE_LOW) |
+			      BIT(FLAG_REQUESTED) |
+			      BIT(FLAG_OPEN_DRAIN) |
+			      BIT(FLAG_OPEN_SOURCE) |
+			      BIT(FLAG_PULL_UP) |
+			      BIT(FLAG_PULL_DOWN) |
+			      BIT(FLAG_BIAS_DISABLE) |
+			      BIT(FLAG_EDGE_RISING) |
+			      BIT(FLAG_EDGE_FALLING) |
+			      BIT(FLAG_EVENT_CLOCK_REALTIME) |
+			      BIT(FLAG_EVENT_CLOCK_HTE) |
+			      BIT(FLAG_IS_HOGGED), 0);
 		gpiod_line_state_notify(desc, GPIOLINE_CHANGED_RELEASED);
 	}
 }
-- 
2.56.1

