Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007691;
	b=OAAQaO6vkiu7FrzHHadqDbIY2eCLbGKz7Cs/ZNfyq3c8ik1BQTZshtITPsV4AyD/9UBN
	 u5Jk6jsOr+W67XTVUsijQaXqU1JFI3IWr/j4vcnwDpXxDCeS43Cp4z6S9bTwBFbqbF84h
	 xVJXQcdaPJ0LxMFAX+2JjriElD2tORHcetc7M8J5RNiC4kMHcfgRN+VLNGYPjyPmcg/LQ
	 mW0sRzD1jWlAEo7hXWh50BcAHMgKMe2K9D7NiCQC1xohp+BoDPqrAwlrSGMb/G5PH7pcO
	 vX8yMG2jp6ntLfOnKW6DbyZ94J7trGxc2JI8U7VYAkbx5jSf6r99MzQfGlFg49q2LJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1VUVquxbG+R1FpNXZz27elYTLDobWMOFBHAiMB13w9c=;
	b=AjjJExshbCrW5jTVEPATtNCy+vLytX5Y0D7B4nPSmtTbm9n5KVPfqo5CjzgUHoqIOBB9
	 bwAQuul93k1Pxu7sCo9J0tuGizO9sXSCXyJsqHtNGfJYgzYduPDNfBHjWscR1Q2jFsiLb
	 iKepdQiEENxMSlB9xVZQ2msbL1qD/IkiU+nXWE2xXPPrWq0UrIsBjxmbuo6jJkUv8Ql9w
	 DVrzT32wF5aUlu42e8HucUj8V/F5U7As0yl08qYogmuYHKYCQNxmQJz1m8JWYjZofTzV4
	 rXdO+7HvfjkG5m4n/SYB8sSgEeRWT/nFunW/LmWnEgQ1rVDy3CiBIKYp9aLXbD6BjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgI48qtV;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB177606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB177606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgI48qtV
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so1178529a12.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007689; x=1797612489; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1VUVquxbG+R1FpNXZz27elYTLDobWMOFBHAiMB13w9c=;
        b=LgI48qtVZ7J5iNYJW1RtyAmI+PYMFxt6APF9/gKPw25SICbHEILYjhqlgBzzRL61DN
         mQXJzVdHi2Eyygw7RinbWM+iNPZbl/dGikba/6CxMhcx5KUUYf3jPx8OcqeJr3BfZzY6
         qn6pbJkbL4A3PRjFGzJmNH0ag6s2ARRm+HzXYUQYzaBhGRn0hZS7FXSeOl+MJBnOV6sa
         D2cIp23mrNVO1SIgtvX/2s0SnqauiX6GzW0qyN3R8PWmLPtOMjGJJAP1wDYGQXQrYLF3
         M6yEvR+Y42za0nuPy86AphD1Zif7vKglvxh4XgBXEFSfeoi/f854Rbq993UHP6WdwZKY
         PBJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007689; x=1797612489;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1VUVquxbG+R1FpNXZz27elYTLDobWMOFBHAiMB13w9c=;
        b=c8QLqRgNcblib/UKsm/B/u5NkcKH3DrBkZaOFOfsBDPqanKxF1ZNt773UA56grZmrs
         mO18DC3dlIzv8QZ0bALr2jwVWSa+g9w/7r62JiKrwZ5YRTaKujgeXt3yHqpYkaS3j+NI
         n9SUbjPxf1FpnBRxZR6jVDMy1Md6N+DRkQRCGpHp9AkYpP2zzQJFt8wgVBWMKSNmFlv6
         QqrkaFaamsSKJzhdmmPYXVtUXexnZ+pC7qeRU/Evz/F8gLQHIee8s5ES5Pc5VWxR5yA3
         gaY0jbX09zMdVTr+zqSrA9osy2/I9P29bSR7c23I1rW84NflaQ1Rkn0GEqYszLovLODf
         KEKg==
X-Forwarded-Encrypted: i=1; AL+hErF7bOUtIX/fYMM7Ol+i2X+k7CRHIpjpkTl8NKnNrrH2c6LMmmKwEuZNjExMOKnnXobu+yNWMNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1slIMerJFnlCjVlpAF4gTWn/u4BkfS9NUZ41GylEA+CNXiLtg
	UhAelNSoh7nOHNGvqpy5nnCmRNcSoN7foA5ubKZmzr/S2fKD8O12yO6n
X-Gm-Gg: AZFdTZdFHvaqdpOCWZ5zaetCFOGS7gOEUeEeXVKezEZo7PS4GOIveQZOYMzZWcxwQ2e
	fuCLQwj8M/tQNizto4LduCEo8IJUi1fhyysmvjXnp53F+Necvm6W3Kp7l20G5t69dTYUva2MfmJ
	DQJIwtMXkvSX6mytVPCWgueX3EjftoPeRBDlzeAtz131TLUt1l0gX4jl5qW0JVMxYKVwWCoS18z
	KF3ffe58thwCo3BIVVP7ORaO6PrEsm7RlpD/gi2syFjp5WZL4w4IejGd+TZjdsCySIk0oHQk6XV
	ejN6mmViDVAIEPpZNen814TlEtx/icoYcpRYXq6H4zn6c5PCY3n5hbyFCnQdECXi++NqcCaQeNV
	rWFYFHM4UvDdwB+4eU+WjnYIua1xeAVrj1ztRSz0HVMNd4ZSxPIkYCMOB88sPcG/kca2EVXo/h3
	dIqHtxVjB/aGS+93TXco9ClhY2RISp103sheIsQkAnZh4oMFmwaDCZbsktI3MTY2qT3JWHLCacJ
	b1V4X2Yd2iPk7tBXYGUJVsDN2KDfR/fdY2Bi/7YXilYdV+gy/9GWy6WdTAWhOerGld6pjImnkcQ
	fZ7DT49yq7Rq4WIvOBFE6HfOcI4pO86Hny6Paop0eLU=
X-Received: by 2002:a05:6402:a50e:b0:6bd:2ed4:d0e6 with SMTP id 4fb4d7f45d1cf-6c16e5d91d9mr1362731a12.39.1797007689166;
        Fri, 11 Dec 2026 08:48:09 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:08 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v4 0/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
Date: Fri, 11 Dec 2026 18:47:57 +0200
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N0QrCIBTG8VcJrzM8uql11XtEF+bOlpFz6BpF7
 N1zi2B0savDB4ff/00SRoeJHDZvEnFwyYU2j2K7IfZq2gapq/ImnHEJnJU0eQU8H+PTo21oRB9
 67GKwiYJhai9tyVAWJANdxNo9Z/x0/u70uNzQ9pM4fVxd6kN8zfUBpr9fSK6FBqBAmdAay0ILt
 NWx8cbddzZ4MoUGvqTUKsUzhShVlixozf4psaCArVKCMgpCchRS1bURS2ocxw8qAM5IbAEAAA=
 =
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

List firmware files needed for ADSP, CDSP, MPSS, IPA firmwares, as
well as reserved memory in the common tree, and enable remoteprocs and
Venus video decoder in Samsung Galaxy A52 and A72.

This version is bigger than the previous ones. Since I have to edit base
SC7180 files anyway, I took the liberty of including the other changes
mentioned in the previous versions - adding CDSP remoteproc and marking
ADSP as non-secure.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Changes in v4:
- Updated original author's email in the Author field (sashiko)
- Moved the CDSP node to be sorted by address name (Konrad, sashiko)
- Moved the definition of the CDSP memory node to device-specific trees,
  no more re-definition with /delete-node/ (Konrad, sashiko)
- Added a "Fixes:" trailer and CC'd stable (sashiko)
- Included "contains:" clause under sm6350-cdsp-pas power domains device
  tree binding as well (sashiko)
- 
- Link to v3: https://patch.msgid.link/20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com

Changes in v3:
- Rebased against next-20261208.
- Moved IPA properties to the base SC7180 dtsi and deleted reserved
  memory region where applicable. (Konrad)
- Marked SC7180 ADSP as non-secure so it can be used by userspace
  applications like hexagonrpcd.
- Added SC7180 CDSP remoteproc support, as well as respective protection
  domain.
- Added protection domain mapper support for SM7125.
- Enabled CDSP remoteproc for SM7125 Samsung devices.
- Link to v2: https://patch.msgid.link/20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com

Changes in v2:
- Mentioned enabling Venus in the commit message (sashiko)
- Added "qcom,gsi-loader" to IPA node (sashiko)
- Converted the vendor name in firmware paths to lowercase
- Link to v1: https://patch.msgid.link/20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Stephen Boyd <swboyd@chromium.org>
To: Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org

---
Erikas Bitovtas (3):
      arm64: dts: qcom: sc7180: set GSI loader explicitly
      dt-bindings: remoteproc: document SC7180 CDSP PAS
      arm64: dts: qcom: sm7125-samsung: enable remoteprocs

Vitalii Skorkin (4):
      arm64: dts: qcom: sc7180: Mark ADSP as non-secure
      soc: qcom: pd-mapper: Add CDSP domain to SC7180
      soc: qcom: pd-mapper: Add SM7125 support
      arm64: dts: qcom: sc7180: Add CDSP remoteproc

 .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++--
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   |  4 +
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts |  4 +
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       |  4 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 97 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 +++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 +++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 ++
 drivers/soc/qcom/qcom_pd_mapper.c                  |  2 +
 9 files changed, 190 insertions(+), 9 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

