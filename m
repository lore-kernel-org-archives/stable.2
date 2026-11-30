Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046981;
	b=tNY8GU5z7Ay7vfQNfbYS74tp+vvGGOo9fbOOEs1fJ3QFjya/ml1blu3wRFu6AdbRt9WC
	 9PGRXgTROeOpSUwDRgB0+ezpOVtZ6rNU+nP8Wmfz/piOZbArO0cDFPzdF8dRHqnf5Tgnd
	 ZhRunBTDjX0vyZAAPrutJAMuCt0XIMJSIrM+8POzowG8bqghytb3yhrbgFtssqUpzwTHf
	 LwlJBNkoz10um0DDJdMJPqLx1h27IiPfh0vvLT5KDMi0TYJasCTriRUatp8ytwJOcAr5P
	 xzRqu9tDzUnRMy6ab6oi7O+EU6Bdj9WZFdCGDbi9qjr8xeY7/Z9e8PHNAKfctDcRteA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046981;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YSt7KmPn/YDq16YwAok+C5Q/fLYaCmx+tqKFgyxYTBo=;
	b=ituhOK8D0S5ND8wlPvX/hvcabi/kD3mm5KRXgNi0ssX+l6qPLrf37JfnlxfynhguvjBa
	 0HLfEWLEu7ND7vHxeoaE1i30GPUarIOCPcDZnDNwWRQHoKte8dfGFtImNpCoYezsQPnTx
	 2+S1ToK7o7DjOsgqAdhh/UZQOjuqhIvC3TJ40FTu7BbKmscr6ZXCp30BgGXEg+/kCNbus
	 a6jmTKhQE4+cBaad7WjrGnshQxFP15PdiQQpyKV6NbtfZDMfC6aLKz/IgpZgjT6H62FQ0
	 EjtZKobvcBpa1I8z2AJo4vY4uuSYSMvF6Ch5EKqk2hQ5Q/ghKp8R0N99DNaDvvVfoxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI7a3u7O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265EB606A33A;
	Mon, 30 Nov 2026 13:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI7a3u7O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796046980;
	b=GYTQR9wwYW6HoieHSMJjycTneQYiiClM+4Y9XPPLiCOi7VRpHJTlLASEUil3+yvcGMMr
	 oukjt/h6AlWFP24057sNWTtf7MBESPnHVer4hQIiJvfBVAUtFvthYfi/VFzd3qOqwquTT
	 ZNH5IG/wd2WQPfIofGqHPMID2+YGVu85SA2XFq7eGSr9m8+5Sm3ms3MBg046stpN2AQgz
	 rC5QKWnvaqVXGyKiRMWZnft2HYN9RBo/zKwAYqaMu/4CSFdz20XdBxwUbCzLUShcNRUcD
	 JjccfBroeUi0eTrtAT1MGCHhAKZarP1RykLYLQb4rz/t33khfJgrC/gxTUNvk/oZK9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796046980;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YSt7KmPn/YDq16YwAok+C5Q/fLYaCmx+tqKFgyxYTBo=;
	b=2NDVU4eOxQWGQ6DR/XyD0/8pMQwzF6R+E8pCI+Z2r3Y7ThJLSLcjXdSqKUdsIZr1OS3s
	 phFymp2mMnEqOu9ltzDK4PJF8gUw61/AXdkmPrpaAZzyiI3HuwwkcFTXBIKcoYhd3QtEG
	 tdWTfExB09Kck2OavlZY8VU1pc54yNcsH/jYY0AteFLo0Y6xDXr0oGSDd7+NZF2Mowe0/
	 SJ5KsDBnLLY3flCavcQf3ADNbWDB6oaKXthWAxhHvz8RiJKgYdFh7wgAlAE5IizxG3u+A
	 AhGeVFQzS1MndCjzKpIP5+y5aA3eaPVs8NfNFLOFKxtMKaPpTMvgtq+OXnTSoauWGhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B29AA1F00926;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046980;
	bh=YSt7KmPn/YDq16YwAok+C5Q/fLYaCmx+tqKFgyxYTBo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iI7a3u7O5O89kwgAH8g0GLcRuR88nVAutaPfCPCpjjj0CiEXsR/d3n7BqW6DQvGV1
	 zb2fGcpBqCFNV/Q2umOxoDzsoTdZtaBtt5D5rKAUM9HH6W+Ge1ULtsGjRL4vxzmrNS
	 v5SaCXR8TRu0pPZ+9jyaqI7DoC9SCnBmjAU8QGVtQnk6cju9iHM/sAgU0nffuX4KdY
	 8shMXR+pHZI1qRyjpfVz2F1ZCYABQe9/6rZUbwedcYCaemefyKpXJlIIHGQSfuph+K
	 OA3wcGyjtunqO7r3WgC1KojnmpwPUAC7X/EOn+7AUkkSIrEn2GvdaVU7/D8S3YIJd2
	 fDuKYlL17ysAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FB544E8B0;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Subject: [PATCH v4 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
Date: Mon, 30 Nov 2026 14:56:08 +0100
Message-Id: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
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
X-B4-Tracking: v=1; b=H4sIAHiADWsC/33NTQ6CMBAF4KuQrq1hWkqIK+9hXPRnCjVaTIuoI
 dzdAhsSxWQ2L3nvm4FEDA4jOWQDCdi76FqfQrHLiG6kr5E6kzJhOSsBoKJP7WOky4r2QK0tSqN
 yITloklb3gNa9ZvF0XnJ8qAvqbmKmRuNi14b3/LKHqbetp8upLAtTMQQByh5ldw0Ufe08ppav9
 7q9kelRz1YUy78plihu0QioDGqr/lB8RfEfFE+UqawqC2WEAL1BjeP4AfBqwURhAQAA
X-Change-ID: 20261118-wcnss-series-v1-ff46db05a31c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Luca Weiss <luca@lucaweiss.eu>, Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org, 
 linux-wireless@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>, stable@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046969; l=3042;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=wUaE3+KbhkBHxSERg5FXQRmSVKToeHqIKplThMjfER4=;
 b=hTqJwXFnuO2mqt3L/zxt3RrcjXGuFT+aiTrgC2XOdBn6aNA6/vXYU6VtBm8obsBggvb/zSrSm
 j7JgQ+iJrQ9Drl92Gos6Mj2UFnVEYbpO130dBNl+ePK9D9I0noM42r8
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com

On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
on deployed Fairphone 2 gateways.

Tested on a Fairphone 2 with next-20261127: with this series 12/12
forced WCNSS crashes recovered in 20-21 s (0-3% ping loss); without it
0/3 recovered ("irq: type mismatch, failed to map hwirq-177", then
"error -ENXIO: IRQ tx not found"). With patches 2-3 but the DT left at
IRQ_TYPE_EDGE_RISING, 9/19 crashes never recovered (wcn36xx: "No DXE
interrupt pending"). Without the series the teardown waits out eight
10 s HAL timeouts (~82 s from the crash to the WCNSS stop); with patch
3, one (~10.6 s).
dtbs_check over the 14 msm8974/apq8074 boards is unchanged by the
series (no wcnss warnings either way).

Patch 1 is for the qcom tree, 2-3 for ath. Patch 2 needs patch 1 on
msm8974, or its WCNSS IRQs would turn edge-triggered.

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Changes in v4:
- Tested on next-20261127 instead of 6.12 (Konrad); results in the cover
  letter, including the DT left at rising edge.
- Patch 2: drop the sentence about which tree takes the DT patch (Konrad).
- Patch 3: state the timeout cost without kernel-specific numbers.
- Link to v3: https://patch.msgid.link/20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com

Changes in v3:
- Patch 1: kept. Tested Konrad's question on a Fairphone 2 (6.18 with
  patches 2-3): with the DT left at IRQ_TYPE_EDGE_RISING, 2 of 5 forced
  WCNSS crashes never recovered (wlan0 re-associated but no data, the
  DXE interrupts were lost) and one lost 53% of pings; with
  IRQ_TYPE_LEVEL_HIGH, 12/12 recovered in ~20 s with 0-3% loss.
- Patch 2: no longer refers to patch 1 as the previous patch, since they
  go through different trees (Konrad).
- Link to v2: https://patch.msgid.link/20261120-wcnss-series-v1-v2-0-3fed518decfb@atlr-engineering.com

Changes in v2:
- Patch 1: Cc stable; picked up Luca's Reviewed-by
- Patch 2: explain the failure in the message; drop Fixes: so only
  patch 1 goes to stable (Loic)
- Patch 3: say why removing alone is not enough (Loic)
- Link to v1: https://patch.msgid.link/20261118-wcnss-series-v1-v1-0-a64d82e151bf@atlr-engineering.com

---
Alexandre Rapaille (3):
      ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt trigger type
      wifi: wcn36xx: Do not enforce interrupt trigger type
      wifi: wcn36xx: Stop waiting on a dead firmware during remove

 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi   | 4 ++--
 drivers/net/wireless/ath/wcn36xx/dxe.c     | 6 +++---
 drivers/net/wireless/ath/wcn36xx/main.c    | 1 +
 drivers/net/wireless/ath/wcn36xx/smd.c     | 8 ++++++++
 drivers/net/wireless/ath/wcn36xx/wcn36xx.h | 4 ++++
 5 files changed, 18 insertions(+), 5 deletions(-)
---
base-commit: 20eef29b7c8465ac98d7dd6d6f2ac07a8d8056ca
change-id: 20261118-wcnss-series-v1-ff46db05a31c

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


