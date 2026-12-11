Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007704;
	b=dfUnSh+YP/HJ+uEqAmu8Fld1cgkJnb+55hcih9VF+mAF2YsxhROjFyPeBGk/z/FAYyqd
	 JZy0YYgOIByN0rwb40xzZNjHkkBg9aHipvYtim/MJ3flMCoGDYc3UhXLuuyROydqQ7n4Z
	 ZhhZLywn9rEeachuea5LdHRv3kOZynkuLDyxdEuPTweIbTzm9R82nLYPsimE7lhmQYdgs
	 FyvvtCEDh00ChKYgPB7JR6w2M3x/xV96AWak/y+FDlFnSAGhgFKbcmoM/mv6LNw1jBYX3
	 d+X618GyfcmgGLe9VGak/wD6SWiuh6T7JEGsnaly6e3ak1BrFxvWum8t69M24SWV5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
	b=kSUvwQxdIq2m4ooRB0PuYWWn7loXpcAw2tBYf8TvrxRc5DBRtyOh1oquDL4iQMJ1KVGD
	 h2uoOB/W0qZJ81SNzcnzAs2lC0O4HI9PjQuVRS8zuckLojdCKHgPPmMjB+5npBVmGIsTP
	 2GSNs5K4anyyrJViC+GUsXnq39EviNjpjBfywx+umzsG4QMZtaWiSI1ToM5dIc96/dPye
	 2qNDYVx5jMq8u0oOJypHXGG+rty7v37Qxgm6Xbx22q2/uZ4NT+6TqInh25w33NAT4jHmv
	 bD5AgV0Htpo7PcDmSRdh87dAjYEaUFKmOt1jMKgN+T4jf4Kus/ZXpgqID1IXCahZSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A22606A339
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A22606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1231876a12.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007702; x=1797612502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=BrMooqCbR7hB1k6fH/m0vX2vxG1Pkt30NUzxUNgpmZJHoz5zISoSfkRFI5xW2J7Sre
         9phBEEsQ6eYGUoUrZ90OFVl9DUDzMpsN33p7109Ak0Usmjr5YbsEL386HT2SKOnFILrf
         XjT+VCxEXK1QMLIW+87zxfP8+T+OXa14tOtV1vTG3kvTIVSxeSX8gH0RwWzeYAZk8CO3
         nSnvuqIq5E2EnrkJt/Spe5AmIkJlgNa9UxRn3scJTRJk0A8Twsm4L08596ilOcJz+PWj
         ZWQj+UcPla5kL3oiHH9DznhuUc1r0Py0KcDpaWpaAf6awu9AEchKU5Hptk4/kvcTcwkT
         CAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007702; x=1797612502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=Uh2xunDGuYjW49PWGNPG7JJEWoWp/UTiEhZB9A68TjEmBAeLS7DV+D//IFsNeNakZb
         xMkOMIzGjaG9RA8KnWY5JP0F5jwbgT4sOVAzd55EOm9mwpf5+xegH1Oy1qhSPvUuCDar
         JpmAa2Xcp5IhZ4cqnOGQRQ0+6Op5Ek9kUnpYQvNBcFno28kjq+nlCJ36xusxip+48mmb
         ifZ4k2e2Jx4WaEyJ7hpneCkMrXMJ/947VQDHpPv76eJdNfA1hKZ57bf9PQ/YLUyM6HUQ
         d6KBd8Bv+Qn6waubco79qrV5SBUnox45QcdulhJY+zmiTZmNvktNocaCcELrja1W+nIa
         tsXg==
X-Forwarded-Encrypted: i=1; AL+hErFFo0WTKQOLswzn9wCSyu/mCR6jqEKJbrVus3N0IaKvfgNzrRZzrleUKCc+5NSFiLpj9KWTVAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPCAg/mFyC1HSokSn2g3HuBahrLI5elQzQ1K72/sZAgkMTj3Oq
	inIOsfPfSszlVAWvxTM9OtdPEiWKC5fgnidLKWwoTBqTcaS2m+vIoglg
X-Gm-Gg: AZFdTZdmY9w1pNyNlqngesF/bSqRxWOfDIZPIujKgSfe/+7GxgTz04kYpzV3DCbDvOl
	OsBuLhNBAoCfMDnU/7q+hPPvwE7L4I4bAlEQEJzWDRZHQLr1t4huGJjulBMOGi50MUlfqHRoOQT
	xVRW3ixJbsglwII8IYKBSG3HNSOc3PBGB1wAh9yOe3i+cjqI+mr8n3t49NHT3EWctUgLXrNPbHA
	DbFz9xRdpkUvF3xbjMUaS3BI5cdyepGVcSJ5tuCdTdiHluCzpGv5kHGd20ervOCXkIJcsC6ljjF
	7pcM1Li3e05IM5ObRAQqIaFkxYN3ULvHBysfhQoSIJJO+lw2UDLdXF6Dr2iJZ96j1Jj21jpziUq
	AfnZQzzkjsIkEORH+4sSyN0hRYyjYHnoukEyda3zEM2FajWaWbJGmIuUaHuwBLGEB+ikjqqHMnQ
	Kudo66Ol9HkE3PqNYg9aw5NFceoSGgTq3CLPBiFad7wkSpYS6AD3sUVc/EvhTibUieadMmdhWzK
	t3tuMLP5cm1o6npwsjM2+JDjGh5Xj3XekyhCfgJjV+dGifNyRXzGuBDlOz6Jr1Epv06cV7vDZAy
	Nzy0f1Vbu+aQEKh+mLgF3xGmgZW1AlQTLtGy3qSRgMzy
X-Received: by 2002:a05:6402:c511:10b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6c16b071b80mr1601615a12.11.1797007702141;
        Fri, 11 Dec 2026 08:48:22 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:21 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:04 +0200
Subject: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 +++++++
 3 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947f59..0ac9e2b33c80 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -585,6 +585,14 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
+&remoteproc_cdsp {
+	memory-region = <&cdsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

-- 
2.56.1

