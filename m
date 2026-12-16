Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416008;
	b=UfUvr8Af5Wk6XzrMeO2+NlpMuHCepbjAs8c0AyBJyW0c0Mz8R6FUsJvwhojIfr1ev0/Q
	 RdsNzqWhfz0Y7tSwku70LYBltiVJPFyqv3QPgd21HeTRh+mGmjqGiFl3RVexXD31czVp8
	 szWEG/mAF747vYQrk7yMbqmUDuqCKaP97i4L/9oeCSHfKV3xMHShD7fjeZj3YoJOhjzLv
	 KuTfHb1SShzrK1wys/P1wmViBfKZC8OYMTOT+EJZ/6kTLadDqvefSOyKGihL78Gk91HmC
	 05y3GFdU3tSymUdMBfx5JEVyGGhhaG5NRG/I1D0RWZDRz6tXzBkul4NY4OzO9z7HD5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Developer-Signature:X-Developer-Key;
	bh=4t+87j3N35Xhs2zBvQgUWi8Ey0WCAh2GKO09o95gAEc=;
	b=YzPjhH1P/3ebrSN93rREEfXBnRTUXw1sMrMfdQc9Agcfp0PCvol0FbaV1m5F5v2yfmlt
	 Bvqbm/6m8iIbTX4jQ1nUIsf9BFJbQsnX84XvS1sfPtKoUWi+oGELE9XeVDSLiwybd0u+Q
	 x/EIkIP6aOjLg5dlLe2ZRhpb1zxnMj5eMXa9YnRFYu80A1LiRAr8xqkQ+KBUsOtTePJ6P
	 wplagfGOP02aQaK5iglGshkyU+b6aw4vMQgYkhEk2fe9bMBUOukmc796UG+ei4bxPEu6E
	 W6u6RLkIRvYf+pBC5j0v4oOGGbcL6tPvALJoPRQIL2nhSmIBslWCdYO+fFDhenPWabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSuUozDQ;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED59A606D6A2
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED59A606D6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSuUozDQ
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b008db1662so19202561fa.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416006; x=1798020806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4t+87j3N35Xhs2zBvQgUWi8Ey0WCAh2GKO09o95gAEc=;
        b=HSuUozDQup+oZlPrHr7MbKOnSu9DJslvU2GytCrMCvtm4NwjWrS1DheTX+dNrqIBbq
         Xm0ux4bI1CB0n9OcaSrlWjlfBOl4arXfcibfoC5JSyW2d3NMLb6v+peApB7YKAkxqeFy
         yXsXtzd55ua5lpWpNlbfI4OnNb+xbtmV+FCZo0hDqiw9vZ8mcs4wCmilLECDMcT54ygL
         mXTrDvvgBGyr3ihNSRMSAOpHSwxOqIn7WzCZMMag0S9h8xaFzVaZZ6o/fpNbyAYLjtCg
         j+91YsA18vkNlhQveRVSAsRzWkKayjEaYrHeV/OFzlNL1EdK8Hm1UNFJ/QU2xTe6LjS3
         uEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416006; x=1798020806;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4t+87j3N35Xhs2zBvQgUWi8Ey0WCAh2GKO09o95gAEc=;
        b=Q3jX4BnChycv1KfGP7z4GQ5yDKt3doPGxtqLuqs370IMZAUw6kHMguwPcY+L8CUnFJ
         PWiStxq13muF219+cLmt5gDj81AE82acUhXwJS8RQV57x9UDSrfT3bZ6750Lb+Uh1G9y
         Qx7STiOIEQKu0lgq0Wpo6TVMJmaxGgaQ6LDmdEG57XsXBenSQoA2okTlfQHIT32iJing
         vsF1EoEOi7rADWdizHK1GZwKfVWfohGhMUdYUhUzzRdQJrpIX18FhYa3oGdQs+ATpvTJ
         G2YPBSuQxTTBr1C2dF5DHNXOPBiPXD7QU2iScZFg+TdR/FMyNG4rqLbvrKopHN95OuEp
         do/g==
X-Gm-Message-State: AB4q+uELT+cpJT1wqAuDGr2gna/UQV73xRRVFnIs/usV325+FEmtqhIA
	R+a9BSpDKNFlzMP/Ww6lE3q9GlNYSfBE16iHaHsZrIHdyLKjh1xLLXpl6BuM9yS5xjE=
X-Gm-Gg: AZFdTZf6q4J8tHAfzFzfpFQ4sVG303eF2KskH+vhnQU/Mj6/kF/qxvw/+ykGMlaqHMs
	kPcYLk4wCEY5TIVMBWm0GTH8KeTVArU0/PPDB98DL1js887+Cz1VZ+sPmYSJ8+7vU4+hv36VRar
	VMI9LUDEFBM6N0MsJFl/OpZNb1AmATMr2stXQr1cVhr5syJ9rdrB9qBdFHwu5ye1QhvtOdocsLL
	cqPrUz3mKaxv1FU0QiFqhyC2cKx1Ot2P86zMvyPO1FhMZY9icF9gGFaGG2PvwniWwNwHU3qguMB
	uOAPd17xXStMmDfd2ot6qjcr4E/lUaxmpF2/EOohgwqScG6uqicQmB5atqHscXenmjBGyBk1Ba2
	pV8VNFTkS3DFM/xLk9UrIHUjrdwZXEOeeQGkuhlkiT04kc6e2qc7eVxgEbZrrcrdNd8J4tFM2en
	14F40MhmMx+6+kISnJzS9ry2qrSdF/vLVxuyRa2YbYQlPFTHaflJ3zNV0eQgxqW96RRyvu5EULx
	95bPF1rHnr+In2L5NcnzqUct/fBkeVraVKBpVj6elBeTN+OURiPAXfaVmuimtbhhz02AUoq6hpd
	F8tuPIYhdHiDpy9N9jHluTo/uHdndDf8DrmH6dNtgtmag5oM7UltMm1n/nY61WfZwzDgtqY/Uyn
	O
X-Received: by 2002:a05:651c:c017:10b0:3af:f683:2999 with SMTP id 38308e7fff4ca-3ba0d10bb2emr2446481fa.10.1797416006012;
        Wed, 16 Dec 2026 02:13:26 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993972sm5493561fa.26.2026.12.16.02.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:13:25 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Date: Wed, 16 Dec 2026 13:03:23 +0300
Message-ID: <179741540349.39.13307327972928471905.sx8650-6-12-stable@gmail.com>
In-Reply-To: <2026121635-ogle-geology-a339@gregkh>
References: <2026121635-ogle-geology-a339@gregkh>
Subject: [PATCH 6.12.y] Input: sx8654 - check SX8650 status read errors
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797415403; l=1671;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=2B10eWYI2asE/VHO267J4pJmy0lfbNHd+/68itqBomk=;
 b=JaBGUoc0OqgEPqYYcIyONmHSB3L57AzZNNwKJwgoZrhrP6YbHbqu9gl3Pllrm8OuJfMidYoV9
 bnetqm6L74NA6KKDWgiK01x/8SHtzTdqZdAuD5CzyLh5qvToLc7+BIK
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=

commit 55909e337adf86980e616ee1f284751f50959663 upstream.

Keep the signed return value of i2c_smbus_read_byte_data and reject
errors before testing CONVIRQ. Truncating an errno to u8 can set the
conversion-pending bit; for example, -EIO becomes 0xfb and causes a
channel read and potentially a touch report after the failed status
read.

Keep the explicit IRQ lock flags used by this stable branch.
The upstream driver uses a scoped lock instead.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Cc: stable@vger.kernel.org
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Link: https://patch.msgid.link/20261123-b4-sx8650-fixes-v1-2-b82a881b971d@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/touchscreen/sx8654.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index f5c5881cef6b..81243e615661 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -129,9 +129,8 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 {
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
-	int len, i;
+	int len, i, stat;
 	unsigned long flags;
-	u8 stat;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -142,6 +141,9 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 	stat = i2c_smbus_read_byte_data(ts->client, CMD_READ_REGISTER
 						    | I2C_REG_SX8650_STAT);
 
+	if (stat < 0)
+		return IRQ_HANDLED;
+
 	if (!(stat & SX8650_STAT_CONVIRQ)) {
 		dev_dbg(dev, "%s ignore stat [0x%02x]", __func__, stat);
 		return IRQ_HANDLED;

