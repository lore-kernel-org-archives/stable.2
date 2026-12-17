Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504959;
	b=O66p2oeu2g+cth9s6X8yrfE4AzAWHpV++/s7zKlnzaAIId4Xe9W7DuEpy4YprpZpQstf
	 qf+Vp9KPNrppqqPCgWE+lnQ3+5mCEn1P8RxoqNXwOP7ZvDtL5dYXBkftH5/7wxTDd+Qv+
	 BW+9jidjLf1cPq3/6qMxsgsIShGbzXVQR2pIx9Do0ZEfKH6gmdUrZMpSF8R42gmiWmr6X
	 7iH5WiER7A8on4Wy+pvQXInVGzomx4MOEHZxNdBQF2zX9aL2CD3uT6zy5nIDBq+zGFSCN
	 yLXRwm37V710e6Qv5ny0zAbrCZxa3vrOXRwSNTC+6XtnDcUVoh4FTXUH9riO+csWhRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
	b=vdNbR7iOIgMKS6t3KOs/PwKFzed/ipunulcnCP0WyxhxutLe5eNlTd8zmVqeJhUP6aKr
	 /LgU/hpnd7Nq2goSux3n8vFWxO57LTuZJLQn7weZXTUnPUbj02LcLlI4iknEQBcfEQoQL
	 rjdR7+Sre9N6JRfQvYHcl+k+OPjDGWfG8wcAJNJebtDk6pQvEcrtZ+eR7CvJC2nYJ2nBQ
	 YiwRkRd+NlBAK4LrVsCgo0jSkajNGNQIKaNe8sagSOy4XM0Oui5pFcBnybs8a1E0OHiL5
	 rU/IKOSXcQLOXMUXMUvtNAewP4C2cgOiaHKZqysrYBFxR2ChDSwd66L35MEH1kAzUWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aXhlFwRC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3285606A333
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3285606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aXhlFwRC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso656869a12.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504957; x=1798109757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=aXhlFwRClsvoWONgeEDWlClU1jjv8QjIFApQqelLG4HVGWXRXfMjQYve5zIjgOfr6n
         DNRuCIrLPqjISkEEMWu0o6lBFzuUizCvUVKfQ2VuKP7WieaLFBkrjm3joa+AapaPcopB
         9i/72KLFbMG4scL3auQ7FP1KcWw+9Ybhwk4bKxI7YLgNdUqsFK3uEsXQTc4sUY51XaiT
         01sjXz3/aYYHdoIIC0gk/fCr8JiIBXVO651ybYgaabV2eqjG2Xsfo+BilIv/yMO28KTH
         tz1g3ubTUmM4ASQsNxSkXoaZ731ajNmfg5AmG0IrVU02buXWLb294Roz4uZwwe4cTmSP
         Nqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504957; x=1798109757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=myE1wgNYhsMWDeLMmJp3EJY+AJ6VMBCwctvbkZhOTeDdlmKgpKZRpUN7qV53wbrXaw
         sAVzm5WIfAhduiqs3oSd2/iv8UQjOjbSpeiv4g2knKoa7u0gFPUwMhio47jN8fe7T06F
         B32hSKFtiqGQd4gVOBS5IqGJwB1uUIT8ia+mRy62n1nUrs3Tsv7LADysvuNEpk44lAjM
         e1vrtL+2q/XAOqysqlByZDQSMewcyMOlJUHXmI4oUscEC815/6Gke7Ikpvwvi2ElQFhz
         rlJX0Xi1BWWDuvzXUlKNpq0nEj/rVvd15IOL3ESjO+HVRdcf07qbbfVFzz7vZaCNF33E
         lhoA==
X-Forwarded-Encrypted: i=1; AL+hErEUT32vHRxtADwzkizjHzKcOQm6I25T+oN3XGNRHhjtqUfGiXz0CdE3ePhOJ+ooxeZPNGlPbG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB38593E/gcEgc+elv4YBkfYJnNY8OL+t7b1OxI0JBO5IIYw4G
	wuSBUk1ks5nzsjArid59wqz4yTEUS5Vac2OlphWr04xns5PTHx8T0P2KbldaT6G3eiA=
X-Gm-Gg: AZFdTZeUtX2BIS0Mxt/+gve9kO6TWpVRbQOezidLXGSIG91Far3ij44z22Asv4PSK7g
	Tlv1ak0xBTrUc2OR/x5x+NWoDeaHTdS8oalEbOOU+RtB+LmAUmusVxy/vxp1xUP5Rzf06ZIbV6i
	RYq5H1RbyfDmfzamj6Vf09iLAD21zhBwkCn16YDVgrky7F1CQxhHbGvCJMJtboXx5VHavLXwZYI
	nhl4eBQF9iSRAf+SqG4SXfJpOyJhBEVT9GSEmnEVdIFDewamuOp/0e6PKKZlTga1pULAVuVxl21
	P9LMVHyBcK1CzplMMktRjhv65qYDI+ZrtGAcsmQ75qrFlaobXullvVImIn+eD9tDwUkfwn+nTJ4
	AbzEeMiiwisXWdTiGYW5YvuRZiH8Z4MiKeO7qiDTDvyMUaqQe7YbWvtf65Gr1jr3I6KSSudO/+g
	zraQNWorMlDkupMQ5LZnyvaxgDmFsGgwoW7On6xm3i3PF0d+Aymdaxvi9bLlLBnVjgFLnMRKOiD
	tZogoq5LvdP9MI9iMvzNJJOTDI52iA9YqPmY/ynsfReLJbE03igI4anlJDslDsSgtm1/2K4huYX
	I9sIU3wldB4gzCrFrP4DOiisW89zxl1bBWNGCziX3N9rVdRFPPH4K7Uf7O2Q58bAD6B4hoE135E
	0k4GlMgPiWcGYEDrVTf3idW//U9FrI+l/yVbbmATl6T3RBzIRtVjcalWtXSvw
X-Received: by 2002:a05:6402:4506:b0:6c6:7b14:ebdf with SMTP id 4fb4d7f45d1cf-6cb34ba2df5mr910194a12.33.1797504957194;
        Thu, 17 Dec 2026 02:55:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:47 +0000
Subject: [PATCH v3 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-sec-acpm-fixes-v3-1-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

