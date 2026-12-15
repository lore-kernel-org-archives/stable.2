Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374092;
	b=pCyRmvPCbgQDVBbw7RNn78RLtLY+6lJInt8zdu+8TeHci0Vf2zzh3/K96QW9tW5GYKn4
	 iFVpEyP8vL57PW+8IIZzzrOL6EAZA2uimwAwnaKF1PnNc2nYguUIvuL6F4jqlBKGS5sZ/
	 HNpJofklTQFpnP8xQVAS5YjUef+kW7gDSXEuO/EdflN6gK9eb3S9kV3GR2Pu3pn6PUVnS
	 CQWRhH9Bi71LJFInx+GMVWXg4p5h2L+6r7wIrd87ity1gx8sCWI0enl2dTYnbzcqLC0O0
	 jEDypgfFgIPYs+jVOtgFqDPBOo61HFYLtMZB50O+HF0P/7avJ3k6cehxs6riP4X4z6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Rg+RsrsCJMOJI7YZB6kHZTr0Bk9RmtWmrpW5iKTjvo=;
	b=cpw2uHCFvUnKhvSoxzum5/RT0PyunhMKGrIw/sYbDfUYELPo7YkDYZACy2w+jlBuVGuC
	 mxV+itKJzyI+RmJMA8k3fLJjAVy+apxUZw9AiAVIX4eWSLIWMaqNzn7X+4W/WOQedUepu
	 Ynpj4fny1wLskDyz+Dv/8kPCKGTYiOKQpMFpVAI3PEl1JTC0kuNM5ZhEyo1lD4ZUnhB8g
	 A6ITv8J+4Ng7GAh6w1XQwT1PWw8C4gQmPVt3fJPRDy/0gGhvXt3SlYzuoB3vWqk+x5hpn
	 A7iNTXxCJ4C1+XwFz6RDWdux26OLr+5Dr6irOvkgwD7zp4/3FUfmXqJar5zz/x2Wp4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPASSDn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005F2606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPASSDn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27DBA1F00936;
	Tue, 15 Dec 2026 22:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374091;
	bh=2Rg+RsrsCJMOJI7YZB6kHZTr0Bk9RmtWmrpW5iKTjvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OPASSDn5HKphuAOT2GOjn27AJ2Bq/FEf6TqEvGrYIg9Wq/bQWGw0PaOFIa3idwX5m
	 pKj7V8VH3hh59obhsYPXQaUBFTEn+qP5skUzOYHWjfZJ5neE27x/LIqMtXB2iTaBu4
	 AnHqR/v/Kn8M1EuBG5+daqd7TEPG0juM7w0vxkyU8xafQoi3rfK9O0/8NFVAsKxU57
	 Y8Q2UQItqTjqFsRGPK+J2nA2SmW/pLlmHfr3zWiRNsReuymHzBGuQvWEEw4ZncMHh1
	 C10zYSuVyegBGKuV07672jmLLAWvEXI6ZUGd2secyIYsPszdrXT36fDznzkCPC4rds
	 paG/EryxcBgJA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] gpio: tps65910: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:34:49 -0500
Message-ID: <20261215223422.3457964-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121549-underwent-pacifist-cc24@gregkh>
References: <2026121549-underwent-pacifist-cc24@gregkh>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 00fdbd466ed9d96d7e4b3443cf616e222118bc34 ]

tps65910_gpio_probe() attaches the parent MFD device's firmware node to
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
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 25e9f41efe78f..a6abded1f411d 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps65910_gpio), GFP_KERNEL);
 	if (!tps65910_gpio)
@@ -142,6 +140,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;
-- 
2.53.0

