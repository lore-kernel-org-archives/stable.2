Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280415;
	b=UA6tWa1bcTeJ1P7hfWQiWAuIIvWeu013Szd5JFDczKNCSlD1a7/oy3guwuEnPC/JEVas
	 aU+U2oVrmBqleUv+plWDHiRCVlCPjVQxIUOLcmbnzOvo84ze9t/jhFIAJe+sRFZuP3Twl
	 3ckAlPYWDNbwghCnrKKmqteIWLBCvHZR4D7KEbOKz/5wKHo/pauL1wamV3bI7tOj2sCOf
	 bEFMScnmBRRBFzwdH/JKX8DYNnCy70vgwYYZ+/FYPGQ3b3bTfdIIDt8m91c4rv6614dJs
	 f/yK1jkoyBJEWJgNYzS2Oy1Wi8PAeI1fWLPxS1meVvMKEdvFNz5kqhdkt8LQy3yGDQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
	b=mxbn5O02wRsjeb6jzVxrevHrsjKbqMU56DJ6bAxBHJE9b26T/PA3eg7xH8RFDaa8Ptuf
	 HMy+PWnUYVorScSrKTH5FdFsZTEOW4p3ml+jX0I+mBh8ejGUOkHRs/qhRnp+HMROU0Ozx
	 c4GDho8wNOSnkcLK6X5IOm5Vgdzibh8J3bJ0HgZE/T6lKs2NcgjO3tPUbfRItcBLy38PB
	 wcvOUeFfytd1uC1p9lJ+wQFBPz4aAvpSOhfqLMNlaa6CA/h/wgsAWnhzSrqBgSchDdn1v
	 2ECWQBYSignrT7n9FOOtjp3o6R5u7skIyUe5sNzmyQv/MSyyVq4kYwJyOmU+L3OT5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRxAJJm1;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E494D606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E494D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRxAJJm1
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde827b7b95so5172805a12.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280414; x=1796885214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
        b=nRxAJJm16gQQhROW+ZRZM7WbgoOlwFptrLgsEQPaO8NxVKLZoQxJmMaCAUUWJipf3s
         qDXQbtZk+IPP+8sS/dQJeZ2Du7nQ+e9Eq/ITpy3HzqlEEdLd8kpzJdSPsAl65sdotOiy
         Uej92cFlbnea51zRWNStr6PGDdDsATqWzQTk1BvXNHgbTTNQpB3eL8VVG2es4XLa9C/R
         HAeeQVgRF+cR0ooihXdG48xDlykyDMI2Os2gUBNwPJCS/lCep9cqbW25PibUhdnW2Qob
         0zwd1JcJi9kPP1utKn2KazcF0C1zmLmoJC8PKWa1I0cUD0XWkDBvQs/sRkO97OG4BMUK
         Ia1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280414; x=1796885214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
        b=DiDjuhXKlSVCo/zK716dYf3v8bHwaUCGAmqewoHj7o4QAb3lZxeqzmV7FBUClvdVZy
         qgFx0eEyzoUvVUuNRBRZZJJU0TIFF7vjwoOWSp3TxQ9Vqkqc1PrWlem4PXFxym3jPxYT
         jnBk36mbZIFiUigM7pzwfOnSccvJcjDxanFuGuUpeX/VGa6Ie5H6lJTueGcDnU42+MeC
         0I24yh4X42ccrzXd6vkmavJudAubdzJZqmuXaXHXoC63bXuFky3bq6UC1mbgL2e0Qwvt
         +iNiGtJa/BLqhvNMRcXTTyitVR5eQOlyAw4zEJUDCtSgVhfUqTrPhjCLTVCHRjdLlXTi
         MSBA==
X-Forwarded-Encrypted: i=1; AL+hErFNgOotL5Eg+opBfc2LyDgCqPadoeg9yGP3LiBxrW0KgxOtz6EB0Zvp/zYIUld7gKCXw+q87bA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gInGtXjZiHCJ+0uRNxshUFgJKgA94gsnP+vCuk7WcWR521mt9
	qKwSYGKdmdEWPVeo6k3Xoq63+TnIez8bj3bvYhI7JamNGtoJ4M1gr9Qo
X-Gm-Gg: AZFdTZecEdTKeU1lY38xNCNkVS6JczFA24oVzMgqWD52rLdVWdG6VxqQ0+/76zgD4S8
	escUsbUBE4BcITKJR4eNtKKrooh27+2JNBDzGEu6EZUFkdUMFISt0TZkGnZP1KBF4xtq1DQnRlv
	85CRdH2LZLXrNDinasIBbQtjrpycRYPlcWA9E0KZyKYFchKfHNgEaStR3timqMLP0piA6Rgsm63
	ZyehOp4qGKlh/ol5qY051XTkPJh9XERELB120MgjuoAYBT5/Io8TM5VtMVx6/EkT9CwjXnn9hid
	q10ze4L4BaDAw0+V58Cwpv9b5TZVCdaKoypd2iX781tVGWATYvGvAbM3DxUAiQ0+MOrARt/48FQ
	EIZ5N6Rg4Fe2aECNlU+0BV3xOY3I+AvEExiXhLuXexmeQevRPLvQs2fyrGLm7bISp3oUOQc7Huk
	D4ofnwPWO6JdpUTLNdYoWNr48HRjdfQXKY7WTS+s3tSNEccsTwwcCKnJZynkBWwtCB9UXqW6NUT
	eKnPkK4LRUfNPlLVY4WUIJ0lR2etX+JiSiQTD0ZnQUEQFl5GgTwN1PErXF7eZ3RBH5VIWzMELpt
	4R88hUbF76V+9Ii8StsrfCR/gi5KcGAyQO0aL+Alg7cmNeVpuK9+x2eNfiXQXFhVIEsYnvqisVy
	YLhiZaiubOP5WVIwL
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37156915a91.14.1796280414142;
        Wed, 02 Dec 2026 22:46:54 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:53 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:47 -0800
Subject: [PATCH 2/6] gpio: tps6586x: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-2-3899179bf9d1@gmail.com>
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

tps6586x_gpio_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-tps6586x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps6586x.c b/drivers/gpio/gpio-tps6586x.c
index 072557390cb2..cd2d13ac20db 100644
--- a/drivers/gpio/gpio-tps6586x.c
+++ b/drivers/gpio/gpio-tps6586x.c
@@ -80,8 +80,6 @@ static int tps6586x_gpio_probe(struct platform_device *pdev)
 	struct tps6586x_platform_data *pdata;
 	struct tps6586x_gpio *tps6586x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pdata = dev_get_platdata(pdev->dev.parent);
 	tps6586x_gpio = devm_kzalloc_obj(&pdev->dev, *tps6586x_gpio);
 	if (!tps6586x_gpio)
@@ -92,6 +90,7 @@ static int tps6586x_gpio_probe(struct platform_device *pdev)
 	tps6586x_gpio->gpio_chip.owner = THIS_MODULE;
 	tps6586x_gpio->gpio_chip.label = pdev->name;
 	tps6586x_gpio->gpio_chip.parent = &pdev->dev;
+	tps6586x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	tps6586x_gpio->gpio_chip.ngpio = 4;
 	tps6586x_gpio->gpio_chip.can_sleep = true;
 

-- 
2.56.1.915.g69d5ec7298-goog

