Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238953;
	b=5nAqqKRyIJaFqZCmARg2eKoXc1WvvMax4ZxnkFNahdwRY3sTu1I0oK0L0HJCVqR5b6Fr
	 VlHbJSZch/a/a0O2NV0iTxnOPYVFvTAHXVwF7TouMllr7qoFTlGCWv3JPzAMLVsZJNaEu
	 yokXRFdbY7JxspUQ+Cl0TlPi1JXtPEL7yzdyTGhBZbFAwAigEIFvMeke2yvmuZQddzLPs
	 Gg9xU8TpOGTopVTaHAmLJa4Fx2Q9PQwfy3NJrWw2dRmGtwLTKdOQxGqrRy+Qs93XmPfPb
	 RSEOrhJR9upC2CuJa85P2aHRpCICpgc438paT529F1yk84TnHiAhcbthOxfjJqXnfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vWt8Wq6sCZfdZTOG60bl/SNzd6jsaR4C44erL2SJxiQ=;
	b=Rfa7THq8ldGI0KV+iSDqG0lkuyOHOd+TvKCq6oXrKM2CaFGMs+uXX7FdqsH3+/ShUaAr
	 WM91fIYliIJo/M8/0zgYB8Qn/PtCWBvavpKDv/qv95KbjhtW4jWbAms3IWMhut5idGbz3
	 VkFxDw5D1XEDiULhgLmLfuX6a+gZAJtfp62w4vyxPdFCCPB3L6eHDvtu7Yp2OKvOLaM3A
	 W7kFpUmut1Pz8ShaInqPFqSBARmvjOlYgHG27qXjbZaIvnmZbCIZFcIVxR55pjERHKjXM
	 gFZyuOauQYXmmgT+V8i6gK/eUMgxXx9JX548DqwrlyMX/Fv/LME4lUESYxJ7hvX0UAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvbjjpQM;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FC9606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FC9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvbjjpQM
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4981829a12.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238952; x=1796843752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWt8Wq6sCZfdZTOG60bl/SNzd6jsaR4C44erL2SJxiQ=;
        b=lvbjjpQM3LT1tjaeJqtDT4LI0hk49xdEpXbIyl0RauG4ffCIERGFtFwwES98Avog9Y
         VPcTD70ibRPMQbjIwjkRHflIzRRD8oV3Pdg4qf777/F/JKp/Q+u5ki6nOVZVxxmNsqlC
         6i1gSFFGr75CrA+kTlO2leyzeVzFvdkK7usrTKFo+yqdM7zq/XOcIl3g2QJFmnl8B0x6
         Mk3CPLW6V8gjUSuSV1atSGwuFhiU7UMifDg+yfu4Jw25i1TD0BBqcSYZHZ++p7vE5YnK
         jZP/zGcOB6VpYEhPhSeudkPJdsLbcAdOEOvKXpYG+fKjAyRbPbsPcajfT/TIhASa+Pnc
         QwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238952; x=1796843752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWt8Wq6sCZfdZTOG60bl/SNzd6jsaR4C44erL2SJxiQ=;
        b=rn5M4tGUtRkHpE7PVbUzx41M5IUIrWYD52Ia6oMv7dHbGhCVrtBHk7jm5LjFRORqAk
         4bCk01p1NphG2qjeRhTT67bAg48Vjhxfo4Fi0wrJr9EXaA670UTB1SbBdIhObre4+WdI
         kvwjgH5uNr8OmtzOkymPeBxC9oLS4xqzEkZ/MrmGMWRrC/PZsr5/s/zHHXPU6XWiREnn
         bjd1u/IwNqJFJc6yn9LHpQgwyOTvAQJ6gXJ59fXHVScf9u66f3So+qksN09cjyc+1uBO
         D+Ta+5/oVp5GNPjoJ1vklMPGKuPHzdJgKP0HSCElAldpuP7ltgWdRdOAppHB/wLAYCKt
         xfwA==
X-Forwarded-Encrypted: i=1; AL+hErFFK4x+T6sncTX7dXJF16HDhJZ6i30YGAoBEjIBnzxkamUXBMhOPL9FfGFgww0paKNTszXFugE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nwOEgy4w2JzGbp7idpIM79QM/DOyZ0ob64CpLUJnJWZrJI9fl
	xvAjXNhRgujJMMBE5AR2k56112q0OgsVt/gzoeu1FXWPkaDiCXFalaA=
X-Gm-Gg: AZFdTZciOB7TIeP5rT33rgB1JNWnymQZJePSUMTa3YDVelwpELPruWb8KAxNGi09e8J
	igs7rm13aTUp24zYSrtBX5gQRhtr+F9zLnY6wXrwISfOP6+omH73J4aT/As2OWhM9M57WhyFufY
	1VA7+GGjARBFU5yjL2TBuiLtg8YvkMfheZt7d0klIJ7gT6cgvkZVC0wuFzVCgwbhr8Ra/TMF/+J
	53AfgQeCb8Q3MNJOQ91dKDoESzAMFOe802SQzZnK7hzGBqdrdzCSy+NE/DXcD+geA0L+mV42VHJ
	nS4pFTT0AOhJ3ZaKc4g0PrWBb/UnreAHdCs8N6PlX5pTS2RZPF90x2WGuUmHQXWwN+ok+sjXW2L
	xIbVa9bnVM5upmokEaaQfIxdTUuzE2o6FdZbOAT9URcL/rPltK5Ib+wz58ncaj43C4FcMA9S5K5
	5O7YXgXNG3yOQJOe2uRuEp1COXqfQ9b3ATzF1ysAMBQh572b0YYCT51LTyHCBX+pdY+88zNYPda
	12Fhucy2o6ug2aofkgrYDWsMFBZP3tTJyEipCgnUbnYiZfImU+L/jj8/jF/RjZCkNqEpgP47sb2
	mkcjkc9yHnHyYLSqKimKVOWTMVefAL9cG1r45K5U8kxsgnqdz+lh2TaLzsjgMfDtdrvuuGItN0G
	q++M08c3vR7pvmA==
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr35968913a91.14.1796238951848;
        Wed, 02 Dec 2026 11:15:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm433477a91.15.2026.12.02.11.15.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:15:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: qcom: llcc-qcom: Unregister the EDAC device on unbind
Date: Thu,  3 Dec 2026 03:15:46 +0800
Message-ID: <20261202233909.fe2f84b3eae2.llcc-edac@gmail.com>
X-Mailer: git-send-email 2.50.1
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

qcom_llcc_probe() registers the qcom_llcc_edac platform device but
keeps the returned pointer only in a local variable. Nothing unregisters
the child when the LLCC driver is unbound.

The child's platform data contains pointers to the LLCC device's
managed regmaps. Those are freed on unbind while the EDAC device
remains bound, so its polling work or interrupt handler can access
freed memory. The remaining child also prevents its replacement from
being registered on a subsequent bind.

Add a devres action immediately after registering the EDAC device.
This unregisters the child before the older regmap resources are
released, and also handles failure to allocate the action.

Fixes: c081f3060fab ("soc: qcom: Add support to register LLCC EDAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on Qualcomm for-next as merged in next-20261201.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched objects built without warnings.
Both CONFIG_QCOM_LLCC=y and =m were checked.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/soc/qcom/llcc-qcom.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
index 166ad2e996f745c97655d4e92e4e034f8771f202..37baaeec55246b187ef498ff0fbbe4bc90434334 100644
--- a/drivers/soc/qcom/llcc-qcom.c
+++ b/drivers/soc/qcom/llcc-qcom.c
@@ -5749,6 +5749,11 @@ static struct regmap *qcom_llcc_init_mmio(struct platform_device *pdev, u8 index
 	return devm_regmap_init_mmio(&pdev->dev, base, &llcc_regmap_config);
 }
 
+static void qcom_llcc_unregister_edac(void *data)
+{
+	platform_device_unregister(data);
+}
+
 static int qcom_llcc_probe(struct platform_device *pdev)
 {
 	u32 num_banks;
@@ -5889,8 +5894,14 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 		llcc_edac = platform_device_register_data(&pdev->dev,
 						"qcom_llcc_edac", -1, drv_data,
 						sizeof(*drv_data));
-		if (IS_ERR(llcc_edac))
+		if (IS_ERR(llcc_edac)) {
 			dev_err(dev, "Failed to register LLCC EDAC driver\n");
+		} else {
+			ret = devm_add_action_or_reset(dev, qcom_llcc_unregister_edac,
+						       llcc_edac);
+			if (ret)
+				goto err;
+		}
 	}
 
 	platform_set_drvdata(pdev, drv_data);

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
