Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578396;
	b=GAP/1uMVb+Ni8sM1e6rv345KjUenwYB2Xz+vt7UcZIH5j7sUSnTJ75qDV1mabKiB/N+l
	 pzWu7067AaocTRLNWt+6DWd6vf6lQ+7ECgzfPZEMYac19VW4aYuv+cu/04tkwvHxCsSZY
	 Sstp0+gQ7rwIunTYJmF9sY+QOqmmKmAARfGyJ0nOb0i4Nuyhfx/Frpr3kbAKjJ3TIZrVl
	 d5yZ4VZDPLe4gOYuu82DqurJIrngeiQWPl2/BEKJAnNVx1ZRnPEV8qOtXNXC1MNCwfrgz
	 Nx0t/oBSZxbakqlGEN0GBpESHYWn5CbVZyrzyKsKptENKCV8b0ZelbWEZRzxmy48q1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
	b=I1nOU0vkBCQq1e7yeAQFd1MdRunHDd1NkR344nAFQVh/LQXUW7w/LKn9y0wtUqdeKfHz
	 UG4r4k2FM5fdvIhkN6Kb+XQxI88wSkRgK7GKKxdyJ0r1RkVPyyAuya8V4ScBULNgngAgf
	 GmpUn/mM55XwnH/hxbhsmro02ik4U2D//TdTcW8To7w0vZ47/IYP/edntYY1yeWwvxqUv
	 aV8UPBlBJ3M/J+eSt7M9qJCE8ViK+XftSbQG8fKqYZZY/uL0D2nuVR0WwK4GSeTRFvY0R
	 SWRee7pWgr9Xpsi2+5/owmvzOnsQfBwbL5ro33E6lktlGtuC90vo7HCc71vUAiyshoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nZ+8xF3G;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99D0606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nZ+8xF3G
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso715180a12.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1797578395; x=1798183195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
        b=nZ+8xF3GhJ7ryf98t0wXCDTINbGJW021MNO6Hw8fSyIULL8tauygC40SOZs+UQ+tML
         0zgCbW+GBHUtYDY79USTB9VS9KEUkEfFUNyo2+gfd8bAAHgThaq62gXwhbuliTJRhzVf
         x5dAd8sVP+2QNqcZ0zzgNTE5EsUDtKuZQeA0pFLhAoFqWUcQw8CXwSJkD98/IesUYebJ
         T3aati1r3NGMS5ESALyiso3caBKZUsvfYMMew/6ZwF+uQxtNLQXGOII2GnAxDAUNFv3I
         vhyiDC/ivXsGNCnYyF2qBZuPeKiqTBnAu2YT93nWqFhUVYadgbKd9cENFfrYOh/L2YVo
         ai5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578395; x=1798183195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
        b=2I5VxPfcXYEL6jo4zL2CAl7SrZxcTt3Sbc6nnsAiv3RJsbFEqqQ1QV0xgqIZGWv/il
         ZIkdtJJoWB1WuEdCLL7uhtPrtItyJqmGDv5SvYIVd82rtvJ9aP9UqhIucoy9F3uerwa1
         WbmEwPSyu4Web7yyzXj+cEDnap7KNWrNoLJspQuTa/k74nFdol7IhWU9IuCVYgeCQmrw
         mLSdPUq1aTINc+LwDhlspQ7LfhG9JEVc1kf9wVDTCwgXV7em5swuj28+xQYWyxSmBZP0
         AwGz5aE/ac+VXPSqaKujzlYqgX7QQA9Ntb2zcjHhUduO3eKeZBAB5OICQZD8g8s8m5TG
         h+rQ==
X-Forwarded-Encrypted: i=1; AL+hErHlpgHEy2LP01loGvthkV9odxyB6o7tsS29lz4HTh/luOWxaODDwJNIFydEtR5abNi/ZNLmp9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBDnrLPf1FvXkyuG3R0BCKEZd+V7/D/6VYumkExZ0ttD84uB5H
	lFAXmOcr9r3IMaAUZ9Dumu+KHE13mm+BoLcay0IQt9zkDIhkQPseBN141fzHHQCtYNc=
X-Gm-Gg: AZFdTZfHABn+iWWUuzwhi/gd5TpXEJoUcAlus4usRUD/KbXTMWgCbckLD50szxEaCB2
	heXx4RJGCOPMBeUqpXNoCmUt0pPjguv3uKFlUCsNkQDZBfrBidR1L0JChx2yduXHN09LUJ3n2hw
	TWYzy7MI40DM72Q/0Mjr7m2292FM0k9lKipNoMIWsEo/fc1f44jApibJUGefG3oZk4xfLX0Mqov
	JYk89nk+CMD4lJkCci/b7Kmy4VVjjeUTsp7Xrlo7DzHrsWc/xxqJg+0LmFPP9o5pxNlNMMNKz75
	FRwUqbWcJ1FTVqzb26lcUXqcFoLZ15W38jWUYIyVXuGvua/PrW0C7x+tdySPo8gvfNOUFw2OEw1
	kicIo1FeOsTkfeCbCYuSPY6EE+WW4mFFbdbENiqDllysqdwDEVxQazPHRMRsMJn6FaJ/KavmLFj
	7kgcvJtsdAJl7GkEFfIEVgXgewMA4kKAWjZlJq7P+XWOp1O9UL0/1XfAcqLjexhDgZYK4+0ZREr
	4uf8HIoWmHecLOb4QjDcAJ16V10ovLrTv8J6O7ZooeF4iSP5eSKfFbcDgyRmcTI46cpBMVqjQcr
	FHdGRP2Wu0z0e5qQUGIWiEXLgQF9O/+2yAYYktxC3V8WLRSFIlwoMraUf+S1W/saYNwevEqtHzL
	o/QeXHImJ3YdViu5Dza3UTA==
X-Received: by 2002:a17:90b:58ed:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9701a33e4mr3601869a91.42.1797578395159;
        Thu, 17 Dec 2026 23:19:55 -0800 (PST)
Received: from DGP100608209-01.huaqin.com ([103.117.77.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm1105124a91.2.2026.12.17.23.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:19:54 -0800 (PST)
From: Cai Chen <chencai5@huaqin.corp-partner.google.com>
To: linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <benjamin.tissoires@redhat.com>,
	stable@vger.kernel.org,
	Cai Chen <chencai5@huaqin.corp-partner.google.com>
Subject: [PATCH] HID: core: Initialize hid->inputs in hid_allocate_device()
Date: Fri, 18 Dec 2026 15:19:42 +0800
Message-ID: <20261218071942.3782604-1-chencai5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.43.0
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

The hid->inputs list head is currently only initialized in
hidinput_connect(), which runs from hid_hw_start().  However, a
transport driver may call the HID driver's ->reset callback before
that: i2c-hid treats a zero-length input report as a completed
(device-initiated) reset and calls hid->driver->reset() from its
interrupt thread at any time.

If such an interrupt arrives while the driver's probe is still running
(i.e. before hid_hw_start()), and the driver's ->reset callback walks
hid->inputs (hid-multitouch does so through mt_release_contacts()), it
dereferences the uninitialized list head and the kernel crashes:

    pc : mt_release_contacts+0x5c/0xe4
    lr : mt_reset+0x30/0x70
    Call trace:
     mt_release_contacts+0x5c/0xe4
     mt_reset+0x30/0x70
     i2c_hid_irq+0x15c/0x210

This is observed on a Chromebook (MT8186 based) whose touchpad
(093A:1806) raises such an interrupt during hid-multitouch probe.

Initialize the list head at allocation time so that it is always valid.
The existing initialization in hidinput_connect() is kept, and is
harmless since the list is still empty at that point.

Fixes: 47a9acc1e720 ("HID: add HID device reset callback")
Cc: stable@vger.kernel.org
Signed-off-by: Cai Chen <chencai5@huaqin.corp-partner.google.com>
---
 drivers/hid/hid-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 7a3bc4fdce4c1..c96568ce743fe 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2611,6 +2611,7 @@ struct hid_device *hid_allocate_device(void)
 
 	init_waitqueue_head(&hdev->debug_wait);
 	INIT_LIST_HEAD(&hdev->debug_list);
+	INIT_LIST_HEAD(&hdev->inputs);
 	spin_lock_init(&hdev->debug_list_lock);
 	sema_init(&hdev->driver_input_lock, 1);
 	mutex_init(&hdev->ll_open_lock);
-- 
2.43.0

