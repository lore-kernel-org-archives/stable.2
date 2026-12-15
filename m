Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375105;
	b=Sq3vx7ctrjngOl5079vOjfUdsM52Vp5WOhY8cFMTXZPmwHS6N/tn2GUovMU7ISbs7m31
	 LQhhMVpg0gmtcClCP2TnJ5fRDnn2XhM/uNYdr5yYfd7ydsWOMRzu37PBiAjw/EfwzotlI
	 5PussmjcThfkmSUGEhqobBV5cIvL+h7RDRV2mqx9M91LolvsDz2qxzhR3X8DBpDQg6KJR
	 bq8GERitNB5UxyBJOrYL9XaTkXDWmGODJGdvckFlmY6MnwdAeEg1XT0tS7y7/e0hffIKt
	 PN1ixIW549r+e71YjNDclegfSQmbi8GhC21OxPYh2wpD0Fp8qZrvBZ6fxUT7AcIGdHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tfnk3bP98s87Rcx8otPau0QxpyLbz9QyieQGX5aDfXw=;
	b=eTI+B9iIK8OL1BefwB4lVA398itmV4ATSSGWwJP4TkF3ZZEtnVrz7D+cXAXTNNIBXy50
	 n1RsOvrrg7bltNpRX2JaVx2Lfuiwpn+boGogxF6NibeYeu4j9fpOE4HNSRUSwdzrcCRU/
	 pjC9R22t2dFF2b648aCuDxe66CalICqdgU4uvBgj2nyxzmtSs2MKZoOoDfbzsl2nb+55X
	 Bvv7TOTTjUL9gIb5QiV9TuTEaqxVIG/b4yZdS4dB2r73Wr/m0OJFFa5dFQqNrSiS3v1cl
	 4T11kcdlj4yD31lX9vvkSJAXrqr0QJ2ruVehPEW30xlN2oKi9Wl6pStdF7LOYLPGCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge9LuaaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2075606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge9LuaaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA08F1F00936;
	Tue, 15 Dec 2026 22:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375105;
	bh=tfnk3bP98s87Rcx8otPau0QxpyLbz9QyieQGX5aDfXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ge9LuaaQXkwk9brmll/PrTe4ERGX309qMZr+vL4lsc6cl6J7vRyMmGkIBejT3TKp9
	 dHMZlMlSxDeTkcw26NTSFyvzpMvt1hi5rXFwg899q6tCmPTjAc0pewUwvdDGnqVkb7
	 6rKaqUJAstpDVFsM9DJpwA/6UjJ7nQB/r6GzVh5WOvEN/9HADEmHf9xbYKpEKc0fUr
	 qN01Utd+lKLYkjragdpReVGJtrOfUYo/aWTkFSN1K7wmYhLCBh1oiOJDEdicx64T2T
	 OVrB4cqEnSEbhpKUg7VY+QACDrmqZFE222v+v4BY6vNyHd655mmXsnvybivvVXpYqk
	 tgh8CL4Wr8+nA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Caden Chien <chih-wei.chien@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] drm/amdgpu/vpe: align with reg read permission
Date: Tue, 15 Dec 2026 17:51:43 -0500
Message-ID: <20261215225129.3732788-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121527-unfreeze-siesta-2e28@gregkh>
References: <2026121527-unfreeze-siesta-2e28@gregkh>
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

From: Caden Chien <chih-wei.chien@amd.com>

[ Upstream commit d305cb6d999161fd0f8058a48a7b727f9d8b5a58 ]

As register VPEC_F32_CNTL could be unreadable, we hardcode the default
value instead of reading it.

Signed-off-by: Caden Chien <chih-wei.chien@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 456b0ec278ff81333cbc5e7b207573df21843b01)
Cc: stable@vger.kernel.org
[ sashal: Omitted the VPE 3.0 changes because the driver is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c | 3 ++-
 drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c b/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c
index cefb8d739faf8..9367ffe0c7ad0 100644
--- a/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c
@@ -36,6 +36,7 @@ MODULE_FIRMWARE("amdgpu/vpe_2_0_0_p.bin");
 MODULE_FIRMWARE("amdgpu/vpe_2_2_0.bin");
 
 #define VPE_THREAD1_UCODE_OFFSET	0x8000
+#define regVPEC_F32_CNTL_DEFAULT	0x08084001
 
 static uint32_t vpe_v2_0_get_reg_offset(struct amdgpu_vpe *vpe, uint32_t inst, uint32_t offset)
 {
@@ -82,7 +83,7 @@ static int vpe_v2_0_load_microcode(struct amdgpu_vpe *vpe)
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_PSP) {
 
 		f32_offset = vpe_get_reg_offset(vpe, 0, regVPEC_F32_CNTL);
-		f32_cntl = RREG32(f32_offset);
+		f32_cntl = regVPEC_F32_CNTL_DEFAULT;
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, HALT, 0);
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, TH1_RESET, 0);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c b/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c
index 45876883bbf37..c758f7385fac6 100644
--- a/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c
@@ -61,6 +61,8 @@ MODULE_FIRMWARE("amdgpu/vpe_6_1_3.bin");
 #define regVPEC_PUB_DUMMY2_6_1_1                                                0x004c
 #define regVPEC_PUB_DUMMY2_6_1_1_BASE_IDX                                       0
 
+#define regVPEC_F32_CNTL_DEFAULT                                                0x08084001
+
 static uint32_t vpe_v6_1_get_reg_offset(struct amdgpu_vpe *vpe, uint32_t inst, uint32_t offset)
 {
 	uint32_t base;
@@ -159,7 +161,7 @@ static int vpe_v6_1_load_microcode(struct amdgpu_vpe *vpe)
 		uint32_t f32_offset, f32_cntl;
 
 		f32_offset = vpe_get_reg_offset(vpe, 0, regVPEC_F32_CNTL);
-		f32_cntl = RREG32(f32_offset);
+		f32_cntl = regVPEC_F32_CNTL_DEFAULT;
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, HALT, 0);
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, TH1_RESET, 0);
 
-- 
2.53.0

