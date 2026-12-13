Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202767;
	b=5DfpBHYLE+vsZvVJhRwXZCeFEkY8A3X/HpNK7VMX6B7CD0sTEbFLq+gg6+LdwfubbBJe
	 mKEzCv2D4mQtAEbjGHINTs1HPkIT+T3RxVfVew5BrO18Yleu1PCLsoFRBCjEZh07ojsp3
	 YBqnnChBs5FeAtfXE91C13Aue8zySgTH9w7j2Mutc7d1Ras7CL4LM3UVUVIib/ixz01hb
	 sLa294ysnBA5aqr4ge6+v2xMOxosgTLW8DbIWJda3DRhANs33TdZUcmpyJkootD0XvJUr
	 tJjVSlK8G/G+8IRxuIYRFvRZv0jK9sLz8vrFUSl7ggoXDMFb7Svi2AHtZL6VCiZiPoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202767;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1/yE1+pb5C1v9iRbSoZmcv0O1wsL/+JK7ov3f/1Ia30=;
	b=LLQrhZmMdG+LgcfGGXt/fzFapKXnpopYiETG8TAwHyDD5SVylOsZLbdUMmRtmDcyaazN
	 szRslv0rhEE3+QABm6FoCSJyINzKgPb9Rgv7D/ZF5Lp5qD0MEmCoUlyiUgwVJSNVIKoNL
	 3hODL05tDdtF9lTQDHZT+399BPqpeUkYcUq3ZOTy61n+/H1zGR1fTQt+Zg5dIJsPnyb2q
	 m1WWZ73rNyEmRsZLkV1em/yQL6aL8Fnv0rycKMAmygbmi4PNkUoGi1JdzOyoM6FC25QIk
	 fiRWmXR5guWFLu4TLAD2LinGIZ0xR3Rfei2WxpaaM1wMC9IJbqLz8YmIrWbzdxp/1DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEpBRYSY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C53606A338;
	Sun, 13 Dec 2026 22:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEpBRYSY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202767;
	b=D5Pe86gYL/F0hj3wdDDOuAtuLgTCeTMoKjBieYSUP5EeTu4okwxxhi/gm6bk4lC6Gou1
	 wuo78c5OUH12l39mw+ZZlKNqQ1Tigr466C5af3PpZ5Xk9riTCvEEpMeIdU9zxU9casjuf
	 6pY8tkELw3HxlwomOPi/chpx609adHOEtX3Xw954Bcd3HNMmcTLb7VJPasW7qjT3IqGeo
	 j8DwVJFAXVCvbAqC1R6eyctOjn5jpAOP9GpTuBuo7hRXW1LuTFdWSk9lKjMjcwzzaFQEh
	 c8QzjBqscDoFXmyaIGDq5iOt/d0twDbN9+Sg2Jgkgk0qLd10fiQowv6OOmrC0c5vDWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202767;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1/yE1+pb5C1v9iRbSoZmcv0O1wsL/+JK7ov3f/1Ia30=;
	b=jBBp5jDsh00uNWzHTtybqrLRsPc22gYzDbUjY5HlstQdBeaYvngBXwmVBjR5MBrNq9ju
	 CEmEJeBIlkuEg/8roav1LpoXWfXLkvyhsncTEQWGT0EnMim91n/b64ZMVNDQOj1HGrFj7
	 SS+U4k0GovBenTB0stGWxIcpq6OffTUPlHt3XQiXNYZvxfQppfrLN8Mht2+lxm8p50WP1
	 Q/Rd1i1HdOfFjcbfBES+0XoEkGT7RqaQJR/2W0sQL4SwkdeVL89Xy6lmAiyJyqBk/+c1x
	 Oy4eCsOBHDIDFer2U6dSBIOQJcaQ82ns1nihOGvXgrGM7kN3kccrjgVGxSFxARRk52w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3C511F01566;
	Sun, 13 Dec 2026 22:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202767;
	bh=1/yE1+pb5C1v9iRbSoZmcv0O1wsL/+JK7ov3f/1Ia30=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mEpBRYSYXmjxM27cBexw5U473JonTwtPIL79yf1/+XuFhc1sHlJFAM8tEJTioeYxf
	 i2v5suc1x4zrLBA91xMW8NSLvmhvphKSatV1bscnXxw0/03DKvY4U19/UgU4vYaJ0u
	 CfNT4URv3v7UHtLDgKGoPbd9lkqg8a6VPcEl949NRMqHY+Tqu1wKNpU6bbySBmhzCd
	 Ubh12JvySMem4d3IvyMXXmVUlylfgF8NpKqRt7dUHhTgIfMAgM9JFLmfUXaphlRBtf
	 8f5ZuvivDk8huZjSgHYqIs8f0mOsZ0LCqAWTSTMhwoPtdAk4H9ROdViNortva0z/AL
	 bQc/RqHzopsRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51D2453748;
	Sun, 13 Dec 2026 22:59:26 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/4] media: qcom: iris: Fix PM, IRQ power-off deadlock, and
 DCI-P3 mapping
Date: Sun, 13 Dec 2026 23:59:25 +0100
Message-Id: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAE0jH2sC/yWMQQqDQBAEvyJzzsDuqkvIV0IOalqdQIzumCCIf
 3eip6ZoqlZSJIHSLVsp4Scqn8HAXzJq+mrowPI0puBC9MHnLEmUx7ftxK0sUC5dUaCFu8boybw
 x4ThMuz9O1m/9QjP/Q7RtO/D1ugZ1AAAA
X-Change-ID: 20261213-iris-pm-irq-fixes-5044efe08661
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797202765; l=1828;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=+GaHOUZ+E1pe1bHcrnNrXqUdptx02aDMCNl+mLw3dYg=;
 b=g0duvStJZtIQCvhyAfwx8cr2desr8hyRoWmZcmqOuNKXML3gLGCc3p+XsaLo/fqFR/ITU5cip
 Hhr3lsWzzOLBMp+tqofSf4fUd4pDDA30VRXozsR1LUOQejKib8F4Yu6
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

This four-patch series fixes four self-contained bugs in the Qualcomm Iris
video driver:

1. Avoid a second runtime PM put when pm_runtime_resume_and_get() fails in
   iris_hfi_queue_cmd_write().
2. Drop PD_FLAG_DEV_LINK_ON when attaching OPP power domains so MMCX/MX
   rails are not held active from probe while Iris starts RPM_SUSPENDED.
3. Resolve the ABBA deadlock introduced by calling disable_irq() under
   core->lock in iris_vpu_power_off(), while preventing threaded IRQ
   register access after power-off, mid-response autosuspend, and
   teardown races in iris_remove().
4. Fix the swapped case/return values for DCI-P3 in
   iris_hfi_get_v4l2_color_primaries().

Tooling note: AI assistance was used during audit and patch drafting; all
changes, build checks, and runtime testing on OnePlus Pad 3 (SM8750) were
reviewed and verified by me.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Lorenzo Golluscio (4):
      media: qcom: iris: Fix runtime PM refcount underflow on cmd write failure
      media: qcom: iris: Drop PD_FLAG_DEV_LINK_ON from OPP power domains
      media: qcom: iris: Fix IRQ deadlock and race with VPU power-off
      media: qcom: iris: Fix DCI-P3 color primaries mapping

 drivers/media/platform/qcom/iris/iris_core.h       |  4 ++++
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 24 +++++++++++++++++++---
 drivers/media/platform/qcom/iris/iris_hfi_queue.c  |  2 +-
 drivers/media/platform/qcom/iris/iris_probe.c      |  7 ++++++-
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 11 +++++++---
 5 files changed, 40 insertions(+), 8 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261213-iris-pm-irq-fixes-5044efe08661

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


