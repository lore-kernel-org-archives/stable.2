Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131250;
	b=m8Hya0PP5TJNKKyMIr8D1Scpl85uPRlRcyFuiSnGP5GkPFzWYajbQTcEdbpECzBBy6t9
	 miTGx206qmMVS3VbIB90eu7T/ej3nQnaJWaD+QvY98WcXTXaamXktsqU3xWHmUndpPrOO
	 qyY87h93umUMEC3ALJXBwryLJVCZbR8DOtT/Pg2w3HDztC6cDc25F2N2VJsn45JnpMUTg
	 68om7eMgjGaICpBYWMZ13tJg+tYtGD3GuHbvdBO5EpoHRX/EtKNNX2t0BVcvFPfm3crXb
	 0BRpnc+Aa0MAonU6qnKLOO/5e0uzXDh3sVYWtQlXw2LpguMGdiYpjo9bdyZhe70GWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131250;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CehDYtRkbSfLZP3iKPowKcRQqUdRUvDTMYwMILH+S2Q=;
	b=OwGY9sjsEEny6ZWNebzUG3VMntUuzamOYGv6OxGOvKYM/ot7h74+mcOeQRuAQ6KdH9f8
	 VeWb1fNcvvk1IhADzfCP8fK6KQIUHFj8vhjRITrnimrgW6sqdFH55YV+bLXenhUOQhPq5
	 NLCQT/m0//FpDo8ASUA7NpT6NHYwVXN4ioSGNp/mzAzDADLlgp2Q0j1XNqK4m0sOKiuNS
	 U6K5izMBdNAjXrP7Z2vRVlYPx6wSEzw01JY0Hn02Jf48hcKJirFdBO9LUzEeBIpxO9CAw
	 CDD9BD1dKb4jdUvB1lWThkW9VH0sX39aoLIvb0n/VLefyBrPGwxDZxMmJ0YaAmL/kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Zei7KLaD;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7754606A31D;
	Sun, 13 Dec 2026 03:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7754606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Zei7KLaD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797131245;
	bh=CehDYtRkbSfLZP3iKPowKcRQqUdRUvDTMYwMILH+S2Q=;
	h=From:To:Cc:Subject:Date;
	b=Zei7KLaDJzE9Cvh/xpYtZMTKl3def/JbeJngzVQL9MlTD1Ju16/I+4HALs/0+5KH6
	 riH3pefHNLV6+ffjJl5B4v9RCPhO7rLuaAn0bVlMmpIo4OkL5sW3zksfJuf/xDYMux
	 eUoKcuWzJce68kWZvuchUkzUayR48TN1EJC7OPtw=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 1D6ACA4A; Sun, 13 Dec 2026 11:07:22 +0800
X-QQ-mid: xmsmtpt1797131242tqudwc639
Message-ID: <tencent_578CC72F2EF9C70DF2100C58875AD407BB05@qq.com>
X-QQ-XMAILINFO: M0vdiI0AC4YkH0o2MithT8ygv95SYG9lRz8HZAOO8bNQlx04dkJqSwsjSjb5XK
	 Pt6ZR7VL4942r5/OsWJ2QwirkFNxCs40L51zunTdEdUbNanyKsIKItYV56OCZ+1vLdKo4RICHGJi
	 XqcJ1x5gzg3bKZyb64JaFQ3xyWPAd8kN6fqiWhiR+tAEJYCNom2USkVBnPGyB8y2v5yrMJf9jvkc
	 ZYvboJ1ODfpgYzIW9McnLrYj/GsgqRbYlIzswfjpPvBpSlMkwSPazzRph+nRa6iAV9H9GKnP1S7p
	 SuRSanE+pEBluCjV0KuX3VuZXrYP5toy41b5TqsLxBIBrnxpCehveXdpXKzxOfOwEbK8kTCz9khT
	 otf0g+RQLR84TZZOhHNif76DHgWN1fS6/yxodl5fm2cJka0PcvOaw8TjYFc+TC4IfgYzOKErWrBY
	 DgVqUJTCB6en2fA8i8kmeoOoaaZuqCrBjWSK2GDCWPIr9NEnQdVUMmveXMMp+k7FIY8iLylZDiH1
	 GX3HJs5LODLcUTlRSM0xkBaVxktIUC+Ai5VWX9PUxz1ty1uDcOFaCStFz5ZaU4PlEV04XblvQUKX
	 5B93BxVzYwUz/jvr238QtJzMJdCpWtvZ1BhWmO8LrzK7mNe81jTZYMSRZdjHvOyxKc113FWC7egU
	 yray32RkvuRSp4o/2tfDylfclm1OPITb1vFoYC2ioPiZmwy6+2D71X/njGsWRqpd/tdkLVgi52wB
	 +zD0+987xFS6VffVjiLjl2erFTetTvGt2SClKrCRo4vuhbEjP1OCcAs09RdFTheRv2kEgXE66/0E
	 9oKl5A+05PayRf0y+SoIDALb/Jxj6xUlSnQb4AuQgxLCPjMGk/0/TE4i4I0IF9qv/62FbjK9ed/1
	 mAnd/03ppNlhPqO6yQITfCyb2+HFBZnKz5mwYeZvaBw7RYtKEHeRLmkI46ZAJuNuyFeJqCvt43UC
	 V9k5VzaqOyFZvxe0sqbmrQqH+VKsWpmD1dp8iLDgZWBURZwR15f1u+pInfTzQ1J5myM7WHAw3CAk
	 CfqEA1LBU/zDseTgD5AwqOb7fVSJCtqsgG9SZuXG0W8R9CJVIgj/adNbb2Bq8i8h9cn+Mo2g==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: mali-c55: Free the IRQ before media teardown
Date: Sun, 13 Dec 2026 03:07:21 +0000
X-OQ-MSGID: <20261213030721.3747833-1-chenglingfei@foxmail.com>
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

mali_c55_remove() does not free the IRQ requested by runtime resume. The
stale irqaction can still invoke mali_c55_isr() after devres_release_all()
has released the managed mali_c55 object; drvdata is cleared only
afterwards, so the ISR reads mali_c55->base from freed memory.

This can result in the following KASAN report.

  BUG: KASAN: use-after-free in mali_c55_isr+0x47/0x440 [mali_c55]
  Read of size 8 at addr ffff888012c30040 by task irq/26-mali-c55/186
  Call Trace:
   <TASK>
   [...]
   kasan_report+0x117/0x180
   __asan_load8+0x94/0x100
   mali_c55_isr+0x47/0x440 [mali_c55]
   osnoise_arch_unregister+0x240/0x240
   irq_thread+0x165/0x3c0
   kthread+0x297/0x300
   ret_from_fork+0x4da/0x800
   ret_from_fork_asm+0x22/0x80
   </TASK>

Free the IRQ before media teardown and devres release. Guard the call with
irq_has_action() because runtime suspend may already have freed it.

Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 drivers/media/platform/arm/mali-c55/mali-c55-core.c | 3 +++
 1 file changed, 3 insertions(+)

Tested on v7.4-rc6 (292ac9b693fa) in QEMU with a synthetic Mali-C55
platform device and an injected IRQ during driver removal.

KASAN reported a use-after-free in mali_c55_isr() in four unpatched
runs.  The issue was absent in the patched runs.

A reproducer and logs are available privately on request.

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-core.c b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
--- a/drivers/media/platform/arm/mali-c55/mali-c55-core.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
@@ -863,6 +863,9 @@ static void mali_c55_remove(struct platform_device *pdev)
 {
 	struct mali_c55 *mali_c55 = platform_get_drvdata(pdev);
 
+	if (irq_has_action(mali_c55->irqnum))
+		free_irq(mali_c55->irqnum, &pdev->dev);
+
 	mali_c55_media_frameworks_deinit(mali_c55);
 	if (!pm_runtime_suspended(&pdev->dev)) {
 		__mali_c55_power_off(mali_c55);

