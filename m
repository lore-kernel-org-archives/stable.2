Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876837;
	b=WcLil9JqYx8qpJT8De0Q9fOKkV99mCxGYXTD+n/roMhWqpsCZR/Z/UfKbdvd53btgpJf
	 B20FZReI932gZJTn5WlTxGKshasqNNc6N79mSsutAiPUCCi2oA3iIADqLt4APELbXny8u
	 rk40rfFSX1xy4YP+TDuFDb866GrOyj8ZJPtgBSh1fw5oQ2QurAE3KAQoTy2kAQgG5SS0g
	 vQ0LsYrmAgqSADhiKQv7pohQTOUoL+UY2lRai5mXRMOc5/FKVVCZjK0vILD5krv/knX/N
	 yYE/MBYAOohB+SIkhAzIU/ODi7BqywHjWy1rWHKat4KICG0Bbh6jXKzEAkUXANqjM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UIs3oW4Eeupb8K11d7v0tIZmKs0PtgOWPCNGeJxJF8Q=;
	b=NBcHUcK8/68PdVCRe4pPLCwntEwQiQd+bCUFWTDgWij9tjMueEkMxYGTwkWnzxX5AJED
	 WxzTCRfldjdq/12uFwMadAaxJiP+whfCeylxU2D9H0IaJUBoY3XPQg4Wh2Ny8h+cjfstg
	 K0ni7afnHrlxAsA1FbA0rXzZoCEWFBu9oA+Hwlclhyk3rYW/Vj8Hp4NxCh2MDn2d+q0vZ
	 2Gotc73azxYbnAkA/0+RZ0HCiQCIUu1gZGTBAypLzIzvgf79oJYDUHXhDjFlIUcpSTJzn
	 XjoYy00ok/7+nC1BhBFPXJQK4ZZ2ZTfxgqZihy0UpLZ6mS67YEmb7FzwCHBRRta/MlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SB1Tj6+S;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105F0606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SB1Tj6+S
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so358440eec.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876836; x=1797481636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIs3oW4Eeupb8K11d7v0tIZmKs0PtgOWPCNGeJxJF8Q=;
        b=SB1Tj6+SmbEpHPHz4iUZlCqOv/CTQ/29Vy9hUzIhz502nmDfn+ULZl4kLaLoGSafwv
         yQgPC9/qxIMrcw8pNWmkQloykLf0FhGu7OKUe8+QoU5/LgcdCoiuHxAD4BYz+Zv5+S6/
         sOdC3yoJbZdMWJ1bvhFv98GaDPgd8AsLyrtOvX0l4kkyNTpPWLkUYe1wTZaZnUuMOsLT
         Xdn6EIz8iz4nhyYycNUKFyg16oaqGGHspkpSXjnBqKRUh9E5fIGHbdaSgYnmk4slxhqK
         TBmqGplFQvv+PuncenH9Mph9rpNr39ScznWKdetEQm1hpzhDTE5DIZa1HsUaCCUo8dtl
         1Gcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876836; x=1797481636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UIs3oW4Eeupb8K11d7v0tIZmKs0PtgOWPCNGeJxJF8Q=;
        b=BBoxkR3PPn+ioutliS5KwktEKtiheuCzzG/N6RC72mkJri+cFHCWTaUZFhgRhftiIL
         zFa9H5JKoDN37oMLpbOezz1ZdM8jhsiRb/wyZyT06fWashcFuNUMFfrXhiJ0t10iIYdI
         0YbBW12E6zIRz7e7R5f08pdtJ08c/9bT8x2Tx/gbHLv4iIGdVLmLZWZVHSdoiMtisa5z
         H1z4ghOCbbfyFBmZepxvfGLyhwuA/XtdAhd0YP/z39BNBpu7q8H7kzkFFoKuNWrsSyrI
         6JH2xptRMEOPMiDks4ShFfJ4rX5bV1Q8CBB/3OqVOFeerswXCsMobY0/bWdgU24KjlRs
         3swQ==
X-Forwarded-Encrypted: i=1; AL+hErH68DFYaPmO4yKVBs6KATfpIyE4+ttyaXnXUqNLsB6Jt/Y5eO+deC/GjBj5IvIeZLlVY1OJAu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZDe0nHV326Z7Ysrp6+U+AX1KSsRoHt9dSJBktFbJ+woyeDdsj
	Ej/i1JlgCH57ptwLaZikJk6Tx7YRKYhLz9G+QUsqMdxii34D3QfcGJFp
X-Gm-Gg: AZFdTZcDit2duvdQ/rVm5onxtHj47NAr5I1gLmCZaOfGe/+21I+dhR41FRcOAYivVj1
	Eck22JAx0d5b3d2HsWnMpL2qBP9Oa9wjY3PiyMZ9ZT7IpOpQQpzmtxCklxjem/70YcAczDAbDm1
	DiLKbPsR8Ghmct1POzwIh9cPQ945krr5XNYZ7BbOplhB69VIzojqRx3/AxiEXUPtKEq/xqyI/rP
	xl+YEFTieK62fAU2D8ja4VYV1Vp18n2zdQrhuP9wQrFwuUneEQojpFSBWa/RWS6mpELpCsACj/Y
	CRB+PV3oVoV1W2Le52EuaLfKAzbDfo7CKzy4/mPX/WuCMKWjl1/XZczY6qNVqyVQDRIXYD1uQxM
	mjAGtsNtOGpwnhxu8d93PPRHE/DxgO3/W/1uUuNR7wL5LPi0y8hBvI8iycwSC3u39i095+OpHhS
	aqr/y19U9gDoEee4ApU35nTKd7TF/qS1Hlsb+FJAaJwW/LY0O6vNiRHCc3hj4sO9tXawjVg5LMo
	TzZRlIV1h37rPAXKzN5X7n7CZhzZ0Vda/Pxk/fDh8x4vyfFet3GX3pBWljCC+7YLFdJBi/4mymp
	BvomYGAR+8Wloxktq6mbo8vpaW2rRuqgnAtuymZoNh0xnaMmuB0c0AmXiQyd9wKKx+6lpojfXiM
	KeCGo3FNBRQ8Zw4ao2z9Slya4gOZUp+ondDo2YcfeBeNr7OX4AmJ7HclhJ3gVhIRvxXAP5yY/OC
	EYNw==
X-Received: by 2002:a05:693c:6399:20b0:387:51ce:d2df with SMTP id 5a478bee46e88-389bc3aef55mr4414544eec.26.1796876836007;
        Wed, 09 Dec 2026 20:27:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm13015162eec.0.2026.12.09.20.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:27:15 -0800 (PST)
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
Subject: [PATCH v2 1/2] drm/amdgpu: post the card after the S3 suspend abort reset on soc15
Date: Wed,  9 Dec 2026 20:27:08 -0800
Message-ID: <20261210042709.270006-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210042709.270006-1-rosenp@gmail.com>
References: <20261210042709.270006-1-rosenp@gmail.com>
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

Post the card after a MODE1, BACO or PCI reset, as the GPU reset path
does after a full reset. A MODE2 reset keeps the post, original Raven
skips the reset and an SR-IOV VF never posts, so leave those alone.

The UVD rings still report "Fence fallback timer expired" on this path.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 37 +++++++++++++++++++++-
 3 files changed, 38 insertions(+), 2 deletions(-)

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
index b2024d05aa5f..f1916a15a3c9 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1313,13 +1313,48 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 	return soc15_common_hw_fini(ip_block);
 }
 
+/*
+ * Whether the reset on an aborted suspend undoes the vbios post. A MODE2
+ * reset keeps it, original Raven skips the reset and a VF never posts.
+ */
+static bool soc15_reset_needs_post(struct amdgpu_device *adev)
+{
+	if (amdgpu_sriov_vf(adev))
+		return false;
+
+	switch (soc15_asic_reset_method(adev)) {
+	case AMD_RESET_METHOD_MODE1:
+	case AMD_RESET_METHOD_BACO:
+	case AMD_RESET_METHOD_PCI:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	bool need_post;
+	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
-		soc15_asic_reset(adev);
+		need_post = soc15_reset_needs_post(adev);
+		r = soc15_asic_reset(adev);
+		if (r) {
+			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
+		} else if (need_post) {
+			/*
+			 * amdgpu_device_resume() decided whether to post the
+			 * card before this reset, and the card had kept power,
+			 * so it did not. A full reset undoes the vbios init:
+			 * post again, as the GPU reset path does after one.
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

