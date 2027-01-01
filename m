Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770103;
	b=5MnzKSOrriE2qXTWxyP3CLT3MAqBLpSuxkevcaXEsdPCZBf2B3xH4zoRWs469T6RQ6Qp
	 zJoVRksAzoRfgJtC7DPOE370DlgWUa0dG4gyjUl3ZK3UcvW2i7e1pZNQNiWNdMV4XFEcV
	 i2OuNTPACpch0WaRWTAS85TLVtEeyJx7oGSUpxGUXZW5Gq0CdEx4w/ZMxvfvONfyCqydN
	 MHBRQksnpAacIH6ajdGmNTyNu2ipdrrhvdJt1NISqLjOVNdcBty9ksi8DcaKmPSHEpato
	 x7908xYGiHTKRvm9SX/ivowB4/sRoYAWC4FjANOEtDdPxqfc3+7syWP9fquj6OZwe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
	b=D0Lsun6t47Oc828j3iw3EECtUUhDOZCLnjtrmQMoz7IyY0gqmxAIQzkJ12i/hMySPN4S
	 j3/aItraqByuHZ7WNYx8zDOSv5K4PXxe2onh0VJKAN1+QrwtEi9vRZCWX8E9KQ+U4z225
	 y6ZRy/GH+ov+ruBi73vRq+Wl4YJ5SAZgjc9SVUPFg9fODxWnvGBaACGHHyD9TcNYcfAwL
	 VeEZ5Mv5PTjeNPNfxeDLBa3JrPWK9mBWzWpBgEVpS6c6lvuTmwA88VeBD/9t+RTSQ3lGQ
	 4ApVZr6cFYsHJmIGZKZ8d6d9jsvA1AIQZluGfqUvRqE+2TsLJZYMN4kOQlGGrr1tFnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LIy5A/Yf";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF52A606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 02:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF52A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIy5A/Yf
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so1433774a91.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798770102; x=1799374902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=LIy5A/Yf/WI/tfLL+uuM3a4ix9VBJ8BVFxHkHu/HCEUN70uvVfNGVN82vCBuu0W5s4
         67jp2GYC9/wzu6fOb35h7k2wGHRKMhoLYGg2mlO7jAaMwR4abVKRpKuN3bZstAe8gBtW
         epc+n3hdrBwuzRWVOIxcSShlD9xrjOjVKKd1N9vV6qUow4kwESKTKQYy6U0Vbe1UikLJ
         l5vz5oLNjlqnoCSqGOO9vr4lH8l0Rdm10WApDy0fz3r4HbLYEG3J0rVbHgEFTnenGj/D
         maTU/ly/6H75+Rh4kpSrVCzCuLyxkqVbnvUVKUmWOCIQnERGa/kSOaxSYwIv5c05dKAh
         85Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770102; x=1799374902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=YtmfSPQI5aBAaWAxTVw9FeZAnHjumD/5EVdbZ2ILcdj2Ldi+JBS0AzUYmPaGOO4e6C
         HO2ydOOgIolAd6/nQkujTqmgHbSngL8YGhWp75DmWg56Iridtk/KoIXf23I0Vf1s7dti
         kGtK0Aod0oJr5SeVMe6r1NRHSlUbYjlJOO1oq9ouK2p5U4jC92JjCugkr+ezreZ9zKIr
         2fMIORcriv1GqWIxMml1BWYGUweO0Vsq5IUwX/X0hpAcGLzEKmL6XKnugxFo0QytwBh6
         MG3ilBK7L9lvjpGpdj5DDkkNx9D2QnL/QhlZu/zSWN/83HNpAg9kp521Ff/LRaV2c+4T
         F6WA==
X-Gm-Message-State: AB4q+uFMdsBSB8S8hLvUH1UoQEh1xxNK4P3rmH+PpN1EATzeuYE2ycN8
	/6wFqfwpuBw1Pnrrnjbb9S6COvyxwUx7130IvZ/YsuqH3r3lNoeXMJ8S
X-Gm-Gg: AZFdTZfawpzUACc7RmxhbmwjpdfLNg0eZWo7YxISMGgj6CT3b+J+e0SUgztbkA0i8kn
	hDPqKGMeJtZDsZeB/FjyRZcAY42r9XnPwZ/BpqVzuPxoW9b7GxcymDzdiDIpN0CdVPyUD59l/za
	FYZ/ay/4edV02H0RLxYJPr3yCAtYVCUk6mIyCpOMTjV2EpcmsF1ota48CfT/B5I4xtsH1wPrcvm
	9i7mNddvgx4cy3RHaCVYvgDLpHXiQhC4tK40BpBRp5e2dIdYVPpDmG7aG2PN6La4cYNZFm19bcH
	aZZoMW5+39i7Ozjf84ZHmhfs1EuJ+cowNbjbqbLYe7JouSzfyctM89aQzDCWhX9I/XKvLorHKOY
	M3DeDNkS+AHOKxDH6R2xErWB8CIPC8EAtI5LBLtNj2JKEbvP/eTZvRhDjRM5IMOV2GOtcJitWnE
	Yqvyx65O4weW4hjZ/Tf4gIk0ny4WCeFPj5NeudypcyVM9XE+jzaB97kxHm1VDHJ5gcFVaX2aE/H
	Qz39T7fDLOoOPYPHgGL7TQou1hXgcKZZPRGvpmS5cR2vVjDNrQ6cTkDZKhsaThuDVOYUfi5q3vm
	1KSxNhHqZJwCll9qzVRw8rO09oghkOTVj265HA6h11ngujLJN0b9MfQpgDOlUhjzWboZ8e0=
X-Received: by 2002:a17:903:32cc:b0:2f7:2bb0:95e7 with SMTP id d9443c01a7336-2f771b01ebamr421520725ad.0.1798770102113;
        Thu, 31 Dec 2026 18:21:42 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm188408705ad.5.2026.12.31.18.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 18:21:41 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: stable@vger.kernel.org,
	Piotr Kubik <piotr@kubik.pl>,
	linux-leds@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-kernel@vger.kernel.org,
	Junzhe Yu <junzheyu1@gmail.com>
Subject: [PATCH] Revert "leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE"
Date: Fri,  1 Jan 2027 02:21:38 +0000
Message-ID: <20270101022138.1392-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229110708.623785608-1-junzheyu1@gmail.com>
References: <20261229110708.623785608-1-junzheyu1@gmail.com> <b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl>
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

This reverts commit 26e15f2558f66b6747ef981df8054d0d92d01b60.

GPIOD_FLAGS_BIT_NONEXCLUSIVE is the deprecated "shared GPIO" path of
gpiolib: when the line is already owned by another driver,
gpiod_find_and_request() returns the descriptor as a borrowed pointer,
without taking a gpio_device reference or a module reference of its own.
gpio_trig_deactivate() and the request_threaded_irq() error path of
gpio_trig_activate() still call gpiod_put() on that descriptor, which
frees the line under its owner and drops references the trigger never
took.

With a line owned by another driver (gpio-sim plus a consumer holding
the line through the chardev) and two LEDs wired to it, every
"gpio" / "none" trigger round clobbers the owner's label, marks the
line free, and drains the gpio_device refcount; the eighth round dies
with:

  BUG: KASAN: slab-use-after-free in gpio_device_find
  Read of size 1 by task repro
  Freed by:
  device_release
  kobject_put
  gpio_trig_deactivate
  __led_trigger_set

Piotr has confirmed this and reproduced the use-after-free of the
gpio_device independently. The SFP sharing described in the reverted
commit message does not work in mainline anyway: sfp_probe() requests
its GPIO interrupts without IRQF_SHARED, so when sfp owns the line the
trigger's request_threaded_irq() fails with -EBUSY and the error path
frees the line sfp still uses, and when the trigger comes first sfp
fails to probe. The gpio-shared-proxy mechanism is not a drop-in
replacement either: it creates no proxy for "trigger-sources", and the
proxy hands out the real line's interrupt, so the sharing Piotr wants
needs more work on top of a revert.

With this revert the trigger fails with -EBUSY on an owned line, as it
did before the commit, and the owner's line is untouched.

Link: https://lore.kernel.org/linux-leds/20261229110708.623785608-1-junzheyu1@gmail.com/
Link: https://lore.kernel.org/linux-leds/b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl/
Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE")
Cc: stable@vger.kernel.org # 6.12.y, 6.18.y
Acked-by: Piotr Kubik <piotr@kubik.pl>
Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-gpio.c b/drivers/leds/trigger/ledtrig-gpio.c
index 3b3e686..fc911df 100644
--- a/drivers/leds/trigger/ledtrig-gpio.c
+++ b/drivers/leds/trigger/ledtrig-gpio.c
@@ -86,8 +86,7 @@ static int gpio_trig_activate(struct led_classdev *led)
 	 * The generic property "trigger-sources" is followed,
 	 * and we hope that this is a GPIO.
 	 */
-	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources",
-					      GPIOD_IN | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
+	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources", GPIOD_IN);
 	if (IS_ERR(gpio_data->gpiod)) {
 		ret = PTR_ERR(gpio_data->gpiod);
 		kfree(gpio_data);
-- 
2.53.0

