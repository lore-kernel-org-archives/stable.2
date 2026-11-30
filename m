Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046978;
	b=heKLxgNraC7xZrS077DZHIqT2yUJxchKrzcV3qsPPdAnYeuz52o0Tcsfzl4sNEBZ9PSy
	 GJ5PkMWxCTtGYuSqcCKxj87wTN5vHOcqiHvhODuDlAHKxJOVXrFdxFAGiGh4mss0Hp5W2
	 8X/r5zlCd6hVXIgn+t5mquFAVTkqv4UY6r8Rt4lsmgXwEEeeVLeS55ekRX5lUs7pSav1W
	 B62PIyJ42649D2Jcgy98Qs55QQfIklewvTWF+ezj2VptbRZ8TowYjVRKnV9ESbZjYz3Gp
	 XwMa5LGWWB0onIMJ7a+sxTSAtCkLA+2LDWbtvc66PxO7pOX4kEldfuO7+xfHgNB5nyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046978;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2GzLkNFW0MNpuDNbUJi46uo+OxUcw3gY5+cehJ/Ad0=;
	b=vx3EXClFZn/e9dRc53Ug6BD9IZjIk9tau8lZLfH6TNRPH2/lWC7bQR5MA92KcBo/YNVB
	 2om3M7VkkIx1DQDLOCX/w0qCSVc16XlVc3D67Q1pOFCqwXrFpcb8hpwZhj4iirVjlo8Fw
	 +aipzbqNXe437+f8L+2DJuRo2/jzegJDyo8cII1JEQpvDiZMP/vH5qpeWgqgVFG9ZK2aa
	 Xe2IaLuDLI7W3DkW8zl4bz+ye9tM2LotIMcYpERuWH4yBmxP5K2cTlBJVXnhQ6cCWdHXU
	 Q7Btzs+ewUSYx2bIwbq+SQobyDdou3RSD+R8+QGVUpnZEWIyF++v1PILRqYphHpLdKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQpE14yq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC7E606A329;
	Mon, 30 Nov 2026 13:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQpE14yq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796046977;
	b=w9xy+mZVzXB2EAOi54KA+pAS9UYdxkO8yQvc99rjqeha0JariyG2TLwIPK5aOkwaF3xc
	 YxQjrqSqTVvKKtu0VE//bmvIQpV+4vm0kIrD+MIZIWswTlYjgyRrko1qhKdLNdkPsnGfp
	 1695L0OUJkPt1m4XZKm3IR6YyUGDfX7GHyKreAvKndNqpYB83DNS2qZHKFKwr3GouJwLf
	 RJ0Hj7u3TWXpK7egpOe6qBUElD8sM9CLFa0QHf7Lw4MxQFuvJ5dwSQ7M+GrsNnn/5ZZHn
	 wXldAUPreG4VSFTN0B7xXFdnkHDX+uaN61N/7gB7E4sBufzUehhXXtdrcQJdEkBwWBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796046977;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2GzLkNFW0MNpuDNbUJi46uo+OxUcw3gY5+cehJ/Ad0=;
	b=OJHLZyIUril35DCqTbgWMAC+KSWTlSv3A4u221VH3lvC0A6JCHv8wkjG4mL9Z3+lhw5P
	 SbsWPANx2lsly2WQK8SWQhBci9fdAi5YZFFoJuUYVjlcxlIlbkLxtJDKQHhBe/L5mDNDN
	 RVxw4poWrXuPIHNvXKoRc02y7C/c/Q7uFce2dQObcWjjSdv/IRFhhbOxXK7QGzJjPwOYa
	 Njkwx62UhafRdhDVGESfhvOHi3MPrMcIioaTah/wfeBt23cu1fME50Ztxa2fBMGHD2TVE
	 gL8+FapsoL4jTH0TcOwY86Xfmlr6b/doedcHNgQrr60/8Ec5z+T5Hlp9K8a4UqBnJJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B21811F00925;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046977;
	bh=t2GzLkNFW0MNpuDNbUJi46uo+OxUcw3gY5+cehJ/Ad0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UQpE14yqGxZivXkbtluSZ+bsv6KYi6ZiMUroBHL7lGHObbQgTMxLL5BG4/LUMZwxa
	 iR3pwUotajZOORbggQFz8ADF6NFS3j3OXKF5XH8yfVr7NbmxDU4+gNkr9SpCB7cfh7
	 5pBlNm403gVlSZBTnHSphLTt9nsKOu1+VMjnistAtM+89AiyrdyUfACv+weYIDttHS
	 FCsiTiwdeINGdczbxqV/nULmwkawUG9mkhK6rK8RMSUr0otDPGokW+6Rx8Zo+4sTmu
	 4xOhPGUvhJuSjvJehmR9rg9AjqC89LrYIP3V+JtNpJBof05N+JsrZjtLtYcX++kSRH
	 +XjA3k5AX/H6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A16F4E89F;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 30 Nov 2026 14:56:09 +0100
Subject: [PATCH v4 1/3] ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt
 trigger type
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
Message-Id: <20261130-wcnss-series-v1-v4-1-83143e2bcd88@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
In-Reply-To: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046969; l=1276;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=d0WtMls8EeSPgNg60+WuSIGDIaj3IyLSd50oad8U2u8=;
 b=EsC+fIcHLf1UmtX8mo+JpHBxBfhcCoozagraUIHEFjfh1rph9n1n74MuWxSBkxsjy1js+3R5q
 5KgznibR9s7DJ/NJxs+x4MhTTjFIEMSK7s61CQCFSJi/LcXHpLW9xHv
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

wcn36xx requests tx/rx as IRQF_TRIGGER_HIGH, overriding this edge type, so
the re-probe after a WCNSS restart fails ("type mismatch, failed to map
hwirq-177") and wlan0 never returns. Use level high like other WCNSS SoCs.

Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc node")
Cc: stable@vger.kernel.org
Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f300de74c47d..b9666feb8bbb 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -814,8 +814,8 @@ bluetooth {
 					wifi {
 						compatible = "qcom,wcnss-wlan";
 
-						interrupts = <GIC_SPI 145 IRQ_TYPE_EDGE_RISING>,
-							     <GIC_SPI 146 IRQ_TYPE_EDGE_RISING>;
+						interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+							     <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>;
 						interrupt-names = "tx", "rx";
 
 						qcom,smem-states = <&apps_smsm 10>, <&apps_smsm 9>;

-- 
2.43.0


