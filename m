Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762739;
	b=NSmFbinJuw4vOwAfHbI0SZXmN+7NOdZi12kIVNS4DPZsnRMFTWCU9yS4roObcXIMULcn
	 aLX3a9mMIry3mRWhjawMQlQoI15h40ZVdQAJdm4IsdSTnbgkjUJbSp4hk8XKzvLi5IvIX
	 BHyq0qc1uHz9Ou/YMqpLcBKIP2R3d9oVPR0FCKdUNGRY+IACWsACaAEbf5KUrAv1FFawE
	 nkxXFYyeTbWWgN9UVbQ0IjlNC3zaDB5BvXS95b8bxqlIVWoGgXVMbQvDS23GKwCdBJ+GN
	 t6DzMnGt+/Il/Su/wz+xqFVi6MnCzl7A/19ijuybSKq+T9wFkKuxrFjMGUm4CTVwCBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tJfBPk2whqn3/uxskMFx6iDfbc902f+koJzoKQ2hLhw=;
	b=kPqpu3zfqMM8X3NremsODPcESEIyfybrwNFfRA2RhhFgYdBIL1UontxCE4/VPCT6s3I1
	 0UTXgkj4cM1nlKh4CASUYF5N764iMZ+R+DMR07GuU0VDIjqnvEFnr/N2/9qXtyOI3bnpH
	 wx2CtIxSnqFukdtt87OZTxvcyC258LsW8/F1MfyZ+sfb/6YkQc9rPnSvVJUSEug7Ha6Mx
	 CD31y4+9wYAusG8O1Uz//K7v/XiGJBoBcXF3+/TOnugMZuLXCop0xh5nhMYoOWp2NQDdS
	 WSw0R/+kX4mKdy9BCL+v3b/nT4UzHdQTXNyyLJY9E7B/+S+rsIJHJPtWwoNamZiqOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOj6e5gZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAEE606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAEE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOj6e5gZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so55799885e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762738; x=1799367538; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tJfBPk2whqn3/uxskMFx6iDfbc902f+koJzoKQ2hLhw=;
        b=EOj6e5gZIrr3BkHRjTQTBMgSu0V0GGeU1oqU8UpsQsj0SZzye+7HMz5VZnHC0kpiHQ
         4Deti5oQwSD1duMmxhc04DwgjEYj28lHqa7ixohKJnfyJZQdztVwimgZAyt0rCATlmFY
         TzvE3+Tsct6qKQDVHXOKaKlVmH1+mX690xYdG0jF6dBjhmbCF+36z9ZxZIPHkzdKHiCa
         GOzlVu1S8wigcnD2eKL2Ii9pe3pLHkPNhBaCt23IR84QzRgXkIDLzkriLSvC24amnBU8
         Sl2HnJ8YZImxsvmhVHCM91ZOUD8enkZZ4WdBjwwuZwMI6hJYd0SF3HLmf5f1ED6DTDA/
         JAhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762738; x=1799367538;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJfBPk2whqn3/uxskMFx6iDfbc902f+koJzoKQ2hLhw=;
        b=oajDKzaL68/rZ8OcT7fA9qwtT+ZcBu98xFTZcud77vSAZK4accOf9gTQ163Ior8GGN
         kkercmY+zFGTnHmU6iC2yPMmwKCpyLq5Ni5bPKJO0nATa1nOEP3ZgFaNsBzQh5zhcB9g
         x5257iAwKUgndBoxLYXP1Bzx0Bcp1vocau5dte7c5MMSLDRRjS5TjMLGONeJ6AzBv7jp
         soK5zU6+U9l+mhoMgbEdT5plrZs4OTWZeX2rx7Tcakar7G1dtFIFisAN8JssYK6FJKcS
         /rkRauh4bLwfkuWW9TFMPM2Ta/hzVvjAAhJPkjxWjYcDUws5axzvJ8k/ITF1VgI11wOj
         mZfg==
X-Forwarded-Encrypted: i=1; AL+hErEMA937QLZYtIUIuesknzdV/4g/9x0f2nyjA9zmk7HHatmirCBu//7Ght4CVYgxXzvUz+pRWWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEihqY+Jr0pIce6rYqyTMgtSuSUSXM6cNG13oVBTBjvrNUmKRLq
	ZctaagARENCTr5QAkTs1QpbM2zjYtdQJCnz0xWTlDpv+nc3Qgx3ks2x0
X-Gm-Gg: AZFdTZc/DJ83E2Yxk3PwVtRHGdk5L4Z9vqfM47HbbS8FXWAytwKfkWuoNP67wE+vDUa
	dVtQC4RjsmwI934CUHgorRyn0ug7cqVGT4BZYPouO23aSycm4McnjDPFIOIIsEio8ejDyrV1nXP
	IVx/gAZz94bmL8vnJ4eiskGDirO/k7hsaRALosmqeoK8Vf4yQ26M9g8wvdz+L+Trtwnx0gIgfQR
	jdRz+xhBLBxesJ86rfmazJ0l+iK5SYZe2JRpqqqapmwnnkKzUGpPAqISRPYHnzsrcq1amXRyC+C
	Yv4MITrRQBYOgWBVQSiDuk7A66SwDbQOfWxd0jxKygxMDwzwAl4XNZo6QGj3yb1Sndd+MOn6aAR
	Dc59G2rj69GoRs3VaN9uEGdLC46KaO+oodZqZDVs06ViBQqI31gVXUBIXR87+SJTqXMRGbNpG+3
	NpefKAu3FUcaOFImOgPKY/NgYvV+GK780FeKPhEwENCsBX9Hy8nvjXJ8rC20lH9J33s7njLRK6O
	19FXzQu/L1Tl8Ds4ZzBu9lqH8mt3cDrGG2wS53i+pDUG9hezkC3alBcQMm9eB+Y9You0QN+fHOm
	kixHu8gsC95pviMNDKZOdQJbsRMFOuJ005H0h8PikF6uaYD0YB3j4JceKg==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr511737065e9.13.1798762737743;
        Thu, 31 Dec 2026 16:18:57 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm975646145e9.5.2026.12.31.16.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:57 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/v3d: fix vmap of imported and duplicated BOs in
 CPU jobs
Date: Fri, 01 Jan 2027 03:18:50 +0300
Message-Id: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SbYK4ilhoDUaCptVGIu6uW
 L7F/xd4ckwemuwCR5E971tCkWdg5n6bCHlIBilkWUglMKoBjQ247Brj2lssRW1qQaOqSEPKrKO
 Rz2/Zdr990AuZ4/3AfT/RA2mMdAAAAA==
X-Change-ID: 20261230-v3d-cpu-job-vmap-608c80ef37eb
To: Melissa Wen <mwen@igalia.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762736; l=1647;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Z/nO4VK+Kl9cs7+6ZhbXT7wRYeDJOM2vQSXb3j3QLAo=;
 b=d87CheodcekIljDx0Mwbee4Zsdm2aJbZG5CFoTa3EOQksXEQ/J0UfcPWqt3EYmFxEZm/q/QYI
 z2cFQdhY1NEBoM1vPDbv+eZYvEEV2cppc2jJN40gThxkE4jnHqa6fqC
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The CPU job executors map their BOs with v3d_get_bo_vaddr(), a plain
vmap() of the shmem pages array. Two inputs from the CPU job ioctl break
that:

1. A BO imported from another device has no pages array, so vmap()
   dereferences NULL and the kernel oopses when the job runs. Patch 1
   rejects imported BOs at submit time.

2. Passing the same handle twice to an indirect CSD or copy timestamp
   query job maps the BO twice into the same bo->vaddr and leaks the
   first mapping on every submission. Patch 2 maps it only once.

For imported BOs, mapping through drm_gem_vmap() would also work, but it
takes the reservation lock from run_job(), so I chose to reject them.

Michael Bommarito's 671b7825dbfe ("drm/v3d: bound CPU-job query writes to
their destination BO") already bounds the offsets; this is the remaining
part of the same mapping path.

The executors also don't check vmap() for failure before writing through
bo->vaddr. I left that alone here.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Raspberry Pi 4/5 to test on. Build-tested with LLVM=1 W=1 on arm64
defconfig (DRM_V3D=m).

---
Orkun Emin Sarı (2):
      drm/v3d: Reject imported BOs in CPU jobs
      drm/v3d: Don't map a BO twice in two-BO CPU jobs

 drivers/gpu/drm/v3d/v3d_sched.c  | 14 ++++++++++----
 drivers/gpu/drm/v3d/v3d_submit.c | 30 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 4 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-v3d-cpu-job-vmap-608c80ef37eb

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

