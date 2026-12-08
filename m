Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769042;
	b=Xd59sV1prWaK+qFUWqsGLha1U7Dfd0XzDCsM41ZRAVi6CZE73NU4G8/eyIBz0R6sFXcd
	 LXlua073V1vTvsyvYwCxtplYUiu/MXdU+17maNOoyJthTItBa5TKH0uQmx6lGFv5ql+pW
	 D/wF8aQaVPXoeUvjCYB/nt0GqKg2Ivwwjcr+NXe5lf6a8PNNDn6tS5L7OdIW6x2KZGyYQ
	 LKVrNgvRtSoVEJ9ZWAQ86pMYK6GaymPys1WkUeoDsntlDw5RI5OP2rOuXRh5KPOlFAx94
	 u96Ck01ttDP6qTcT6pMH/86orseCfvJkEoNPtysUlLpNrUf5jNjVmeZ6wDmhIeJ8P/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
	b=jMR+eOgQGr261JrCzKyr8E5IpG7RYhAYXdcvKOt0bOwlxgLVWx/JuXE7kRv2Rhb/GfvE
	 /o3luF92jy5LCQTnmTf+m5++zQq4J+1bH0yIVsnA2Mm1qetEMi+xgZD+zufSIBbAJDzia
	 Nqa6n7fEMc6qLqgOOGKwhn3AsPMEXx4qSzJkegoR84Rsv2bU2mGzGfg9Je9W5BPQ6UYSd
	 D5Wj3/6HsNd9RixJoDAO2HSBvGLceKwCJacsFHZU7D7Yw57XbFES7/jD85Zgw0R1/68Xc
	 DJsQ7ZnyVh1xGUQv2IHe9cklc58Zokkd1wdQw57wK4QjoL9Zr6P4C+HugTjBGDO4n/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMJGuVeX;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1B5606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 22:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1B5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMJGuVeX
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f402a5e13bso758575ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 14:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796769041; x=1797373841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
        b=BMJGuVeXg5SEJ445+LPQBAw1k8mq2DdN4e9DKkBK2tLVLaYuFMxN3gvUl9BYKrnm02
         qWr7IP7gtpTAZTHnni6olrk2YMt1jVx1T8fxBoNPk5ZzeXIPFbSjNySUUxz78jdfWciD
         +jIyUOriHLH5EEbFa/L/4UqAiqUkvab/gJBGSsL8sqVGJxv4+3EF1Ydmzv9CURA8MJMp
         MU03G4DxC+ToGRTn0sSRrwo9YfgsHPCmNtShMoMyaZcJxAam/s8V1TU4IJluAfU7eGo+
         PdAzZFAXxQmCaOQioz4n8PNW9f1ydgXv6sbc8OTN2GwS2GmTh1lmtd7AY4dOA+stBYo+
         XrQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769041; x=1797373841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
        b=auR8HiDOddV3B7TwUxslMsgpZRfNd0EXQrGuiHDOuU3nvBG4vZdm4kWVrVC9NCE9KD
         0HdH4JcpkqrXqToIfHrGUPnEwsQV4nFL/Xkywsvj+WSdc/E18IhNwgdNHlFVgjayF1fq
         av3eIKZQkik6O79t0sJlAtqaxz9kNpgOpzaLHEfS4xXpH1sh9UJQfFdiIo3NN/a18ydE
         nCQcwKknqaTaxIA03LprpuqLb8FeI2CQr1M9LUaLeUw6Z+ncmLpXAQJ5RMomuv6Jm7nV
         zb7AmrF/v9Prtmi2bpayyjBoblXOwN/JpqaG/bNfsZkwXeKrZ2G+a8WwwXtxL5wpyvGx
         2NHw==
X-Forwarded-Encrypted: i=1; AL+hErGK4KbWD6aPXdRv+fHNwQ5jyxHNmhXeempMTS/jXjFLqHF0uLAY0Y9yn+Jcd0A+T+7rp6zlD48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP0F0swjr0U/oYHb1HpLYhClzDEPtY52SeXaAqIKsW5IWOufId
	2DO4ukDy9sh+qtbqgcvUAxPEmdW4qN2/XDjkhMMSzciOe1KBD7U/H5rU
X-Gm-Gg: AZFdTZfeXgufJMVLHbYAEKAKUBcEGju92DxxoSLZZV3txmgWtbZ1bnUywYHelppTnKv
	VYu+qw14Nqd595mAWjV56Zo0Sh/Pk5/79xap2lol2gHG0zxEU65vc85QqVp6VXobOkOvheVjHxj
	9REEJUPXwSs1KVRPOj9n14aAO0H38CiypmRQe49KNY/yOzlk1DJwaOeDcs0o1Sa3mMyQYo4dK2K
	UXzkGWhSJy5TYlICSr1i75omsA2KNwpDEMGJDk0u2DrFY4STo7EqBxkGzAJEoobJnG26yGwvhCp
	i4lNRZx+2gvY0gEfX7kpjHsTC/kD6Ru1MmuH4woBA64mubtNdyKHCM+YUvdrgmg2s8ldC1kW6xS
	Aq2fc1CmGpxpe+czcQ60iOnN/klIUDxKp5jlhU+coAaCpS/aImKsnVYx4S/HE3V5eEEAMB6NUw+
	4xs4mhKadLKy2x2fsp7SwNlNv6pHmOUP00Wp2S3iEjIPeMsqSbvBCgaIHfB4b/zPSFy6kqktRyE
	XHg1nUIjibsUiGugGVIurbFWvHx3t8BhCiBPE5aLpSPxIKtNH3Vb9J/6rR2lLB6aOnUeDUZV+XH
	ASDpRDpKfQFKyNCgoGHZ2p+wQVk=
X-Received: by 2002:a17:903:388d:b0:2f0:345a:25ab with SMTP id d9443c01a7336-2f42c54a1b0mr7022575ad.59.1796769041374;
        Tue, 08 Dec 2026 14:30:41 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm2910665ad.23.2026.12.08.14.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:30:40 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Minas Harutyunyan <hminas@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Felipe Balbi <balbi@ti.com>,
	Paul Zimmerman <paulz@synopsys.com>,
	Dinh Nguyen <dinguyen@opensource.altera.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>,
	stable@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH v3] usb: dwc2: gadget: honor pullup requests in core_connect
Date: Wed,  9 Dec 2026 06:29:53 +0800
Message-ID: <20261208222955.23724-1-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The connector ID work initializes the peripheral controller and calls
dwc2_hsotg_core_connect() even when no gadget driver has requested a
connection. After a host-to-device role change, this clears SFTDISCON
and lets the host enumerate an unconfigured gadget.

Check enabled in the connection helper. So the device will keep
disconnect until the controller is ready

Fixes: 510ffaa48eac ("usb: dwc2: Initialize the USB core for peripheral mode")
Cc: stable@vger.kernel.org
Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
Changed from v2:
- https://lore.kernel.org/linux-usb/20261110070627.217946-1-inochiama@gmail.com
1. Apply Thinh's tag and add Cc stable tag
2. Separate from original series as standalone fix.
---
 drivers/usb/dwc2/gadget.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 6c8a9f05fff0..5c8e85493289 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3664,7 +3664,8 @@ void dwc2_hsotg_core_disconnect(struct dwc2_hsotg *hsotg)
 void dwc2_hsotg_core_connect(struct dwc2_hsotg *hsotg)
 {
 	/* remove the soft-disconnect and let's go */
-	if (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD))
+	if (hsotg->enabled &&
+	    (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD)))
 		dwc2_clear_bit(hsotg, DCTL, DCTL_SFTDISCON);
 }

--
2.56.1

