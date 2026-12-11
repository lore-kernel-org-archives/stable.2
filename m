Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007701;
	b=PUPVZ+Eb6Fo9c+b29kfxK9NyG7TnJW7DsVZOIR6mSffsS7bRLEgOfc5cOSdEDGWJMEFr
	 1i4bVIxSpLHp93S+KmvML99BJmoMCSyj/wE2N3j00X52zfxyvcXDyiJDtb4O2wn4kIcYk
	 NLLOPxLhSQsGoGH1GEMY/KTsmwhY+nImTUl+P/BsSphojY0HVTWtPQKBly7DSHDod/bgF
	 tSwnZEpA/FbKeu30hJrizYaanWHxQr2jnSCT1jgbJtTITEiPp2lZRFv88jzOwKVbhnJyb
	 jkLZXWqbtvGzJXVMmI9bsmFsx7eJvueL2bway1mNAvAYASLM0G8OAAi6DC8kKm9e5aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
	b=cs8Q7PKIN7wEVvqx9hupKy8Y4loexI+2QBnFkJRTn5G3YnGXQjVZCp4m+Jjb6ukSsH0T
	 0oniCTdY9fkql55wPeGyVKS+GB+bqtkQ/3RKzmB/D3/H4Nuu4E5+8ngC1pc9g7X+osrdf
	 iupWEKi1BsFncFZD+MYr530J6H+dRubg/uZM4D03lp3zX052nnXgE1MeIeNnrM1Z/NGcA
	 0klBBUTXYJHvgP5NyRhvXQLBOe10x2cM7pt3wihM2SlKarQfqJvYnIyTW1AJ1Tv6iGMsQ
	 lR8HTW1wzMaFXffJuFpunIFzku1JCp99EdfiRe48+ZlzZs+t4aDCx7AWGu6dc+SCuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA30606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1827836a12.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007699; x=1797612499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=nEtMhQ8ssXfRC2LJQ3FtJfzSIejjW2CpVhZ+1gwOTLQyyfyE5JztRS6WgA50PIg4vL
         AODJ9HiyPnM4+WXB/85oC2utJ8Qt8fUWHgcoaTQJsokz0bjcxpy7Sr4FF4Wa9xm1bVGy
         kctKoq7zMQC2PhSknNKrqAf+3Z4kx4+oIJDwNTBJM9UcFQMYkxFJ0IAL2C2FVAib5mVu
         oSLWi3C624eGl2P6blVjTzZQPgTvd3ApCSza/Tq6csCO3jhubsc8lTIA5LGRBUwTfHbq
         Wzfx30TiGcRkAenRuTREkpGNiWidVKNa5BO+jw32au8o5zhTKLHlyzTQ7JjyC0r0aa1+
         kclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007699; x=1797612499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=BLVm1BX34M8YBBQs4fXk0nehnicUQbzoy0CyzMzEl1f1LcP5tmIN+Z4smwBV7mlqLd
         8Kf2uS2/Gg/5kHk2fxgIciVWGEVImdD01wa1zu5CT7j6Aa7zZdyE6f7CezfA64r8QrHC
         kBBQnbhgGvQchctcEF4i6VPfL0IegvUl8nOpLAb+CalbGLKn+HvGPiwXn3YJZrJs+pD7
         rLEAEkDq5GNFrkKstsVKU9AzKgi+9CW87Y+C8m7hoAWTF6lpRb5Ru/07ZXIg8nYg8l0H
         U0pNdSx+GPMvZejTE0E9nkHxy6qFS4amIPPkJZ5rFDlEJ/BcB8Tx6O3zbtpzBenXc4P6
         zxtg==
X-Forwarded-Encrypted: i=1; AL+hErF9NR1IiTvmNiLtqiojcenzaDTI+KtiRD38zQRHtf+22qjTsxMLHDbCQsMFJlWURIPVKYXTHoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqCYQu91zu9k1ghLaluYotVKk0FmrHj+FPtgOYejAwFBQnGSGP
	8OWvv6UtB+aZTtLJuDSerQi5IvrWxQD9CiDVfhZ/l67omEdVq8LeOrgX
X-Gm-Gg: AZFdTZdRDp9GuHLpB8qysgr2vU44Ft01c913pxTfDnwgyqeHAsscFXuWjwluaJlOjnF
	sBbyZdHew4X1r4DtLKxKND/CsOSVxc17ReeE/u2tEjTudL5QFzCzKfV8SfhY1SU2B94Jv6Lwmtx
	jdIBCZyPWJZjmg/USNtM+G/3ePHwasjyyLrd+8and/m0CVJGR6Vvm5q9G/uytQR37pRxmNhJsBD
	gLs6NI0F88IDwKBVIRSTQhAUJW8m9VUMye4R1JKV/Axee855b5XJw6aR1z65t/B/BgAcNXXB6Rn
	fuvAcF+Ko5W/IbymMs3MphpybX07cCBjGffHnD+4nxnqZOn8dvA4bZmn5/UgnlNmmVlIaV2wcSd
	DijozKHGCTnyOaE3qTlGB4xCnX9AEQ2R74923XnY7P2r61CeQK5NzQFO/42EYcrrDeYZQa30QZf
	wMvFhOgjNyVkyti9iCGJoUHh7bRBykMIJyFWjKML4whtVNEDFZkQXov2DxaciZVMlO5ZxwwHPpX
	/w8L5AUOo4HNj91M412b/KUM8hpNjCHefzIm6pBCBdZztTUEbzyNU/H/o1vAoZdsjwlJRVSKrMe
	5by17B70W+Qw0hu2jqWsUw1tQNQuX+C2t68+hWAnCFk=
X-Received: by 2002:a05:6402:a245:20b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6c16b361229mr1761713a12.8.1797007699243;
        Fri, 11 Dec 2026 08:48:19 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:03 +0200
Subject: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 93 ++++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..59e32575708c 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -2829,6 +2829,99 @@ apss_merge_funnel_in: endpoint {
 			};
 		};
 
+		remoteproc_cdsp: remoteproc@8300000 {
+			compatible = "qcom,sc7180-cdsp-pas", "qcom,sm6350-cdsp-pas";
+			reg = <0x0 0x08300000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC7180_CX>,
+					<&rpmhpd SC7180_MX>;
+			power-domain-names = "cx", "mx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&cdsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 574 IRQ_TYPE_EDGE_RISING>;
+				label = "cdsp";
+				qcom,remote-pid = <5>;
+				mboxes = <&apss_shared 4>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "cdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x1421 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1422 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1423 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1424 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1425 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1426 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1427 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1428 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		sdhc_2: mmc@8804000 {
 			compatible = "qcom,sc7180-sdhci", "qcom,sdhci-msm-v5";
 			reg = <0 0x08804000 0 0x1000>;

-- 
2.56.1

