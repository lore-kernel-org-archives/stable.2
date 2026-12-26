Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308438;
	b=xNF6Qk19N17qpFUPXmCSxWkI+B+6cWI8mjgvOP4jZ5L7jHHyThbm91aRgMBNX1u0yLb/
	 8sp3gujgGbzqj+vnGVyqIJwgaUwEN+IzcyyvfbbGFWYMY0eZD575r4Ce3CZxuTovgAB2h
	 fLD/0X577f0p0VtJoLBfrm3GDheq/4xE6iI1vrGX7q8rzLfAE7uQhrZo435J98WmuqB0h
	 bSLxFnhiIfpve8N3YK9yMx4deQvWwxBVAJq2m/B8fPIqn1gFx6w0PvJAkx+yABjPw0gBw
	 VR3s0aiOlrdUFhqM1kzRy1Ph3DROo/bn8FVuEtKl4lA2pWw/tKnVFXBDn1AFfRR0yog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308438;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=4aIe5Z0nfZWkrnTWIFCEbIA0mVqdLcnLy+bIFyrKNJD80ywba4xmKzGLR35cF/OaIjh8
	 kn4GCUUK2jGLvwM527TdcxzrV4hReSQ/n5PgyVlWIYTnow2OhKeyxgdQc8hlnpEeFpPkB
	 EKf0hXGaGD0OSt2frFie8m7lO2l1SyPD4tpQWG/b8Uoy6lZjCntcloRof1F4z0rSMW5tO
	 QMfWKKJ1emg/ERHftN8xoVJULbfZAhVH8STp3c8hMLtK9kP+V/6TDwaV4q/4kUoYg0pgM
	 Q1035PCzjloiF/g+KbEE2RTz0OXAqUpm6qXtM0pKfUE0JcoQwR0ipZGQEhQCKqfsxOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcmBKk0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539BD606A31A;
	Sat, 26 Dec 2026 18:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcmBKk0J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308438;
	b=OnUpP0807ZGtEBD8prdVfOtbNUf8/tm+ZU04oz4VPfzKSRxv2jKjlA3FNf4a82W0CyX9
	 059oXSGXVOMC9q5//hYdQUQNB5vmiwsuocvPZJPRfSr7MZjeRMcNT7+1LwskjnZ+MiRYR
	 +c8U36ZNPP6HD119MHN3lCQ2OA4mlaP/O8HPewff36NjNvFC6rlF98zVvQwgqBz6OKGTZ
	 tj/4Zjor53t3BCbNaenlbHlDE3pkt32/uLUEWQV+HQCnnFWeXD5XIasovy3cVJX9B1mqG
	 CKdoGaR/CZgFL8Glm0M7Heyb/kJecW7IxsbdgtVqeVIxqMntM6HNqPpozyICW6GfstA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308438;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=io3Jc6NVbSb4iwEA4ZKSJGQiPW6/nQvKfsAa3i2eV+6aW0Vg+XaqFizweqWmHExTrVEi
	 wkdq5eSyjsy0ISeE7v3d/yQC0MduIU8SQBU1O4l2CgqdlTH/98ikyekBWZlOENuxIt968
	 XQYI7UXl3PdExx14nQ0EGV/4hQOj5Ep2SD/uV1Fepi6Lh+tBgTQIIWb94pebjMCqE05zU
	 XGfRH+iVHaiBTOeJcmENXy7h6w4aFW+2+MDuppIiZdfSnKhAVRTTHrTUiez3RboWUAdDr
	 bDjsy5Oi+MYgie6guI6FWGGuso/8bnNy8lMDlCf5+yrmHZgcftjFy0QGUuZ9rKV2lrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA22C1F000DB;
	Sat, 26 Dec 2026 18:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308438;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HcmBKk0JxBf4TbqTLLXEg92Ajo5xwleNeuupbJ5xrILC8ewBMUEvk5kmVp+oxE1Af
	 psioPhCadPNXc6JZAHnL7W0Qz97GnaYmmEvpOm2hekAfSDO9tNHXVnLPcadWyN7v1l
	 5XDKQh+y/HHG3503f7e+/FrUNJ4TI0lgR/rHXr/ShPh9r6X5GafXRz8TmYA1qOup02
	 5HqMz3nPKFgT9HH3L7GNrNR4EdEUBTQU2yqiVuqeuVIoTQCR9WZWcYdaCPvt/bdCGu
	 QyPFV8RZLhiaB7aof2Jplr1ro7i3Nzhl1xSLJcbawaBC78W1SYcDFDNsTywfKLEL7a
	 /i38sWERj3oeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37DC857DC5;
	Sat, 26 Dec 2026 18:07:17 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:07:09 +0800
Subject: [PATCH 1/2] soc: qcom: spm: Remove bogus DIV_ROUND_UP() with zero
 uV_step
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
Message-Id: <20261227-lumia-07-qcom-spm-fixes-v1-1-1c5895d62f9c@gmail.com>
References: <20261227-lumia-07-qcom-spm-fixes-v1-0-1c5895d62f9c@gmail.com>
In-Reply-To: <20261227-lumia-07-qcom-spm-fixes-v1-0-1c5895d62f9c@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308433; l=1332;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=21jm3NZAno1rTUZtA1kSj8tT6uLYCAuh6yMnog9YqOc=;
 b=72OvVt70XIeAA780CxwbDdiIXIiW944W+ab4E1EvUJ1mqDNcRizdfDVfxybDHdDFvQhkkQs6T
 K6ms6x6Y8l+Cn5WRwntu6QK1DBkvPN5plyG6U4eDiILoQSBjj4Wb0aO
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

spm_register_regulator() describes its voltage table via
rdesc->linear_ranges and leaves rdesc->min_uV and rdesc->uV_step at 0.
Executing DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
rdesc->uV_step) immediately triggers a division-by-zero before the next
statement overwrites drv->volt_sel using
linear_range_get_selector_high().

Drop the stale DIV_ROUND_UP() calculation.

Tested on Nokia Lumia 1020 (MSM8960 SAW2 v1.1 CPU regulator bring-up).

Fixes: 6496dba142f4 ("soc: qcom: spm: add support for voltage regulator")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/soc/qcom/spm.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
index 9da52c255..8247ccc33 100644
--- a/drivers/soc/qcom/spm.c
+++ b/drivers/soc/qcom/spm.c
@@ -451,8 +451,6 @@ static int spm_register_regulator(struct device *dev, struct spm_driver_data *dr
 	 * Program initial voltage, otherwise registration will also try
 	 * setting the voltage, which might result in undervolting the CPU.
 	 */
-	drv->volt_sel = DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
-				     rdesc->uV_step);
 	ret = linear_range_get_selector_high(drv->reg_data->range,
 					     drv->reg_data->init_uV,
 					     &drv->volt_sel,

-- 
2.52.1


