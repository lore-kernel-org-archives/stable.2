Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331734;
	b=gWQVCIVb9RK1NVYO0r27YBoRT8yDClaKBtT/MP28BCPex/2Wx7sxt4+5pHGhU8+73HfK
	 jlSXBOt0aeDlw/dOvPlcfJ0M+UslNQbbPWJCi0OdgqJqJ8p14ZGzTnGSxvv2J5thjH22H
	 T1UYZUs0Euk5ssMgTSsOtmJoyEteFc3iZx4jTRNwrKN+tyfMDstPJbeoLGUWV9glnIaqE
	 id7hgWI4mxsIW7vPPxyG/G97qvUID41+PBRfSydD79LvIeGrklEAhZWzOlxElMNotepaZ
	 sPc6niq9E6Iqt4r6hM4Uucd84D01E6Rrt4ZeAW3/k0C4g4jA3zTxS3p3Zb+9hmDkwXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331734;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=oEbZD+O8Pjs6qn9mkzREI3aI0kZ47RgUEL646cbMSeg=;
	b=LppMQx+vEovBg2k4ZeQQmrQnPfgKUbclvqn/wJgae5Uy/O3zg5ZhLk2+KOC3324mNeq0
	 2vM5sxXvq9eUX5TOqPaWxKkzmlNjZfw2DQ+kiwLRePyP6IJUpymUdoUDntemfhqD6ATzg
	 mdQuMN/nnIeqt6VSHqDxfWfDJ2Vjy5e+/gZrZpdoSN+7WfXCskw/0LcUf0nO/8BL+Gq1j
	 yqFjUgqMd0GvKAEw6Nu1e756QBCQtu0KPypfVDmmkUYoPx3KzCsgiPMUSpyALvmS6gDpP
	 uNRzqcdyF1cpRj3IoiWkoQHzOm7cwez6tskOdFCbLaWseYmzHGpg7evrxkVQN6X/VNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=srPWqYWa;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E5E606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E5E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=srPWqYWa
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 99489C08CA6;
	Tue, 15 Dec 2026 10:49:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ECE4660080;
	Tue, 15 Dec 2026 10:48:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 56277103C1CC5;
	Tue, 15 Dec 2026 11:48:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797331730; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=oEbZD+O8Pjs6qn9mkzREI3aI0kZ47RgUEL646cbMSeg=;
	b=srPWqYWaCpRua9oDUV4LVneN6TaNRib/+KDtW/aqTn07VlFaXgBDtCHZKtT3HwSsbp5Mzt
	eTNnMygozqV2W8b6JptRJxYvqoz7ovxFaCqtxZ5j5EzXiglswnr2lUGTCNfQ18sVIzShy9
	WJ2T4fxMSuBF6f/Jb9LGp9pkZvYo6Ugv8weuEVpbb5LzdPR+RfuChZN8SRZjJYm33HB8Th
	jSbOtlxeoSEtt/58Y1U3DySyDkEHWCmPXjbcwBA30VPhKTLsQkV5GXVw7dS+F98OTC9efI
	sqKpQ00ZuKxOU6OJOaIDIbe0BsqQj9o/reJLyI8CR5kaRRQfAIkTg6hcKtJZMA==
From: Romain Gantois <romain.gantois@bootlin.com>
Date: Tue, 15 Dec 2026 11:48:45 +0100
Subject: [PATCH v2] mfd: stpmic1: Do not ignore main IRQ mapping failure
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
Message-Id: <20261215-stpmic1-main-irq-v2-1-e3bce7f3322b@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7ZhOiURdeQ/Doh2KjJEW20o0h
 LsLuHf5kvffnyC5KC7BuZggulGSBL+A3hXAnfE3h9IsDFrpiqhUmPLQCxP2RjxKfGLLpqmO1DY
 lK1hmQ3StvLfktf5xetm747x2VqOTlEP8bJ8jrd6f/EhIaEqrDlYfT8byxYaQH+L3HHqo53n+A
 iUtGY3EAAAA
X-Change-ID: 20261130-stpmic1-main-irq-fcad681fd3c0
To: Lee Jones <lee@kernel.org>, Pascal PAILLET-LME <p.paillet@st.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, mfd@lists.linux.dev, 
 stable@vger.kernel.org, Romain Gantois <romain.gantois@bootlin.com>
X-Mailer: b4 0.15.2
X-Last-TLS-Session-Version: TLSv1.3

The PMIC's main IRQ is found and mapped with of_irq_get(). The driver only
errors out if this function returns a negative error code. However, a
return code of 0 indicates an IRQ mapping failure, as indicated by this
function's documentation.

Treat a return value of 0 as an error case, when calling of_irq_get().

Fixes: 51908d2e9b7c7 ("mfd: stpmic1: Add STPMIC1 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Romain Gantois <romain.gantois@bootlin.com>
---
Changes in v2:
- Replaced dev_err() with dev_err_probe()
- Link to v1: https://patch.msgid.link/20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com

To: Lee Jones <lee@kernel.org>
To: Pascal PAILLET-LME <p.paillet@st.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: mfd@lists.linux.dev
---
 drivers/mfd/stpmic1.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/stpmic1.c b/drivers/mfd/stpmic1.c
index 7904f4d5b2b49..b808344ece69b 100644
--- a/drivers/mfd/stpmic1.c
+++ b/drivers/mfd/stpmic1.c
@@ -164,9 +164,10 @@ static int stpmic1_probe(struct i2c_client *i2c)
 		return PTR_ERR(ddata->regmap);
 
 	ddata->irq = of_irq_get(np, STPMIC1_MAIN_IRQ);
-	if (ddata->irq < 0) {
-		dev_err(dev, "Failed to get main IRQ: %d\n", ddata->irq);
-		return ddata->irq;
+	if (ddata->irq <= 0) {
+		ret = ddata->irq ? ddata->irq : -EINVAL;
+		dev_err_probe(dev, ret, "Failed to get main IRQ\n");
+		return ret;
 	}
 
 	ret = regmap_read(ddata->regmap, VERSION_SR, &reg);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-stpmic1-main-irq-fcad681fd3c0

Best regards,
--  
Romain Gantois <romain.gantois@bootlin.com>

