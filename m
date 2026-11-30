Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019757;
	b=SHh5nUmuPektXLmNs9v3MCAMgircn5yt5lhSIS+z0ZdnBSjWlYvyAHpZkpxGlK4VCunC
	 waa1pMsF3JiS4JT/OIIuBQlS2U/LMdc1H/9kDQRE+jMHPblKlZF926RhVoTEaowdJrfqh
	 n92We6wNDEz/ACTb7Agj/8I1qgTj/6kVWnT4qXNvTz9/40n86GYpQM7eL0JaHX7koN1Vf
	 037yAHDsS/aqhUxxmBCyU2YgIU5M00y/DJg5FTXI21Jx5wMX6gQQ/Bz98qAMowLQULSlL
	 FilAWfEMCASup3n4myJjnBsyUv4EBxBwf/j5YzPxEgbJNg96AFltebRq+NL7UoNsHgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019757;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1YURtAeDwumzhpJavUD1/JIRMojmWKnfUIGrNxBnnz8=;
	b=iI+Bl6Ly3SbufTAxSvVyUieq4wbrzrg4ocmeGLXRKE4cGRri+p9oxOi2dnMWtoU8Y+V/
	 qb0i1dKjIKEkEmhDlqEXwsjgR7xWDccto2vUqZdkOYXvGVaiQoNhMIZzSnJ7x/dhtgjsk
	 zjQ/lYtQhrVO5gvEoPXKKvHRLF6APH2RiM3Xd+K7uReB+jVNcMUcM//+et1RoaD7qWaEc
	 5yesMet7akCMUI9Yj8b6ZDUEAYC7UoXEcRa3682D9min/wjyNGrATO0rBr0UjLO1SfTFx
	 Zl94sNHnjuxoPuU7J5bZxVviqg3kxuGxry+BiG023mY8WoiyFMmnVXxPmZcS+tWWO4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsPOvkmv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12D4606A33B;
	Mon, 30 Nov 2026 06:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsPOvkmv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796019757;
	b=TjryQNVv0Q+TcKcQoYahaTtfhzJi0dXMN/udcQsQSaHAAz4+FEllemwnTBbJ2d5A6GJ5
	 QLyamlk9p/CVmZ/UAS/uHhbD1OOHH1D7gbYn9H0ra1cwCUQf9tFfFURcl4HBOPDrQUZNS
	 xdb/sjtrd0IUw2PlG27/uRpegjd9BRdaRagurhPt8UnFvkQtuj8EikJJKvrR8323Q2fuJ
	 YqgCU/Qz1TYWKf7/PSTUftg36rapbGZvaK+YtZPjjpCKpMBeppjWgArVdtbasHwklTQ4q
	 kwQABDmNrQO4S+ykG+pmFUhnh2DWKUnIJbfBjcWGwEmWX30Ln2rRoWGPv5blaPZE72A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019757;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1YURtAeDwumzhpJavUD1/JIRMojmWKnfUIGrNxBnnz8=;
	b=jCx6OQRsJw8SC+V9JzkZKVOpBS2zyI69LH3ElZh1LotgQkSUWFd56M7r348669TMCiqT
	 RYe32LC3cXY3AmKanZ4bUuzvoxDh/tHa8QwKN/yP1whzaQBo9BTQjQ5ASbNiKexYLx0+M
	 h0dDdJxZ+XDLNufScFnYBVWwh+I3w+id6EOUoAt/7BLtGP1eWZKthynj1Fo8c+TaK+9M7
	 otIb9nd/NwDYbxzE/WlfgERD0eGMDzdyqPmoqvnv/9gMLOBrYFgU2ZuHympTLjEtzy8LA
	 cYwExppi7xjQBixGvq1UnEo/aYahz7RoMnvSc9S1n1vNyWHOx1v8ChdoUAD+SECkk7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC7691F00898;
	Mon, 30 Nov 2026 06:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019757;
	bh=1YURtAeDwumzhpJavUD1/JIRMojmWKnfUIGrNxBnnz8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IsPOvkmvZ4pmy5VaXsYS2mPMFC5Fz5yAtEejpV8Q8IlJPUemfpPjkwlFlSaTvrzca
	 sn/o4R7Z0rN74MuwhIg3yU9i2dquGibVyzeeqdPGmr0ia1P7tZPL1DCgIkWw2wDFZ5
	 DSRW82B3OeMlANcCgNLX54+ITy+2BoAZoaspn7nSVbm6EY8/d1ROPieCp95mpooRYP
	 604t87nD7iB7eEYXlUedaBhMvcbnrQ1wSNu9cOf38DHkN+3/WD+MEf7rJRtWlNTQ6d
	 HBPL0TXshWIykCJw3OpYmvy74ARSkIYsEimCtfH6FTcRncFe0p3ayi6Yk/FTvaGPuw
	 iBny0OsOx23nQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F6254E6D7;
	Mon, 30 Nov 2026 06:22:24 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Subject: [PATCH v3 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
Date: Mon, 30 Nov 2026 07:22:23 +0100
Message-Id: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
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
X-B4-Tracking: v=1; b=H4sIAB8WDWsC/3XNywrCMBAF0F8pWRvJpA+KK/9DXOQxaSOalqRGp
 fTfTdqNIIXZXLj3zEwCeouBnIqZeIw22MGlUB4KonrhOqRWp0w44w0AtPSlXAh0W9EI1Jiq0ZL
 VogRF0mr0aOx7FS/XLYenvKGaMpMbvQ3T4D/rywi5t6+nY1Q0lW45Qg3SnMV09xRdZx2mluuOa
 niQ/CjyH4qzf4onqjSoa2g1KiN3qGVZvp76SyYWAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796019743; l=2212;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=QpLaJodyu/r4wWB6B7OlQT44jEuB4+XiUFZRQEnD1ss=;
 b=tc97Cbl+HmOkp/DQxw7dmAaur4IExLov1ayvpDzLjQ4+PsXzAZzpkJCijBCq4aH6m/RHK1yGk
 nXcaz4fZ5rZCX2HXR3dAdXKEB8cs/MVs4eQNO9fo/wuhCzerNJUhD+g
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com

On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
on deployed Fairphone 2 gateways.

Tested on a Fairphone 2 (6.12.113 plus this series): 10/10 forced WCNSS
crashes recovered in ~20 s; unpatched, none did. Build-tested on
next-20261117, dtbs_check unchanged.

Patch 1 is for the qcom tree, 2-3 for ath. Patch 2 needs patch 1 on
msm8974, or its WCNSS IRQs would turn edge-triggered.

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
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


