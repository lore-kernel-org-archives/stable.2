Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369532;
	b=1gPPn4DIZF2huHjvWm2DL/gvNdWAawWVKBsN0PSKj0znvCgzlfu/3lXI5M0Xu5AW3Fzc
	 jAXsMkuhEdfu77gP5a/QPTRSFBH2pOzf/KgvgCU/rwE8Lpcl1dA1MT7b0eaS+InNPJggr
	 wcunvsqcViwbHxEJVGqdM7dQr//cVWubV/PfA4Ic7vRK6idGVkX70bEQ4G7ZS4hbPlv7A
	 tjDpEll4eKyAA+Jhmz/Gbqfrmfbx3ZhFCIYF7PxlieNyjrxe+e/XaW5Xb6nuQxXQEPPAX
	 YxSocnLtUyF08TiYVDsNRMB2k9BTi4/Znp/W0QW9QaI9cEgpRBFOhBAIxO9CctABs+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369532;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=a1XxYR55aNWijzOlmJ11S2QhJH8xvaOZiVie55n5aAA=;
	b=iUrEOyAq8/pfsA0/Rjd1jsxfaJkdcTjvd602+49SjX3pSskicTt+IGArKtJQqp1+D4I3
	 9bxYywdJe4Di32VdNzBDuHqAhJ3QFFHxOucdL+hPJedFq94Z5ZSyGGtL2OkfikOW/M+Qr
	 IdRFbSeHcXVsiIn+eAv4rK7bhKZq7wVe9Z1BqSSen8CQVUeQwJkB8qMSigqCXGQMpZwRY
	 X7VxWiMZKaX3nOx5bu77QHD51ERs0GAVcS1UcH+NhnVGY5RRGeUiSOHaqSeloIg+8Owoc
	 NehGYGMy2Fv62FM+fZEPj27QS26mlnvTs2v4SEvXFDcNle4BwPL4I8K1xsETZFf3WkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D9E6606A322;
	Fri,  4 Dec 2026 07:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=a1XxYR55aNWijzOlmJ11S2QhJH8xvaOZiV
	ie55n5aAA=; b=1tKuplSLHG2wq1eh+sec92QxywR95XeFNwlMHrf/lWrDW2PO2T
	yAz0oz5UKeJzCwKXU+D0bOrp9lC78ncmjFeVBGS78AGM4B/FLY0dMKi9gKgSSTKy
	SZ+hgrRxTheKYUyAtFaObyPG5gyFx/hQfeY2f0pYg8CPFFtLDuUuTCYIY=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzQJobBJr82SKAg--.25214S3;
	Fri, 04 Dec 2026 15:32:02 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bradford Love <brad@nextdimension.cc>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH 1/2] media: dvbsky: fix frontend attach error paths
Date: Fri,  4 Dec 2026 15:31:50 +0800
Message-Id: <20261204073151.9330-2-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzQJobBJr82SKAg--.25214S3
X-Coremail-Antispam: 1UD129KBjvJXoWxZF4DKrWfGryDuryktw18Zrb_yoWrJrW5pF
	4DGrWrKFWUX3sF9anrAas5XF4vk3ZrCr9Ikw4Ikw15uF1DXrW5AFyDK34Y9FsxCFWrJ3yx
	Xw4qyFWYyFWUCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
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
	pf9x07jr8n5UUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sRhdp2DwAAsG

dvbsky_s960_attach() releases the m88ds3103 i2c client when the ts2020
attach fails, but leaves adap->fe[0] and state->i2c_client_demod pointing
to the released client. The frontend is embedded in the client's private
data, so dvb_usbv2_adapter_frontend_init() calls dvb_frontend_detach() on
freed memory when the frontend attach callback reports an error:

  BUG: KASAN: slab-use-after-free in dvb_frontend_detach
  dvb_frontend_detach
  dvb_usbv2_adapter_frontend_init
  dvb_usbv2_probe

The probe error path then runs dvb_usbv2_exit(), and
dvbsky_frontend_detach() releases the same client again;
dvb_module_release() dereferences the freed client->dev.driver.

Clear the released client pointers and adap->fe[0] in all attach error
paths, so neither the dvb-usb-v2 core nor dvbsky_frontend_detach() can
touch released memory.

Fixes: 2c7e3ca8fb1b ("media: dvbsky: use the new dvb_module_probe() API")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/media/usb/dvb-usb-v2/dvbsky.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/usb/dvb-usb-v2/dvbsky.c b/drivers/media/usb/dvb-usb-v2/dvbsky.c
index ceac0ea21dab..b3e8f3b2fafd 100644
--- a/drivers/media/usb/dvb-usb-v2/dvbsky.c
+++ b/drivers/media/usb/dvb-usb-v2/dvbsky.c
@@ -308,6 +308,8 @@ static int dvbsky_s960_attach(struct dvb_usb_adapter *adap)
 						   0x60, &ts2020_config);
 	if (!state->i2c_client_tuner) {
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
@@ -411,6 +413,8 @@ static int dvbsky_s960c_attach(struct dvb_usb_adapter *adap)
 						   0x60, &ts2020_config);
 	if (!state->i2c_client_tuner) {
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
@@ -426,6 +430,9 @@ static int dvbsky_s960c_attach(struct dvb_usb_adapter *adap)
 	if (!state->i2c_client_ci) {
 		dvb_module_release(state->i2c_client_tuner);
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_tuner = NULL;
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
@@ -473,6 +480,8 @@ static int dvbsky_t680c_attach(struct dvb_usb_adapter *adap)
 						   0x60, &si2157_config);
 	if (!state->i2c_client_tuner) {
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
@@ -488,6 +497,9 @@ static int dvbsky_t680c_attach(struct dvb_usb_adapter *adap)
 	if (!state->i2c_client_ci) {
 		dvb_module_release(state->i2c_client_tuner);
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_tuner = NULL;
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
@@ -523,6 +535,8 @@ static int dvbsky_t330_attach(struct dvb_usb_adapter *adap)
 						   0x60, &si2157_config);
 	if (!state->i2c_client_tuner) {
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
@@ -570,6 +584,8 @@ static int dvbsky_mygica_t230c_attach(struct dvb_usb_adapter *adap)
 	}
 	if (!state->i2c_client_tuner) {
 		dvb_module_release(state->i2c_client_demod);
+		state->i2c_client_demod = NULL;
+		adap->fe[0] = NULL;
 		return -ENODEV;
 	}
 
-- 
2.34.1

