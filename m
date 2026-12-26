Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798309804;
	b=ijyYv+vEDG4B6FDYO8NChhQYWXbmNj5TnyykS6LFCLpmIKZzNv7CW/xrscmT52ODFDeQ
	 avCBeqvgYEz053CBdtUyvu6B1uoLzV9YAEFiM66Crz6m4fOD1QeLhLOff4TqESM+H8HZK
	 apdlYj8UOa3KiI4HSCGaKx1Z7cVdvVH4PziPMgVyewcSiAxlPhstnljT61F583j6Te33S
	 YR3kG+AzsnHb2DmnyCqPPFCmdxqY0A98qTHs6OJcBDpVIZ2BB7hz03ULR0ayXF1wkUZRn
	 xQ/KJMoMOo3S3CO7Rn+vqokcD6w8QyhLhZeYTq5H4pkYXUVpfGkc8Vj04W7EtejJpwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309804;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=oC5TT0B7Wxe/xQ/ZOfsd4l259mJR2tSj++uQS/azxcQ=;
	b=wHCX6DkQh3Ju9PMyjmXRdZij64X+14PhdN/cxo+9Z5jUVyGODLSJlFIAEXdctiYlfgWy
	 SNL8AF84csNOa04TteRE7YPacrqqYubjyUtnwGcOwvmNCNRLEJTg9xORLb02sMRFZ6BvD
	 0AQGEovQHd2ZnO7UX0oFLUUlJuuazz3EVRgQ0xFZwRzNUoZDXPRrYA+N6kkUhyaiHEOEN
	 DOZ8IWoyeSGIm9tFRDzGFgHhahJZdslIJN3Sq5zlBoZuPjeS/KIjYIkbEXsNtcIJtvwAD
	 L3ZSjHzUsRcZGyHjJaqU5FF67Rw5qVEa/mBiRQ8fUbJrQDx6fLBH0TISzX38ayH9kaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzAfc70u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFFF606A31A;
	Sat, 26 Dec 2026 18:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzAfc70u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798309804;
	b=Io45QA/YhCf99KSYxqTq1vtFCCjyXmNrJqQB3SN5z91Tkv3sKnirvC9DTKnx+e4cOwxX
	 TqZbPMNIP8R46wQe98n80IuVPCF8hmmue2dPqJcfBnozFznQ0pKsLKPl3DOx1avUmBu4k
	 esIB4U66q7fpahqP3YH1HJX/COp3q265G1kcRTJJ6MHpOgBfc0fyLnBp4dLziS6hBjWuJ
	 d9rohtGFrU+dAEq7NulThlWrgZDgz8Vh4Tk72oTSU81Z7C0sj3DLo6B22OJJ99dEVsCkG
	 9g5TKPBRTKIjC//Z+sWFgA9rpIkcZOUwEhOIEyoln8QK7OFym2RS89oniQb2q0zCnuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309804;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oC5TT0B7Wxe/xQ/ZOfsd4l259mJR2tSj++uQS/azxcQ=;
	b=JeYzXa2CzegRVvTA1Xsy/6DGPDBFuM4RoNPJXJ6z93BdSss0pdScj9fLwJfQUQrON9aO
	 DP6hAkvH/mqNpK/aK96zrPNhg9NXi2WCRBFIl1ztbHCQxefKdU9OlnDtwWL/sOlrvGyvu
	 h4/gXSrncgrZhpkYy3xlzmgylkM1eD3CIgui4MevH/fmZOTEmZLaGlvt86bCjZbXYV+bo
	 DRoSph/g6CqJmoKT89qcDxkXOj9jsPlFbVmggnvIio9cEqbQ5FEICMSYRvoeLoIs4AzWh
	 +vl7NogSUYUJWhUncTtO/u9xkSiBSCQPXnhzlUrxDB1faNm9uJNcRC7DzZqLdWss9BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71C1F1F000D9;
	Sat, 26 Dec 2026 18:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309804;
	bh=oC5TT0B7Wxe/xQ/ZOfsd4l259mJR2tSj++uQS/azxcQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fzAfc70ug+tukH1I5+gWPM5MG9pcs5Jhm6vcR64d7sSU8wharpI0KiLCcw72LEL/a
	 l3nIbmErCSuRKxFAB0QL1AM93VsuxNJ5WMs0BkFsOmMgBVx416G01H1X+YHe1/VrzG
	 pqtGX7YNHYQEFPhgXF7khsjvf/X/HA6Pl+F+x1C1DbW92H7TevPw5KQkS0wQCs4/E/
	 5DtAVgHZL9/oDwnxI+8pIgWt4xSviQwu1DAi14y2Qc+pz5z0jPT/yc8vUaRS+qvh+U
	 hYQXWljqq+ahCi6URF4pBVcj6hq2DuGE7NyC4vvQxvdoBm8+5CfZCQ2jIjbQ360u4o
	 AeQwbJKXN9dnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C97F357DF4;
	Sat, 26 Dec 2026 18:30:02 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] soc: qcom: spm: Fix regulator init divide-by-zero
 and v1.1 voltage error handling
Date: Sun, 27 Dec 2026 02:29:59 +0800
Message-Id: <20261227-lumia-07-qcom-spm-fixes-v2-0-777c60a4705f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKcHMGsC/4WNTQ6CMBCFr0K6dkw7/Ikr72FYYBlgDKXYAtEQ7
 m7BA7j88r733io8OSYvrtEqHC3s2Q4B8BQJ3VVDS8B1YIESM4WYQz8brkDm8NLWgB8NNPwmD3G
 CcSZ1jpSgCO3R0RGE8r38sZ8fT9LTPrcbHfvJus9xvajd+/+yKJCgdHop0jrDptC31lTcn4Mly
 m3bvkRJw+jQAAAA
X-Change-ID: 20261227-lumia-07-qcom-spm-fixes-342360c72e42
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798309801; l=1908;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=pWULGzrvSkwVNpxwGzQO55pvVheakqU+t4s43ekRjsQ=;
 b=iExaMCQn9l7xUKtOSyK+JzJmEuUKU8aHeANnuZlMFrg3udRqdGuclt8tzoPMxPSbUcQn4CIHt
 XVSPFYV8Jo3BtAT2bz8GAdos7OgfghB6qpVacKYsgIEib64QvfzXu49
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
2. Mask SPM_REG_STS1 with SPM_VCTL_VLVL in smp_set_vdd_v1_1(), revert
   the SAW voltage registers on timeout so hardware stays in sync with
   drv->volt_sel, propagate -ETIMEDOUT errors back to callers, and
   preserve probe success when the target CPU is offline (-ENXIO).

Tool disclosure: an AI coding assistant assisted with investigating
MSM8960 SAW2 v1.1 regulator failures and drafting these patches; both
fixes were verified on real MSM8960 hardware (Nokia Lumia 1020 RM-875)
running Linux 6.12 and rebased onto linux-next (next-20261221).

---
Changes in v2:
- Patch 1: unchanged.
- Patch 2:
  - Revert SPM_REG_VCTL, SPM_REG_PMIC_DATA_0, and SPM_REG_PMIC_DATA_1 to
    their pre-call values on timeout in smp_set_vdd_v1_1() so the SAW
    registers remain in sync with the rolled-back drv->volt_sel.
  - Handle -ENXIO from spm_set_voltage() in spm_register_regulator()
    when the target CPU is offline (e.g. maxcpus=1), keeping init_sel
    cached without failing probe or breaking cpuidle registration.
- Link to v1: https://patch.msgid.link/20261227-lumia-07-qcom-spm-fixes-v1-0-1c5895d62f9c@gmail.com

---
Bin Kong (2):
      soc: qcom: spm: Remove bogus DIV_ROUND_UP() with zero uV_step
      soc: qcom: spm: Mask STS1 VLVL and propagate v1.1 voltage errors

 drivers/soc/qcom/spm.c | 53 ++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 38 insertions(+), 15 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-07-qcom-spm-fixes-342360c72e42

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


