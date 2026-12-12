Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049162;
	b=diQt14jHs3uzUjUWSJqfWRmYLauFgDbp7WHBtpSVr1j757bBSl3XLRjmVdnPohedUV6q
	 v1Gho5RYccR/GxxqZQHZ2c+u0ULy0kRGlrVvOYjpKU0mbPNfJFq08GsnchsdDPd7Y86H7
	 5oWy5QyPQmeYJzcgU4yXz8fSS2aBT3Efe5XcwMg0eDh8509gCOYYqatoPqyLqAm3y17Zs
	 2nyluH27Lj6fjhCoDMvve1Nsqit6qVILbCjhH/ErhIsU7x88bbi3XXRvipKr5K3rBLW6T
	 GEmo4m+cUoWLHg2Ax30LtnnMLkmVmLTY10I/8jpHNzPsR2zDkO4/EtcbTKl9BYkvH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049162;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=whKvd7oOqqWRp/vdw2W8DeIdSpv6rAVJK3uloaG7h0w=;
	b=U/+xy82z6K9niNnKxB8a+mznuTFx3Hh1jGg2i2xfehaC2nuL2oG5dmkpkASDDz4nZkgJ
	 bvnYMyrAv3p4iG+AMkM0MKY5T/WhzC0ju3U+jc/NCi1UgWCimO4Hzj4hdi6sEPWtrPYv7
	 Fbc5xNd6yEtWDObvtKGqh0V1gpxrc1OQhpd/X7gUmlirQyfdL0q8kKFiWbqNoT16jLpjQ
	 EbiKJ+Pqo356BkQPyMko8Ndr14Ll7Hsptho09t9gE9ZbVA1/tTIoIFCCPmMVrkDrl8e2V
	 UMhm/kOLZOLPlroAoNb3+bgz90q472qOroUVSIbr/lfCu4D0xcY+YHMo5FkvOm1UyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="hEhxtkz/";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00376606A31A;
	Sat, 12 Dec 2026 04:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00376606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hEhxtkz/
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9ddd9a;
	Sat, 12 Dec 2026 12:19:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-hwmon@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Cc: linux@roeck-us.net,
	joel@jms.id.au,
	andrew@codeconstruct.com.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	c_mykolak@mellanox.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Sat, 12 Dec 2026 12:19:15 +0800
Message-ID: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2687a064b03a1kunm154ff7d010234a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSBlOVhgaT0pCGBlCSU8fTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=hEhxtkz/vbbQmJn1E8tAp5pmUMiwGE+QU2tkyg4DtH5wIvdnyQ5ld+tG544z41FBWe5wsBWhezWR1bxYKxGkL127IZsjJvC6nqc5lHFTupXuK66q2KBMXYPfuVbQy7Wjk6ZoFXhauxlmUM3r7l8YHIBS71Bdrb9ATRMNhydiR1E=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=whKvd7oOqqWRp/vdw2W8DeIdSpv6rAVJK3uloaG7h0w=;
	h=date:mime-version:subject:message-id:from;

aspeed_create_pwm_cooling() publishes the cooling device to the thermal
core with devm_thermal_of_child_cooling_device_register() before assigning
cdev->priv and cdev->pwm_port.  The registration reaches
thermal_cooling_device_add() and completes device_add(), so
/sys/class/thermal/cooling_deviceN/cur_state becomes writable while
cdev->priv is still NULL: cdev is a zeroed devm allocation
(devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
dereferences cdev->priv to store the fan control value and crashes:

  BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
  Write of size 1 at addr 000000000000004e by task sh/81

  Call Trace:
   aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
   cur_state_store+0xe1/0x140
   kernfs_fop_write_iter+0x1f3/0x2b0
   vfs_write+0x5fd/0x7d0
   ksys_write+0xc9/0x160

The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
uninitialized priv pointer.

Move the two assignments ahead of the registration call.  They depend
only on the function arguments, not on the registration result, and no
failure path between them needs to undo them, so this only removes the
window without changing any other behavior.

Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa, KASAN): with the unmodified
driver, a write to cur_state during the probe window crashed in 3/3
runs with the null-ptr-deref above; with this patch applied, the same
trigger succeeded in 2/2 runs and no splat appeared.  The window is a
few instructions of driver code on real hardware, so in the reproducer
it was widened to 1000 ms with a kretprobe module on
devm_thermal_of_child_cooling_device_register() and the device was
injected through a device tree stub; the target driver itself was
never modified.  The patch also applies cleanly to torvalds/master
b83b037f934e and to the mirror master e844957d (no runtime test
there).  A reproducer is available on request.

 drivers/hwmon/aspeed-pwm-tacho.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 9e64b3d5a787..4b3ccab0cd87 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,15 +841,15 @@ static int aspeed_create_pwm_cooling(struct device *dev,
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_child_cooling_device_register(dev, child,
 								    cdev->name, cdev,
 								    &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;
-- 
2.43.0

