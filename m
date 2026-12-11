Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995730;
	b=5d/vBA5cQQAkSMHUMrzZ6Eiwq2PWmvtw5qr9N/bP4jgEEvswjzNZKgq72srw5kH7PVsm
	 52mRdvSoo/BgZRAVmboVFCaWwHBPDBufDA9iKr0beztzMLL26HWHr50kgr9fkvJ1RGVn2
	 r2NP9/Sqc7+veZJynEkRgx19lZh03Qe4Z9baVHglQZ7sX/sJka5jEBJDcYYeNqMG1Z2yB
	 QQ3i3sUdi34axqxM82AmTBYBluA0wZDSN8Aq8Tcdpui3jNSeRbLIhcDTJlGXtj65zfe5f
	 Kfn72/ufBfH3siy/+PWR9iqFDEebs+oEb3d5WiotMkyCLEIf+WtLvWWHZVX8boNi+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995730;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=gHh8vJuSIiBuCRN1aR90OzSy+RiA0XAzlMX2gY+89nc=;
	b=dUtdJzom8hy5K6SZos6rtj4oh2h+FZ6lh2Ffn/KVC0a7k/tI/MwJ2JVCmCBEu+6B9MNK
	 USKTr6ARBzT3z4BSRro+8oomw8DIRtNurd1+ZN22JuES/Pf/bq71hTknlay5e8lEefh/p
	 tn12kq6/Xn0NtU+Me+Dy2qfKkIaF16q7KSgeQcqolnITyuzPVh1T4gAxlFhDrEEnYSqRk
	 vQjnn02yONeyRtOrfc9JtC+/LGVnbvdche0aGIvy2CxR8ponUQ8moJEUuNVU06z/ey+x7
	 kfOa7w8wmBnAttbwI5o8vAgUwCOXmiAxdnsePUt83nrypc711qs4zK1VP5RWbjhJUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GUDVDx78;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BF0606A31A;
	Fri, 11 Dec 2026 13:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GUDVDx78
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d0651d;
	Fri, 11 Dec 2026 21:28:43 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: sh_mobile: initialize the controller state before requesting IRQs
Date: Fri, 11 Dec 2026 21:28:40 +0800
Message-ID: <20261211132841.1383274-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2654ab11603a1kunm92aa8fdbdefda
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkxMVkIdThgaGUNOTB1LSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=GUDVDx78QGYjv2WVmlj4ZW4b3dzfTvvDxwG0qX1lW8nkHEVPMTMtRE2Ni1QSJidRXmz+A9zlsYoawnNGLH3qXXjpOFdYphU6np1Cc5kZhWAVpQy+qEfGaxJw9fic7TlEZKdU8gwlX5laoGqUSWS4IvvSk/ff44iUSIMNI+P56ZQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=gHh8vJuSIiBuCRN1aR90OzSy+RiA0XAzlMX2gY+89nc=;
	h=date:mime-version:subject:message-id:from;

sh_mobile_i2c_probe() requests the managed IRQ handlers before it
initializes the transfer wait queue and the spinlock, and before it masks
the controller's interrupt sources. The interrupt line is enabled as soon
as devm_request_irq() returns, so an interrupt that is already asserted
(a level left enabled by the bootloader or by a previous bind;
sh_mobile_xfer() never clears ICIC) runs sh_mobile_i2c_isr() with
pd->msg == NULL and pd->wait/pd->lock still zero. The handler has no
state guard and dereferences pd->msg->flags, which oopses.

A short trace from the instrumented run:

 BUG: KASAN: null-ptr-deref in sh_mobile_i2c_isr+0xa2/0x8c0 [i2c_sh_mobile]
 Read of size 2 at addr 0000000000000002 by task repro/83
 Call Trace:
  <IRQ>
  sh_mobile_i2c_isr+0xa2/0x8c0 [i2c_sh_mobile]
  __handle_irq_event_percpu
  handle_irq_event
  handle_simple_irq
  irq_sim_handle_irq
  irq_work_single
  irq_work_run
  sysvec_irq_work
  </IRQ>

Initialize the lock and the wait queue, clear the interrupt enables in
ICIC while the clocks are on, and only then request the IRQs.

Fixes: 7fe8a9993337 ("i2c: sh_mobile: devm conversion, irq setup")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

Tested on v7.3 (x86_64, KASAN + lockdep + DEBUG_SPINLOCK): the unmodified
module oopses in sh_mobile_i2c_isr() when an interrupt is injected while the
probe is held between sh_mobile_i2c_init() and i2c_add_numbered_adapter();
with this change the interrupt sources are masked before the IRQs are
requested and the same injection does not reach the handler (3/3 before,
1/1 after). Builds with default options and with W=1: no new warnings;
checkpatch --strict is clean. On master only git am and checkpatch were run.

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 1aefa1bb54ce..a322222b10db 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -887,10 +887,6 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	if (IS_ERR(pd->reg))
 		return PTR_ERR(pd->reg);
 
-	ret = sh_mobile_i2c_hook_irqs(dev, pd);
-	if (ret)
-		return ret;
-
 	ret = of_property_read_u32(dev->dev.of_node, "clock-frequency", &bus_speed);
 	pd->bus_speed = (ret || !bus_speed) ? I2C_MAX_STANDARD_MODE_FREQ : bus_speed;
 	pd->clks_per_count = 1;
@@ -910,6 +906,15 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 		ret = sh_mobile_i2c_init(pd);
 	}
 
+	if (!ret) {
+		spin_lock_init(&pd->lock);
+		init_waitqueue_head(&pd->wait);
+
+		iic_wr(pd, ICIC, 0);
+
+		ret = sh_mobile_i2c_hook_irqs(dev, pd);
+	}
+
 	pm_runtime_put_sync(&dev->dev);
 	if (ret)
 		return ret;
@@ -933,9 +938,6 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 
 	strscpy(adap->name, dev->name, sizeof(adap->name));
 
-	spin_lock_init(&pd->lock);
-	init_waitqueue_head(&pd->wait);
-
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
-- 
2.43.0

