Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548858;
	b=vEXr62SoxFh5FNq/r38D/3uL8ce/cVat3FGGJXIpN+3K4xnt1jYDegZ2GHL2md28WR86
	 c9acmmpiO+KN1t5r06q0jMD7K5/dSNFCeTHagoz1STL9RZ2RaOoDYPTkeZ9OnJWm0VXFY
	 gf4yq8wHBaBcLsgPf5osq856VHz8ANe5R+4oGVRW4pNlg2JJMDO/Tmm0/uw0lfx02zpTe
	 cZcw0STPENJM1YqADNKXKmHzC7qXynszImebt/R2QuERLhadXgPBY+/3T3jwvB1EA5ndL
	 mwfNNrqwNgZ1QiS7g5ggPQupCdXqkJ4fUxJCUmJjyA5B0n8rmF+wgvoz/eY9yg8a8Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AsOcWqPjChtz2adJ273gu36QMicKa+0Gw9xKtSICSlw=;
	b=VVEMT1d8L3wbbhVSg8t+RJ6GnFvVK/7ym9vfANkrG1/D7DGrK3YWm2wvr5QFhxsdFce7
	 sNfWmOG77z8IRToaz33Y3+E6ybm4Cvx2eJR8/DB2qv11OM/4pE0Xl5HmFtwaoQTFOGrWB
	 3SkCqAZh/OMqy9O99iDyISMe7iWELDGLEvayxRxmjeHgykEJ/R/bdQCnn+0bvcwgMbOgs
	 8l8yyTjewSpx8WF9ViAvgnks3AQGypyt/c0Pt54TeIf3+1rvNtt/wWedeECtVJ4K/vHdC
	 IFmP5J0sY6nUNcWEARy0Ba6YBpbU+8hhALcVk65ikV7NhlZcbSFLBrcTF5XUv9MGheQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEqEC2q2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86366606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEqEC2q2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548858;
	b=3Py86+NbGOX5N0pu/JLXQC6155DsWqzkr/N9RNVr4wdIGAwzqOWWQHU3W3uFXaN3XfhM
	 p6eT/uER3PpnAhNV/csiD/RG7BtazqU46yuS31OOuIos8E2KkK+V9yHodv3AUDHag5TO3
	 RvQ8nPD3bQfo3FflceFTOKWTnoWymKfWwIiNyk/WdRGwlZzDoRiumHnKYazZ1aoAKizgh
	 R55xJnXO6/Ld+gzvJQbNMIq3T7AAQlvqjGVSWZFAvAAjLXG87O64Fp+PIYeW6ippHkyo7
	 a+fgwllsRBxL2hX3zPxq777zh/07S5cWUZOt6P7hvDtOLH9VXD7RaSiI2n7P/oJ7V4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AsOcWqPjChtz2adJ273gu36QMicKa+0Gw9xKtSICSlw=;
	b=dmwT/zfGHJLieLUS/wlAa61k/oyUrblvtV39B8VzdBBCSO3toBkhd+hPgqxrgccEy93M
	 5H0zkSOTI1jqjeBXpXIlXKnTTAom25GBjEBayCfMMxGsBOU4D/9g4CuIW/rP7i/t3Tubw
	 ezi/r6kooCM+4cIiBYRBShU8KqZdCm3MSZAAHDHA4IH6Z6ZenyvnFmlmpqjd2K7KaeVq3
	 vJBH43UPh1Fn4bTkDSSN/I+U+jb9lX8Gh/zR78G0yyST4Ofvy1Yu1eNH+BJ5Hvk0IeK8G
	 gNZOKBHzzUT49EeodqHxZv0sdSTIWpaSO3NjarfWmteD3yMYp3pegdXDGvMs8UYvoow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2D8E1F000D9;
	Tue, 29 Dec 2026 12:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548858;
	bh=AsOcWqPjChtz2adJ273gu36QMicKa+0Gw9xKtSICSlw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TEqEC2q29yW7HXPHYe0FJ1T5sHjUjr1b++P2rQZpGXKCcJX6uH/B9d4MWZXaq3p11
	 +2efnDeosE18idVJCAec+HlvZXC6TPrYtkM4iZ0dY2FcJN7wLAgXsjJpG7QNJq8tpv
	 7WEm6SCACSaimYQcGpk+GyMM9nerbltcybg89RfG+I58sd+7CIx3qHlAtVI6tQET69
	 BkGhHEhBWrBG6PUDnE9prZjeAvMFWs26fecYVDrc2Nw4RHRa1/wNHPvysYQ94g61eW
	 Ch5WLtuVV/tqmsEMXAPDU2SF9Ruo8TWshtbe9jhRCXfjLukfOSi9q0JPU7OjWTgUlb
	 CepAkyZ1jPtuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63A5B58682;
	Tue, 29 Dec 2026 12:54:17 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:54:16 +0200
Subject: [PATCH] drm/radeon: check VCE image size in create and encode
 commands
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
Message-Id: <20261229-p-10-v1-1-7e1cc1ebd3e6@akamai.com>
X-B4-Tracking: v=1; b=H4sIAHetM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQwPdRAtzS5NUs6TkZBNDJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAPH/jSxoAAAA
X-Change-ID: 20261228-p-10-a8794e6bcc41
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Leo Liu <leo.liu@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548855; l=3916;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=AemF4qSIpcBouUJS9RJjRqJuBw5VuRiAa9xTRRBew0U=;
 b=demp8Pih48wp7S0h2gg7lC4Ye7CrBJtXztpV+TvY6+BiMXH2NB81E9gjUVW+CJIAnoZOYB8Ql
 6b2o5+xqxfQDCkvcp29nD3/d4+r3VVLD7BBqvOh5SfycwI5AQOseusL
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

radeon_vce_cs_parse() computes the session image size from the create
command as width * height * 8 * 3 / 2 in 32 bits, without bounds. Large
values wrap the result, possibly to 0, and the size checks of the
context buffer and input surface relocations then accept buffers that
are far too small. The input surface relocations are also checked
against the size of the reference pictures from the create command
instead of the pitch and height of the encode command itself.

Commit 186bfdc4e26d ("drm/amdgpu/vce: fix integer overflow in image
size") and commit 87a841d8c0b7 ("drm/amdgpu: Fix VCE buffer size check
for DPB and input surface") fixed this in amdgpu_vce_ring_parse_cs(),
but the radeon copy of the parser was not changed.

Port both fixes: in the create command, reject a zero or too large
luma pitch, chroma pitch or height (encRefYHeightInQw, in units of 8
lines) and compute the reference picture size from them; in the encode
command, validate the input picture height, luma pitch and chroma pitch
and use them to check the luma and chroma surface relocations.

Found with an AI-assisted code review (Claude Code).
Compile-tested only; not tested on VCE hardware.

Fixes: 2fc5703abda2 ("drm/radeon: check VCE relocation buffer range v3")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/gpu/drm/radeon/radeon_vce.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_vce.c b/drivers/gpu/drm/radeon/radeon_vce.c
index ed631c0e5e28..ea956320003d 100644
--- a/drivers/gpu/drm/radeon/radeon_vce.c
+++ b/drivers/gpu/drm/radeon/radeon_vce.c
@@ -559,6 +559,7 @@ int radeon_vce_cs_parse(struct radeon_cs_parser *p)
 	int session_idx = -1;
 	bool destroyed = false, created = false, allocated = false;
 	uint32_t tmp = 0, handle = 0;
+	uint32_t luma_pitch, chroma_pitch, height;
 	uint32_t *size = &tmp;
 	int i, r = 0;
 
@@ -599,9 +600,19 @@ int radeon_vce_cs_parse(struct radeon_cs_parser *p)
 				goto out;
 			}
 
-			*size = radeon_get_ib_value(p, p->idx + 8) *
-				radeon_get_ib_value(p, p->idx + 10) *
-				8 * 3 / 2;
+			luma_pitch = radeon_get_ib_value(p, p->idx + 8);
+			chroma_pitch = radeon_get_ib_value(p, p->idx + 9);
+			height = radeon_get_ib_value(p, p->idx + 10); /* encRefYHeightInQw */
+
+			if (luma_pitch == 0 || chroma_pitch == 0 || height == 0 ||
+			    luma_pitch > 4096 || chroma_pitch > 4096 || height > 2304 / 8) {
+				DRM_ERROR("invalid VCE ref image size: (%u %u)x%u\n",
+					  luma_pitch, chroma_pitch, height * 8);
+				r = -EINVAL;
+				goto out;
+			}
+
+			*size = luma_pitch * height * 8 + chroma_pitch * height * 8 / 2;
 			break;
 
 		case 0x04000001: // config extension
@@ -613,13 +624,25 @@ int radeon_vce_cs_parse(struct radeon_cs_parser *p)
 			break;
 
 		case 0x03000001: // encode
+			height = radeon_get_ib_value(p, p->idx + 13);
+			luma_pitch = radeon_get_ib_value(p, p->idx + 14);
+			chroma_pitch = radeon_get_ib_value(p, p->idx + 15);
+
+			if (luma_pitch == 0 || chroma_pitch == 0 || height == 0 ||
+			    luma_pitch > 4096 || chroma_pitch > 4096 || height > 2304) {
+				DRM_ERROR("invalid VCE image size: (%u %u)x%u\n",
+					  luma_pitch, chroma_pitch, height);
+				r = -EINVAL;
+				goto out;
+			}
+
 			r = radeon_vce_cs_reloc(p, p->idx + 10, p->idx + 9,
-						*size);
+						luma_pitch * height);
 			if (r)
 				goto out;
 
 			r = radeon_vce_cs_reloc(p, p->idx + 12, p->idx + 11,
-						*size / 3);
+						chroma_pitch * height / 2);
 			if (r)
 				goto out;
 			break;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-10-a8794e6bcc41

Best regards,
--  
Shahak Morag <smorag@akamai.com>


