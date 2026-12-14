Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233644;
	b=JG5eU2CIwiFisHHga4cu7kVbjYamUetOBXrElWgyBS9Ig2niyrAT+kfMgZ3bfo0QFA9K
	 /GSQP74Tj6CpIaspeqpyoRij+t0gngXHP2jAdNfWx4MavCxF2g0E0maeEiAZFo0HvGggn
	 iK7JfYb2WlF/zbewilBMkSz3i1BgnmNhCy3i1ro50ZybPlWhsWePliAPSvoKOdVTA/8DQ
	 eqsRhARAMIGrwjTGDMwbPD7LMLIQWqx7YN+IX4jf2fIT85GNmZOYjt0yMl2QDIvzF9EjR
	 +A+p09fWqxdkdM+xPuPtam/n1PMYyTXqA647eVx1d+T7hsRg9CUgji6ReCz3J6rsSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233644;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=V2ZAY2UEhVMwqtWpA+iuTWDbKKxQUteaBB7aD789AxY=;
	b=e7sUHf4B4wz6WezzXVwwWZ4oTkI7h+/3Vy4j8X5GSwr5lTA+Mv/axxiPC4AttBEvSVGM
	 +1yJynMyBc5lY5rp/gQm+4O0WIllaqG9CJcy3P3b5niaz5ITqlpb26dqpDaIzDLeaJvwh
	 wEPHiPj7xE0w2XX0DdWYEGj29HL6JJUPFLN7y0Scq+yfueuEORUizEi/JDxDFVjT540ZB
	 qmESTt5Cv9FUceW73PqsGhIAMn+WHCJBTiLzAGd3lSi/x9pI96KNfCMl+lV/TM6HNo4hB
	 X1fQKBRKVM8+VCkk5kGDo+1y6pwfE0qcCjs0Un0/pEYVKgbzHxSTpiZrhvZkOe5XyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HQEHpHl6;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8B7606A32C;
	Mon, 14 Dec 2026 07:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HQEHpHl6
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d0f2295;
	Mon, 14 Dec 2026 15:33:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Mon, 14 Dec 2026 15:33:57 +0800
Subject: [PATCH net v3] net: ravb: request the IRQ after driver state is
 ready
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAOSbH2sC/2WMywrDIBREfyXcdZVc8zDpqv9Rsmj12kjBBB+hJ
 fjvFbeF2ZyZ4ZwQyFsKcG1O8HTYYDdXoLs0oNaHexGzujCIVowosGNPHFt2CGZmbaQa5DxNPZT
 37snYTzXdwVGEpZSrDXHz32o/RJ3+RCXIjJI9GTKIONxCTHx/J046ceVgyTn/AAJjIr+oAAAA
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Cc: Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Sergey Shtylyov <s.shtylyov@omp.ru>, 
 Jacob Keller <jacob.e.keller@intel.com>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa27378f59203a1kunm19b95f0118cac2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0lNVkpDTExLGkNLShlLHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HQEHpHl6Nm7bSYRx3m4DjSdEa6G0PC2LWvFcb5cdeFBROqIDcM+JTC3HFjYijBFNBFQC+Tbo22zKykgGaVtvyvjNSodqCwIslxb0kYDiaxgBdsNNSyK55SaXK4Pilog4hEoKpI9OEsG/XwEmjpfz5Y92W77gvXbQGukIWVRbIRg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=V2ZAY2UEhVMwqtWpA+iuTWDbKKxQUteaBB7aD789AxY=;
	h=date:mime-version:subject:message-id:from;

ravb_setup_irqs() registers ravb_interrupt() with IRQF_SHARED before
priv->addr, priv->lock and priv->ts_skb_list are initialized.  An
interrupt on the shared line can therefore run the handler with NULL or
uninitialized state:

  BUG: KASAN: null-ptr-deref in ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
  Read of size 8 at addr 0000000000000000 by task repro/82
  Call Trace:
   <IRQ>
   ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
   ravb_interrupt+0x13b/0x1e0 [ravb]
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   handle_simple_irq+0xdf/0x100
   </IRQ>
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ravb_timestamp_interrupt+0x239/0x3a0 [ravb]

Found by static analysis of the probe() ordering and reproduced with an
unmodified driver on a KASAN-enabled kernel.

Move ravb_setup_irqs() after netif_napi_add() and before
register_netdev(), so the driver state and NAPI instances are ready
before the handler can run.  Use out_napi_del for the new error path.

Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
Cc: stable@vger.kernel.org
Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v3:
- Dropped the INIT_LIST_HEAD() move as requested; it can be sent separately
  against net-next.
- Restored the BUG signature and the IRQ call trace.
- Removed the sentence after the tearline.
- Kept Jacob's Reviewed-by from v1 as the core IRQ ordering fix is unchanged
  (only dropped the unrelated INIT_LIST_HEAD() move); CC'd for confirmation.

Link: https://lore.kernel.org/r/20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn
---
 drivers/net/ethernet/renesas/ravb_main.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 5a07cc0180d8..578df51f2127 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -3057,10 +3057,6 @@ static int ravb_probe(struct platform_device *pdev)
 		priv->num_rx_ring[RAVB_NC] = NC_RX_RING_SIZE;
 	}
 
-	error = ravb_setup_irqs(priv);
-	if (error)
-		goto out_reset_assert;
-
 	priv->clk = devm_clk_get(&pdev->dev, NULL);
 	if (IS_ERR(priv->clk)) {
 		error = PTR_ERR(priv->clk);
@@ -3180,6 +3176,10 @@ static int ravb_probe(struct platform_device *pdev)
 			netif_threaded_enable(ndev);
 	}
 
+	error = ravb_setup_irqs(priv);
+	if (error)
+		goto out_napi_del;
+
 	/* Network device register */
 	error = register_netdev(ndev);
 	if (error)

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261213-b160-v2-f9df7c579884

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

