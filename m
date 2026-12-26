Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308438;
	b=UYw+X2sWxd+0gEFX4gpbAtsV1BKnUPcXygVcjlaohAXLyQ0QWkd0JrmIWRZjIh3byD1+
	 vlVTeeOaU5mkE4IOyt34t6H8PElEFTbSEQ4afsoZH/tVlXEiJgK4RPBhSk+ZjidsnA6hN
	 LALPGf9cgAMzI6d//8Ik4niRJ4OczOD0Az7eKWrWstPxaEdd5f07r/uKLFCH07A0dD2Ko
	 TOeqaO07DPRl0RPMxl8GRPz743YVIvWnS4kk3AlD+0OHRq+YCZTmGeMI1qqx+O/ws61/L
	 GMdSUc8gd0XRtnprvFqYV/WOf0ypMdhp0/H7LpHzRMvaN2oxmfQ32NHSj8sPaHsrR3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308438;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=m7APX3XKp/mH0uLnwtBdNsmrTAFrcNqW1CnE3JFnzHA=;
	b=l1ydNPZr9uKU3ITfAjEJcIsZWebBpXVr36oP157M9QjF1ZzyrM0k5prCSEhhGmt27MxT
	 ZEDSIPMwcs17UBtGVPFW2XFa2B2grj+MGaNYvi/HWHrBQyiQD7zYPjAIp4i5Q6oe8Mkwj
	 TYnKyApCwZFktX64D7eZHYJlnsDWFY3Rz6SWxK8Br8V59hXiT3PVfFctH5Nr/Gf8sSmD9
	 dcTMbpe+ufHUoLEUajD8585CEJN0xNIux5T0O+gNQcln0XadFiOAHXz4lEgpESy4fDTf+
	 9VaU3afQ5U2VfKY5t2qy68RLQRR8yAYrCpx6iWm/cu5dpPAt4c2EvUCrkXalRghT+xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iU0KNN/Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59625606A31F;
	Sat, 26 Dec 2026 18:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iU0KNN/Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308438;
	b=d9JbDw1f45jOkB7Qr9pgXLGMjwt605T0vvJjCAFxf+LmjOTVBpRoIXrHb2BpSmw7t594
	 /znPB20MujbNyQaKScMsAbtbsJqIeFsNwBqfVBm6Z2DAgd1+xMtP5hsRB/jTCQR8UfJQV
	 cOuQDV+OISa9g1T3rQZ9y+0Gb9YZuEdDjvSdIqLQp8Pgj1CTJk3IrfezUyMMs3aBZrGrq
	 zeqG1EbsFLRxXumENWLYeROQDIYkiF1klOM65rTHvV+mQOTDskXKxU1Ox0OA0Vo+a2uRb
	 7ZirAMkaUCmTg/X6NJvIxJVAtbZr+RatiTjDuSMUh+Eccs+evHNitxBjabOQGkVgCXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308438;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=m7APX3XKp/mH0uLnwtBdNsmrTAFrcNqW1CnE3JFnzHA=;
	b=cQgSm3dbNvTFPsALDWUVmAqOMy9Dpx4u45mzSOtmkfBft4dIj0qHUAi86lYWII51vdF/
	 Tf6otnD5VNovJgAY0GlZ6FN87xnmDehoUta7d7OiRFlIJVKaepWFjcuYqLz1jplBnkGBs
	 M0relfE01pAzhbx37Ajv+ffQLfF666moMbNlssDT9dpywnUBmCb1J6SAvT66NXTCNAoFW
	 Te7SRuwV2lO4qB8yvBT83TgAG60cONK6zUMetDDBPsL7XQnkGh3RPJ+dnQgLG8tfPwZlU
	 7MUfdKwTOvEYQlog8y8udjPbeXI2FfAIPIqdNXrIZPUMLe74ZbA7lvYfuurbLW2b+RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77BD01F000DA;
	Sat, 26 Dec 2026 18:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308437;
	bh=m7APX3XKp/mH0uLnwtBdNsmrTAFrcNqW1CnE3JFnzHA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iU0KNN/QXZEIqk+2BHlgAFf1/IqYyLTzC9fWIW103/ENZcue/TynI7WY5pC84PtOQ
	 bT9RW08Z0GwwB592WPb8VKdmgy46+GxuupxvvE8bz/cZgvdmwX/9iPraklgnodE2ze
	 iB4xJyVGr+W9t9btonuFDsPqVzJywAoc19Crd1NoTywAgLtQ2ktOSoTNDvK2hF1o32
	 LOGQs+4wgjy5HBVx1haJu516gTZ9n2LJkpgshcRfJMUGWplq7mONMLwoQnptn+UX7E
	 F7vpbBJtiNjqHLQ61fImouCCBdZaQxNZMjUVojbLPP9WIzjcvuc9wFk1Sii/sOE0K9
	 eJnDCN0E/wNHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E963757DAC;
	Sat, 26 Dec 2026 18:07:16 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Subject: [PATCH 0/2] soc: qcom: spm: Fix regulator init divide-by-zero and
 v1.1 voltage error handling
Date: Sun, 27 Dec 2026 02:07:08 +0800
Message-Id: <20261227-lumia-07-qcom-spm-fixes-v1-0-1c5895d62f9c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAEwCMGsC/yXMQQqDMBCF4avIrDsQRzHgVcSFjWM7pVGbMUUQ7
 27U5cfjfxsoB2GFOtsg8F9UpjEhf2Tg3t34YpQ+GchQlRNZ/EYvHRqLPzd51NnjICsrFiUVlXG
 WuCRI9Rz4GlLctLc1Pj/slvMO9v0AQPme23sAAAA=
X-Change-ID: 20261227-lumia-07-qcom-spm-fixes-342360c72e42
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308433; l=1195;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=Rf53szHxDMy6e1VpWBqphsbLpquoBWmWJjXpU0KLwf4=;
 b=ff61EK4+SHAY7H+Vq/OR4RxIDHs7KE6gVo6YKZ6IXIINZ1qvhSqKiLQt+NE4efcdrt+uFGnOc
 9rii7PSs1jAApqqQAZ+mJnDQZ/S5Z8roqMj7LxCnp3gSLjL5E5PhCp0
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
2. Mask SPM_REG_STS1 with SPM_VCTL_VLVL in smp_set_vdd_v1_1() and
   propagate -ETIMEDOUT errors back to spm_set_voltage_sel() and
   spm_register_regulator().

Tool disclosure: an AI coding assistant assisted with investigating
MSM8960 SAW2 v1.1 regulator failures and drafting these patches; both
fixes were verified on real MSM8960 hardware (Nokia Lumia 1020 RM-875)
running Linux 6.12 and rebased onto linux-next (next-20261221).

---
Bin Kong (2):
      soc: qcom: spm: Remove bogus DIV_ROUND_UP() with zero uV_step
      soc: qcom: spm: Mask STS1 VLVL and propagate v1.1 voltage errors

 drivers/soc/qcom/spm.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-07-qcom-spm-fixes-342360c72e42

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


