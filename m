Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644879;
	b=jidAoDgu07YYmo3IbKWNZF+DRNtwQX0aZwUqZ104toryYXyP+3qjackSTLfDkumO4rCc
	 xoO4jiOWTKJauC49qcYehk52oO85zLIcfXYFvj/jzCQAd3L+rWbBSZQI8Aok/+egLGyCZ
	 XXLuhMS3esMwRQ0/myIcDIw0pIjMVt2Wp0nCzLY+TkvwF7kUIPX0SJxjmcjcyeh9Xi+/L
	 TGRCfx4oZBv1AMK15x29gjPVWbW53lZOSKJXnoHfZDCZAJwjuW4N2Mmx/lcWBSsF5gp3e
	 wTrl3lL4+wW4178pN1pwCxNxq+UnndEwoLfDrYHMlD1FuSuAJ8EsDXNU0IzhqYvV4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UPJ30hO6+qNgq1lQZtSQYzAzCaymawbwT8F8BiT/x9U=;
	b=VUJf9S2JlB/idcpAiDDeNMNJKveWYLpevvLgW4zvZB7NMda/Ukr0HyRnuket4P+maESs
	 8vDnxgW9pFwahSUqrNHF7S+voCGMaaHiIeD5JCpthUbLYy51VELB7djddDy1/nrUjwfo8
	 baKn76gjyzICICSKJRCFmruUYhJYu1IqWPbK4FGoz6BcMYhj7saduJzITa28dYyCCuHLi
	 PM0VUTybHrF/sr8xlvgFHhONBiX7zednTKLDZbaiDdnY8NpN6jmcM0HAKnrpinZXuMJSh
	 +LqAFe8yjKOTEJDKP1Yv6O+jzLRMVy7Qk3Dhk5xVwMkIX4G0UUMA9umFQnckHaz/NNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1i2IcCY;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8353606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8353606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1i2IcCY
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so4262958a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644878; x=1799249678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPJ30hO6+qNgq1lQZtSQYzAzCaymawbwT8F8BiT/x9U=;
        b=M1i2IcCYOlyB0ZGRP1isKJPpZUtetRy+YPQzcpwFqJfXrRVCPM3mX1I3LLMhNvITvs
         ASZliVSUNwrbZyrhJ5QMyWvOZcBr39EgSi+6HZGsN0zQFuWw/3dfC2UAhAk+PS3VYlb1
         1CTPPvg+aBOJhBKWj8eBd1gwgzo1SbACNnGnFX51Rsj8U+V8A1lnGngZxNtegu/jCX1E
         TPfiEHwU3BJLPpAmwrtVSgAAW0YTh4wgDXSSgIi9TpBZvOiMT+gaZAOB7Mzjtecdqrtk
         A0wM0Smc5SV1u3kAAIGedcjjZ+FZ0ReCVcuRR/N/R50eyS3Em3OkbMLeJqKBAgD4eKP9
         CN3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644878; x=1799249678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPJ30hO6+qNgq1lQZtSQYzAzCaymawbwT8F8BiT/x9U=;
        b=oWPgOT5riak54tZnyDdBLxQPIpepJQvDOckVbKVnN3VgqO6XhndChPB32MYVv2TJ+b
         /TkN76xu2I+Osb/lzZ0QxBLrLvjyhQkYzkE0w4fAwgTJtVj8KvdqtoTw6N4RG6jAn/c4
         SLl2CyV2GUniiB4wpHiBY6fn7tNZND8UntwflYQ2r2wSGeCVdF6+VovKiGuU1m/Pg0Sp
         21nnqathKlD7iDhhbAw4vnkN9rLKmjgJJ8a4XfpPX9HlghTCgug9TCnaI6aOTyjwCNGt
         l1C8r6RuhqO410r/gBLQwKOda+mWfH7q9IHx6SJXyS8SNcWup0MaissAXJPcG2IMnWzr
         I5Fg==
X-Forwarded-Encrypted: i=1; AL+hErH/f8y4yF5WLaEkdUp6m3uT0kMZ8R+RKZJHeHWo/EGVOQ+3uUPyV8yKgVPxn6SA/O6364uc4Zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFde4ussVpIvVIzEbYUElpGhYJCMXJfoAVwI8XOJ08A3J2wpFwp
	ocbCEFmAFEC1L8MlYXDHlKPZr1OY3IKIsG0GanuUXxpExIJFK2XZqJBx4QVyz7KmK0I=
X-Gm-Gg: AZFdTZf4uJcZeHNWyqXH4kfeIMuFeayQlVcb/AcX/FWBksNQI0ZR5HzXif1Hrw31XC5
	jbypSYePeSumQsc62XA5KRefo1gj99hiRERSy3gsrpiNfPOgqwmvanyS1KhzJccROHrmrj7mcMe
	Ns++pwUw2cgDKyfne4YwW57wUahJj477vP5gv56hM3HtQanJclVLlE04/uv3YlnFlHnE316dWKl
	8+EpAAFecMcyK32XCzJPKXTvprgJ43BmV2E3UVujkAPKUKHxuBkR5Z+m4iQUhhqJhMPOSrn29bE
	m+12HypG8W1cLr/PSHFUxpS89tuzcua/hqbiNE5OcZiy56btNOMAon1pFVZ2MfFBfX9iF68dSTm
	+UgIHINBtWlPHo8Jj3Ehn8llL21paErABOQ7+XzM3xoScuxEbKwd4SM3CAWXV6iwIVtulUACrvI
	ZFJspGxK5gi4U2a14TRj121H7sjUYGOmUOBMyhNmHVR6EMvra2bVLN+QwyOGLi9F0x3GM3uT1Bo
	HWnA9vs6ly+4KAICuBGpP4LRbnctv0jh9pv7qWfnt7kTL0zr+Ct7H+UgMTXLelYe0evx5XK/ex5
	TzH3KqRXRSycxf3wEqSKTZGs1dx4M8FFzww=
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr15252894a91.4.1798644877942;
        Wed, 30 Dec 2026 07:34:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm29700945a91.4.2026.12.30.07.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Song Xue <song.xue_1@nxp.com>,
	Alex Zhou <alex.zhou@nxp.com>,
	Amitkumar Karwar <amitkumar.karwar@nxp.com>,
	Neeraj Kale <neeraj.sanjaykale@nxp.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btnxpuart: run ps_cleanup() after hci_unregister_dev()
Date: Wed, 30 Dec 2026 23:34:32 +0800
Message-ID: <20261230153432.1757162-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In nxp_serdev_remove(), ps_cleanup() currently runs before
hci_unregister_dev(). Inside ps_cleanup(), ps_control(PS_STATE_AWAKE)
can schedule nxpdev->tx_work via btnxpuart_tx_wakeup(), after which
ps_cleanup() cancels psdata->work and calls mutex_destroy(&ps_lock)
while hdev and serdev are still active.

A concurrent btnxpuart_tx_work() or HCI shutdown traffic initiated by
hci_unregister_dev() can then call ps_wakeup(), locking the destroyed
ps_lock mutex and re-scheduling psdata->work after cancel_work_sync().
ps_work_func() may subsequently run after hci_free_dev(hdev) and devres
release nxpdev, causing a use-after-free. If a wakeup IRQ was requested
via devm_request_threaded_irq(), its handler can also dereference
nxpdev->hdev after hci_free_dev(hdev).

Wake the chip while serdev is still open via ps_control(), unregister
the HCI device first, free the optional wakeup IRQ, and only then shut
down ps_timer, disable psdata->work and tx_work, and destroy ps_lock
before hci_free_dev(). Also clear psdata->wakeup_source and skip
disable_irq()/device_init_wakeup() in ps_setup() if requesting the
wakeup IRQ fails, so nxp_serdev_remove() never frees an unrequested
IRQ.

Fixes: 35237475384a ("Bluetooth: btnxpuart: Fix random crash seen while removing driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_BT_NXPUART=y, make W=1,
  0 warnings). Reproduced pre-fix destroyed-mutex warning and KASAN
  slab-use-after-free in ps_control/btnxpuart_tx_work and verified
  10/10 clean iterations post-fix in QEMU with a mock serdev harness;
  not tested on physical hardware.

 drivers/bluetooth/btnxpuart.c | 36 ++++++++++++++---------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index f219bd4..31cf3f2 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -420,14 +420,6 @@ static void ps_start_timer(struct btnxpuart_dev *nxpdev)
 		cancel_work_sync(&psdata->work);
 }
 
-static void ps_cancel_timer(struct btnxpuart_dev *nxpdev)
-{
-	struct ps_data *psdata = &nxpdev->psdata;
-
-	flush_work(&psdata->work);
-	timer_shutdown_sync(&psdata->ps_timer);
-}
-
 static void ps_control(struct hci_dev *hdev, u8 ps_state)
 {
 	struct btnxpuart_dev *nxpdev = hci_get_drvdata(hdev);
@@ -551,10 +543,13 @@ static int ps_setup(struct hci_dev *hdev)
 						NULL, ps_host_wakeup_irq_handler,
 						IRQF_ONESHOT,
 						dev_name(&serdev->dev), nxpdev);
-		if (ret)
+		if (ret) {
 			bt_dev_info(hdev, "error setting wakeup IRQ handler, ignoring\n");
-		disable_irq(psdata->irq_handler);
-		device_init_wakeup(&serdev->dev, true);
+			psdata->wakeup_source = false;
+		} else {
+			disable_irq(psdata->irq_handler);
+			device_init_wakeup(&serdev->dev, true);
+		}
 	}
 
 	psdata->hdev = hdev;
@@ -585,17 +580,10 @@ static bool ps_wakeup(struct btnxpuart_dev *nxpdev)
 static void ps_cleanup(struct btnxpuart_dev *nxpdev)
 {
 	struct ps_data *psdata = &nxpdev->psdata;
-	u8 ps_state;
-
-	mutex_lock(&psdata->ps_lock);
-	ps_state = psdata->ps_state;
-	mutex_unlock(&psdata->ps_lock);
 
-	if (ps_state != PS_STATE_AWAKE)
-		ps_control(psdata->hdev, PS_STATE_AWAKE);
-
-	ps_cancel_timer(nxpdev);
-	cancel_work_sync(&psdata->work);
+	timer_shutdown_sync(&psdata->ps_timer);
+	disable_work_sync(&psdata->work);
+	disable_work_sync(&nxpdev->tx_work);
 	mutex_destroy(&psdata->ps_lock);
 }
 
@@ -1992,8 +1980,12 @@ static void nxp_serdev_remove(struct serdev_device *serdev)
 		}
 	}
 
-	ps_cleanup(nxpdev);
+	ps_control(hdev, PS_STATE_AWAKE);
 	hci_unregister_dev(hdev);
+	if (nxpdev->psdata.wakeup_source)
+		devm_free_irq(&serdev->dev, nxpdev->psdata.irq_handler,
+			      nxpdev);
+	ps_cleanup(nxpdev);
 	reset_control_assert(nxpdev->pdn);
 	if (nxpdev->pwrseq)
 		pwrseq_put(nxpdev->pwrseq);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

