Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158933;
	b=lYBZnvg7JamZOeErHsU+V/UYiw8HxWHQXQ/gRL+jeugD1T65Q1Ea9z0Qj9B4V3X7RM0C
	 pwQ/HCvahYBV9/bAPj2HO/iFr/ssv0pFNuCBmrzsu5z9lNNmeHozWOoIyDDsBToWeLy+W
	 czvc6OwXIE5K+JIcnJDZGpggRdCbacoSAJYbed7XIokPfZGyCT943zMB9f6iC/bqy55AN
	 eaZFHKrkNvrR3UtQ1DG2Y6XWCab+ljTFC61v9LpRtP+4qn58lNFg3Ry5/evtrwW/njmYT
	 f0aLfEAXxLIsoE5UswyYBLmdqe+5wX4PbkqLzHy3MkOhAM9Zo1EEzzovy9nsLEhKtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158933;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D63JLCTol8bgJkXbAbilcgTxvlqM2kfHuHwQcypYDQc=;
	b=0u8jE11YhJH6+SaibSsBzbE6/+tXX1dirB+jH8jyOeL/wKaUYqG8H1rLJAlC0UG7iOeV
	 9OwEVLjy+dsT3XFS+SEoHjV0maVAw7lJotVBxUgf0rbOaRLc1cablfbGXClliQyLswQGD
	 1AhU84aoB5sK3xfmDnj9skmol3Dy470p73uvNHrZPPlwzWpasxUc538iYQG2Z/Mwszhxc
	 gMEgb4JkOvIf0TfXoQ8d2ZprGSLHPnuO6vbPVlS6hHFilcRhpOI6ycZg5t39PP8WKiRKT
	 NOLjqly6s7NoAfxK3lzvVgHl+vNX45knQTwTgXSnbJYBGe82LJzDU+/Vo5pgaUQ0eXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Afo89dkE;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BBC606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Afo89dkE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797158922;
	bh=D63JLCTol8bgJkXbAbilcgTxvlqM2kfHuHwQcypYDQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Afo89dkEbTyN9owkofeLJQ7iUNUwuRc+Q7tnUIKQL8nGCgcbuFeHN/o6ffNbeSygM
	 8R3+uD4AsYjqBOpa+hjh5hkWwnt6XLyaut7oKGkQ6NOv50+COYjYuCMnfiQ/KsUWJ6
	 0Wpx1zdAOpQjL+d9O2ofiUN/LYKiFYlGuRn4ywTY=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C272F4D3; Sun, 13 Dec 2026 18:48:39 +0800
X-QQ-mid: xmsmtpt1797158919tmmm8o0kg
Message-ID: <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>
X-QQ-XMAILINFO: NA8WCMn5GQiMygc5TDN1iMh2A0Bm/RMpkJD6+syzKKOaA+WBk1MDBZbeQ6/zpw
	 u5DGKLjSH2uKtcwugJsLLkAFLh5x0X+weh+PLSUvkJxlNR+zT7o5aUnjm3Qcb2dOoJGFikAq8GDc
	 /l8m0tyjnwwtJmGTalh+D5qHj3aZGIEQESzO+FQVQAeOkrFQjR+jOBMTHGuh+LZenavJRAYNZHbI
	 YF8AhbPqSjBskAXhJR3toCyfLO0GGZ4eA50ZO/zbvUEbArBYGaOs4xarBvrEX37jeAfvcarXkLVa
	 etdBuEyNUqss82XzKNhfA8SbJTjBYpU1/ha1hmJFAbWnObCEVh2hlE5xKpVrwFR3WoiDUUH4ehWe
	 RZmN/u+b7ZDsgJxbeitmd24dFk/n151fb6e6Wfke5X4VvoS5ln3N/J9o54zUGEdbLfs+OR9+Y1f8
	 acMq7XHSTVzxKYk0adPGwF3iRq8oYYhg4U9WobrDmwPhOHSUwWz2QUUDgjh6a+2EdRu7j8dhpQ3Q
	 ngdXucjbNsElir7IjTCqvrRjRBhgJWBQSWB4GGowyh5y2IzaR4POddHiVsQ3Re3BDXOLuaCWm+Ih
	 vJKMGqmZySAot8M/SbYbG/b5p+oVcfUkLicYrmpkVEHH8mCILWwJVnU/HwCYIz6J9A+zMAV5I6c8
	 YGsrGFaDSS3IWFE52jah+sUh0fiEzsaCBWskrqbeDCn1MqobFcSqW4B1aurVK3DByqxmwl7c/0IE
	 j+uQkWFv1KUU3pYRADxAe7G+ZdM9xU5/O5cNOU9ORz1rM5CAAium29866tZzQ+aLuQzcHQ2TqshN
	 BglamufIN+QKtjs2kch3nF9DJkmD6auD2wuo8K/9n5Y5E97Gl9HSDT9vZALD2897vG/cARFEGEG0
	 Seo7dJdDDb5D+qH1iF19TXpEQu1cDcG3nDpAKMo9xEZKZcPZasm4mHCS0AXl6PbNHlz3XTUAQtkO
	 YqZIYhw9FfMJ7Sx9anim/QhddjcL9TMKvcP2+javll+gr88jDZ3aL/52q99sJFtimzH2/OzC9FAa
	 adDR4MTSR2h6RJQDSzdNiCjWU6wYIs/4WkRfO8Uxy7s6nxRNLzUuyjRcyqKTzafXKou1LsVHhh1L
	 rL8dYpN03vGWSZ6esUHgzcHm8mKmpqNFHRT73AhZdUEIW9F62OO+hgaAwFdg==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Lingfei Cheng <chenglingfei@foxmail.com>,
	linux-usb@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Dan Carpenter <error27@gmail.com>,
	a-govindraju@ti.com,
	rogerq@kernel.org,
	radhey.shyam.pandey@amd.com,
	sven@kernel.org,
	ethantidmore06@gmail.com,
	marian.c.rotariu@gmail.com,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] usb: typec: tipd: fix stale connect error in polling mode
Date: Sun, 13 Dec 2026 10:48:23 +0000
X-OQ-MSGID: <20261213104827.464917-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax0fmBcws5hfstzR@stanley.mountain>
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com> <ax0fmBcws5hfstzR@stanley.mountain>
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

  BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
  Read of size 8 at addr ffff888010dce8e8 by task kworker/u8:0/13
  Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
  Call Trace:
   __asan_load8+0x94/0x100
   regmap_raw_read+0xa4/0x8c0
   tps6598x_block_read+0x12b/0x200 [tps6598x]
   tps6598x_interrupt+0xf1/0x540 [tps6598x]
   tps6598x_poll_work+0x4a/0xc0 [tps6598x]

Move the ret check into the client->irq branch immediately after
devm_request_threaded_irq(), so only IRQ registration failure takes the
error path. Polling mode no longer inherits the connect error and probe
can complete successfully.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Changes in v3:
- Move the KASAN stack trace into the commit message as requested by
  Dan Carpenter. No code changes.

Changes in v2:
- Replace the work cancellation on probe failure with a ret check
  immediately after devm_request_threaded_irq(). The v1 fix prevented
  the use-after-free, but probe still failed in polling mode when
  connect() failed.

v2: https://lore.kernel.org/r/tencent_BCCF12243D58B7CE892813F63CCF7D5CDA06@qq.com
v1: https://lore.kernel.org/r/tencent_119A4E882821361B0F445CC8CF386407D806@qq.com

Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled and the same
simulated I2C input. The original driver reported the use-after-free in
three separate runs. With the patch, probe succeeded in three separate
runs and none reported the use-after-free. The reproducer is available
privately on request.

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
 

