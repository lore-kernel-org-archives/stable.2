Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299699;
	b=pMbtZpKApfbtEIIEc0lGJ7vOTjBj61ADRPTC7GtPfur24eSu6NwECKd/J1NYqS+TEhDy
	 ZXsI8pnH8yGV5R0kxsaRb3QNjJM9Du2UNXplkOaWV2boqDeUHzpG1S6CCu3ec80CYZ/jl
	 Np2tlIc6qIlUex4eBoxEj0jH8a9osK53Ssb7gz4Gq4LwjH3C1oKLEApEENGUox0eM8XJ3
	 +7noQuCSe0Qh5PTELMYJ1DPxEr//YeeJg6hKervEGMnVU600jz4KYYyinfzXJmWcr4Vho
	 yTCVoiG/yy0lZB4eJkN1C2StPEFcaBaH/opeDGkl0o8TUrJFl8FqhvacGq6N4We7PNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ihYyVPcRLPMAb7sb+qGTO0Tn0eqWOsQgiuxcYt02XgU=;
	b=DVs8/PuSExfYdGWcBaNOcFCkmtrHusomj4Ll9ooWguGv8Nh16MbLdvVgVzUPhoYPYDlu
	 nd9q5f07hcS8ReLsJZbGRSr1JObXyCzj85BPYufp7cVmH+ngYYZzPmxunwN47XKQ8rIk7
	 ITM/UY6GXf5p08SmpAV5aT7nAy5BfB7CJ5AAZSIpNb9b+YOWItWJV6057LYng/du5Rg9P
	 oYlv+Z+OCgLaRclmyMNqcuIaIbsG64yuDEkkbJDvdSJkiMOHuhrLZuveR3RoxXXY2Yhrb
	 sKSnsMyYYwIfPylCxnI42J/9oyrRiF6qVDmBQsWLqN9qVLa1wPmWP5vGnKhmQRErwvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHsUeIPw;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A7F606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 15:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHsUeIPw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so2634505eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 07:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798299698; x=1798904498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ihYyVPcRLPMAb7sb+qGTO0Tn0eqWOsQgiuxcYt02XgU=;
        b=bHsUeIPwh9IVwLRODs+FLCHFlnV51R2F1LQ7dtz0kq58cEzG4vUMLBqVoUP0ah2xZH
         opnmknGV2sFPIkmgACnXpcX6Ge7zq20D8JYxq38zfT7jdSxAHKntszLsSJeodLMSdHRy
         R5DhYRa6Km97sAcetBCCnM827D8a/uyuhsqw5PsKlCKPn50OKSQrYWjUebOeSq3HYH+n
         XLuouiK1G1Q/uxzE9Y9ubFIR+LO9vcGt5M1wuVzsTbqoiksyZYigfVt0Gn1NXpLfjk1M
         l+O9jhoy+1vo/9ZFo6Qs4nHGH8Do5rKyZxY8elPX4NllgXLs9MaEO6kTgkR1yQSROzmY
         KprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798299698; x=1798904498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ihYyVPcRLPMAb7sb+qGTO0Tn0eqWOsQgiuxcYt02XgU=;
        b=nXYGFPqPfL4vGnYvmANQLB508kSNaq5aO/PePW6QEUfrKuPBSq8xrXbcolpxXCfkEy
         8XOl5TCKPS7ClwQ8/sgt9/wxT3y2Waw2MSqqX+PiYdrEnBhZbjsC/Tw1jBsalhw5aQI0
         ITptezOw4torkXMPOYJcJ6crdLJTB71CJIDJCDJstglRQ9EJYju/gAmdvTprhoTpGv9w
         sTN6SfpVaK29rtPgFMJ8cnnsuOT41bHAVR8qN34X8wvzN9xbaw9ea1slPOsvWUpR7R/g
         vxp65qbUS+V8wV1j2WVzfanQZSpKbv4gFb10hNt2D5egWF3RdqRPDCTqQMO3PvqfR75S
         wbQg==
X-Forwarded-Encrypted: i=1; AL+hErGNhfX8bp9GQtK7nWIn3w0ZN84iddOhiqvA31gBAUzgCaNVeDLOulSpjgaMBYiXafrwNDaHICE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDl3uvqe2U2HUy4dFAF68S0okWQkKzFGaehQQmyc1UlPrTKCC/
	gVWAeJbKn5Ii7SH6H3X7JhFPXuL9Bypy7HZxG1vw4LiOsw5lpkQKJpP5
X-Gm-Gg: AZFdTZfUEPfl7TTw/Uf5ZfufQWsjX+8gLzRCF+ExNyyASuOS55snHjRZTLv7ASrPw1w
	vdFk7XGcgSsoUQeFLeztrYFdkSVfw2Mn0clackEapFDH3lpWsnDRRwyX41vCnTSzBypTHkrtV8E
	xLf4jRxxX8Ouxfa/POtDTS2WcVE7982NzECdhZxcHOf6e0P9Ck8zCCU0zM5oitTOtunQ7htNeEV
	9w/X3tk3nsuEI1RPwuW9X7RVwtTZI9YfoJER0DmZKy6kCCpvnJGqgceR/kqLamt4akD02soYBel
	k2VBaS3gKtN7ry/qc8fgkZLukvOs2Vr08bLQjsn4EJx8wZBUIFhia8zkRWfSaAvW21DaRMxVed+
	NEw5Z76Cl+6whcuOWompAM3/xCmFjaHhgHQ2mejIddvK3vS0AHSlBVl9E6OUSz9Tgq6qNuIbJ1p
	T85y2KlWA2lpFtsZaAFGm6c985HjhjjeYmeY6ZUIuy4JLgh/EvGUgogTK0dAnDjLvO7/w2BGuds
	zz9b8BeUGn2LProNs97phsSgDEQihJMrbh1U/lAYPnqwbPRZz90ck6DNpPuULc2HkVFxLAFkN7U
	42XIWT9l98BovCC564iEQ9WYk4F1YgeVqwCJJm4cn2Ad9uHy+RmabbMoe+fQeMv30Q6cvbGr9mD
	sGifbHJLxf+k6ifgS5k5J8QM=
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr4628016eec.12.1798299697614;
        Sat, 26 Dec 2026 07:41:37 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm37629051eec.29.2026.12.26.07.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:41:37 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+66c3f58096d0bde8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usbip: stub: keep URB array state consistent on errors
Date: Sat, 26 Dec 2026 07:41:03 -0800
Message-ID: <20261226154101.1108001-3-bestswngs@gmail.com>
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

stub_priv_alloc() links a zeroed stub_priv onto sdev->priv_init before
stub_recv_cmd_submit() allocates the URB array. When an allocation
fails and raises SDEV_EVENT_ERROR_MALLOC, the usbip_event worker runs
stub_shutdown_connection() -> stub_device_cleanup_urbs(), which loops
from 0 to priv->num_urbs - 1 and dereferences priv->urbs[i] before
calling stub_free_priv_and_urb(). Setting priv->num_urbs before
kmalloc_objs() leaves priv->urbs NULL with a non-zero count on
err_urbs, causing a NULL pointer dereference in cleanup:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  Workqueue: usbip_event event_handler
  RIP: 0010:stub_device_cleanup_urbs (drivers/usb/usbip/stub_main.c:356)
  Call Trace:
   stub_shutdown_connection (drivers/usb/usbip/stub_dev.c:191)
   event_handler (drivers/usb/usbip/usbip_event.c:79)
   process_one_work (kernel/workqueue.c:3522)
   worker_thread (kernel/workqueue.c:3606 kernel/workqueue.c:3687)
   kthread (kernel/kthread.c:436)
   ret_from_fork (arch/x86/kernel/process.c:158)
   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
  Kernel panic - not syncing: Fatal exception

On later failures, err_urb frees priv->urbs without clearing priv->urbs
or priv->num_urbs (so cleanup reads and double-frees the freed array)
and leaks any URBs already allocated by the !support_sg loop. Set
priv->num_urbs only after kmalloc_objs() succeeds, and on err_urb free
any allocated URBs (clearing transfer_buffer first so URB_FREE_BUFFER
cannot pass sgl_alloc() pages to kfree()) and reset priv->urbs and
priv->num_urbs.

Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driver")
Cc: stable@vger.kernel.org # 5.4+
Reported-by: co+66c3f58096d0bde8@bugs.sh
Closes: https://lore.kernel.org/all/J3vQPnNHSkQ6YUiFvu1bk8ai3Q8aZ7a9J1Y7%40bugs.sh/
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Expand commit message to explain the cleanup path and reproduction
    details (Shuah Khan).
  - Free any partially allocated URBs in the !support_sg loop on err_urb
    (clearing transfer_buffer first so URB_FREE_BUFFER does not pass
    sgl_alloc() pages to kfree()), and drop the stale comment.
  - Prepared with AI coding assistant help (changelog refinement and
    !support_sg error-unwind review).

v1: https://lore.kernel.org/linux-usb/20260912083925.587987-2-bestswngs@gmail.com/

 drivers/usb/usbip/stub_rx.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index 1e9ae578810d..5f223194d6f9 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -476,7 +476,7 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	int use_sg = pdu->u.cmd_submit.transfer_flags & USBIP_URB_DMA_MAP_SG;
 	int support_sg = 1;
 	int np = 0;
-	int ret, i;
+	int ret, i = 0;
 	int is_tweaked;
 
 	if (pipe == -1)
@@ -534,10 +534,10 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	}
 
 	/* allocate urb array */
-	priv->num_urbs = num_urbs;
 	priv->urbs = kmalloc_objs(*priv->urbs, num_urbs);
 	if (!priv->urbs)
 		goto err_urbs;
+	priv->num_urbs = num_urbs;
 
 	/* setup a urb */
 	if (support_sg) {
@@ -570,9 +570,6 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	} else {
 		for_each_sg(sgl, sg, nents, i) {
 			priv->urbs[i] = usb_alloc_urb(0, GFP_KERNEL);
-			/* The URBs which is previously allocated will be freed
-			 * in stub_device_cleanup_urbs() if error occurs.
-			 */
 			if (!priv->urbs[i])
 				goto err_urb;
 
@@ -640,7 +637,13 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	return;
 
 err_urb:
+	while (i-- > 0) {
+		priv->urbs[i]->transfer_buffer = NULL;
+		usb_free_urb(priv->urbs[i]);
+	}
 	kfree(priv->urbs);
+	priv->urbs = NULL;
+	priv->num_urbs = 0;
 err_urbs:
 	kfree(buffer);
 	sgl_free(sgl);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

