Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798473443;
	b=p1fcxnV8o0ine/Xlv0Z1POjaVLxRs3JVO4Db0R5qNUomtquX/ApGthN8uHxPGT96Wmpu
	 47yYG9nl6eE0paLTNVf64ZMrFC0sz5OuiI7EfAfPa54IKRXq3niSJH0zg2N7EQfJAfEzI
	 0cB5ePXAFkVc8NXZiYIKsgKNWXTmTrq20MZfdHyUtnOOXebw3hpoknWFFKUlSsFfT7RrD
	 qRQmmcZ1B693ZBMnadF6IcPnmBEvsZeuV8fMwXSAsLxgt3hWl0ZjszZCu5DcFFFymc1La
	 0Oclo/51AvjmhkYN78fid9Il0H1ZUYvlbvoWGaCeUbn+Yl+6gCHAi6TB/2OhQGjd5MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473443;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vc6JXwvgkTeOXlVz9DLyfdLu9kdE+EEEV00utfTtt8g=;
	b=fUxCRJC2BPCnvyWBEeP8VmpgmCBGf+Nid3G/ps4OXr0uOT+NGljr5N+f6hJWLoROl1LB
	 /TJELKcFA2KNdAcg5MtOu5ZRL7mfimTZEoCn7AJLoOVDJQsa4sW5gfiVsx+RkhYSLEHZD
	 7dLPikRtY8/XcgnDgFd1ws02yIcBdUKXa/9ABclcfSdSCclOLsvJt2R6Bn0napkDKC/w/
	 A/oElsbRQzbfmsHkoODE3r8JNhcz3QbG4Rv7oiS7ck/s/kj+/HVRNL77SYfqYdkwHFXCO
	 cn3wW0nyv0SkeAEEG/EwCXiN56iBpoj8FgK1CA36fOoLZZEMfguMA4YyAHRgbiIITeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDuP3ZLG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE89606A31F;
	Mon, 28 Dec 2026 15:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDuP3ZLG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798473443;
	b=zRx7pKSLqp061Ak27gjYNAigyHXXkLUd5JhyLo9W+KfavVNw6/uDb/Ud8SffBmxSKk4j
	 /7+52IJSzGle8kmaVvm6XVh2D+JUQAFqZgY3Uv07IAw2KtoW7xNpqz3s98o9YQD9QKPJf
	 DSDK2ANGsIrupSJ0lQyhN/bbxT6DOEpgd4ZdUDxKEroxrKH4HgaOArjr/I4u5kBrdhbpu
	 G1W3Ie8nglqXUDnegdXPOqyRe4u7px4Rbq41YBpqlToLbc0kvC1QNp7RsJEstroS0IzlN
	 plrRnpTJwxPutHtFX0SrjGTeDn7yRuOwkHCozLZD/PQHIElY+z9s12wCYNgcmALQMVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473443;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vc6JXwvgkTeOXlVz9DLyfdLu9kdE+EEEV00utfTtt8g=;
	b=nibJSxWpwysyXEx42oKhs6fNehXYZdtcMAvP0eeiVOvkpRAAC8WdkhdU/LfC8o8RsEXs
	 EwpIaWF5LG3k3VpaU4oJEZyFPh/poMmsbO3lagXprsQHNid5dmf6TL4avauh8BpiXqlO4
	 5kr/gnxGL90Qz21v0570HFG1f46aS07IIirRP4WUHvctYu7B0petFy6zfCMHJtcTkPQs8
	 hQMyb4ZdZBc5D3AJvJ2EMzG7o9qcW2jw/cDxo604ouJNENVgfTremRFGWtpSQf+/vSvVM
	 mFxSkCJUqqYsFwwYHnoDz+iB7QZXtp5S9idsY5LGtqOptO+a+6CDT4nl7oneetQMvqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 08C011F000D9;
	Mon, 28 Dec 2026 15:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473443;
	bh=vc6JXwvgkTeOXlVz9DLyfdLu9kdE+EEEV00utfTtt8g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eDuP3ZLGd5/xAasVG7d+522+cbxwnSVoPcJySLt+X1yZHnjxMcZdK+7vvbA1v2ksk
	 XV9efNNmVEsk3Jt1Te4yhPtPVQdwMrILbOfLxK/hhY8nLoWGEauTEvpevP+dTvrv5X
	 J6kIxlo8uqxvqkHIoeGLTR9EWoxWhVH6PL7iDiRrTjUjjF04ogGyGD+MYOP5ofky+A
	 /WOWr/73UeHFlDHarOKQNL4xELoo+/QApsvJxvwWWl+OGHg36rgYp7XjpaFyliQTsK
	 +AA69KKWKIZivYtVDe31QY1hVnW9okA2nN1K3tkKMI+4g88WyLJ51DSK9wCW/FKVOn
	 7+Sj6rrR0m6Bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B70B583D2;
	Mon, 28 Dec 2026 15:57:22 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] soc: qcom: spm: Fix regulator init divide-by-zero
 and v1.1 voltage error handling
Date: Mon, 28 Dec 2026 23:57:10 +0800
Message-Id: <20261228-lumia-07-qcom-spm-fixes-v4-0-e0e93a8aafae@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIANaGMmsC/43NTQ6CMBAF4KuYrh1ThtKCK+9hXJRSoIY/WyAaw
 t1tcWPcyPJl3nxvIU5box05HxZi9Wyc6Tsf2PFAVC27SoMpfCZIkUeIApqpNRKogIfqW3BDC6V
 5agcxw5hTJVAzJP57sHo7+Ofr7ZPdlN+1GgMXGrVxY29f2/Qchd7/lTkCCpFK0iwpOJaZulStN
 M3Jt0hYmXGng94RQihOJRM0KX+deKcTB0emNOUsSYs8/3bWdX0DbVpeCWABAAA=
X-Change-ID: 20261227-lumia-07-qcom-spm-fixes-342360c72e42
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Abel Vesa <abelvesa@kernel.org>, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798473441; l=2727;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=RZjROvLpBPMjObEVeqF18BJGZXL0uvTIEg8dE+51TPA=;
 b=l2g3j2ckHt057y9wRbmyDurcWXoQD8wmd8s5wktmP+J+phl0mnrMPCZ3F23m4AtdPAkzYdwWS
 wd7mQP0BCgaCsF+/knAVP2lkYBXluQ9HfNAGYFNAfll0tviCAQuTeCi
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com

Base: linux-next (next-20261221)

Two bug fixes for the SAW2 v1.1 voltage regulator path in
drivers/soc/qcom/spm.c:
1. Remove a bogus DIV_ROUND_UP() with rdesc->uV_step == 0 in
   spm_register_regulator() that divides by zero before
   linear_range_get_selector_high() initializes drv->volt_sel.
2. Mask SPM_REG_STS1 with SPM_VCTL_VLVL in smp_set_vdd_v1_1(), keep
   PMIC_DATA_0/1, AVS_CTL, and drv->volt_sel synchronized on timeout,
   propagate -ETIMEDOUT errors to callers, and preserve probe success
   when the target CPU is offline (-ENXIO).

Tool disclosure: an AI coding assistant assisted with investigating
MSM8960 SAW2 v1.1 regulator failures and drafting these patches.
The original fixes were verified on Nokia Lumia 1020 (MSM8960)
running Linux 6.12. This v4 was compile-tested for ARM.

---
Changes in v4:
- Patch 1: unchanged.
- Patch 2: defer SPM_REG_PMIC_DATA_0/1 writes until after polling STS1
  so timeout recovery updates PMIC_DATA_0/1, AVS_CTL limits, and
  drv->volt_sel from the same validated STS1 selector (or preserves the
  previous configuration if STS1 is invalid).
- Link to v3: https://patch.msgid.link/20261227-lumia-07-qcom-spm-fixes-v3-0-7a8086458dbb@gmail.com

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

 drivers/soc/qcom/spm.c | 66 ++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 50 insertions(+), 16 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-07-qcom-spm-fixes-342360c72e42

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


