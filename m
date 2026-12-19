Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675184;
	b=Nm5GYmsokIs0AfmxhtBjB1IYSMXdLsOVlHrYAjDDKDg7NmoxTPRs1DnUlj7nNoKM2KRI
	 EeLSGnYj4iVB0eY8UNK8RqbzD3NnwxNmcyqtATt2WNiqWATMUp45xus0KQVU7r+QmPX2u
	 G4iNvrIIQJOiMSl4hHz5T0/oY8/mMZF+vjQx18w4K5NnAEE3hwdeeU+A/Fo7BpXMUHiqI
	 atl1MvyN45E44Ijrqq/tc7P4/+KOvGx/sQ7hXoH6V1M+N9nNlTNrGBavzd60jTikJJAe6
	 RzRG1XFKhZcg9VbNCwcr7JnAV99b6FPpAexwLkytOQmfvs+b+9YoF0LC6bhgB22Fb8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
	b=pBsdS6EO7gHDt3JsOlU8uPy8nZPlaOO65qxNRLerbfh1Rzbm80M4epaXnnQTgMrzJshd
	 CptHCQ1lR+yfmfunK2iH84J6xKeEcsPm37W1t0YPkn03H8etG15s/GRV9gEA17gM3phbl
	 9CR3iP5DPC2SPViLdkKjQ3Gr7yZzFfvpODeXuTckqlUz1kLhSxz3dDBiIz++hbI/bgswJ
	 mLdGf3Ztf2vGNwlqrbiJKXZqySX420kWxkKMuYVg34clFNBb8oJ+l24eOekcOhkQuSNlc
	 rmwqFvM/Ym/unEtZgN8RS7jDdMKmqSJcIKnXzW22a+Z63+8OkJzHu7SJgizbIg9O+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6xv9aYn;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204AA606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6xv9aYn
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1721666f8f.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675182; x=1798279982; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
        b=h6xv9aYnbZTBhht/w3BwaANHYGIVQT74lQODHazyaWrkRz2fLnGtb5PqrOGjgPJPJC
         hcvzGseS9jvvqg/789ex+7LF56czIlEXIlKoKHfjWP2k0GAb0I0f0j+u/hV4hGodidTA
         YEOgepdhMm4Jb9ErDt0irAkiB3jkYl0x4eTdGJ/WT8NWeHBXVgLZnX/owZz6CdJKUx6h
         qJedPDvbse9NILOfjcP28svrqaaQZrOJc1y2mvNq4wOiRWX7f/SM27tF11tsi0kgdWaj
         JuE3p+vHC4Ju4jZPASiND0Zg6IefgzPQd6SJpXvYOCFBKJuk7eeoQClQipk15NxMODwX
         +vrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675182; x=1798279982;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
        b=HwMntEY3bM+sEJdtAFDyvSF9DAHUo7QR0sTkBBPLQ1zP7XXJ5cqn92u2ulr67JtG9x
         248VqxT51TPxAzlJblYarmT9DjeP/2zEhzEHAdrp3apcC3hC6IQQKzr+tKVz9LguFTxN
         yt6bj1oECDB30BGENOPUjjH/Y7SoH3E8JcdnFcLHpeKQtbuy4tPovkmniLvhzP08kEAC
         ZToQTJFkoQ9cILCnq9pX8RuYZcyRc/m3CDhmc/u/CRlzzw/wqqIDCAGwuoY7tJ9tVPu6
         /n1bkCx5tKkEqFmsapsEoegaxksyfg/U1nUvg5761t7EAGaiv5FSsUlTy7FtKRG4qZeX
         7GJA==
X-Forwarded-Encrypted: i=1; AL+hErE9Ydsf4d+UayNqQ66CjTTvkCS1xUIbvz1CDwA1T1tq8dL49V94RPV5UUPoCzLuq5Z3po22CUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0BtkuJXodVUdyHQUXiW+H7XJHqHI4giXaUlReCP9hFxy4EJca
	Cw7N6PpajKxwaedtwlX+3LYiHQM8YvCQmajIhFuSPc6tP3wQb3rDkYUM
X-Gm-Gg: AZFdTZc1DWSDlRwc6lQ2TER2wlv7JtPvGxy0eUJ/ngAFGEIYelfCYQcCyn2l972NoBe
	QBnI2C46HBW7TS7d5vtGZcDq8FNbTU0PFApviK0QtSIxs0QQVetgsSqap0JCQRFUIKvoNjShrY9
	KLhHXgKs3uIvUiNLAELrz16Tbor05RpOMyT67/NWVTm3l+es8HjKJ1+l+SJWdutt5FldQOULJ0a
	O6/LlmTG3kCaA0GJkUvGw4a2v8ZaPIV8NfdmfSRqFRlSVKQvbw1Kboc+JeWeazNPIszNU/SlpfX
	Ge13TJ23nTdbQi8gFVrgIAfz+myn5Jl6EEGQwNlYDMS5NQ1yf30J6Q4WJ9ytWn1+a/pH/KoA1Xn
	7d4y4WzfX5OlfWIC8V4eshBWEu9q4JBjJWXS/+NduK+gdEnMvlN/tdVIIZAJy08xZuZsMFffOSr
	gfwHa4eKiEBP8ZTcgvswgotdP1e3tjJGsPOMZZtvWWtfSvX3PfvFsvKPiznp1TRRJ8o2lQtrhW2
	rQ8ArRbPphTs1HJCgBuSxl+NehQXC52ceyaK0gPRodVDtbkhQR2NzHVV3RVTjrUIa3aojLorT77
	VHoZ5Vw0MehyFT/+MI0Hv5J/wakmYv6blmkgJmVGe20QLqLIxt2YtGJeBtk4MOJKARfj12c0vaw
	GqWKC
X-Received: by 2002:a05:6000:3106:b0:4eb:79c2:7d75 with SMTP id ffacd0b85a97d-4eee17f58f9mr2140315f8f.29.1797675182504;
        Sat, 19 Dec 2026 02:13:02 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm2842586f8f.43.2026.12.19.02.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:13:02 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sat, 19 Dec 2026 11:12:42 +0100
Subject: [PATCH] Input: rb532_button: don't configure GPIO direction during
 probe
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQrDIAwA0F8pOTcwY1dwvzJ6qJq5XLSYtgyk/
 z7p8V1eA+UqrPAaGlQ+RaXkDjMOEL5rTowSu4EeNBsyDqt/WkJ/7HvJeChj2qTgqiiKIXoi6yY
 32wh92Cp/5Hfv7+W6/rsZSKttAAAA
X-Change-ID: 20261219-rb532-button-use-gpio-as-is-cdb22394963d
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Linus Walleij <linusw@kernel.org>
Cc: Imre Kaloz <kaloz@kernel.org>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO
descriptors"), console input does not work on the RB532 board. The
GPIO line used by the button is shared with the UART RX signal,
however the devm_gpiod_get() call added by the commit uses the
GPIOD_IN flag which in turn reconfigures the function of the pin
from UART0_SIN to GPIO and this disconnects the RX signal from the
UART.

Use the GPIOD_ASIS flag instead of GPIOD_IN to avoid changing the
direction of the GPIO line during probe. This restores the previous
behaviour such as input is working on the serial console, and the
button still can generate input events.

Fixes: 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Verified on RB532 and RB532A r5 boards:

  # evtest /dev/input/event0
  Input driver version is 1.0.1
  Input device ID: bus 0x19 vendor 0x0 product 0x0 version 0x0
  Input device name: "rb532 button"
  Supported events:
    Event type 0 (EV_SYN)
    Event type 1 (EV_KEY)
      Event code 256 (BTN_0)
  Properties:
  Testing ... (interrupt to exit)
  Event: time 6625.620273, type 1 (EV_KEY), code 256 (BTN_0), value 1˙
  Event: time 6625.620273, -------------- SYN_REPORT ------------
  Event: time 6625.730257, type 1 (EV_KEY), code 256 (BTN_0), value 0
  Event: time 6625.730257, -------------- SYN_REPORT ------------
  Event: time 6626.390251, type 1 (EV_KEY), code 256 (BTN_0), value 1˙
  Event: time 6626.390251, -------------- SYN_REPORT ------------
  Event: time 6626.500257, type 1 (EV_KEY), code 256 (BTN_0), value 0
  Event: time 6626.500257, -------------- SYN_REPORT ------------
  ^C
  #
---
 drivers/input/misc/rb532_button.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/misc/rb532_button.c b/drivers/input/misc/rb532_button.c
index 63aa1190b806..b6164e5ef07e 100644
--- a/drivers/input/misc/rb532_button.c
+++ b/drivers/input/misc/rb532_button.c
@@ -72,7 +72,7 @@ static int rb532_button_probe(struct platform_device *pdev)
 	if (!button)
 		return -ENOMEM;
 
-	button->gpio = devm_gpiod_get(&pdev->dev, "button", GPIOD_IN);
+	button->gpio = devm_gpiod_get(&pdev->dev, "button", GPIOD_ASIS);
 	if (IS_ERR(button->gpio))
 		return dev_err_probe(&pdev->dev, PTR_ERR(button->gpio),
 				     "error getting button GPIO\n");

---
base-commit: 4d9765c05ced135d791044b37822c17e99acfc69
change-id: 20261219-rb532-button-use-gpio-as-is-cdb22394963d

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

