Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376133;
	b=Rs0JrZjia1yRMDOaz8kOQWjxNKWxy49whHACgBJTv4fhcsHyayeW0g0PyFiyhzVoGYEb
	 2cOKzF0sZWBh4sWVExv8Fcv+afUYLxiZFXhD3590dK6qX1Ns7fc6w3MgJ34TfBnGQkPEr
	 y21YTaecmxW6v0i1ePgBVvxFKEsSIz8jl/PFMXa5x17IF0u3P0D22iZf4l0jmkBcEaqLM
	 wDQrIR4aK/fLKqkeZ568NvxIBoZvH3GHVdxqCvhpb2xavLXinSyTOzMQVpDZHRURum//B
	 14haFnPqVBjn5BjjI/FEvuDC7UGp7teZyhEY2YxqvzyzB6+m9dWXV7hg1UwBsGeJQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V0cb+n/siF0xNN8D8LteWWStUstuyaQbHeRTe9KhAbs=;
	b=m8r8VQDZMnKyUzuvdK5kyFg5kUK/4MJs76VAAs358h9rniTUXzB8nvoUg6E6kcbk3J6t
	 EbPVjSOpVVHQddKviMXV+pqkJLg4L9PgTY70h/lD2AQDSRDElFF9L2kCqbLHwD6sVObaI
	 nVBRno5DvgzTPkmRVHzgZZTrnj8feBN1tlStDH8d3VCMUV9QEFOXgCin+qzh+ehG/saK4
	 MNhXCmFtZTh4+mJYbJEA8IQ81qHgKbkCXwVQyrjl88HSzM6sQlKwkkKjqgGtskj1yFEPb
	 ahGtbXZbwMpdHQN8I3lk16+YbN5/4rcH4aPqjaCjOqnFYxgf5zdP3yaQzvUXtL4T9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izeONTgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50DC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izeONTgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5C41F00936;
	Tue, 15 Dec 2026 23:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376133;
	bh=V0cb+n/siF0xNN8D8LteWWStUstuyaQbHeRTe9KhAbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=izeONTgkW+JDphzMN79sIWWHEwyhj9fh93IUwOY5ctyNjsfPziSiis8DTW8vIdkb0
	 OeOX1RAix2e/V5vAU7nZ/CwPlfHPyZjn7mvf6c9TO8zHyeOFOYBI82EPb4Se5wWPU4
	 NQTwNOoj72plzFfTVG7hqjLMhR/smSPEJI7EZZHvtkULzDI1tWLpam1KLtXvVEEJf/
	 1F2PJj9Y4UDb3nj4mUoYmWw2j4IXx9TkO0fFi+8Py9BBiD0HFUpVBuroD1ZrW+obCw
	 h8eeeCdmte+vGl96Z2lhmVYVhFyWv//noCLjeRUNbaObfuNNn3hb+gYLvHxag2Dsq5
	 gH6zWVMHxl2HA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
	superm1@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/amdgpu: add helper for determining removable devices (USB4, TB)
Date: Tue, 15 Dec 2026 18:08:51 -0500
Message-ID: <20261215230825.4119566-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121543-dodge-travesty-dbd3@gregkh>
References: <2026121543-dodge-travesty-dbd3@gregkh>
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
[ sashal: Applied the runtime PM change in amdgpu_driver_load_kms() instead of amdgpu_device_detect_runtime_pm_mode(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c   |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 17 +++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c    |  3 +--
 drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c     |  4 ++--
 5 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index c8e619ae33f41..da8053d86ecf3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1136,6 +1136,8 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 			 struct amdgpu_reset_context *reset_context);
 
+bool amdgpu_device_is_removable(struct amdgpu_device *adev);
+
 int emu_soc_asic_init(struct amdgpu_device *adev);
 
 /*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
index 649e6624309f6..8866e758e2d95 100644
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
index e490728f3a157..b9ff577d1fba5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1356,6 +1356,16 @@ bool amdgpu_device_need_post(struct amdgpu_device *adev)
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
@@ -2243,7 +2253,7 @@ static int amdgpu_device_ip_early_init(struct amdgpu_device *adev)
 	    (amdgpu_is_atpx_hybrid() ||
 	     amdgpu_has_atpx_dgpu_power_cntl()) &&
 	    ((adev->flags & AMD_IS_APU) == 0) &&
-	    !dev_is_removable(&adev->pdev->dev))
+	    !amdgpu_device_is_removable(adev))
 		adev->flags |= AMD_IS_PX;
 
 	if (!(adev->flags & AMD_IS_APU)) {
@@ -3638,9 +3648,8 @@ static const struct attribute *amdgpu_dev_attributes[] = {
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
index f4cdcbb880dbe..166b15d40206c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -150,8 +150,7 @@ int amdgpu_driver_load_kms(struct amdgpu_device *adev, unsigned long flags)
 	}
 
 	adev->pm.rpm_mode = AMDGPU_RUNPM_NONE;
-	if (pci_is_thunderbolt_attached(adev->pdev) ||
-	    dev_is_removable(&adev->pdev->dev)) {
+	if (amdgpu_device_is_removable(adev)) {
 		dev_info(adev->dev,
 			 "Runtime PM disabled for externally attached device\n");
 	} else if (amdgpu_device_supports_px(dev) &&
diff --git a/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c b/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c
index 73937ce8829cc..f6a8dfc5e9c98 100644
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

