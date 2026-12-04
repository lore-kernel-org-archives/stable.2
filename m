Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369535;
	b=WfmED4FBxBMYCFgEi+Dx2sU2zWmax9NJIJ2Ncnt3lrOYC5dOO7UNYkIV6JKT7L2Lakmj
	 TKA7Iu3HeKpdjR1CwXjler9aimvmGBSVdgxcXkTl3jxOzDA3A6dAj6mNVuEh/nSw0yoeq
	 YBNcrdoxF+jyIpDALnOZPDU59x/Wc/ppZnl4kz+xvsBI4LLfkZvOWhABIHpZc2kQMpRoY
	 ZM1OpG8YDjJcVBeoWZi5ywyrvJZYF7QmQHicysO2+YGtJhLv3ha0rZwS3hi1UBISGqRks
	 peak4BkXJcKaree5+UiTU+1WdlPer9E8+dq8Nb7UoEpmX3WNn2mwr29zgveVpf+Xggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369535;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0bOBiLxXKtiOLBZZAIRqK5GOwhNwSjGk9Oab8m8wGVM=;
	b=MpnGqHBG0nm2SiCjyVYd7PpWZi5braxfg18Z92QLrbAGrR8iYNrzSoagMzcniYiHUUrm
	 1/Fvi5pnNfIfChofG3LOxCKyD6ZKigNwgIKPlwwYklYxq/2B+dAPi/g3J//d9h5BJLW/i
	 NMAIKTp/ObFI3fNzuKK9Bm38WaoEO+9EJLF1MTdp3uQ9imeoyWSeWSKCLfATYVvMh8jMf
	 LW8WrUUTLwY5MJwlI/EQHRElbWNi+i5xWCHMZs5xOQKrT6bwnvsCWJXXGOHqqbo9E8zE3
	 WLSjGaxwXngrpH8dynn6yWxy8gT8PSTVp+jhsf3XYR1/xw3bu+CI/tUmlTUoHybI0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 440DB606A338;
	Fri,  4 Dec 2026 07:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440DB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=0bOBiLxXKtiOLBZZAIRqK5GOwhNwSjGk9O
	ab8m8wGVM=; b=v1FBIcQpsAmutSOT+qUYakHxBp5A06qlOWhnUXjnX4jktZPIzV
	MbPHsqIrKHphkGH5ZhiNrtIa9OdGCbQowkuVYEUooMEH9HPiWZshoTrukwJrWbp5
	Fy4A7V6pHKWkOH/YfPsr35VdwOgYwuLAZWRE2tvOKaYerh6g23ab9Xcro=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzQJobBJr82SKAg--.25214S4;
	Fri, 04 Dec 2026 15:32:11 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bradford Love <brad@nextdimension.cc>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH 2/2] media: m88ds3103: reject 3103C chip id for other bindings
Date: Fri,  4 Dec 2026 15:31:51 +0800
Message-Id: <20261204073151.9330-3-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204073151.9330-1-25031212351@stu.xidian.edu.cn>
References: <20261204073151.9330-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzQJobBJr82SKAg--.25214S4
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw47Zw15WFy3Cr18XFWDurg_yoW8ZFyxpF
	WDGry8AFykXanFka12gw47Ar95Ww1Utryru39rGwnrJ3WfJF4v9r1jqayUXF13AFWxAFWf
	X3WqqFy29rWrAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x
	0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07j4LvtUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sRhdp2DwABsH

m88ds3103_probe() accepts the 3103C chip id for every i2c device id, but
only the "m88ds3103b" and "m88ds3103c" bindings create the auxiliary i2c
client for the internal tuner (dt_client). A 3103C chip probed through
the plain "m88ds3103" id therefore ends up with dt_client == NULL, while
m88ds3103_sleep() selects the internal tuner path by chip id and calls
m88ds3103b_dt_write():

  general protection fault in m88ds3103b_dt_write
  m88ds3103_sleep
  dvb_usb_fe_sleep
  dvb_frontend_thread

The 3103C chip id is unique to that part, and the 3103C initialization
is only performed for the 3103C binding. Accept it only there; other
bindings get -ENODEV instead of running a partially initialized
frontend.

Fixes: a05d61fe0a9b ("media: m88ds3103: Implement 3103c chip support")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/media/dvb-frontends/m88ds3103.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/m88ds3103.c b/drivers/media/dvb-frontends/m88ds3103.c
index d79b88848a8c..40757549fd67 100644
--- a/drivers/media/dvb-frontends/m88ds3103.c
+++ b/drivers/media/dvb-frontends/m88ds3103.c
@@ -2089,8 +2089,15 @@ static int m88ds3103_probe(struct i2c_client *client)
 	switch (dev->chip_id) {
 	case M88RS6000_CHIP_ID:
 	case M88DS3103_CHIP_ID:
-	case M88DS3103C_CHIP_ID:
 		break;
+	case M88DS3103C_CHIP_ID:
+		if (dev->chiptype == M88DS3103_CHIPTYPE_3103C)
+			break;
+		ret = -ENODEV;
+		dev_err(&client->dev,
+			"Chip id 0x%02x requires the m88ds3103c device\n",
+			dev->chip_id);
+		goto err_kfree;
 	default:
 		ret = -ENODEV;
 		dev_err(&client->dev, "Unknown device. Chip_id=%02x\n", dev->chip_id);
-- 
2.34.1

