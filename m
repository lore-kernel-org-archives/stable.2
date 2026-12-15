Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344098;
	b=TQBuJgFzIqYsDt+0pbDyGYmnxnZ/ZjM44S7FcFZhyLrhBbk2Le7Yu5vOHqPgPzBJUNBk
	 XjqQigBG4WqBU2Ellht6k25VbBYrYzQtQ6cFcX/pO6ZmZjx/vdyfBGRsM6sCPLTeqRzux
	 jfrLfeRbUGbeATbwev0pWLfl8kR9CglxT3x/QIdyYBoFdtdCHEDbqrPNgDbyPzs7OWNZ/
	 1DkOa/BfM2zU1DJ08EbsCwIU2WXK4oErZBy6cO3ysrotzHTQRMiwDOZf9dWXsewXw6obY
	 U1IKJkufythL1wmXwP4Fsw89utnTyiA/e7fm9RTWl2PSJHvPpYc1xZF66vaVEVJg4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344098;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bHQXLLTP9j2wmGQcj3gdRVvTV/6YxmzwpdADfvquCVM=;
	b=oQLRP9SJmazMi1RwaA8I+RlsnaSpwpQQBuz5ehIp4p6QRI0qwdcesJjSSvtZJ7+z9+y2
	 cxXLbi6LBga2anbKI9ZjFqULI+wHYhhCIzb/XI2hwwPjR0Y8w2h02FLFWMjtW4NWYypix
	 s/3PIDFqRNuOlxO6bT+H4jBRJ7DkDGRVOmlDerVBNTC/LV0316dhqrS1uuIY72mmxv9/P
	 2bPZM1GmCVGWoayvIzIjvKYEHprv9o11iTXnaaJaJ+jk+dV2Nzo2TNh95jEdW+i26XR6l
	 MTZhmGw6xCgnBsWSIyyOnsJ0zMVmIKdxGLg4oN90XYMbeJgWJ4V34XrZNNM2R+KyG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1aUrNnO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC3C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1aUrNnO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F134C1F00936;
	Tue, 15 Dec 2026 14:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797344098;
	bh=bHQXLLTP9j2wmGQcj3gdRVvTV/6YxmzwpdADfvquCVM=;
	h=Subject:To:Cc:From:Date;
	b=1aUrNnO0lGZ+r9L2QlEQ0TRX8gJuPUwvrUdBq9zNzgkV7+46Qryjy9lpHuhOsAPCE
	 l/cpf+WW1fU6CtEh0hFDew+UzT7Q7uJKhxXXsP4km7pAuduHBAtr2okd7IUzwfRnUg
	 h0qvbgVprCx8Pg1JmDNxCe0+O5mM3vav0CA5x1Zw=
Subject: FAILED: patch "[PATCH] drm/amdgpu/vpe: align with reg read permission" failed to apply to 7.3-stable tree
To: chih-wei.chien@amd.com,alexander.deucher@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:09:28 +0100
Message-ID: <2026121527-unfreeze-siesta-2e28@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x d305cb6d999161fd0f8058a48a7b727f9d8b5a58
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-unfreeze-siesta-2e28@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d305cb6d999161fd0f8058a48a7b727f9d8b5a58 Mon Sep 17 00:00:00 2001
From: Caden Chien <chih-wei.chien@amd.com>
Date: Tue, 17 Nov 2026 10:34:45 +0800
Subject: [PATCH] drm/amdgpu/vpe: align with reg read permission

As register VPEC_F32_CNTL could be unreadable, we hardcode the default
value instead of reading it.

Signed-off-by: Caden Chien <chih-wei.chien@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 456b0ec278ff81333cbc5e7b207573df21843b01)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c b/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c
index cefb8d739faf..9367ffe0c7ad 100644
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
 
diff --git a/drivers/gpu/drm/amd/amdgpu/vpe_v3_0.c b/drivers/gpu/drm/amd/amdgpu/vpe_v3_0.c
index 9077ae138d2a..ca3b27e76251 100644
--- a/drivers/gpu/drm/amd/amdgpu/vpe_v3_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vpe_v3_0.c
@@ -34,6 +34,7 @@ MODULE_FIRMWARE("amdgpu/vpe_3_0_0.bin");
 MODULE_FIRMWARE("amdgpu/vpe_3_0_1.bin");
 
 #define VPE_THREAD1_UCODE_OFFSET	0x8000
+#define regVPEC_F32_CNTL_DEFAULT	0x08084001
 
 static uint32_t vpe_v3_0_get_reg_offset(struct amdgpu_vpe *vpe, uint32_t inst, uint32_t offset)
 {
@@ -80,7 +81,7 @@ static int vpe_v3_0_load_microcode(struct amdgpu_vpe *vpe)
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_PSP) {
 
 		f32_offset = vpe_get_reg_offset(vpe, 0, regVPEC_F32_CNTL);
-		f32_cntl = RREG32(f32_offset);
+		f32_cntl = regVPEC_F32_CNTL_DEFAULT;
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, HALT, 0);
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, TH1_RESET, 0);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c b/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c
index 45876883bbf3..c758f7385fac 100644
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
 

