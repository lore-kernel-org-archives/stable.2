Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168978;
	b=5V61JI8lANKGY0t/jjo8LYil+ctvv8QXPHXWFfg5scZHdB3iqF4DDduoXrKdswNLEYDM
	 aGcupj+Yfv5zFgy+6zG2nyGJSD05+ZGq7mMp2jZjLtbNdwptnSpkBJY7aJ0KdEo47AbGg
	 CPGXqA527mdkUyqD3P4JzORfxUGqxT5sOA3Qjg4vqxhmu5jSkzZ8SsFGGn0hK00fXssBa
	 qq8OcgY4cqtG3x/tybDPvOl4Ucpwgnrj2vT+ZjM6iJOFOgstdnUbmN6RUAF75FZOsHrwD
	 KZ2KreGaTJjzxpVofZn++Eu3LlyFQBvQhSj2/CWpJZ3svopz9U31kPCwcM77HC3e3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168978;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=XNUzkn6QB+5T7cge3WOvCi6tTBEkNWJujr+auVBjz5A=;
	b=rdLvFOlb8GLAa4hTlYaWlo+AZ2x6qlgEn22B8lN3TV2VytNHdOodz0g09+5dX06utwXs
	 F6aK/gmdVOcx3PXVJKFZMhamGOPpFL2ccL4GLcK+JJSEylTS9+B0VvgrRgxI/6Jc0Vx8m
	 UAk4kYT75lQyDZrPjFP0LIpaJMD/n+hutPunWilPx/zdWJVONKSp5gwza8RFMDkKVe1WX
	 F3pr7Z1j8+SGnK+LTNeW1Bshmk+YAj8cyeTNr7q8A6JdbHzlcmElQjLS1tR2CjqYKpVDs
	 YWMeFO79qPxwPEAMHfQgzJq0Y1YmtRly2KYwRl+VGeofj8H+KsMEu86GdfsC6Yy7LNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyoIZdY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E086A606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyoIZdY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F09E1F00936;
	Sun, 13 Dec 2026 13:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168977;
	bh=XNUzkn6QB+5T7cge3WOvCi6tTBEkNWJujr+auVBjz5A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GyoIZdY7KaFklqlB/Uehali3SaVLhsBs3dSKI4ZIlBJp3i731CboYh7kVaLfhJgMV
	 bk/Pnez8eMXJaWmEomCYB+jvzqlpczAl3RweIhM+ZI45686awmT6BtAXhkof/3a3Xy
	 o6ByT4fYZge20LU9l0V2OJ9S2F56UTAGn2E6MjQh45fjE4r5hcSJhL/VunM9iMdJXv
	 +nHx3l+JW4ABHEX3yV3u/5npuNupkTxsSS5NpRnnZRvrVupRrgy3H5N2ntjfcSffSP
	 oEAr73kRHXRzuqlVlectmoSJR3sAWXkVxz36Wp86UwfWJ4yHK1Zw6OHkaekpOcIdz4
	 gzV3Jpxhe1CYg==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Sun, 13 Dec 2026 07:35:58 -0600
Subject: [PATCH 2/4] drm/amdgpu: bypass IMU ucode loading for GC 11 APU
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
Message-Id: <20261213-linux-7-3-y-v1-2-6b9575fc5be0@kernel.org>
References: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
In-Reply-To: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
To: stable@vger.kernel.org
Cc: Mario Limonciello <superm1@kernel.org>, 
 Suresh Guttula <suresh.guttula@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>
X-Mailer: b4 0.16.0

From: Suresh Guttula <suresh.guttula@amd.com>

For GC 11,IMU ucode is part of IFWI and ASP would load it by default.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Tested-by: Mario Limonciello (AMD) <superm1@kernel.org> # gfx1170, gfx1103
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 68107f081efeac9eaeaade028e55a5facef1c5b3)
(cherry picked from commit b99cc7665fc83c0418a5f0d4af59ea120de84e38)
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
index 09dc01a425d13..e2b3f46bbc645 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
@@ -52,16 +52,25 @@ static int imu_v11_0_init_microcode(struct amdgpu_device *adev)
 	int err;
 	const struct imu_firmware_header_v1_0 *imu_hdr;
 	struct amdgpu_firmware_info *info = NULL;
+	bool imu_in_ifwi;
+	enum amdgpu_ucode_required required;
 
 	DRM_DEBUG("\n");
 
+	/* On GFX 11 APUs, ASP loads the IFWI IMU ucode by default. */
+	imu_in_ifwi = adev->firmware.load_type == AMDGPU_FW_LOAD_PSP &&
+		      (adev->flags & AMD_IS_APU);
+	required = imu_in_ifwi ? AMDGPU_UCODE_OPTIONAL : AMDGPU_UCODE_REQUIRED;
+
 	amdgpu_ucode_ip_version_decode(adev, GC_HWIP, ucode_prefix, sizeof(ucode_prefix));
 	if (amdgpu_is_kicker_fw(adev))
-		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, AMDGPU_UCODE_REQUIRED,
+		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, required,
 					   "amdgpu/%s_imu_kicker.bin", ucode_prefix);
 	else
-		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, AMDGPU_UCODE_REQUIRED,
+		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, required,
 					   "amdgpu/%s_imu.bin", ucode_prefix);
+	if (err == -ENODEV && imu_in_ifwi)
+		return 0;
 	if (err)
 		goto out;
 

-- 
2.53.0

