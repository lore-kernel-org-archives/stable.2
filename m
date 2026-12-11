Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007693;
	b=uRwCMR9OADvGZNewO3uD4WmWCd5b9aM0PZ8FWnTQ4HVSI9uF3YmRJbJMC5YnfQATV4ZN
	 4qtmyQwGXCNEnckvUYR0/z5NTKU5I68pw4hlt0oJphbhZ+x0VLxTxNsBNEVom1lv3w0/Z
	 T912jCKSwnUujDpMKh2fY8+7lUtm6vQUfkQqMufyxYQDhKBzrTms5ZzPmwgTE5vaIq70v
	 HaTcI2A8xTOJSsFsblzX7v6J7KqrLn3sIAI5QHkisptNNtZEH0r0arbKDkDMEbqVb3Gcj
	 7hEv9PoNOSDDIu1wdt93gllt2YoogsYE1oXeLnuwHpCocI058FbAT6ILrSBdCovUx7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
	b=s2ys4qGpUYGjMx9cM4201vqvd7PDqFNXZEDFXZdx8/FHScuYo/UOs+VO03iGUGZhLzKr
	 Wik24rd2wFszK4TXM/iWHzk7r+q+HU1VgriBShSUl+xF7558dSExCr0kL6gpSHEVCi2Zz
	 voEVIj/6WdBdjcUTUowFhOG/syHooA7pDh4iGQZnEQxhurbr5xwqC1WwmePPpzGd7bWDA
	 hW4qtwcC9qCGriGStUx09YjlmvwyZDeLF585rzvHkqbtCZiANO9s0NieCAMCfc/UHjrqQ
	 bPEkNSPfEkiDtOGaLEYPbU/m4cSWDvSj7oV/3XNnHaDegoQ86bjwOpfDAZYYALe0Rbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71ACF606A329
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71ACF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1352154a12.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007691; x=1797612491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=YNwwbe5FXknN7Bs7ycFby8DIPy4T+ioEt8l8C63Phu534CqCHllwgcEGo4XYZKAaiG
         Fm8zWu/VZepEfwIO6wEEpaRtnarcGFggPjhNY440lNXNrvfdJxNQ60PiV6menAJSoIOu
         xUqFj2OmrvlHJGqeaps1DhIaXMgC/iQ1B6JhBYBqoEmvFWU+Eu/VFs1OK/NGAUWBvMo1
         IJC5EPQpmEii2bBWiWSnp7v2EnQ68xLneoRsNncipJ+duX6NybLpF5TVPFVb+qP7onEp
         UjSpG/9k9YSTOTXrKlLyFE+CCFXm/Y83y/DGTDA1vC4qD89iB6D9SPXJGY60ntso3KCX
         ar/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007691; x=1797612491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=lBrb+Wyff+2hlwlcsWfLcekT8Sz7EdfKY45U7Han5oPdjXoLTrdbV5M45PFtMta0ti
         cWBQNdbWLsbSVleb/jQ/RlRGLLtpr518sOG7qo/jDVSUoF50VBT9hNXiJQMiPobS22Qr
         9Fy8jEZYrOhMu+X9MjGWWdVJ8aHXe+62DTEyQHeHav5iJiuzVm3ASLSre2ck8v/iHq6U
         UJyAXk4pTKn0q2uKNyXaclyXccc1tK/k8Rv9RE+KEWWMyhTLpXZS4QMC62uDEC5TC2ts
         ADPC/PbxiLhxX+VocK8OuPE2KSb9EvFowUUcXk7n0BIha8lIJWZ7zGJZROtqpWPUcI3S
         NgyA==
X-Forwarded-Encrypted: i=1; AL+hErGCKCZZnBmTrMxrjgEuwbGbutLe9AyGzepVgU4JhZ9GByZ05KlWZZGeQKvgn6TeFrvoDn2iiz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy8Bxiv48CucDrkSa0Pk30kcwof6ryY+JsdTw0OfDOneK6TYyF
	QWIVhlENM2+T4+HcxexUG/2Jv9KnrUAkI3QK/ciI419YcpFZlIuoUtu2
X-Gm-Gg: AZFdTZeePDuJjVRmMN6Mg1ZYb7uWAYIV8M7VzhqJ03M3EKDZj1SkmthDpEVSB1pddlT
	POjM20yweEObZVXqriyWXM+ByYyv6i3i6eGUvRLP18/iAo0UtLBB1iS+OwszyRPKD0ekWupR4TG
	V6gjuBkTbcewpO2IA8yJREUVzMtUETN65lbmv8WQ/I30nZSYt0ENPKrnEf14tu2JSRaSfEHDTvP
	/0AOVenEmvMJChN6Ga1Gl65ImR45zSHRBXqr4KeElxu3Ui5qOuO1Xhq2l166QNiI2l1MtjJ//7W
	bwiKb+QTd+TST/s8J798zolvH4KcjgZHFAr+UFtJzGbTkzGBKhFh2jsgZGKbXuu1sFwzmpNKdAU
	lxP4AeFjEwf2Oe7WCgoSSomT6ciV2Wp90LBVCbAc73xD5L53ZwGNESO/xxoW5Rp91KyaJnbImNs
	xfasfqmLNy0ljBWZdM+FtBzl+iwVtlvxixcf2KP/FwRTu3OP0IzvvwMpF84tRWLy61IYDMmT/tq
	aig2/259tfg6r6IkT9gMigP04xNQ8zP5RvB7aQHnmYfP9ghfHU7P9nSXIsHcvJuqqh7kQr6JHDD
	2c3GcMcG45hjazPYMiHIDVc4Ja7Y3v49gVF7Bpxxpe8=
X-Received: by 2002:a05:6402:1357:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6c16c7bcc57mr1565200a12.20.1797007690702;
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:58 +0200
Subject: [PATCH v4 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-1-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 3 +++
 4 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
index fccd0931a969..304117068a55 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
@@ -431,6 +431,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/acer/aspire1/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
index 58b93c49ccf1..d58ba3f02d43 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
@@ -275,6 +275,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/ecs/liva-qc710/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
index 560a650b0966..1896b4ef1c57 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
@@ -421,6 +421,10 @@ codec {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &qfprom {
 	vcc-supply = <&pp1800_l11a>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 29e345a6a13f..edb5575976c6 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -1659,6 +1659,9 @@ ipa: ipa@1e40000 {
 			qcom,smem-state-names = "ipa-clock-enabled-valid",
 						"ipa-clock-enabled";
 
+			memory-region = <&ipa_fw_mem>;
+			qcom,gsi-loader = "self";
+
 			sram = <&ipa_modem_tables>;
 
 			status = "disabled";

-- 
2.56.1

