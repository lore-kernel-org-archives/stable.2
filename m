Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375890;
	b=RmUvGunNXdR0GApe61odeJuSgjUo17FCCdOXVKpZCDIK7K12UjC+1WToUeJ+Jp0oUC5S
	 sEP0shrpdDpTeFIFPSnjdQOUU6AtLMEC5sST/SchBIC1TKEqLoigaH9I5OlTxVv2wgAMo
	 fcc/e0/tE3mHFsTdsreKoDUCuCRUw0ZhZHxHiZi8wR+U1vf3gd5gZcEHMavfTcFsp3Qu8
	 9228y2u+COjUNKKMeEUC6HsfaCg2NhuypvmzTtdP3TDv8QNCboHztNn+PhsKop8A05Ya+
	 2EdEaflKQ0b31CCaYpWubXLKaVm+JcZjrmFtLmCwfAql6UzKbzYu3t1zp8UYGgVrfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GppBwJr88FFQuurpDuX7XeOduePuCjAkyLxrWZILPZs=;
	b=tSzJUK/P2TwpA9a+EzSbxE9ngRpFGtfgiZm5Ib1c5+pE1xTxpkzZszDF9cvvMJ+H63O8
	 AYhTc8B5w5Wf5y538YP0V0mD8kIGJ47ump7c258X4GknjzTwTYC9dDboibUQwFXdYKvBA
	 fbxBKF+XB9XoZBfE2Fq6zRmxbzZ2bq7giDHWj2z9KtEqWHIGmyl9w4iPf/lFFCS66b29E
	 4Kq4i2RnPpp6JbtwWk4l0ePLAic7yh6r25n4YvTsMelVNt2v3CoWIx5/pB+jKRK8lGaOf
	 pXw/qX+RA71aEfnmH7eyS2JSQSpYsz4afWt4r1awM1a1g3lDw8h0+n545cE63ByPfIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G+xGRU0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F5F606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+xGRU0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A3A1F01564;
	Tue, 15 Dec 2026 23:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375890;
	bh=GppBwJr88FFQuurpDuX7XeOduePuCjAkyLxrWZILPZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+xGRU0/MZ9pQZv5TwbNtszWF4tjbUh2ei6tvCXn12G2fDIk/0TH/4CZ+jPLsDH2g
	 oZwYiEJm5SIumRxMM9e3r7xErWx45jzmWDdqMMyWvEGGypHp/fxJjxzKuRW8XQZt9n
	 o2bYRzLC2WLq9A2aoRv640L2sLj/GbQe6lhOsTVt6HgqmVE05d9N1x7EqEzjxXV1CJ
	 c733e3l81YtwDb8qfYjy7w2hifkYUEIh4e2bLV0pEnmoVin7VRb1o7papAhQhxulzD
	 m/tzDXvQWMCpkSArcPAdBfXe61iWkZIdsW0I2Sd6g4XDMrXZ1frRS2pQvl7lXzTWIn
	 LjR6aPTvKsGMw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
	superm1@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/amdgpu: add helper for determining removable devices (USB4, TB)
Date: Tue, 15 Dec 2026 18:04:48 -0500
Message-ID: <20261215230422.3993865-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121542-jackal-celery-86a0@gregkh>
References: <2026121542-jackal-celery-86a0@gregkh>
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

From: Alex Deucher <alexander.deucher@amd.com>

[ Upstream commit 5ea445d4ac85931fc73a6f65a307a1de3cfd328b ]

Apparently some Intel TB ports don't set dev_is_removable() on attached
devices and thus the current check fails.  Add a helper to check both
dev_is_removable() and TB attached.

Cc: superm1@kernel.org
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6163
Fixes: d9b3a066dfcd ("drm/amd: Exclude dGPUs in eGPU enclosures from DPM quirks")
Fixes: 7b1c6263eaf4 ("drm/amdgpu: don't use pci_is_thunderbolt_attached()")
Fixes: 432e664e7c98 ("drm/amdgpu: don't use ATRM for external devices")
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit b11c2bd60f0bba17c14a91b208ccb3071dc07520)
Cc: stable@vger.kernel.org
[ sashal: Omitted the hunk for the missing eGPU exception. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c   |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 17 +++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c    |  3 +--
 drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c     |  4 ++--
 5 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 975c362f2b22a..d052af5eb92c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1150,6 +1150,8 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 			 struct amdgpu_reset_context *reset_context);
 
+bool amdgpu_device_is_removable(struct amdgpu_device *adev);
+
 int emu_soc_asic_init(struct amdgpu_device *adev);
 
 /*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
index cf38417b664a7..8044d40800aa3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
@@ -305,7 +305,7 @@ static bool amdgpu_atrm_get_bios(struct amdgpu_device *adev)
 		return false;
 
 	/* ATRM is for on-platform devices only */
-	if (dev_is_removable(&adev->pdev->dev))
+	if (amdgpu_device_is_removable(adev))
 		return false;
 
 	while ((pdev = pci_get_class(PCI_CLASS_DISPLAY_VGA << 8, pdev)) != NULL) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 122f1f2d6dc99..fec6ec7e190ff 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1265,6 +1265,16 @@ bool amdgpu_device_need_post(struct amdgpu_device *adev)
 	return true;
 }
 
+bool amdgpu_device_is_removable(struct amdgpu_device *adev)
+{
+	/* older TB systems don't set dev_is_removable so check both here */
+	if (dev_is_removable(adev->dev) ||
+	    pci_is_thunderbolt_attached(adev->pdev))
+		return true;
+
+	return false;
+}
+
 /*
  * Intel hosts such as Raptor Lake and Sapphire Rapids don't support dynamic
  * speed switching. Until we have confirmation from Intel that a specific host
@@ -2189,7 +2199,7 @@ static int amdgpu_device_ip_early_init(struct amdgpu_device *adev)
 	    (amdgpu_is_atpx_hybrid() ||
 	     amdgpu_has_atpx_dgpu_power_cntl()) &&
 	    ((adev->flags & AMD_IS_APU) == 0) &&
-	    !dev_is_removable(&adev->pdev->dev))
+	    !amdgpu_device_is_removable(adev))
 		adev->flags |= AMD_IS_PX;
 
 	if (!(adev->flags & AMD_IS_APU)) {
@@ -3595,9 +3605,8 @@ static void amdgpu_device_set_mcbp(struct amdgpu_device *adev)
 static bool
 amdgpu_device_should_register_switcheroo(struct amdgpu_device *adev, bool px)
 {
-	return !pci_is_thunderbolt_attached(adev->pdev) &&
-	       (px || (!dev_is_removable(&adev->pdev->dev) &&
-		       apple_gmux_detect(NULL, NULL)));
+	return !amdgpu_device_is_removable(adev) &&
+		(px || apple_gmux_detect(NULL, NULL));
 }
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index cb7a74286e54d..bbd87bc306589 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -152,8 +152,7 @@ int amdgpu_driver_load_kms(struct amdgpu_device *adev, unsigned long flags)
 	}
 
 	adev->pm.rpm_mode = AMDGPU_RUNPM_NONE;
-	if (pci_is_thunderbolt_attached(adev->pdev) ||
-	    dev_is_removable(&adev->pdev->dev)) {
+	if (amdgpu_device_is_removable(adev)) {
 		dev_info(adev->dev,
 			 "Runtime PM disabled for externally attached device\n");
 	} else if (amdgpu_device_supports_px(dev) &&
diff --git a/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c b/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c
index ef368ca79a668..7929f854a2322 100644
--- a/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c
@@ -362,7 +362,7 @@ static void nbio_v2_3_enable_aspm(struct amdgpu_device *adev,
 
 		data |= NAVI10_PCIE__LC_L0S_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L0S_INACTIVITY__SHIFT;
 
-		if (dev_is_removable(&adev->pdev->dev))
+		if (amdgpu_device_is_removable(adev))
 			data |= NAVI10_PCIE__LC_L1_INACTIVITY_TBT_DEFAULT  << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
 		else
 			data |= NAVI10_PCIE__LC_L1_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
@@ -481,7 +481,7 @@ static void nbio_v2_3_program_aspm(struct amdgpu_device *adev)
 
 	def = data = RREG32_PCIE(smnPCIE_LC_CNTL);
 	data |= NAVI10_PCIE__LC_L0S_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L0S_INACTIVITY__SHIFT;
-	if (dev_is_removable(&adev->pdev->dev))
+	if (amdgpu_device_is_removable(adev))
 		data |= NAVI10_PCIE__LC_L1_INACTIVITY_TBT_DEFAULT  << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
 	else
 		data |= NAVI10_PCIE__LC_L1_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
-- 
2.53.0

