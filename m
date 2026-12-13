Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187100;
	b=x8HUldF1NEhu6H0TRcLPMo9oDthOFJseJOrHZBdjsrZ/P3s86prpsIz2qaOQ5SbFQ3CY
	 FhgXPomnqbFpne1ZkiumPo5xYPsGQHDGVAHS1yIyQEdcY0B+qYrar98PSZnOQ84nOqDvv
	 CJ5NNKvAtmRhTuPal3iAokd46fyyCBR4LURqJrP/M5SnUnIVT+XaNAysItCxpUdDtxatg
	 AiF5Lh4GD76UbAfFMyf7vVBZai3rD/nmOp9cJ3icN14bUfYGfocBL4XWgrboTKBous+Hk
	 fQtuCYVEAXyj2FX/NL9KxdcyuuQalykjWNY6ywrGNmb+YAmqQ6VVlhTdrPEjVZ163aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rfkzsj/L2bJgg/SE+hIsA0jvqL10E2juQTSajjljn/Y=;
	b=MlX7b7LlfuAC5VS3h1fIH2eQcIzh+4p+9LcZSNs5fR/N5qcD+RiTaEaFwtgTvxYkAKgj
	 cPoA5UyfcVvaR/uChqTPsc5f/CQgCs4k1/fMN+w7FcBY0YhTryhiOYm0ftgxYcH6UzNG8
	 xkeKHy3oCrgT/CSs3SvFxXyb/Xwbvfrf8z94V5DqCpYq4Mrg78yjdQ6veYWed6kOPzsu2
	 gBbcr+l7tjIdpQxbYnM2/hRMb9uTIrVDXC31MKrhuPSuYsgrtcbbje5XpF2JLpQ5/wDA+
	 GmSHoQPOORGf4RvNA4kzxrTlw4zd+jgJyfeLAbxxkHoLGikNr3nbmk4yCyh5RPfemkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CeMpsr/I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D3D606A327;
	Sun, 13 Dec 2026 18:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeMpsr/I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797187100;
	b=nQ/178JhYdpO+HetCswGPq3AXd+4xNEyLeY37UcdNuoL6mO/YS7hQZKhdhjPXE5w9vaS
	 Bz3iqCIh6+5Fb78Cza9nLl/bZUbZpEC1bwgB/Bvhvv+6wZA5JDNWh/M1ZNFaAzkS7cCpz
	 N904Fexz1FpqeV8FXyUHiUOuJDFT1fE/9nHL9oP2hR3MUxIoOThbo13F7Y/R6x6yQbZie
	 B6YDj5h2X0PMqtQZn9PUCYoMz/bMNJRiV6seN2G4eNUy3tBRC7KMavFbcT6M5d6hTxAN4
	 /2KWOzdSQnbVkeQbvYJuQwNVEsAea1xMUKd1P6oKu3ul2m/b1B7lKU0OJKRVpiD+ISA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rfkzsj/L2bJgg/SE+hIsA0jvqL10E2juQTSajjljn/Y=;
	b=A9DUhp90RK+jXQ0LAKTHTJMC27+Y6/Pw9wdst91PcCFtpCeFMHSdL/uZ6TruS3Y66lA9
	 wzhaVDgZz+ninYLlylaBvVJMrHwJgX2opbabhzV3K3ePLQwO2912qI5fLHaAMSuEZx6wX
	 QCY6QHys55fvG16gYWQqBi/88peMGJiALUbRNtfSxpzbqFMbjpWOKt295bffnvdFSSQn5
	 ByGfbDuTNTm0PH7oyZj9VMs6c5S68rri/NkPyj8/IAL30GdtmtdjaQpEdUgp5i8zT69ua
	 VQdDh5EH1EotkZAUmQEM6VuN1/WO13wW5w7l1N0i5zD1Oa292iuNIhustDOk+FyCnSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D97B41F00936;
	Sun, 13 Dec 2026 18:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187100;
	bh=Rfkzsj/L2bJgg/SE+hIsA0jvqL10E2juQTSajjljn/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CeMpsr/Il2o/xPU7ET2BNBGGc5fYARcMZ5ZBmdNzFXTz9wwVkA0cTmIK6KEhqwfI3
	 aJCHn+J2Dw37F2ylv9o4uBaR9kx3ySCwwtcSFWvSx7U5NK5kTq4G9epyL+OJ0ZAwGX
	 FLgbaIRJxEUpwPw/04KzSrWKWCn7PynpWhZcbRLj3k4Vq77UFMYBEqwuVBuLk4MUfr
	 fAGbQ1mgmWFgRhQyEBDL1NAPdHIz8486P8C5M1WsUtpj2axsyIL+VswNxaoJDxnO9z
	 z1OpRO50DWuGyaqj0cQssDn2Cl6bE51QyCuNywe+JY2uLQKEUk6mxtijZiTQbF1aK6
	 +It0cn+yS2f+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69CF453637;
	Sun, 13 Dec 2026 18:38:19 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 19:38:12 +0100
Subject: [PATCH 1/4] ASoC: codecs: wcd-mbhc-v2: Fix default button
 threshold unit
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
Message-Id: <20261213-wcd-mbhc-no-jack-v1-1-40a3cda068d0@ixit.cz>
References: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
In-Reply-To: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1706; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=+0wN+1aOe4ovJpFgLgRaefrrW267CAxEgrtoN92X2QU=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHuYZ1rriUA/TXILXPPA3xkPRXxXyvwfv7tzit
 Qn/N9FNUwqJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax7mGQAKCRBgAj/E00kg
 cs4oD/9otTyHvkInI2nrHIjapprAZJpOlzizxOD880ebqVzWfzaas88v2YgSInWM52OfKkL9tZg
 iy5eYMx3A6eJ0doVywEdb+XXLs1U0zT5m02BVMidKCHWPK4Ovnz5gVN5ssvblURpEOpg/agsOtb
 KLvc1wg3e06jQm0grrp+ZXCuWYbOmwHjkQyD0g5yqxJYMMdhW88UaNSGSbA6aE9FhP550tIbQVM
 YKk1FvVH8PCQpsI56chq4DUYP+jxMivn7lIENNOxTytFqIcwzJfAKKl6BC5tIAnGXW9pvddc3/R
 3TXrYKVr8+z0OSN42518mU80kLJTj/WJwuwYH0A5c8p9kXlG6/q8lmjwmj6zHT4GI4qtziTuEkW
 nJR7cIvcUopDKj9PARBoivtoU1r4YUOIZpIQFOFF8ACC8fCqlwxlfawOqlLTkmqaYjpnxjoiXTS
 IZhBwslVSXNUckqbvCD4afYUzSnY1F1WVRSeSUIj/MJsX/XbdnWkQ4a29N1W7feDP8Pb7pvFdiB
 GvL8rkQQYwPOu+uO+MsE47Jmh5QtZnCnWcMDYvKPSYBNKNhboDqvJ7g9QA3QQhiyrfrz829bffl
 eAEuEFxP1kPYEjx2fpZhg06sVQ/m4lKuibJhGEEet1zenaBAIRKs542/6idB+zhSYNXjhZUrFRV
 tKvJlrT3orCzwRg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

In wcd_dt_parse_mbhc_data(), the entries of cfg->btn_high[] are stored in
millivolts, as seen in the DT-present branch (dividing microvolts by 1000)
and in every codec's set_btn_thr callback which programs the hardware.

When qcom,mbhc-buttons-vthreshold-microvolt is absent from DT, the fallback
incorrectly assigns 500000 (microvolts) instead of 500 (millivolts). With
500000, ((500000 * 2) / 25) & 0x3F evaluates to 0x9C40 & 0x3F == 0,
programming a 0 mV button threshold and triggering spurious button press
interrupts.

Use 500 (mV) for the default fallback so the register is programmed to
500 mV (0x28) as intended.

Fixes: 0e5c9e7ff899 ("ASoC: codecs: wcd: add multi button Headset detection support")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 sound/soc/codecs/wcd-mbhc-v2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 6bd7cf1f2ffed..89046d3168db0 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1485,17 +1485,17 @@ int wcd_dt_parse_mbhc_data(struct device *dev, struct wcd_mbhc_config *cfg)
 					 "qcom,mbhc-buttons-vthreshold-microvolt",
 					 &cfg->btn_high[0],
 					 WCD_MBHC_DEF_BUTTONS);
 	if (ret)
 		dev_err(dev, "missing qcom,mbhc-buttons-vthreshold-microvolt entry\n");
 
 	for (i = 0; i < WCD_MBHC_DEF_BUTTONS; i++) {
 		if (ret) /* default voltage */
-			cfg->btn_high[i] = 500000;
+			cfg->btn_high[i] = 500;
 		else
 			/* Micro to Milli Volts */
 			cfg->btn_high[i] = cfg->btn_high[i]/1000;
 	}
 
 	return 0;
 }
 EXPORT_SYMBOL(wcd_dt_parse_mbhc_data);

-- 
2.55.0


