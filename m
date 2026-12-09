Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788948;
	b=Os8Vb7vW1Ndd60yA2e/Sxkc73C9LCnBnRb4JsPKABPq77+HSnsxEmd1zUHFm5xp/oRvD
	 vSXZmptZpAP1UU4oDZFCuCrqn+dp6z015VtAJc9o3dkKlTEJRkrWKJM9hTGROkpZm9kv2
	 sx4kK9A2wBARJ4MpmU2mIGLxBdum9aKIpDMUCcDg8QX1aegg3ZQACVQpYjwrOd3yMpYlL
	 CSwDInuYFmt3FN9zMqTE8BudnB39ROd/dgNHGtKdvOHHccWuqMkKbLm5VBU3TSXMRPlC3
	 4W91LKKpJYNMCGG3ohT0q36Hv64YwehkZjwMEElg4uUXuz7ez29pXS+5kd0W9XMV+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SW2TJwcevdtt1gnZSx4HHCoAPNpqCeJr7RzCDo1f3fQ=;
	b=iCodyciYJ1ApZ065WVCOxOltNP1j7Ohlx5/kjTJggAdMeVYONbVXma+XcOJtRIzxgs6s
	 84vMAtbazbYugfoaWKSs0Y8o8kCmwjVhO0ryWLtlRZ/ceyIvCNfSqPUEBKj2IqU3i+74r
	 gLnHdxPymWu1y3o4MAdLhID1S5//vOnJGrptnq8jQocIYzuSx08rcAjtcFV2QP+9gRjUg
	 7vRxFo1aJKjXHUy/PZuVpQX4ntCM/PtJKLRL9KkuCVs+v7lTokbyEnZADgBf2QYLd3Zsq
	 IHWVUrSTE3b5Q88cZ6UpBciAg4pTxDJ/Qsbt7NSvFhENKcvwsmOkIML0mDz0UkzFmlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw7GOyTE;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0B4606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw7GOyTE
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so183086a12.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788947; x=1797393747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SW2TJwcevdtt1gnZSx4HHCoAPNpqCeJr7RzCDo1f3fQ=;
        b=Fw7GOyTEP+/6GA+H9vP5OqPrqTdjx0SsN/ZDJEh0DQNuHswTySqcSRf/vOz843JKaR
         e/sUHrlFbcEdQK6o8+B8wfRYjKnXQTLrfB9Nhm2u+fj9K2GrgSvRTHm7pyLoO5x9ORpp
         wfol+OjtoOwEowbJZTj5Qm1blWDvQ++zGXfKSbeOCwdEpcyNbxuvjJwp2AQnydfeweHS
         QMGGtqoUktVBLKQUQZnrnQrkgPpmsHP5mWcvkUbXfdAyzizxTsl3F4POOLsutI4coeCW
         5A2oJkLHjwrq8j6lpTAVV/U1Uc5Tw4kB1RgUTfcpGyXDuod4tlPaPYeDglO/QuCJpnqF
         JH2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788947; x=1797393747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SW2TJwcevdtt1gnZSx4HHCoAPNpqCeJr7RzCDo1f3fQ=;
        b=GQKXZIQsUv6J3VE4xgZLGHdowgrTrwUfqPABaWFn02jTUNTPPS98/WqGCCKJOf20kA
         0oe46Xv6TruOoUVIJ9w0OCRVmr1jMW05OxyqKJaZDWmGih6hb6CxghQf7w+V8K2Vd3cT
         0b528GFe71ABs/DCyJbxBoIvg6s6LUcfd4RDJF92AvvjRZWUqD5dvRBq14bgNzSLSQP+
         pYvYlAnVyta0fuoqABf+UDzPz9n1Fo8S6g2sahYOZ4Y4wJHcZ53iMF0paipuAqthAgKC
         LuGLvQl6Tw92oKbc2aRCAwlxf4bq1xWunGHfO+gphTak2yylOssm+rGagf87FIcCwS2W
         o0Rg==
X-Forwarded-Encrypted: i=1; AL+hErF1e4EoeXvVQsamhrkIoVGLgBmSLWZ+1pc1K3tLt3eUFxCqwuk63JjdPX8WewgQJr0PL0PJAxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRNxnYzscbJ0mc71sakfRPV2UaAzwWUfoE/Q7lWH46As6lcb73
	RmX9JmyxOn+DYwaCxJfVtqOFgbiIdXBry0koOQgglkwlJ9yHWBfy1qDI
X-Gm-Gg: AZFdTZdNAXKQRKcgGKpUV+ggEhIswBo5HSXYGQ/lfm8FESyz+8xW/CxEb3EO21Wcf3x
	m/IpgP7MMG4YQltfl6kr+j698PKlFFameP5AtE5CCWJIWfE3CbAwrhMrHxcEKYsc3+uMF2SZUK+
	U8RoGY+mgMKqz74JKxakjf9KUJuwh4MpgNNl0BDP3kHEeOehMMpbxp5mAvN65lDvmwXSm5KU4pG
	v9QNiuIUtjTRBh/kGo+r6hTBhGPo/ijy9z9WU5w3cY0ZeSxdkC/I6HRXSl44heBLvR8fyibOQuB
	KELI6r3jMw70WXn+kPqBE14aEbcNp6iZDJlTvEidzez6USvfsxrGggbp6R04s6aCFkpsdfHWYqI
	TGst//Y6qM8m/czUaWP4lvbJ7LwCwm1rmrUxC+Y4BFsCJTvoNcWAlHCk68rA6rLlsonKKcSSEfE
	sOqiS02Ke047GtWNnf30Tbr1BI43/QjKN8PJf9TPJwUMPC6JT05HbUddzfBbixFXbokjNTg1lF7
	VtCnYgOMEBBaWSglMZxF1NIHMq48KxLdXlY8xuubdaJz4LoiJthmVTu+JLdEiVH21j2F4WXEIzn
	M9TLlgxJz1fqKZQrjUTkWif0zbwzw0AQXcZNl3+sw7dzDfNUUhisNjs9/erT3k3WohnD4JSmTnm
	tEx+ei0uJOIq5iRa33FKvDdH7V4/lyM/l6++N07lFoBxF2hShT89sDsxzcMRcLVZeXlPOFobyXu
	q1Tg==
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr1807068a91.10.1796788947427;
        Tue, 08 Dec 2026 20:02:27 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cd9fedsm78063a91.16.2026.12.08.20.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:02:26 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: post the card after the S3 suspend abort reset on soc15
Date: Tue,  8 Dec 2026 20:01:57 -0800
Message-ID: <20261209040158.12894-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209040158.12894-1-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When an S3 suspend is aborted, or run as a pm_test, the GPU keeps its
power. amdgpu_device_resume() then finds the card posted and skips
amdgpu_device_asic_init(), and soc15_common_resume() resets the ASIC
afterwards. Nothing posts the card again after the reset, so the IP
blocks come up on an unposted card. Since the reset was enabled for
dGPUs, a Radeon VII (Vega 20, MODE1 reset) shows a white screen with
flickering lines on every output after

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Post the card after the reset, as the GPU reset path does after a full
reset.

The UVD rings still report "Fence fallback timer expired" on this path.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 16 +++++++++++++++-
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 1ef0d1ef8c18..9cf56877d924 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1210,6 +1210,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 void amdgpu_device_pci_config_reset(struct amdgpu_device *adev);
 int amdgpu_device_pci_reset(struct amdgpu_device *adev);
 bool amdgpu_device_need_post(struct amdgpu_device *adev);
+int amdgpu_device_asic_init(struct amdgpu_device *adev);
 bool amdgpu_device_seamless_boot_supported(struct amdgpu_device *adev);
 bool amdgpu_device_should_use_aspm(struct amdgpu_device *adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index b12da3d50be9..e208346efada 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -966,7 +966,7 @@ static uint32_t amdgpu_device_get_vbios_flags(struct amdgpu_device *adev)
  *
  * Does any asic specific work and then calls atom asic init.
  */
-static int amdgpu_device_asic_init(struct amdgpu_device *adev)
+int amdgpu_device_asic_init(struct amdgpu_device *adev)
 {
 	uint32_t flags;
 	bool optional;
diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index b2024d05aa5f..297cda6fc998 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1316,10 +1316,24 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
-		soc15_asic_reset(adev);
+		r = soc15_asic_reset(adev);
+		if (r) {
+			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
+		} else {
+			/*
+			 * amdgpu_device_resume() decided whether to post the
+			 * card before this reset, and the card had kept power,
+			 * so it did not. The reset undoes the vbios init: post
+			 * again, as the GPU reset path does.
+			 */
+			r = amdgpu_device_asic_init(adev);
+			if (r)
+				dev_err(adev->dev, "asic init failed (%d)\n", r);
+		}
 	}
 	return soc15_common_hw_init(ip_block);
 }
-- 
2.56.1

