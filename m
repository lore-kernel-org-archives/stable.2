Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150085;
	b=4VBWLpK/YDYOxecC2TtXh5ycWxbHUEuMmoA6NQqjSNnVb96At2U+4sOX0EWvhRUrWPWA
	 NDciKHOM0tJbhgzCUd793p60u41n+v91sT2uPUpnvieQRyw83Kgksa+8/ysIsK74nLo8a
	 vttGRY/heBmEutU/27C1OylTl3IRd58sxCDJNcKmBlh73MfAqlsY0c/uwIomhG3A9JtLW
	 5wPAj2ZyNArI9WXM6SqhMqfWsiavuMeYW/DlnsqsE5hs3oK/kgxdk9uEcfFwQINxmCk62
	 YNTUAU7pFAsOl9x9uf4RP0fxXAXLfu3lTPFW5ml9xunu8tzhGxoL6duWH7CPYVmY0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150085;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=s9sqOsiwdYQabx+6bOFvf1DPRSEJ/VwzNQpfhVtNbG0=;
	b=PsB9sc5xtroYknQijJLAdflfF4ONw+1LgD8WakmmSPQ2sHhv9Dq4msAu2+0fjVgfmlvC
	 0HqQUgBK34ekdg/8KIQxuumlRK6ubwBT4M1wnyyw7orQwMQguflw45q8QjryxHT1L7lcL
	 F0huTf/l+G10IlzZbAzw9HOqDS515hJMkoeD7LJvjkSLnW+9SiO6e6LJhF1qpA9ubsoGX
	 jWsfK2wE4QXAV5xAvJFXxYVJj3SjvWNgagmPQWU7B0ptdjnQa8A3hY132iUVGpZ73dzA4
	 l9O/Gn2BVR3TXGJLYYZi3OnoXdV1TFTcC6H10BpoPg6FpL9ALyXxwT0rSWvbKJAwEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ibx4OzZX;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14D4606A32F;
	Sun, 13 Dec 2026 08:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ibx4OzZX
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b842b22;
	Sun, 13 Dec 2026 16:21:20 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:21 +0800
Subject: [PATCH net v2] net: ravb: request the IRQ after driver state is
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
Message-Id: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAIBVHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3SRDMwPdMiPdNMuUNPNkU3NLCwsTJaDqgqLUtMwKsEnRSnmpJUq
 xtbUAzTD0wl4AAAA=
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Cc: Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Sergey Shtylyov <s.shtylyov@omp.ru>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7dfe5e03a1kunm2ac8ad7814afc9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTh5DVkJIHxgdTktLQ0xISVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Ibx4OzZXCkY9GaTBmExejO9CYs783hcLn7MjchHGPl3QITobW3/IJcP7QpGN0vV9gZXurfoyPNz/D+LKS4YlXEVcfzq5d0XO8770CwzI8ZoUa2sJCirVGPZ4js45Wnx8cbLCP/jaQAB2P3bnLiGbe6YqEMfQy0LERluupow3zuw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=s9sqOsiwdYQabx+6bOFvf1DPRSEJ/VwzNQpfhVtNbG0=;
	h=date:mime-version:subject:message-id:from;

ravb_setup_irqs() starts the shared interrupt before priv->addr,
priv->lock and priv->ts_skb_list are initialized, so a spurious
interrupt can dereference NULL.  Request the IRQs after that state is
ready.

Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Request the shared IRQs only after the driver state and NAPI are ready.
---
 drivers/net/ethernet/renesas/ravb_main.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 5a07cc0180d8..ddbf6004bdc7 100644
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
@@ -3099,6 +3095,7 @@ static int ravb_probe(struct platform_device *pdev)
 
 	spin_lock_init(&priv->lock);
 	INIT_WORK(&priv->work, ravb_tx_timeout_work);
+	INIT_LIST_HEAD(&priv->ts_skb_list);
 
 	error = of_get_phy_mode(np, &priv->phy_interface);
 	if (error && error != -ENODEV)
@@ -3139,9 +3136,6 @@ static int ravb_probe(struct platform_device *pdev)
 	for (q = RAVB_BE; q < info->dbat_entry_num; q++)
 		priv->desc_bat[q].die_dt = DT_EOS;
 
-	/* Initialise HW timestamp list */
-	INIT_LIST_HEAD(&priv->ts_skb_list);
-
 	/* Debug message level */
 	priv->msg_enable = RAVB_DEF_MSG_ENABLE;
 
@@ -3180,6 +3174,10 @@ static int ravb_probe(struct platform_device *pdev)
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

