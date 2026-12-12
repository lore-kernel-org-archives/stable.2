Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050423;
	b=s8y7h1nhL7QxbihKP+p6F35PmB2cSn7SKUWnfXZbydjaC4FxIG0NO7ElgaYjDR+wUTm5
	 0Rs8VucGFxcFuMMI68zAHAlA3Yk5PBV2ua4U42GwoZKWyO0dpGDHr1jkbxy7BMWLnq2lp
	 aybEk0TzdaPx6G8+zf5pAUiTDYNDhPGy+aPHQFh304gxixODsCvSg1vsp+qpZ8wkJez2F
	 wXmyzCesaxfEfOrf94z+AbOMwVkPriHmuNuQQ0/BkdGBVM2f5po8xvD0xuLDIocA7pa8E
	 N81yooMK+M9/0TCzudjDMJikRQLYGZ4WbiP+MpUQcIWn3OfVe+e73rAeGUdTr6eWKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050423;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=kHWfKQ/h24ouRdSyB6qtBMI1Spz1TzklVXNc3AOmsjo=;
	b=UjmAdz+SGU6/zZEy7/Ynel4ezQYW3klC2O5kJPfQjaIoTQhM9/r1SbRReWCRQIusBapU
	 iqPot0ebfwYimR4ktNIWlNfiSeAig7c9XVIbtdweaPBb6YcYmyvhe0lTyJwQ1+ZEddbe/
	 9DxkQr6O6TzwzlKBz+9pUlNFh6iPqYvLE4/kEKWlhWrR/irJaSQHMCCw40K97TH7Stv+0
	 E8TvThZ7qvX792vUUop5rtnWjJDkbpsDIIE2o94B3YAXB8AucrYL009uO5ywSBByDD9RV
	 m1USLo8x2zCWE16cEixppukOCgUMKmPXafed4PRoSVK/+bpAxKQgEq6NJX7agDvQ0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=R85DAMpz;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951D2606A31A;
	Sat, 12 Dec 2026 04:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=R85DAMpz
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa1caab;
	Sat, 12 Dec 2026 12:40:18 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Herve Codina <herve.codina@bootlin.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Pan Chuang <panchuang@vivo.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: snps_udc_plat: init drd_work before notifier
Date: Sat, 12 Dec 2026 12:40:16 +0800
Message-ID: <20261212044017.2934115-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688d43fe03a1kunm4d383bac1033dd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTE1JVk8dShhIGRhOGk1PGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=R85DAMpz4ittOcoViHQrfw01jnMfoegnGhL6Umzq3IBaOjfloysT3Xbim8wvAoEbjXa7m+s4sqB6cBE6pLNTSoM2dnmhIlKf/dejGZ/4jW0yWmW3WFWOmtabq/SJ0sCTmhyLJX8MSlqYtTS5HI8E7ZApeZPVa7tQaJixGDQqbyc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=kHWfKQ/h24ouRdSyB6qtBMI1Spz1TzklVXNc3AOmsjo=;
	h=date:mime-version:subject:message-id:from;

udc_plat_probe() publishes usbd_connect_notify() on the extcon notifier
chain with extcon_register_notifier() at
drivers/usb/gadget/udc/snps_udc_plat.c:169 before INIT_DELAYED_WORK()
initializes the delayed work that the callback schedules (:183).  The
order is unchanged on master 07aa4b02beee.  udc comes from
devm_kzalloc_obj() (:107), so the notifier runs with a zeroed
udc->drd_work: timer.function == NULL, work.func == NULL.

The notifier takes effect immediately (raw_notifier_chain_register(),
kernel/notifier.c:507 on master), so an extcon state change arriving
in that window calls usbd_connect_notify() (snps_udc_plat.c:95, the
same line on v7.3 and master), which runs schedule_delayed_work() on
the uninitialized delayed work.  That trips
WARN_ON_ONCE(timer->function != delayed_work_timer_fn) in
__queue_delayed_work() (:2715 on the 7.4-rc6 tree the trace below
comes from; :2720 on master), then
WARN_ON_ONCE(!list_empty(&work->entry)) (:2717 on 7.4-rc6; :2722 on
master), because the zeroed list head reads as non-empty.  The
callback passes delay 0, so the timer is never armed and the middle
timer_pending() check (:2716 on 7.4-rc6; :2721 on master) never
fires; __queue_work() runs next and bails out at
WARN_ON(!list_empty(&work->entry)) (:2527 on 7.4-rc6; :2532 on
master), so the work is never queued and the NULL work->func is not
called.  The run ends with those three warnings; with panic_on_warn=1
the kernel panics.

Trace from a 7.4-rc6 debug kernel (292ac9b693fa, KASAN + LOCKDEP) with
an snps_udc_plat module built from the v7.3 source (the probe order is
identical to 7.4-rc6/master).  The natural window holds only the
following extcon_get_state() call, so a kretprobe holds probe for 5 s
right after extcon_register_notifier() and a kernel thread fires an
extcon state change in that window (task names sanitized; ? guess
lines dropped):

 WARNING: kernel/workqueue.c:2715 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: repro/85
 CPU: 1 UID: 0 PID: 85 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
 Call Trace:
  <TASK>
  queue_delayed_work_on+0x80/0x90
  usbd_connect_notify+0x46/0x60 [snps_udc_plat]
  notifier_call_chain+0x5d/0x1e0
  extcon_sync.part.0+0x149/0x360 [extcon_core]
  trig_fn+0xd4/0x110 [udc_env_stub]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>

Move INIT_DELAYED_WORK() above the notifier registration so the work is
fully initialized before the callback can run.  INIT_DELAYED_WORK()
cannot fail and only takes the address of the static udc_drd_work, so
moving it adds no failure path.

Fixes: 1b9f35adb0ff ("usb: gadget: udc: Add Synopsys UDC Platform driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on the 7.4-rc6 debug kernel (292ac9b693fa, KASAN + LOCKDEP) with an
out-of-tree build of this driver from the v7.3 source (the probe order is
identical to 7.4-rc6/master): a stub module registers a fake platform
device whose of_node carries an extcon phandle and overrides the three
DT-only lookups, and a kretprobe on extcon_register_notifier() holds
probe for 5 s to widen the window (the natural window was not tried on
its own); with an extcon state change delivered inside that window, the
unpatched driver warns in __queue_delayed_work() via
usbd_connect_notify() (4/4 runs) and the patched driver takes the same
trigger with no warning (1/1 run).  The driver compiles with no new
warnings on v7.3 with default and W=1 configs.  On master only git am and
checkpatch.pl were run (clean).  A reproducer is available on request.

 drivers/usb/gadget/udc/snps_udc_plat.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/snps_udc_plat.c b/drivers/usb/gadget/udc/snps_udc_plat.c
index 79fccdd52790..6a5e3505efcd 100644
--- a/drivers/usb/gadget/udc/snps_udc_plat.c
+++ b/drivers/usb/gadget/udc/snps_udc_plat.c
@@ -165,6 +165,8 @@ static int udc_plat_probe(struct platform_device *pdev)
 			goto exit_phy;
 		}
 
+		INIT_DELAYED_WORK(&udc->drd_work, udc_drd_work);
+
 		udc->nb.notifier_call = usbd_connect_notify;
 		ret = extcon_register_notifier(udc->edev, EXTCON_USB,
 					       &udc->nb);
@@ -180,7 +182,6 @@ static int udc_plat_probe(struct platform_device *pdev)
 		} else if (ret) {
 			udc->conn_type = ret;
 		}
-		INIT_DELAYED_WORK(&udc->drd_work, udc_drd_work);
 	}
 
 	/* init dma pools */
-- 
2.43.0

