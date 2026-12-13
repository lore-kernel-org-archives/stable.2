Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168978;
	b=h6Y9huQ0hed5mPxkvyafoUAa3N247BCMrruCpZxF06qNOEtmKAq/addJvhzcz++1x+e3
	 Bo8Tsu8U96bnY6VC7f0Yyg+C+IJ/4ArQE3Vin+9aUVMuZvB6bUalfqKRU5kyMW/6gCSnf
	 0Y122MBWxSpbsrUMok7qi4ifmeA3ejZZf9C3iKK9Z9WMU3Z3GyuAkA/0ySBKxs0TVCl/M
	 m3JQ3vwEkbCWH9Vyl0SggX+5ZPF7YPFxt7pH2+ScPiCGtCKAtc8Gyg9CB3OsexwxzDE2p
	 6ri7RmgBH1pDkQvly+kDwgftwRruJO2EDsI2Y9dRoSbL2Gh/3zcPZGeuga/gHP3fuSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168978;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=HH2dpxWjhJVligQwA5q6jh8uqvVujptkxzQsQORp7Is=;
	b=X9yfy/5yIVxmTBpArbHe0WK203jWnG+Vqfy7U0opOh0AQcE73YWHmcM0qJZHrBRZ1nOx
	 vBEejNceDm4GTyphzpiEblsOVcGzDTR3b62+OFAgGvgNQBHhj+/ryKCdWGFhSrvl1kqZz
	 vieZCAia7EDOTqsXHmUM+I6Sz8IsOQP+OnPzRTAvMn45h8T8Zr0SAzFzWWXFOlMTQZzDj
	 cJKu5BzjLfvjzlKOdpHrTpTN42YJVGn4kwvgY+cU4ElrhCGMHMYnKwmJRqmt8EqBiX1Y1
	 pyKjRrU7UAUdohJevGdpJJBD0gP9L/PraxAFXEN2AfkrmEPDecusRKM7nseQjfh11Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXUVdCMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E26606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXUVdCMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C2F1F01563;
	Sun, 13 Dec 2026 13:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168978;
	bh=HH2dpxWjhJVligQwA5q6jh8uqvVujptkxzQsQORp7Is=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EXUVdCMFlo1aTw1jXZznF0JHOTq4D+6ildpsygpHhZ5AMfO5vc9IC6Z3tiF/Etkyl
	 0vxGUCaQ+OOYATF4uI1fQEIx2ERzlw1FdCgdN9QpdWKalDVNJMBKeIM24U6gTof6F/
	 nFTdXoDz6ThZX+cz64GlcscWWr5X9fUyvP9ghdmtTtrGeBW0XfNns+h/enpGxmXEvb
	 l7nZcFpTQ5yRT+/Gpdo+S1w9zImhWTKaMKwCl6cClrlScWAfsxTxxp06JdGGGCm3hP
	 txBFNRQgzNh3YzrQVpZ6t/cUTYpFq3EVRUU/yuEnIvoAkh/OpghdcbHijxuhjLKhWC
	 0RBFszropodSA==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Sun, 13 Dec 2026 07:35:59 -0600
Subject: [PATCH 3/4] drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD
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
Message-Id: <20261213-linux-7-3-y-v1-3-6b9575fc5be0@kernel.org>
References: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
In-Reply-To: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
To: stable@vger.kernel.org
Cc: Mario Limonciello <superm1@kernel.org>, 
 Suresh Guttula <suresh.guttula@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>
X-Mailer: b4 0.16.0

From: Suresh Guttula <suresh.guttula@amd.com>

For GC 11, Eventhough IMU ucode load from BIOS/IFWI, PSP exepct Load
command from GFX to load IMU ucode.

v2:
Updated fw_load_skip_check specific to GC11

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Tested-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit db037de64e38d942fbad28529c15fd5628ed330c)
(cherry picked from commit 267f25769532f475e56f9b63a914d66024119137)
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c | 10 ++++++++++
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c  | 14 +++++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 42adc8e738d89..6a0bf6147480d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -3471,6 +3471,16 @@ static int psp_load_smu_fw(struct psp_context *psp)
 static bool fw_load_skip_check(struct psp_context *psp,
 			       struct amdgpu_firmware_info *ucode)
 {
+	struct amdgpu_device *adev = psp->adev;
+	/* Keep IMU firmware loading enabled for APUs with GC IP 11.0.0-11.7.1. */
+	if ((adev->flags & AMD_IS_APU) &&
+	    (amdgpu_ip_version(adev, GC_HWIP, 0) >= IP_VERSION(11, 0, 0)
+	    && amdgpu_ip_version(adev, GC_HWIP, 0) <= IP_VERSION(11, 7, 1))) {
+		if (!ucode->fw && (ucode->ucode_id == AMDGPU_UCODE_ID_IMU_I ||
+		    ucode->ucode_id == AMDGPU_UCODE_ID_IMU_D))
+			return false;
+	}
+
 	if (!ucode->fw || !ucode->ucode_size)
 		return true;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
index e2b3f46bbc645..11c31ef342f58 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
@@ -31,6 +31,8 @@
 #include "gc/gc_11_0_0_offset.h"
 #include "gc/gc_11_0_0_sh_mask.h"
 
+#define IMU_DATA_SIZE_BYTES	66304
+
 MODULE_FIRMWARE("amdgpu/gc_11_0_0_imu.bin");
 MODULE_FIRMWARE("amdgpu/gc_11_0_0_imu_kicker.bin");
 MODULE_FIRMWARE("amdgpu/gc_11_0_1_imu.bin");
@@ -69,8 +71,18 @@ static int imu_v11_0_init_microcode(struct amdgpu_device *adev)
 	else
 		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, required,
 					   "amdgpu/%s_imu.bin", ucode_prefix);
-	if (err == -ENODEV && imu_in_ifwi)
+	if (err == -ENODEV && imu_in_ifwi) {
+		info = &adev->firmware.ucode[AMDGPU_UCODE_ID_IMU_I];
+		info->ucode_id = AMDGPU_UCODE_ID_IMU_I;
+		info->fw = adev->gfx.imu_fw;
+		info->ucode_size = IMU_DATA_SIZE_BYTES;
+
+		info = &adev->firmware.ucode[AMDGPU_UCODE_ID_IMU_D];
+		info->ucode_id = AMDGPU_UCODE_ID_IMU_D;
+		info->fw = adev->gfx.imu_fw;
+		info->ucode_size = IMU_DATA_SIZE_BYTES;
 		return 0;
+	}
 	if (err)
 		goto out;
 

-- 
2.53.0

