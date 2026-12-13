Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142190;
	b=VEug9jh7+vwRR9JhQ8ZeqHoJbMP/3BoAl+hZM71XpZTqNzvgGw/syGyiyiljb+fzAHR7
	 M8tCn5xxEBxGxInNk0w5lADh3LF6DC4gxoXiFyLUwsWtbF6cNn1SVCifRUBMfMcI2BmAG
	 MDhTIthR6m0RslWcyrx/ZTUfD33HhM6B6VeDFu3VtnP7R7SThjA8kV+GQ17GeCQYa60nl
	 4hvzOq2J+yV6wYtaBfPRTmkrYeVklzUbM6wR1a4hmeQzv5INTnpeF6OmVMHsEknWHuhDW
	 BBBjzfEgcAPawCC+E1uOkJb/X35FFJMbwNbI1U0UhjoD9XE8UmbBGnbKEelbe/tQNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1FW9BVbbYqrPjpfZu7lkOqRtv8RyCLmkj8sE+ie5iko=;
	b=H3nwkedpmntGIndBTkufVvle7SG99rD8LuZD878PyyCfDGb12DETd/sLUwb5I021bn5L
	 o+GgojYPfqcajI5TRqVYcZCzNbSoWt6+BXloSoESQXdxeQPiXx2hkeUf5WoeFGVhN2dZ9
	 7VikiHszm1Vk4tQ851kTVthl8PDj3YO0SQmCBq4aDzjSB1UrjXxOTkjvpKoflZagcPyhM
	 WhqlNorMi1Eus16sLPS8hgeWFf/NWbRqlzxmhPbGgzzvs8kEsyOqoryz4cQnjf1fEIgGS
	 auCTxpAjzXMTRyALlkdAMQ4dj7fr8cghtYFWb7jGG5QDALzDa6N7Bom8T7bt/k5GMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNQw6LNE;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A650606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A650606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNQw6LNE
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so3517892eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142189; x=1797746989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1FW9BVbbYqrPjpfZu7lkOqRtv8RyCLmkj8sE+ie5iko=;
        b=YNQw6LNExiXYMB8EVXuzzZhCtcf0+Vr+ZCGn3YTHQg6bNDZ5UtWHDbMsRnqCmN2bMr
         v2O64jYEn0ZP+wWWlzxEaUd4o+MnxRUWxCNgkkIIbtNuKe4TfAKwjcLoi68nNGds6cSl
         Nr79648cJL1uZqMfnvpquciSKhHkM1ZEUHggH/Po18lsFE0LRhniB7VDY8RkL+T0ZyVD
         7uR6XEFelfqdzsgmVebCX39VbUwMtebP9XQjfPpTKkE5R/wvJuQCZO3XrX08S7gO0ag/
         KA0BwTrGWnwL7DgX2si2c1p7JJGc4s14upxVkSgSlxSJc2EOiT5up4kp47SmUr2XSZUj
         3vjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142189; x=1797746989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1FW9BVbbYqrPjpfZu7lkOqRtv8RyCLmkj8sE+ie5iko=;
        b=1AoH4DE/lSwqImlu3x0SBGccGYPI5t0XCApHWhoM5TOxyzN/gxaj1agCFQWQjDTmrQ
         4hXXYkKyNUb7fXSIKoX+BQlc2rUXhE0B3Ckrc0E4N6FNEn2nW2eH5G/p6hcvGoeNoMLW
         INdna98/cWBweGjvdZcrnxo2zQKT1zK4DfxCNcjlypwTcE6MC3jIT2m4Yi1n51pIl0lV
         hWxPqoLUDo9tU1VIRswrbYWhhG61scvaTCcxUojugAT5VTED7TbLhvMjrOGmcCSVTCuv
         j7YR0GpqBMwzBf+VuCoMGqiDK1OAIolqecim+jLGUXvxHnnjNrySjtUvJzQ5um+CQE3w
         AUDA==
X-Forwarded-Encrypted: i=1; AL+hErGq/ecb8q1FjXzfwVtHPTEGhb7dlauuEklSnfTXpU8dav2OdW4zs6L/btjxK3zo7o7RtBZpm78=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVWDuPHzYyXlv9faTJu/dL92ruzzq4rTGJ2eUqMlYmgsV8i4bn
	/SPe0iITCh6SKYAUYSQL7cvS8GnSCFidNpIRERrooEoAZGEnb1T4LrRV
X-Gm-Gg: AZFdTZfwe7wCuuij7+G0goA+kc1VQdsGrhoiyTYk2WeLppsMURKLXF9vP4lY8YF2chm
	ygmGBJE9Qqjv6jB26PnA+G+i5NDjeIB9dh9cR0kxUbZF1O97IoifXf7I5YqYKhOR8AB+YZFwABW
	H2RkPzG2XBH/esc48Gyd3vBD+MRN1cB5G2sKphjqLR7st4kCvoqaDQ7oy1HSaBuhqVJUNPSWHTH
	3BT0eDLiQKatRWIgAxBJT+nG9K12QAd1JdFralaEEBhZIkzPy/TwGhsY7QSm64mocpgYpo45g7I
	1vTiJKIEOOKl8ga/VT+DTST4hoGH1JsHcsfFYzQxTMprtQDh4CGN1Kumy9peaWQYNQai7YeOJSI
	IFoc5+wNNVW5OxttDNTg7h2e7+ZdnAMTyQEA2i65JhlChHQ+s0j7+sUfHBRJ5ejE75Q6cSMljr4
	4iwqh4hQpTQjeu0t2skBlfsIwXl8qRiYSI5/n09oD1EEsjg1YTG0l4iy+5X6lJ9+vp/jdiQqP7c
	y9gv2Uz4RjqEvUVlbcxKeFIQccttceBfmka0yxUvyrxwJlw3a4BN6XyO47vt+0dxpQNGpLx0rVu
	eUrK974qRS22FsQHrYQ0askV/966Px2+28jS63j/I9D4BSw65hYpAXZuAmaeOgv6zSNOi+iIu0G
	fLBaB0E4C8ADfeXYl+sDkwdnAyYTYR0Rmrw0QeVjh2ez1/XZ3CUIsG9D8NFL6vU0sY1xJXFvOS/
	PJZo+w+fgnEJwzW8thjdeUwXeut1yLvuqujsWXX++KGlbpPfh58Z+nOgAtODU=
X-Received: by 2002:a05:7300:3b0c:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-389fc98c33dmr2712365eec.32.1797142189265;
        Sat, 12 Dec 2026 22:09:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17088374eec.7.2026.12.12.22.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:48 -0800 (PST)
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
Subject: [PATCH v3 1/2] drm/amdgpu: post the card after the S3 suspend abort reset on soc15
Date: Sat, 12 Dec 2026 22:09:43 -0800
Message-ID: <20261213060944.3251741-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060944.3251741-1-rosenp@gmail.com>
References: <20261213060944.3251741-1-rosenp@gmail.com>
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
index b2024d05aa5f..ddd0e9b424f1 100644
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
+	if (amdgpu_sriov_vf(adev) || (adev->apu_flags & AMD_APU_IS_RAVEN))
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

