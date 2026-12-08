Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706667;
	b=uhVOwTc2d1UqpmVjC0JGSjqqOpB2exVoYF4EWkAu1EpNEGVn0+r4cfmUMwyLb02oKQKV
	 VX/oURIaX8IXAJ5a5ub4wEGZ6WNnqNwlCqA2XFBoLSPzdR0rjGH6+ZSfyYYN4ZMQfurrG
	 W4RajnxW6Yogh3hcRzqWJ5Eu02va7WoqjhzVh4Uv/UqPSvmt3sCgyT7+UiRT2Ted204WW
	 EcvOJoLgaUpmuh3DXBIsagrWZqITPufU0dLbUVdbgJcnY5rjfnbwDpfcY+JoLdtc73jNb
	 YxYwLcEetumbigU6wTes6J5cajkPs2Mb9uDwYIRwx58sfDjI9ziIUzeJNZnA88CQYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NHXQcwPGfOEYBuKErVz1QJNU/SrRgaIKZXfHNbEyozg=;
	b=Xb9MNQ7yMW10W9+0RAjte06J65lJstXrga7MJf0j7wUG7eXx2NjDE8AqT8lXQNAWZzX7
	 ZI8awJE8bgSkIihoKgif507br9/HP755v+dRt+P+Wkc3FPXO9ufMqPt72CgE4xBb1c7Nr
	 hehz9CtXu8IBltRDKWh4UeeqyIgKNftryOl0cWamAFD5So8FJ+cLsN0roijnwz2335/mS
	 CYiJY4xVXEO0rz++BFMPpgDB+VxIPTdQk3MvXd02z6YXOakwgEEnZuRS0EMfwonnVxpZ8
	 9qc0b+EugokQTYEnrjZr8vAYyk7ALTH1EL71KPaJM9ElfpPvto0XEvOMO0rpNJqr+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zn8wSQbA;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E18F606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E18F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zn8wSQbA
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1760315b3a.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706665; x=1797311465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHXQcwPGfOEYBuKErVz1QJNU/SrRgaIKZXfHNbEyozg=;
        b=Zn8wSQbAXt87w816A6fU+aqpvYpadW63Hhu7WrKqk6kfH5Xw9K9pHT943zv3gmhLMN
         8FfJF2cbev9k/Iv/7kNXTvD8rrXAh387JEO6H0HwoHfVMZpM7MWvN9mZm2hELNFVbBrM
         0UoddXaVtUHUl/fpG6PaRrqNxSuwb2HDz1TtrQT+86d7l5ZrKvCQrQITM8ksenibHspd
         6l5JoO3clGGnNCFM+9SSTMPSaAlqSDEbq4G9v7FiFUab4GOx35k0eWXKNgcmzxL9BKQg
         Slis/F3CXvrhYIlgBoUeog3xRy0tGg9kInVzELZak0dwI/khD2CPOYd8+iQcJD3VpYaR
         V+RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706665; x=1797311465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHXQcwPGfOEYBuKErVz1QJNU/SrRgaIKZXfHNbEyozg=;
        b=xpvu6QarltcT4hepZAg2+3BdZQj7VvI88XwzHd7b64yxkxjMan8CmtIBGDviYtuJXu
         wWSjTs2krdi5H3kEmxAcj1WIY2qpfR0S4n7xpaFIdcTLVK1PmMR2gEdLxiiIfv0SlHIe
         lUsusJ7K9pGDUonw/RJf3nDVFvs7/3AoNagVgmDXj1W95pMgpv3dloCry8IrEvqO9OsD
         Vp534hVxBGDu7KR321SCW9unaA1OBOL8zfO7ZBv8VOITge5TTtrruxsPddywvBnuUjMs
         1ZngI++vS8QqtNcd207LKmdYwd3cR7Kits6TCPjd4hqRsMv2DLhSwq/yZ/bMWfaGgCqH
         3z3A==
X-Forwarded-Encrypted: i=1; AL+hErFxOUdL13rLwKLWd1pEGB9oKkSS+o5mzKD6/S1ZU7aRX36EtKA7clvFbYR59OT8xs058+dZkxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lIOWtNYSo6eJyHl6BTZhkBOVjPI7AqJnRVkPwM1HhJ8Fbe9FS
	Cz29jZDktW9R7OiYnLcim0WpSdFdjM74p1dmbRGayQsSo4Iewn4xWqzGW0OR
X-Gm-Gg: AZFdTZd9AcdWN5JTeroQnQ6RgfYwfM4M6h0spl/IBjJnatUiEBdbnQIjnV0ANKQezi0
	z/keulQvaFcwZsN97qBrrMILlisPKlWN0Y7iBclYkBv7I5Ow6KGcemVc0hQab4HVxuHdRrhSsGI
	FIVlqT5mglig4XAZJhp6dEaSEHCkxJrEQd02g3VaAsPoFfy1020t7OGxGAIDp+Kcw8nAL/zJzDF
	lzcGdw+c6DlDkbwsFwlVRt0BhSKwI3fcNnYLdte39KNMVG58M1eeTPkUD2w82XAg5QCmB0ow9iV
	IXF2+az/LN0mJW8nzr4gM+laHHgwGHQfhCXbRuEo1PABcozvnU840LulLP7PyVBQUU3xPXwMcwN
	wlJELD/rXVTdwcXsZMwozXiMv+bll50VraAivYtcyUDXg6wHDC6cHOMWX8Yt2cHm6Y8dW6rxB/H
	nY065fhulNy6UaidcQ6j29gDsf166WTX62QjMIVTxgYVxCsqb+HyBiPJVxt3kKPiZEtN8WuAXVq
	2BoMvbQ17UpcszA44QJaxPP5oDtoM4ZZTwKY3tio/mpqqqLzsbdiAh/gcyNambKbyB5p8PCC5To
	e3fcFteRwlMLDqWEmiGdfBysoaDJVlOnV7WmKhaJqw57F/RUGx7317j5CI5TgrrX8tr9xQ==
X-Received: by 2002:a05:6a00:4648:b0:8a0:1dab:fd50 with SMTP id d2e1a72fcca58-8de2d0329acmr10597496b3a.20.1796706665448;
        Mon, 07 Dec 2026 21:11:05 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0f450923dsm3391508b3a.51.2026.12.07.21.11.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:11:05 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: ti: vpe: fix runtime PM usage count leak in vip_probe()
Date: Tue,  8 Dec 2026 13:10:59 +0800
Message-ID: <20261208051059.18446-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

pm_runtime_get_sync() raises the device's usage count even when the
resume fails. On that failure vip_probe() jumps to err_runtime_disable,
which skips the pm_runtime_put_sync() under err_runtime_put, so the
usage count stays raised after the failed probe and the device can no
longer be runtime suspended if the driver is bound again later.

Use pm_runtime_resume_and_get(), which drops the usage count itself when
the resume fails.

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no DRA7 hardware was available;
the change was only compile-tested.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 drivers/media/platform/ti/vpe/vip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a..a5fa27ed8cb2 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(&pdev->dev);
 
-	ret = pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
 		goto err_runtime_disable;
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

