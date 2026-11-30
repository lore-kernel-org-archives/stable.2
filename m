Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019752;
	b=swTIrcBj1pesdNvNm24O4iB8DVahVXCW0H72bpsf6l6p/3lXml8FSNVB/8mYViHWf/k6
	 8e6aj8ucEhtQvSvBr+BzsfBg7tQru2tgmEt43qaFnMXPqGSlJU4uaJwfGtz5Rvg1PZGY8
	 L6PCeYED7jeGlwpW0gJHFpFkPTkW4nZWs/MJbnXtgZC30pPNueNDMHUjt4nkyU3MNwlQn
	 F8gkRhQCIV9qY0GYyqdBaTJserWJTnIWSRmYbuINX83WKKaydXSZqAKrMfji3JIqVntXS
	 wsNDbtU2irn66yUWDUdr7SvZH8vvjiMWGLi5V/O/7Py6XCoojqcjVw/Rwzx970f3ssA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2GzLkNFW0MNpuDNbUJi46uo+OxUcw3gY5+cehJ/Ad0=;
	b=aNSku1Bl3yWwkzfcP1smpGsqhyrqpQOpNkVanRVX9GNr8iha+s2vB6uqHHTdJ6e+1/DD
	 xARccjOpOwODQXQlZ+GJQEj7q8Uo9Xj1tHsQ+/AZlvbt03PXLQ97wFolQnm8zGp1tHNq0
	 2GHyb82P6wBv+cvjQoWnOE+oiMmLAmjTz6iMkgpjHFd89xbUv9G+Yfe6QzdttGz98ZHy2
	 UN6vGH4ykHhIHLKEgNskYxkCX7NUq04iXWaBG+IhM7aDZp0Ww6q9z+VcUWDqpylOTDRxs
	 1fJ4wVzF8L+Cd+8rT//bH2cC6/UAnymLlEsVGcHWJAFdrsArP7FDTx5kA7nKVVwgdDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbnV5A+Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B982606A31C;
	Mon, 30 Nov 2026 06:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbnV5A+Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796019751;
	b=BTX1NKmz/UqgU1BZkSd3My+Yz0t1dJriXRohUvXpwAjI3b8LnE6kfKG44ujl+47P+oaw
	 aeNTHh7g4obBFcPRZgER4H3U6zW2S09rkeJy4JZMFsLmETRILhIW5j3dE7Zg37FlA4K/Y
	 v0ILyls3AysYL+rL5S6Pkk1H5OtTsJkQO5AKAHHqkdfTP898KXjBCx8ivzpvHMjJhC2QU
	 1MW3/rPDEHioLWH638gTrgJ+O5bg8iPyWoJ5LPbayS6XV1RsitKalF6ihdRUEV9kgi15U
	 cv7f6Kre/JVWEwPcm61Z7Coc06nk6dvc0V7rk3RiRdf5byNtkeskyxkPPAhWdCAQpHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2GzLkNFW0MNpuDNbUJi46uo+OxUcw3gY5+cehJ/Ad0=;
	b=WdcdrWiEDRaRs2TA7CzaKy+MKVREj/TPW+KK5tTzQpoRWlgjCepTU6KWmdVC4KRq+1Gv
	 FqY/+jalqrx0e8hwO2vggDWt60MU9kMbMtFKRs/OgE999a+tqpjh7UhiDhqfRc08TfJ/D
	 GDaWeaNz2sVqlc5dWKnr+Wnku8P73UlHYrhWcGa4FOupXC4xewE8dXvSi8CUtSCs95mj1
	 zrFxv09syQ5TPZlCpfJuqVXhhuCQDhyjsgLc8vu+7hjEnMKXsryDhRxUX57SQmkXD6pZY
	 cWlgVCKkXdUbNoXlhvbJpCms2gXVD2rNPPG3Nat0d4QWgMLTakVmrc9l8d4Bs32/veA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC6201F00897;
	Mon, 30 Nov 2026 06:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019751;
	bh=t2GzLkNFW0MNpuDNbUJi46uo+OxUcw3gY5+cehJ/Ad0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jbnV5A+ZiqToPtukTHCtW6++KswKfVD8xK5hXED2gPMtNSB/q8w7h9IP1rJASje/g
	 2iikumwpLN72j1DPfveYSWpodqxqdj41baQeKSN/5YB2MSVSTrD8ep1Z6e3h1dHsJ+
	 ab0H3yyvtx1KVBcreoBbz5XDpSzqY6lamZh8WGlsGBRnM31oW4/6FKp7PBemxxTuMD
	 nBcHy70PLFZnZcOV6az5LOso9TDU1bXqh17dbT9i12p9yLGo5EkdiZ/V3d08hpWQjm
	 qP9y7ta+0OsH05aoe2+lthRhSniQEfvXshAYwkWQapBo/NfuJTLOWI+I7pL6bPwURi
	 AzrUwkNMTSruw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6715C4E6DF;
	Mon, 30 Nov 2026 06:22:24 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 30 Nov 2026 07:22:24 +0100
Subject: [PATCH v3 1/3] ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt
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
Message-Id: <20261130-wcnss-series-v1-v3-1-d8fb64bd551c@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796019743; l=1276;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=d0WtMls8EeSPgNg60+WuSIGDIaj3IyLSd50oad8U2u8=;
 b=+FU33e3B4ubO59WygC6pVuNUk11+Z11nIpk5Np/kFZM8Ce4uhApRSfAjuKxvD+jSx7mRhb2FA
 ebwUeNEZMevApISVdpsRXDLLF7Aww1uEzOVZ4iqkHG3Xug20C8Yqu12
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


