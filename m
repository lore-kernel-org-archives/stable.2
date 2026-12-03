Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319711;
	b=CF36JSX6HvsM1xreOsRe1EtkOfWjZpxYoJ2rllO4YZZw4ZEoWE1elAWLHWFo77tZ+rmQ
	 2K3OwuzprwZpmmL1M/To4FvaQqTzGa5pDMOQ2vOgAyhbvCkRvM2z6B+gfZU/Ed6GYXfnL
	 FmmzDTPs1SG3Crsi6IrQx3/TdqJxug2h6/u2vGGOnzaAC20enM9rOuHN0i5vx3XvdYwgC
	 ZPWThUdQ0uXrrkqSI8l4qtgMMle0wo7emttAVRIlUpVlVD+32FxGx59yCI1JFBQPzD3TC
	 v1JZCWlqTR48HZBqlusNNXCb+Q22lsDtrAmZ4AnF/05Hq70R/Fl4DEdvLv/YddR+UWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UXhwZiqZl6HcCmpPon+/G41xuXZplPBjeloRUHKQVs=;
	b=JvwaZIe39x6mNWBKONnjbaX+m8TSxzI5fvWCd/RWAn+18tt9mLIDE0tIdRLMCzNpZoCK
	 pTpzmZE+RHWu4iIzPvTpCelZNPc4qDaH22c+L+/0xxLzjhx5vB2K0eIwjRuBZnygRPahd
	 3C5BNMG2wBEKGmzC4AqXUoYQeyNXGSSR9/k9BJCMB26rvJCB3JM7U26iNxNL7ArHHS7SM
	 cdPRVyaUIPjVEmr5lmynI9eLSIq1l6P6EGdHUynzNkvhwPhdPZdx5WA4mGT27z9tQorsT
	 5+MwetSa74snH50UNnmF/5xXic2o6qU32mNIErbu3aSHN+Sw8+xY1tGhNxH4dQar3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXKrbxS+;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A9B606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A9B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXKrbxS+
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f06ff94acfso1096575ad.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319709; x=1796924509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UXhwZiqZl6HcCmpPon+/G41xuXZplPBjeloRUHKQVs=;
        b=yXKrbxS+pYJqS7UuFJj7E+JPS6m6+yGgr8UB1b/SSFG9c3MwyQLdcW6YvpNIE/fAL3
         Q/osVDpqztAUyHJ/O8y4Hxb0WpTNF6zUzRUoauk+loJb+T0NJEqjcukD4TQAGNv+WVfV
         W3wTz5FBHTIGux1/QphDtSk/aslfwy7oPqbRQCyRAf9ZlBFW1V4ouH6hM6RWiWD4j+3F
         mS/IePfa2BzaHBVxj6VeyUUpxyIdGXbV/kUbg40nvp9lmRN70sIVD5P2g05r7UpMqurx
         FktaXxYvJIMlngIk3IEJisAtvuZUItI4+1T/bJ0Ysjms2yiuD+GKUu2V+ngWiZiO9qKn
         MgIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319709; x=1796924509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UXhwZiqZl6HcCmpPon+/G41xuXZplPBjeloRUHKQVs=;
        b=YxMzJZhPF2VcAGL2Uf6Fh2WBu1uaNAax2lp59WXedukmHqCTMfgWguYu3FCjchp044
         oORrII86hCTl/RPE8h05Ht6NTVrYa7yW4VZKHspdKVxdR7YysUxFEgNBpxaS1xXBZx04
         VSrX2uSx4wrdlIy0ZAIwuabLTimk7URnk/cTLCQ2tHkIn2X7URu+1tOlU/1LMG+YNQf4
         pRTiscK2TkS6nxgSVJMK+8ZkFCxdns4nVQqAMKoM0cntsyL8iCb16MqfJa+hzxaGj1Ch
         mG13bqLiee6FAqkjKL39zOR5cnalpRmpRb7exqQhaPwgDnCuOFs9VtYrbJMasadrdrrS
         l88Q==
X-Forwarded-Encrypted: i=1; AL+hErHri+J8kJHKfy0dhkcHATGOTtUnuN1hW5zXfyen3dnisvf+6Er4UtXxaDeisprz2YzY5yHgzhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mQniLm90dGWjBqHJKY37pqOnqXEqSJusHzwCIIUX3LwQRyajC
	yuBLmphfO4nZa3nbbIQXBR4WjqZ/YiH1ezNJpeyiOHGJ9lOxAtIGkh9h
X-Gm-Gg: AZFdTZd3BDivGly7BDK9ggtDUSWDechxQ3LaI7feUo7bemn8OImLMdzpN01Nv9Zhylb
	9Te/QyZncuQO5cwl/83GK1uvSPDl6GAOCS9mWefBK8kbP0gsV5cqCBsr5LiGSagJ25YZyofXFMu
	9GvJTwDcZ96bDHiGNLDsybzKyceoMEKwUQ8S6x4NPuwKntLRadn1c4VcwuupeVtJ/BXsVvwsshV
	xYaHQDiD4UGxHICkycNT5K1QKZwQCzQcRLrhTsrhpEMHOxofZG3ZOOplzU8p+Z6r71B04BkSxvQ
	RjS3y7LQkoqridgF9sHvyAP1lQ4ZLdxhNx77w+lllIzRZFj7ySyF/nIMAPweMQpVIe6VecfsuMr
	lkyU2uAx4WrHeEjgeM3XwWjvmsqFLtIxKzObWoqR5svtOTyQ9RzjI3zXUZHPV7n/e+2iNIQUz+6
	EY8+bmy5QIdLRO/Vlbpx79qm427E9ngRlMHtgKI+Fn7OnZSdaH4wu8cDOXkRAzBKqqXDg2hI7+Z
	DzZXi9N8ha1PnkRZR64XCqQZEtvuvfHfzf2hwfZsTKdkJ6j2Mt+XFp1Rxs07veXBcTtUoDNJ71T
	tA8LOkCjfVfIlhvr2srm/MNVBvrHoMX3AAB2vn1VcpNf8H4m
X-Received: by 2002:a17:902:e80b:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f03f118277mr465226915ad.15.1796319709313;
        Thu, 03 Dec 2026 09:41:49 -0800 (PST)
Received: from localhost.localdomain ([115.73.20.187])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm195753145ad.42.2026.12.03.09.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:41:48 -0800 (PST)
From: Nhat Tran <nhat.tranminhk2@gmail.com>
To: nm@ti.com,
	ssantosh@kernel.org
Cc: afd@ti.com,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nhat Tran <nhat.tranminhk2@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] soc: ti: wkup_m3_ipc: Fix NULL dereference when the M3 fails to boot
Date: Fri,  4 Dec 2026 00:41:39 +0700
Message-Id: <20261203174139.55646-1-nhat.tranminhk2@gmail.com>
X-Mailer: git-send-email 2.25.1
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

m3_ipc_state is set by the rproc boot thread only once rproc_boot()
succeeds, while probe returns success regardless of the boot result.
The pointer is used both to tell wkup_m3_ipc_get() that the M3 is
available and as the only way remove() and the resume callback reach
the driver state. If the wkup_m3 firmware cannot be loaded, for example
because the driver is built in and probes before the root filesystem
holding am335x-pm-firmware.elf is mounted, m3_ipc_state stays NULL and
both resuming from system sleep and unbinding the driver dereference it.

On a BeagleBone Black (AM335x) with the firmware missing:

  wkup_m3_ipc 44e11324.wkup_m3_ipc: rproc_boot failed
  # echo devices > /sys/power/pm_test
  # echo freeze > /sys/power/state
  Unable to handle kernel NULL pointer dereference at virtual address 00000060 when read
  Internal error: Oops: 5 [#1] SMP ARM
  PC is at wkup_m3_ipc_resume+0xc/0x44 [wkup_m3_ipc]
  LR is at dpm_run_callback+0x4c/0x208
  Call trace:
   wkup_m3_ipc_resume [wkup_m3_ipc] from dpm_run_callback+0x4c/0x208
   dpm_run_callback from device_resume+0xf0/0x298
   device_resume from dpm_resume+0x178/0x2dc
   dpm_resume from dpm_resume_end+0xc/0x1c
   dpm_resume_end from suspend_devices_and_enter+0x25c/0x9d4
   suspend_devices_and_enter from pm_suspend+0x2f8/0x340
   pm_suspend from state_store+0x68/0xc8

Unbinding the driver, directly or through the mailbox it depends on,
oopses the same way in wkup_m3_ipc_remove().

Split the two uses. Set m3_ipc_state at the end of probe so it is valid
for as long as the driver is bound, and add an 'available' flag that the
boot thread sets once the M3 is running and remove() clears.
wkup_m3_ipc_get() checks the flag, so pm33xx still defers its probe
until the M3 has booted. The boot thread sets the flag through its own
pointer because it is started before probe assigns m3_ipc_state.
wkup_m3_ipc_put() keeps checking only the pointer, as it has to drop
the reference taken by wkup_m3_ipc_get() whether or not the M3 is still
running.

Tested on a BeagleBone Black:
 - firmware missing: s2idle with pm_test=devices resumes without an
   oops, and repeated unbind/bind cycles no longer oops
 - firmware present: the M3 boots, pm33xx probes, and s2idle still
   suspends and resumes

Fixes: cdd5de500b2c ("soc: ti: Add wkup_m3_ipc driver")
Cc: stable@vger.kernel.org
Suggested-by: Andrew Davis <afd@ti.com>
Signed-off-by: Nhat Tran <nhat.tranminhk2@gmail.com>
---
v1 -> v2:
- Instead of passing the state to remove() as driver data, keep
  m3_ipc_state set from probe and track whether the M3 is running in a
  separate flag, as suggested by Andrew Davis. This also fixes
  the same NULL dereference in the resume callback, which v1 missed.
- Retitled from "Use the device's own state in remove()".
v1: https://lore.kernel.org/r/20261120141139.55783-1-nhat.tranminhk2@gmail.com
---
 drivers/soc/ti/wkup_m3_ipc.c | 8 ++++++--
 include/linux/wkup_m3_ipc.h  | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/ti/wkup_m3_ipc.c b/drivers/soc/ti/wkup_m3_ipc.c
index eb6074a67ba3..7f9d67115ebf 100644
--- a/drivers/soc/ti/wkup_m3_ipc.c
+++ b/drivers/soc/ti/wkup_m3_ipc.c
@@ -569,7 +569,7 @@ static struct wkup_m3_ipc_ops ipc_ops = {
  */
 struct wkup_m3_ipc *wkup_m3_ipc_get(void)
 {
-	if (m3_ipc_state)
+	if (m3_ipc_state && m3_ipc_state->available)
 		get_device(m3_ipc_state->dev);
 	else
 		return NULL;
@@ -601,7 +601,7 @@ static int wkup_m3_rproc_boot_thread(void *arg)
 	if (ret)
 		dev_err(dev, "rproc_boot failed\n");
 	else
-		m3_ipc_state = m3_ipc;
+		m3_ipc->available = true;
 
 	return 0;
 }
@@ -695,6 +695,8 @@ static int wkup_m3_ipc_probe(struct platform_device *pdev)
 		goto err_put_rproc;
 	}
 
+	m3_ipc_state = m3_ipc;
+
 	wkup_m3_ipc_dbg_init(m3_ipc);
 
 	return 0;
@@ -708,6 +710,8 @@ static int wkup_m3_ipc_probe(struct platform_device *pdev)
 
 static void wkup_m3_ipc_remove(struct platform_device *pdev)
 {
+	m3_ipc_state->available = false;
+
 	wkup_m3_ipc_dbg_destroy(m3_ipc_state);
 
 	mbox_free_channel(m3_ipc_state->mbox);
diff --git a/include/linux/wkup_m3_ipc.h b/include/linux/wkup_m3_ipc.h
index 5e1b26f988e2..f4a8ab45ee30 100644
--- a/include/linux/wkup_m3_ipc.h
+++ b/include/linux/wkup_m3_ipc.h
@@ -29,6 +29,7 @@ struct wkup_m3_ipc {
 	int isolation_conf;
 	int state;
 	u32 halt;
+	bool available;
 
 	unsigned long volt_scale_offsets;
 	const char *sd_fw_name;
-- 
2.25.1

