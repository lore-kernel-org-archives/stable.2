Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798311807;
	b=0fX1kaif1/wNtX0Fn2qRpzexvOEcnGiv60BI4Anc+oQxwScJqa5spAFVgYMokypPpjod
	 YFa+vli0w25NU3jdYd/WBdZflZn5/Wak+etmdo6k4uaVrgRfl7BApFmhisp5H1VfnmpXp
	 eimpfA4kIn9we27kpdIjD+B3Fr3+Jt67UBOaKdXaNeTTVqfH/NTMGC/K79JeG1CQprDQu
	 LqKGF50QawL/CBxdpIhS8JSfXx8N8+clySCHflhrMtzxa3Pxspj/G8QLhC0//NHUXepzE
	 rGnrW03iwJWbjcM3+Q6GQlDOt4IrPDuxdkmwfNNtOy4ww/XpFEHfcNqlnrmFUltt18w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311807;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=s50O/OSSCk0KJPIobmPM9ozq963TscIe96lj2v/0Vy4=;
	b=lgMrisyA5nLxFeg7Mw9QgimGcphwzfXH/zxPXOWMd4EQxOj4/0syhJM74QnoTVULqm4O
	 CwA+VatPs6EcYiDWd8REDjijKexqjLv/yIoFvYrJqx6GopyaNyIadegzhh1SGmY7ut3pt
	 Sv6A67tmP6hmB9zJDcgUcFMNe3oUhyPeBOVCRFTLNBE8foU1CLuGGSV4DfttYs48CZM+W
	 tOlE4B1g8sxNEW8EZ61mNc9/ZlKRfTpWInjWNy8YqNFg5wtiQj7JzlfD4Cp1wDXsPg3Je
	 nTeN7VUs1WK9HH/7OqFpZP+PDMy1B0RviSLfZXd/G9XxNTZXEIzq5EECrx/AF2QW12A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoXjJVUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5359A606A321;
	Sat, 26 Dec 2026 19:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoXjJVUM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798311807;
	b=gXreW9S6ymLTrvhv7f86QZCwk4nuPzzMCj9ZhElnb+Xyz3sZIjjgZKVp5krdxsuzj2/A
	 eNLDP8bO99Stv7tByQO3kBHv4u0SgRvw3PFKdllDU4abtXVAPDeQX8OazZLX+bT/zqonk
	 L4x+/K3pDSM5Gex9maCrsG3M2/h2dsRk0icCdXOdePu5AnLe6hs95zg19v+vvH67xM5Bt
	 3i7kxJ2OF9bDB50h33YUiic/xe97sVtJci7LOJ8/l6XoNR/wJ+dX2BZURxkFaCN7SBeZm
	 45y5f33qVxKWVSycWtHqRFvSCedyVJbWJK1giQ+mRRkklX1Qc43pUbeeOtpASGX6Opw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311807;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=s50O/OSSCk0KJPIobmPM9ozq963TscIe96lj2v/0Vy4=;
	b=kcG8NNpfbQJq8VRVUAB6JzA8nHnLunS0UCC8gcazGMSszUHiLxdWTcm0fqhNbwVyklJ3
	 teGRYrNN5tepX6XoNek83rfMV+ooX+x6btREdPYfIqJF8sJKX+uy+y1HYWlnbjFjcjZ1i
	 IX4nU0d26j2ZDPi/+yu5ydA/4Sf4hsZtn29rh2Ifxo1nnNPyYTDNokb/sshe28ZAgitGZ
	 wqXThPa5N0Xb+matdAXZ3XoE/Y2tjYAgJ2zj9D8WufsyvoT9ymSLrV50KK0FQaCtn38av
	 MbacXW63Q24ke0iAqoDKnfARF9YTCp92RNtddOAPDatC9uIGvYBOMVDaZt25SFjXZRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 820491F000D9;
	Sat, 26 Dec 2026 19:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311807;
	bh=s50O/OSSCk0KJPIobmPM9ozq963TscIe96lj2v/0Vy4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QoXjJVUMeMUcaPzbJtRPIn3n5+WBYCA5/VGzGOFqgBabik2wvH02eWnQYe22+u8PE
	 rbe6iFEud0iC092VGKwUwl42MXkkx/v2ZjXKRYLkpDgC0HLhqJkANIAEyp+uNNF6ZJ
	 TIWjPN/X14NO06FjL2g/3sguLyq/bZIhG0S9y0k44wBmPhlYyt38DB/9wLvlZJUPaL
	 6B2j5rrFskv53CQad04TGFY939+gnImXDXc3ov2rwHnaMDJei6w4nroq7OaPxyrr+Y
	 QRvasZ5nsDkgXLAlH59cXZbEPz4rOg4Uec47SmEa8yarG43vXzIR28nGzmunJx5ND3
	 yVeJRqqTS5YSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D711957E30;
	Sat, 26 Dec 2026 19:03:25 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] soc: qcom: spm: Fix regulator init divide-by-zero
 and v1.1 voltage error handling
Date: Sun, 27 Dec 2026 03:03:15 +0800
Message-Id: <20261227-lumia-07-qcom-spm-fixes-v3-0-7a8086458dbb@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHMPMGsC/42NQQ6CMBREr0K69pv2A6268h7GRS0FaihgC42Gc
 Hdb3LjT5cvMvFmI185oT07ZQpwOxpuhj5DvMqJa2TcaTBWZIEXOEAV0szUSqICHGiz40UJtntp
 DXmDOqRKoCyRxPTq9BXF8uX7Yz7e7VlPSpUZr/DS413YdWOr9fgkMKDBVHo5lxbE+qnNjpen2s
 UXSS8A/PRg9QgjFqSwELetvz7qub0Sm0rwYAQAA
X-Change-ID: 20261227-lumia-07-qcom-spm-fixes-342360c72e42
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798311798; l=2398;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=41VRFGgSK3C88uBI6MzLaNobPeJwa4F97BsaaILeRss=;
 b=idCqhlaaJccR0YUwLOe0avb6qnA3Zg2rU7K3sFtczH06D9ztgnsRs1uALNy6u6XqOmVwifBef
 SBqzDq62njKBScLGWkokNhrhA2GdoHMLsJqJQwr4rn5zh+NVhPv+dKS
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com

Base: linux-next (next-20261221)

Two bug fixes for the SAW2 v1.1 voltage regulator path in drivers/soc/qcom/spm.c:
1. Remove a bogus DIV_ROUND_UP() with rdesc->uV_step == 0 in
   spm_register_regulator() that divides by zero before
   linear_range_get_selector_high() initializes drv->volt_sel.
2. Mask SPM_REG_STS1 with SPM_VCTL_VLVL in smp_set_vdd_v1_1(), sync
   drv->volt_sel from SPM_REG_STS1 and restore PMIC_DATA_0/1 on timeout
   without issuing an unpolled VCTL write, propagate -ETIMEDOUT errors
   back to callers, and preserve probe success when the target CPU is
   offline (-ENXIO).

Tool disclosure: an AI coding assistant assisted with investigating
MSM8960 SAW2 v1.1 regulator failures and drafting these patches; both
fixes were verified on real MSM8960 hardware (Nokia Lumia 1020 RM-875)
running Linux 6.12 and rebased onto linux-next (next-20261221).

---
Changes in v3:
- Patch 1: unchanged.
- Patch 2:
  - Drop writing orig_vctl back to SPM_REG_VCTL on timeout (which could
    command an uninitialized reset value during probe or leave an
    unpolled PMIC transition in flight while re-enabling AVS). Instead,
    restore only SPM_REG_PMIC_DATA_0/1 (always initialized by probe) and
    sync drv->volt_sel from the actual STS1 VLVL field when valid,
    rolling back to previous only when the IPI did not run or STS1 has
    no valid selector.
- Link to v2: https://patch.msgid.link/20261227-lumia-07-qcom-spm-fixes-v2-0-777c60a4705f@gmail.com

Changes in v2:
- Patch 1: unchanged.
- Patch 2:
  - Address timeout register/state handling in smp_set_vdd_v1_1().
  - Handle -ENXIO from spm_set_voltage() in spm_register_regulator()
    when the target CPU is offline (e.g. maxcpus=1), keeping init_sel
    cached without failing probe or breaking cpuidle registration.
- Link to v1: https://patch.msgid.link/20261227-lumia-07-qcom-spm-fixes-v1-0-1c5895d62f9c@gmail.com

---
Bin Kong (2):
      soc: qcom: spm: Remove bogus DIV_ROUND_UP() with zero uV_step
      soc: qcom: spm: Mask STS1 VLVL and propagate v1.1 voltage errors

 drivers/soc/qcom/spm.c | 60 +++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 47 insertions(+), 13 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-07-qcom-spm-fixes-342360c72e42

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


