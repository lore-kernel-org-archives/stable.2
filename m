Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980806;
	b=FW6uui0OXxWpgPo1PHiScqk7Px3nPI7HfRPR2ZYoaPU6PSuAPpLrQKPsDPL+i/vhUtbq
	 OBdpsWx9vJJYY3xTe0JvLti+iiXaTZpsvOUKjrsXL8w8rtnEE+wsdtIp/NJRsYli4xUYM
	 EkNIwh+xe2gmXmwNaH7iA2M9YshwAiNMa3H4pU8rNuNTffiGBLf6JOEO5qnpxz/YCzXIL
	 UKEl9iHibvAorXNdZ8WCjUkQPifmcMmi6nRt9Gm/wEo7BmCn+mZTKPTHh/3FshK9f+Zdw
	 5rrW41Kf8+C+kuWBuBM3kv0GiBwTezYULtpWYSGmOvAyEFgHWyeoPRt56p0vBMDqLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980806;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=TUXY8Llmm/EOT4qxPR9DOs/ED/2YX+IaXh6rxgMiG2o=;
	b=5MQh9ms4QLBhSYnPX8BF0Cym09PR5dlrVFI17ZUkBMCEJCygd3PyyoalByIggv3LpXH7
	 nObsV13LQDLEo0PU95d+QlVMf5PKaDs3IxDGN1sfylDgCM7fzfi2tdpHyPc0zfHHlmTBU
	 nlP4clPMSWIBgXT2DBu4KnluhljdSiBwJA3PaTRHvJhsnBMUWJzFkycae4c/fnqm+x249
	 oPlMldPo8takG8V1YpVTQUzc6wwFhE91KdPfgG7mKDp3iV8cBLJDZhVZtcaBXsNyzuScj
	 jTHjGEtyix2ulYrf0tpmLbMZoiCF6Rk4dubIoX9XzD0a8/oT4VJrkwYLVIwVOxnsP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YKLUPCce;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18675606A31A;
	Fri, 11 Dec 2026 09:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18675606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YKLUPCce
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709659bd4;
	Fri, 11 Dec 2026 17:20:02 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] dm9000: request the wakeup IRQ after mapping the registers
Date: Fri, 11 Dec 2026 17:19:59 +0800
Message-ID: <20261211092000.559664-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2646702c903a1kunmab44460acf940
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDH0NIVksdSxlJGk5OS0oeHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YKLUPCceroiYqm//BvfeseuHvTNjmFbE6SoPvvw4Aw3tgLN9Mt6cpqeQoEpZVRtLKTRG6oqBY6Dopg/TC4E19Ro6fOGDmWwzCj+LrWv+eqpevjL/oArsWtxyqZir9/ZWogtDTz44K8inehvI4K/ch84sHY7n6/zsSn75whfOCGs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=TUXY8Llmm/EOT4qxPR9DOs/ED/2YX+IaXh6rxgMiG2o=;
	h=date:mime-version:subject:message-id:from;

dm9000_probe() requests the shared wakeup interrupt before db->io_addr and
db->io_data are mapped.  The interrupt is enabled as soon as request_irq()
returns, so a shared interrupt reaching dm9000_wol_interrupt() in that
window writes through a NULL io_addr.

Move the wakeup IRQ lookup and request below the ioremap() calls and
dm9000_set_io().

Found by a static analysis of probe() ordering in network drivers.

The crash seen when the shared interrupt arrives during the window:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor write access in kernel mode
 RIP: 0010:dm9000_wol_interrupt+0x4d/0x1b0 [dm9000]
 Call Trace:
  <IRQ>
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  irq_sim_handle_irq+0x165/0x170
  irq_work_single+0xfb/0x110
  irq_work_run+0x18/0x30
  </IRQ>

Fixes: c029f4440fd3 ("DM9000: Wake on LAN support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a Linux 7.3 debug kernel (KASAN and LOCKDEP) with a platform
device stub and an injected shared interrupt: before the reorder, 3/3 runs
crashed with "BUG: kernel NULL pointer dereference at 0" and
RIP dm9000_wol_interrupt; with the same reorder applied to that kernel's
driver, the same init.sh injects the interrupt inside the widened window and
probe completes without any report.  The posted patch is that move rebased
onto master, where this block additionally carries the wakeup IRQ error
propagation from 75a73afd0b32.  W=1 and default builds show no new warnings;
checkpatch --strict is clean.
 drivers/net/ethernet/davicom/dm9000.c | 51 +++++++++++++--------------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/davicom/dm9000.c b/drivers/net/ethernet/davicom/dm9000.c
index 082bb560334d..113c86a29ef7 100644
--- a/drivers/net/ethernet/davicom/dm9000.c
+++ b/drivers/net/ethernet/davicom/dm9000.c
@@ -1510,32 +1510,6 @@ dm9000_probe(struct platform_device *pdev)
 		goto out;
 	}
 
-	db->irq_wake = platform_get_irq_optional(pdev, 1);
-	if (db->irq_wake < 0 && db->irq_wake != -ENXIO) {
-		ret = db->irq_wake;
-		goto out;
-	}
-	if (db->irq_wake > 0) {
-		dev_dbg(db->dev, "wakeup irq %d\n", db->irq_wake);
-
-		ret = request_irq(db->irq_wake, dm9000_wol_interrupt,
-				  IRQF_SHARED, dev_name(db->dev), ndev);
-		if (ret) {
-			dev_err(db->dev, "cannot get wakeup irq (%d)\n", ret);
-		} else {
-
-			/* test to see if irq is really wakeup capable */
-			ret = irq_set_irq_wake(db->irq_wake, 1);
-			if (ret) {
-				dev_err(db->dev, "irq %d cannot set wakeup (%d)\n",
-					db->irq_wake, ret);
-			} else {
-				irq_set_irq_wake(db->irq_wake, 0);
-				db->wake_supported = 1;
-			}
-		}
-	}
-
 	iosize = resource_size(db->addr_res);
 	db->addr_req = request_mem_region(db->addr_res->start, iosize,
 					  pdev->name);
@@ -1611,6 +1585,31 @@ dm9000_probe(struct platform_device *pdev)
 	db->flags |= DM9000_PLATF_SIMPLE_PHY;
 #endif
 
+	db->irq_wake = platform_get_irq_optional(pdev, 1);
+	if (db->irq_wake < 0 && db->irq_wake != -ENXIO) {
+		ret = db->irq_wake;
+		goto out;
+	}
+	if (db->irq_wake > 0) {
+		dev_dbg(db->dev, "wakeup irq %d\n", db->irq_wake);
+
+		ret = request_irq(db->irq_wake, dm9000_wol_interrupt,
+				  IRQF_SHARED, dev_name(db->dev), ndev);
+		if (ret) {
+			dev_err(db->dev, "cannot get wakeup irq (%d)\n", ret);
+		} else {
+			/* test to see if irq is really wakeup capable */
+			ret = irq_set_irq_wake(db->irq_wake, 1);
+			if (ret) {
+				dev_err(db->dev, "irq %d cannot set wakeup (%d)\n",
+					db->irq_wake, ret);
+			} else {
+				irq_set_irq_wake(db->irq_wake, 0);
+				db->wake_supported = 1;
+			}
+		}
+	}
+
 	dm9000_reset(db);
 
 	/* try multiple times, DM9000 sometimes gets the read wrong */
-- 
2.43.0

