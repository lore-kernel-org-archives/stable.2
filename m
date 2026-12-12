Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050526;
	b=yU2Sb1etnuGWeLZBUqJpz4v1DvZf4/1RnFaFyhkmot5c1wIW2w7KAI9/KIbVKrrNtHaF
	 c0XAFzLXo4RNDktGQrOZgrCC94WRgCjDy419pMuzC1LvmYQa6/vFz/cFYWdLRXG+Hfiu4
	 825+a1LlwXaX2aA7KdmTUQPeUZF/WIgxWyGjfLnerUGdW9Ljmvap1ugiTVJaNBsvaUIeK
	 e6QCQt4c4puAyP9q7h/xBFnw28YzdULkdei1Mht2NLW9zaxpLafh0bRS9nBFV2SdofObe
	 d7FEABqBmCreNNe4QzVhmeAM34JkomGjyq6HIeSDfKbXbjxt4L0yyE8XJ2GXqodVb6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050526;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=XHmNLpTiEib5d8pjRM0pU1UESiX3gVjTjKvRp82YwYc=;
	b=mTeQGIZZTdBbNt/ct6PVjIeR5QGY6Cu1jkv49TPQzrAdErR7oliU5weIgwmblI9ABz2i
	 niiD3BgVX6ah7HCN7HFbe3rD66L3+OPV7v6PrQ5nr8u02pqRprp0MzrtVs7cnf71HNTYe
	 0KuG9ZUNiZRM1R+gMQ+wzVhxDmdOOGv0gvBkSlwo35mb+i34UADZ5+u5OfcC257IKQss6
	 MDBImfQvT95dfis5JB1HcvRSV9rv8tTSLxh/JjWS7onh674EA8jFkX28yeEltWsaVqji6
	 meVCBN1osJV6ptKvrtb9SEr/IFE7fdIuSxhn73+gsHa+5QGuqmuZ3CfWP1CQEI0POSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gls1kJo7;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B39606A31A;
	Sat, 12 Dec 2026 04:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gls1kJo7
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa21b44;
	Sat, 12 Dec 2026 12:42:01 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Hans de Goede <hansg@kernel.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Vadim Pasternak <vadimp@nvidia.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/mellanox: mlxreg-hotplug: fix dwork before probe completes
Date: Sat, 12 Dec 2026 12:41:59 +0800
Message-ID: <20261212044200.2936825-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688ed94a03a1kunm7dc0c41010351c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSk5PVh9JHRoZSxofHUMdSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gls1kJo7dlIssPZFEdFA966JeWz35NmmXPsdf1n947InjJ6MIdwZr8Y6wGck+0P9SBuI6kzw41HOUzD2HVSshfmgj2fgjQqI3356KUqJla3yFCfw0Nz8w2kceIZ28iCXMmY9jXt+ZZUXZs62lO+pimZyS2NbCtCOdnlVQayxFMI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=XHmNLpTiEib5d8pjRM0pU1UESiX3gVjTjKvRp82YwYc=;
	h=date:mime-version:subject:message-id:from;

mlxreg_hotplug_probe() publishes mlxreg_hotplug_irq_handler() with
devm_request_irq(..., IRQF_SHARED, ...) before spin_lock_init(&priv->lock)
and INIT_DELAYED_WORK(&priv->dwork_irq, ...) run. __setup_irq() adds the
action to the shared handler chain and auto-enables the line before
returning, so on a shared line any interrupt from a sibling device during
the window between devm_request_irq() and disable_irq() invokes the
handler on a priv whose dwork_irq is still all zeroes from
devm_kzalloc_obj().
The handler unconditionally calls schedule_delayed_work(&priv->dwork_irq,
0), which trips WARN_ON_ONCE(timer->function != delayed_work_timer_fn),
WARN_ON_ONCE(!list_empty(&work->entry)) in __queue_delayed_work() and
WARN_ON(!list_empty(&work->entry)) in __queue_work(), in hard IRQ
context. The work is then refused by __queue_work() so no work runs, but
the kernel is tainted by the warnings.

This was hit with a stub shared IRQ line firing during the window:

  WARNING: kernel/workqueue.c:2606 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: mlxreg_stim_fir/83
  CPU: 1 UID: 0 PID: 83 Comm: mlxreg_stim_fir Tainted: G           O
  RIP: 0010:__queue_delayed_work+0x1d8/0x1f0
  Call Trace:
   <IRQ>
   queue_delayed_work_on+0x80/0x90
   mlxreg_hotplug_irq_handler+0x30/0x40 [mlxreg_hotplug]
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   </IRQ>

Move spin_lock_init() and INIT_DELAYED_WORK() above the
devm_request_irq() call. Both initializers are self-contained, have no
failure path and touch nothing that is only set up later in probe.

Initializing the work only addresses the warning. If a real hotplug
event is latched when the window interrupt arrives, the work is queued
and runs; mlxreg_hotplug_work_helper() then reaches
mlxreg_hotplug_device_create()/destroy(), which sends uevents through
priv->hwmon. priv->hwmon is only registered near the end of probe(), so
the work dereferences a NULL priv->hwmon before the driver is ready.
Only schedule the work once priv->hwmon has been registered.

Closing the same window with IRQF_NO_AUTOEN does not work for a shared
line: commit bee3ecfed0fc ("platform/mellanox: mlxreg-hotplug: move to use
request_irq by IRQF_NO_AUTOEN flag") was reverted by
commit 701b54bcb7d0 ("platform/mellanox: mlxreg-hotplug: Revert
"move to use request_irq by IRQF_NO_AUTOEN flag"") because IRQF_SHARED |
IRQF_NO_AUTOEN is rejected with -EINVAL. Moving the initialization and
guarding the handler instead leaves the flags untouched.

Fixes: c6acad68eb2d ("platform/mellanox: mlxreg-hotplug: Modify to use a regmap interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/platform/mellanox/mlxreg-hotplug.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

Tested before/after on a shared forensic kernel (Linux 7.3, KASAN +
LOCKDEP, x86_64 QEMU) with the unmodified driver.  The window is a few
instructions wide naturally, so it was widened to 1200 ms with a kprobe
on the return of devm_request_threaded_irq(); the device is emulated
(irq_sim virtual shared IRQ line, software regmap, i2c-stub adapter) and
a kthread on another CPU raises the interrupt inside the window.  With
the unmodified driver the three warnings above appeared in 3/3 runs;
with this patch applied and everything else identical, 0/1 runs showed
any warning and probe completed normally.  A variant stimulus that
asserts a hotplug event makes the residual path visible: a build with
only the two initializers moved (no handler guard) faulted in
mlxreg_hotplug_udev_event_send() through a NULL priv->hwmon; with this
patch the same variant ran 1/1 with no report.  On torvalds/master
b3b75d4f18c4 the patch was only git-am'ed and checkpatch'ed
(scripts/checkpatch.pl --strict); it was not run there.  No repro steps
are included; a reproducer is available privately on request.

diff --git a/drivers/platform/mellanox/mlxreg-hotplug.c b/drivers/platform/mellanox/mlxreg-hotplug.c
index 79a9d38440a4..b411e51559ce 100644
--- a/drivers/platform/mellanox/mlxreg-hotplug.c
+++ b/drivers/platform/mellanox/mlxreg-hotplug.c
@@ -694,8 +694,8 @@ static irqreturn_t mlxreg_hotplug_irq_handler(int irq, void *dev)
 
 	priv = (struct mlxreg_hotplug_priv_data *)dev;
 
-	/* Schedule work task for immediate execution.*/
-	schedule_delayed_work(&priv->dwork_irq, 0);
+	if (priv->hwmon)
+		schedule_delayed_work(&priv->dwork_irq, 0);
 
 	return IRQ_HANDLED;
 }
@@ -735,6 +735,9 @@ static int mlxreg_hotplug_probe(struct platform_device *pdev)
 	priv->dev = pdev->dev.parent;
 	priv->pdev = pdev;
 
+	spin_lock_init(&priv->lock);
+	INIT_DELAYED_WORK(&priv->dwork_irq, mlxreg_hotplug_work_handler);
+
 	err = devm_request_irq(&pdev->dev, priv->irq,
 			       mlxreg_hotplug_irq_handler, IRQF_TRIGGER_FALLING
 			       | IRQF_SHARED, "mlxreg-hotplug", priv);
@@ -742,8 +745,6 @@ static int mlxreg_hotplug_probe(struct platform_device *pdev)
 		return err;
 
 	disable_irq(priv->irq);
-	spin_lock_init(&priv->lock);
-	INIT_DELAYED_WORK(&priv->dwork_irq, mlxreg_hotplug_work_handler);
 	dev_set_drvdata(&pdev->dev, priv);
 
 	err = mlxreg_hotplug_attr_init(priv);
-- 
2.43.0

