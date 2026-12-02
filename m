Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219373;
	b=v/fPCFIQC0+py4vSUKo8CsJIjhMi9HgV6UKvnexhV2lmS/JxTriDUpCrmae9Jv6cOtJR
	 3aBc5+k2cM5JZIUaDfwy5cgAFpiJc2UxjE5oX7fsTQNsCsYO2dJb7xmTl4MO8CvQOUGNg
	 0hNA7QB3r74skb73Rksl69i4itgOObs9cwM7gM1jXayVzLS/+ES15sdurA+PQvqsohBLa
	 0FCt6Uqu3GEqWDnCU/K/eJNQ1DHkRysmFeFnq1YcSovWLG0IC1ELPYJOKm9jMXrqzqFi+
	 JaoWmBVRCY7cc1WE1GP4+x+Hd25hjS+d8JwIU8pC5ga8LPwwpZC0Wj7mRH/Kp9cUvNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219373;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4HxgkqM2lKnBMGe3kj7fw7YYP13406Qupx3U3N7Tf5o=;
	b=E/hjys7XP1QGZoinZhAhjMz70t+t+JXBUdghVjwvlvjEdqWMZMK/HPGeSYZzs9f1r9j2
	 eLnZzY/9qlFbvdQrzkSAuyOgPdOfwsnX8I+LmTTGHL5Z2UBnjNmx2EctgLcABGMhtOWWE
	 Q+SiE5e78mOcFGrJPhmSAkEwdGLkAhK26TDltMnyBt52TsFSslubxWN83P1p+LcHyX12j
	 lVVYa9hOmiinmwEaS+qScSlDAYu6zeLeYxS//BaOxtLk3hiVTMKHHO6D11GgklAdAhaVE
	 mfem8viGqM26r2hcQcuG9DSIYE2xTYOKc+meD2FDvbTSdwn6hE5d2pFkrcae+eEfeQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy0+u8ag;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C66C606A336;
	Wed,  2 Dec 2026 13:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy0+u8ag
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796219372;
	b=hGSWJI6VD+V1p8el1GvwMeuUW4/ByW3POYyaPLcamF9cJ/yYNJBEnPuod33rJL678SaZ
	 dji+blwHcV4hKX8rdnxkDmLmS2nNEuwbQ7cYXvC5xhKp0jIhEu2CZvfXsvJSblt9uKmlm
	 rKl+Y73G5SZk40CnMju1QAAVoo3rcgpA7Gu2uYKQc5m5C5lSof/UQ4feCZq7BmKRSfI86
	 ddzX/W6LrkyHWilHUo7LKAyhaHPfs2KOnOmyY2HIlSEISNQnf2BpJHCWgONScRBeGRh2s
	 Gt8uStREJXUOqSr8cQHmFCjBr/5o4hi6rwBQ0TK7WXQl1H2dNucaS475tzb3hXuj1KQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796219372;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4HxgkqM2lKnBMGe3kj7fw7YYP13406Qupx3U3N7Tf5o=;
	b=C+DVW8Y1dAisuWQrqkjmX7hkTLww2aAb2XfAFN7YYdWVJ9IuuCGGBnEwu3nkiqUIlbQS
	 zulQ1Fjl4sIBi0yeLWfny6YmC0cTVI9AMl43dvYkjBZVnMtWv92E822c5Wi5o4MfbPfAQ
	 1CkPIMTG7ZC95McqD7VOn+Qo8V4tQ5gVp9DRdoDy83TGXSCK3zXtpiLfcvCEoBQ3v8Vgz
	 nUOrxj6NYtrMAXPSzcVu4dEmKlUyU1ASLduffr943KQjCzglC1R0Pra25Dd2Sbv74vXuA
	 ffV/jJ/bIqeCB6GjIUJVMHQpMTUsSKVKD+IJpcFG7D6Oiouzc5Pj5L3ZGPtYlr5rOKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C49F1F00935;
	Wed,  2 Dec 2026 13:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219372;
	bh=4HxgkqM2lKnBMGe3kj7fw7YYP13406Qupx3U3N7Tf5o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Dy0+u8ag8ObsyFs+KrZGyxG+egMHkrGZcWFS7eD0WJUnWrMpwV9PO1E2tKA8k0MD3
	 SbHRDcd05jM8r2NCEYW4DNS07HPxdSyH7EuL5MDrzSawakQMC6BbmVlnHCkMGfq14w
	 K+UiRWMzi6nvKQXTsfZa2E9q9pzrEn6ETx17X9ywA/Whi6BjTylQJZjMwi3fBi4J5S
	 VODIEotL6+IRWq9bPl2Z3uJhA1mQf5kaQ/py0EFZEmqQ5HAyUq45HCmGTgUv5Nap25
	 7U7S3Uh/LLYEHvne7bq9eiOIEKUzofr9F4f8WA6V2FX15S0S8WJqclh/oGzn/ecVCE
	 MtviLyZ9XjHXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 632674F439;
	Wed,  2 Dec 2026 13:49:20 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Subject: [PATCH 0/2] remoteproc: qcom_wcnss: Vote VDD_MX/VDD_PX again on
 pronto-v1/v2
Date: Wed, 02 Dec 2026 14:49:19 +0100
Message-Id: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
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
X-B4-Tracking: v=1; b=H4sIAN8hEGsC/yWMwQqDMBBEf0X23IUkpQr9ldJDElfdUjaSVSmI/
 95ELwNvmHk7KGUmhWezQ6aNlZMUsLcG4uRlJOS+MDjjWlsC55xkSbhZVJIenTGPEO+mG3wL5TR
 nGvh3Cl/vi3UNH4pLtdRF8EoYspc41erLsiqeems7OI4/3Qo8JZMAAAA=
X-Change-ID: 20261202-pronto-v1-send-2005bc307fa6
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Val Packett <val@packett.cool>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796219360; l=1718;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=JHFMbYOYmNV/GQ/w2r24rYR4OHic6/RukJYeq/Tb5Ig=;
 b=JJyN5gA8haULokX5WdnnEPuQ2ClpA9Z5cFcNft8NPus64L9Ox1ry2KGmSBPuMs3pW8YXXQPCt
 NxaHPBCxdeCB/P607Vm90XF5n4es9Y6RqtmYs7nuD0aKVTq37TP+R5n
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com

Since commit 3dbc90b9c22e, qcom_wcnss no longer requests the MX and PX
regulators on pronto-v1/v2 when CX is a power domain (msm8974 today): it
asks for "vddcx" only and gets a dummy. Patch 1 restores the vote.
Patch 2 then makes msm8974 ask MX for its own range instead of the
msm8916 one, which pm8841_s1 rejects.

Tested on a Fairphone 2 with next-20261201 (plus Sasha's drm/msm build
fix [1], which it needs without IOMMU_API), same config each time, Wi-Fi
up at every boot:

                  WCNSS on pm8841_s1         s1 vote   "unsupportable"
  next-20261201   none (dummy vddcx only)    675 mV    no
  + patch 1       vddmx (request rejected)   675 mV    yes
  + patches 1-2   vddmx 950-1050 mV          950 mV    no

With both patches, 10/10 reboots came up with the vote and Wi-Fi.
pronto-v3 (msm8917/8937/8953/8976) is not tested: no hardware here.
Its vregs list has no PD regulators, so it still takes the skip branch.

dtbs_check over the 14 msm8974/apq8074 DTBs gives the same output with
and without patch 2.

[1] https://lore.kernel.org/r/20261130141501.1793800-1-sashal@kernel.org

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Alexandre Rapaille (2):
      remoteproc: qcom_wcnss: Request the MX and PX regulators on pronto-v1/v2
      ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS remoteproc

 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 2 +-
 drivers/remoteproc/qcom_wcnss.c          | 8 ++------
 2 files changed, 3 insertions(+), 7 deletions(-)
---
base-commit: 20eef29b7c8465ac98d7dd6d6f2ac07a8d8056ca
change-id: 20261202-pronto-v1-send-2005bc307fa6

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


