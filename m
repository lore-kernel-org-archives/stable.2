Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066070;
	b=OzrjtsPWNfT1I7AtleNngIdWbT0/sxq2RC0uWqER++DopXn7XuvdCattY2ko7Rr3mbG0
	 rKlKqKWU4kWkDKPV7rG4VLcWs+o8eSC2DAKet+LdC0s3q2ZHB4bnrD3cXKYfQEXy6crLr
	 7GakSixzawqthHkes6XrqsX6uylm6iwkro9ZrHRWZyUIR9ZQWJIYG7jc8/lTLCNTsPoBC
	 SB1jj/eKyVEbNBvim43sFix7FSCtwMXtJYhzC0gHaiYn1UzO1MZ4VTVpvNCabhbx8kJbx
	 oAt3TJrIYHtM5i4VnJf1RuqVmcprmu3f/xR1bh82PWFacqIVFSWhRoNbxQS8IkzDFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066070;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PfPX+S+OQPbTKSE68JUcngB7c25gZroJaLsW67GmTeQ=;
	b=FMMfZA1ImGsw5Z4bdqs+YRoJtvfSLayzzdwUuw97DHymQLP4s5wAUP2cCOvVElbtJKsR
	 YRuSxqktOlxbL5/XhJDOfk7jVJrzCMrqkJLThfxqq+s19xoC5eqUNIXK06sTv06ol5J8B
	 3b0yqrdm1NsUOQFprNs/VaPNG/XVF6jAKYhBBBWaCZxyTmIWdcCBnHfn+fos9manbS70C
	 v1EUOKvpQuoM4pJpngfUrsigKJE027R+Cv/jy63vjrLTaxpTjlPcLcBJSBI78uwYhxHYr
	 SxkPf2bxM2nkgVZTTAWwhudezFEnpmVhoMuMwLRTkGWwKpl6LbnuxX/ECKPDpMtNvYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=p4dnkTWL;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14337606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14337606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=p4dnkTWL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797066065;
	bh=PfPX+S+OQPbTKSE68JUcngB7c25gZroJaLsW67GmTeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p4dnkTWL8N8AV1WnGxw5G6uhg29HK6NVvpV16MYzNo5eNGil8rMmwUMTQMuFXXAN/
	 /p/2pE8OUurulcGIhvONlmArIlUMovCtSCetqHuUBcteiXqDg8PIWrdIqdma4ImsD5
	 jFrBmrOHEIqlJvHRRFhj2QFJc0i2UI8bzO0F+g44=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 4203C73; Sat, 12 Dec 2026 17:01:02 +0800
X-QQ-mid: xmsmtpt1797066062tch03fgzu
Message-ID: <tencent_BCCF12243D58B7CE892813F63CCF7D5CDA06@qq.com>
X-QQ-XMAILINFO: N8i9SvusUD3brhUFMCdaHpv2wfLeBHSVwU73SBW5mAg9I1zDuBxjYwo4tVJynB
	 p3hRRcMpmc1aFKYcB5FooC8h8nJ7dlq2SQWafGlh+TuFOX8Gh3BcfDzUjrHmDgt5Z8Jlze4jR1B1
	 mmBae5bwZpBLGFn4fVrheEKyfpt9tzVbbu8L0G/nPi0muS01IEZ9rWv8yK4GZFONNAvk+oKu+LWD
	 0lGl/rJ3Hb3C6xqG457HFMeajCzng6WWA61vcMcY5usep18EVB91QmHiPbRPO3yjteAzc939JMD+
	 LcLZoKqfnsJHeCJBuQdU4BbC4efKCGvV5yiaR5730Qqbm2kGPjcc6BClrAXJAEjk6pxoR7MsphmR
	 zeIWgFuEO76agjviVZ47ZoB0wENZAn41Hf0v0I0YpRhb1T+4bECy36yYtA7VtitY977LJkYhp5L2
	 H8RF6aFBdvTgdCFr+wQtnayJNWEpPvvXf2WNsCnTFtDGGcMDBWPOodyQdAvXtMdWfpluRp+U35BB
	 hvjR6b9aWvBLsiHoMjLzpumbNyrJcVUUmJ0eg0cuHxvbc2HD3HHdwhVcS19B59MOvqhesmCHVQGY
	 UiaZReq7Lhrn5PBIsLsVdHUeIN15W3Vh5SRHwCOe8wW/QZFOgTK1iwSPT0Mg/VsSFt1SPshocrTU
	 Rjt0/Z2k6DpQC+eKk8u0avgVcltQzqO+Kz/T8Z/tnJAK+UzcZRTl/Ggw345ovtcH+cKW5ydqH03O
	 zW/FK+jciKWCMJ/2HYkbpIHjDSNn2g1nxWjHvg78cd8qNKveinb1kvZjRK++GljF3dm1Mp0W9F/J
	 s2B1AHkRAPiLL+TkYIEG2nAFrzaNRAAls2E+JlyTYi5Nah3fKc/y4JdBkkrJCBBt02dbw866Fi1U
	 sbsdMJxikD1resaoZ7lNR0K4YW1rvCOz6qyHNDq3/HEr7FEYvXBreJ/2cQV1/L7cKACCqcIlppba
	 Dd/y9DRfKh6e9mltcTUEMqLYtwh8fE3T2pz/C0M9WouWyFYJkEypjwlUisbVO9QqQbMA2v5i4HgU
	 PQ8+7KtM53Xq5NPva0ppZXWub9nTopVTynFav3I4mVTk4tWXc+5rgJc6NO9gJfeFb+shbiur6g2F
	 R86NTG2DuwjptRmVA/tqOgAwYb/w==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	a-govindraju@ti.com,
	rogerq@kernel.org,
	radhey.shyam.pandey@amd.com,
	sven@kernel.org,
	ethantidmore06@gmail.com,
	error27@gmail.com,
	marian.c.rotariu@gmail.com,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: typec: tipd: fix stale connect error in polling mode
Date: Sat, 12 Dec 2026 09:00:59 +0000
X-OQ-MSGID: <20261212090059.1344149-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-264945@kernel.org>
References: <sashiko-outbox-264945@kernel.org>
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

If the connect callback fails, tps6598x_probe() logs the error but
continues with interrupt setup. In polling mode, it queues tps->wq_poll
and then jumps to err_disconnect because ret still holds the connect
error. This leaves the work queued, so tps6598x_poll_work() can run
after devres has freed the driver data.

Move the ret check into the client->irq branch immediately after
devm_request_threaded_irq(), so only IRQ registration failure takes the
error path. Polling mode no longer inherits the connect error and probe
can complete successfully.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Changes in v2:
- Replace the work cancellation on probe failure with a ret check
  immediately after devm_request_threaded_irq(). The v1 fix prevented
  the use-after-free, but probe still failed in polling mode when
  connect() failed.

Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled and the same
simulated I2C input. The original driver reported the use-after-free in
three separate runs. With the patch, probe succeeded in three separate
runs and none reported the use-after-free. The reproducer is available
privately on request.

BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
Read of size 8 at addr ffff888010dce8e8 by task kworker/u8:0/13
Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
Call Trace:
 __asan_load8+0x94/0x100
 regmap_raw_read+0xa4/0x8c0
 tps6598x_block_read+0x12b/0x200 [tps6598x]
 tps6598x_interrupt+0xf1/0x540 [tps6598x]
 tps6598x_poll_work+0x4a/0xc0 [tps6598x]

 drivers/usb/typec/tipd/core.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..9b0a50076507 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -1906,6 +1906,8 @@ static int tps6598x_probe(struct i2c_client *client)
 						tps->data->irq_handler,
 						IRQF_SHARED | IRQF_ONESHOT,
 						dev_name(&client->dev), tps);
+		if (ret)
+			goto err_disconnect;
 	} else {
 		dev_dbg(tps->dev, "no IRQ specified, using polling mode\n");
 		INIT_DELAYED_WORK(&tps->wq_poll, tps6598x_poll_work);
@@ -1913,9 +1915,6 @@ static int tps6598x_probe(struct i2c_client *client)
 				   msecs_to_jiffies(POLL_INTERVAL));
 	}
 
-	if (ret)
-		goto err_disconnect;
-
 	i2c_set_clientdata(client, tps);
 	fwnode_handle_put(fwnode);
 

