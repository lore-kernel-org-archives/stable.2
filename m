Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798273711;
	b=ahlQNcIerZq50mwpyIupgjWsTjtzIJrz/dbN2uRPrydICtr7Nx3LXL+zSOunXWguLTuS
	 msb+XkqCjXHhk4bVzc0mviQHd+xkuHMXlDpVJhWUy17g3p9Ll5xJEFPBpufEt84e8yz9L
	 TZn2R5D74Jz8tOC36gMKjD0/48AOqqNL7E5AsVxhll8vo8RPIdqBRarodXP3ee7TphZ4k
	 r2INosBBQuiHBhIlnD1ZJkAKqd+s9t29yGJAKuiag+sYwkoe8BhVTTfr9U9ELvQ0BxpCc
	 NkuH7pRaBA/o1CJR8DrDhv+gowJOeK1IRUCn1qM2Lvtfe05nl/cNYDvFW2HThlk51wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273711;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=Ijmty7DzKnhHQ3pbnCPfMJEpXGaxxJosIILtbnU2kQ0=;
	b=PsOS5lXJTaTdd05zqMWak3kKRlZ5PV/06TFkJiQfZ428cmuqClpwRXVMEaDXYnVZ5nNN
	 O8VwkaZ6bOblG0JKmxFff9yiaCy2SKI2KhHTjLiIv6JCD7CsD2zUO+gtIZ8ZZR6B1JGP9
	 DkBrXovnMxVcBkSfp54OAlMm/9i9utU8AHC247QgTIjzp1CYZDRpGX3R686BruWAWpY8V
	 xFnCHGl0HOtewc5Hc4foLfliPxsdmmkES1Dkdfk6TZTWqs2z4MgwtqmKcBeTl7LR16HgY
	 jnARBcida+42tPbyNTU66R5lH1+zxu7hZs30na75gKsoFuG46Qf4cTFllFzgA2c65mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiYfvOeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4146606A31A;
	Sat, 26 Dec 2026 08:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiYfvOeS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798273711;
	b=b7gyG3ZFBwaUNu7Mq57G4HW4dQfyWtNc9oaviZU2JQarD6+C8v67vTwe7iGotibdA4bc
	 LsIlPBoKfsXW9qBq7RUFfV19HCZKXxeHPPL7QXUM/2XEHwZVOZCLPqmFBUjNIq1gS7KnU
	 HBRuZ7zrU5E1WlPMqZQ17IIi2qFUjE2eSxAxZBtj0neZZfVNaOAmjwLOeyzBR5oc+AUWf
	 Jp6acjSc+78LP9R8v4V4ZlwUFcRAbxQ9gvfBjdv2dAbh8dQa9cULVdLWoT6vNqtDxv/Nk
	 HFIeAb1eRCr1ZcTRZSTRcJAg5mK3y8GrK8BkBCxyJBIXc/fAnRG37uDCr1bRFFe4B4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798273711;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=Ijmty7DzKnhHQ3pbnCPfMJEpXGaxxJosIILtbnU2kQ0=;
	b=hLDZE5+4x/H6xRiRSyuWWdyL3Z4N4LM/96mqLwRwuKxjOmz9ebADfVJt/FvngnaOknyw
	 Gtn/tmuyNJbir4mEOuTJ2nZG8YxhrCHYxvHJElHVar7iYnL/I2x6s+1Y+cyyB7eVoS/JL
	 VD7+Z2zRN/G3hbLATaFTZ6u7MLBAxDNbU79VH1DeN14vr3O3cz5NvLy2DvCpamkpVlHZY
	 VdtGVse1bAsU+UI/g2rGGFS+3/DbUPxnVsOtWw6cwc1IxO8AG4H2IClQsaJ4ncuvns0Og
	 VyUUMtbqwLXziMG+vRv1jRFjIj2Vh33rW6PkQ+yU8S/OMvGNG22ZU6DjmIc+ZXzuDLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96E4C1F000D9;
	Sat, 26 Dec 2026 08:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273711;
	bh=Ijmty7DzKnhHQ3pbnCPfMJEpXGaxxJosIILtbnU2kQ0=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=AiYfvOeSdXVqneEx0bOwWYUPCDGjYybq/KjrrmvrvCctNu1BYWk5xo2qspa/UV2We
	 scYbYARgi4bTxHhbluf38N8ZsXXuEkkarV6eZIhxewL3dZtluGOHALakJZ+Ez3BhXh
	 2wYdBb5z7zNxN775NlXxRZFXZN9HGzNKnqu5eiRISeYuHF9a0pWWrhCf8CvqnpsojB
	 pZVxjJA8svECyc/K/NqcvvT7PthztBBo3YnqRtq6QP2VVh03U5otg47VzCKKyVgD5w
	 zog9BapdQazLOSdvIQ2rBbpCMdg8BpyUZXMlUYBhUiW5sJuEYZ1rnhQftItVmVMeBC
	 W6DoXl5MEo65g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ECA3F57B97;
	Sat, 26 Dec 2026 08:28:29 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: boris.brezillon@collabora.com, robh@kernel.org, steven.price@arm.com, 
 adrian.larumbe@collabora.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] drm/panfrost: Init coherency features after hw_features
Date: Sat, 26 Dec 2026 08:28:28 +0000
Message-Id: <20261226082828.74531-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798273708; l=4007;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=/30DnU0izhIMFxKE3lO1OaZzfrIyEAQXZ5Kw/OWDxmU=;
 b=gDfn8KjvwjlP46fFOCkigStrTsygcDIf8bpaVJmsZu5l3Rbe7SL8VcKpufPO//mmoXTzhMqBO
 yN4x0IZNOL5CLlxzVit4+cVAhUewwqX+69IXx/sTV3Rg7WR3G/Q/PIR
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

panfrost_gpu_init_features() checks HW_FEATURE_COHERENCY_REG before
matching the model and filling pfdev->features.hw_features. Since
hw_features is still zeroed, GPU_COHERENCY_FEATURES is never read and
coherency_features always falls back to BIT(COHERENCY_ACE_LITE).

On Bifrost and Valhall this breaks full coherency detection (affecting
selected_coherency and skipping the perfcnt cache flush) and stops the
Mali-G71 quirk in panfrost_gpu_init_quirks() from matching.

Move the coherency setup after bitmap_from_u64().

Fixes: 2396d65d94fc ("drm/panfrost: Expose the selected coherency protocol to the UMD")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found while porting panfrost fixes to an out-of-tree driver (assisted
by Gemini). Apply-checked against drm-misc-next and drm-misc-fixes; not
runtime-tested on a coherent board.

 drivers/gpu/drm/panfrost/panfrost_gpu.c | 40 ++++++++++++-------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.c b/drivers/gpu/drm/panfrost/panfrost_gpu.c
index 6081b27..12e93e9 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gpu.c
+++ b/drivers/gpu/drm/panfrost/panfrost_gpu.c
@@ -267,26 +267,6 @@ static int panfrost_gpu_init_features(struct panfrost_device *pfdev)
 	pfdev->features.thread_max_workgroup_sz = gpu_read(pfdev, GPU_THREAD_MAX_WORKGROUP_SIZE);
 	pfdev->features.thread_max_barrier_sz = gpu_read(pfdev, GPU_THREAD_MAX_BARRIER_SIZE);
 
-	if (panfrost_has_hw_feature(pfdev, HW_FEATURE_COHERENCY_REG))
-		pfdev->features.coherency_features = gpu_read(pfdev, GPU_COHERENCY_FEATURES);
-	else
-		pfdev->features.coherency_features = BIT(COHERENCY_ACE_LITE);
-
-	BUILD_BUG_ON(COHERENCY_ACE_LITE != DRM_PANFROST_GPU_COHERENCY_ACE_LITE);
-	BUILD_BUG_ON(COHERENCY_ACE != DRM_PANFROST_GPU_COHERENCY_ACE);
-	BUILD_BUG_ON(COHERENCY_NONE != DRM_PANFROST_GPU_COHERENCY_NONE);
-
-	if (!pfdev->coherent) {
-		pfdev->features.selected_coherency = COHERENCY_NONE;
-	} else if (pfdev->features.coherency_features & BIT(COHERENCY_ACE)) {
-		pfdev->features.selected_coherency = COHERENCY_ACE;
-	} else if (pfdev->features.coherency_features & BIT(COHERENCY_ACE_LITE)) {
-		pfdev->features.selected_coherency = COHERENCY_ACE_LITE;
-	} else {
-		drm_WARN(&pfdev->base, true, "No known coherency protocol supported");
-		pfdev->features.selected_coherency = COHERENCY_NONE;
-	}
-
 	pfdev->features.afbc_features = gpu_read(pfdev, GPU_AFBC_FEATURES);
 	for (i = 0; i < 4; i++)
 		pfdev->features.texture_features[i] = gpu_read(pfdev, GPU_TEXTURE_FEATURES(i));
@@ -362,6 +342,26 @@ static int panfrost_gpu_init_features(struct panfrost_device *pfdev)
 	bitmap_from_u64(pfdev->features.hw_features, hw_feat);
 	bitmap_from_u64(pfdev->features.hw_issues, hw_issues);
 
+	if (panfrost_has_hw_feature(pfdev, HW_FEATURE_COHERENCY_REG))
+		pfdev->features.coherency_features = gpu_read(pfdev, GPU_COHERENCY_FEATURES);
+	else
+		pfdev->features.coherency_features = BIT(COHERENCY_ACE_LITE);
+
+	BUILD_BUG_ON(COHERENCY_ACE_LITE != DRM_PANFROST_GPU_COHERENCY_ACE_LITE);
+	BUILD_BUG_ON(COHERENCY_ACE != DRM_PANFROST_GPU_COHERENCY_ACE);
+	BUILD_BUG_ON(COHERENCY_NONE != DRM_PANFROST_GPU_COHERENCY_NONE);
+
+	if (!pfdev->coherent) {
+		pfdev->features.selected_coherency = COHERENCY_NONE;
+	} else if (pfdev->features.coherency_features & BIT(COHERENCY_ACE)) {
+		pfdev->features.selected_coherency = COHERENCY_ACE;
+	} else if (pfdev->features.coherency_features & BIT(COHERENCY_ACE_LITE)) {
+		pfdev->features.selected_coherency = COHERENCY_ACE_LITE;
+	} else {
+		drm_WARN(&pfdev->base, true, "No known coherency protocol supported");
+		pfdev->features.selected_coherency = COHERENCY_NONE;
+	}
+
 	dev_info(pfdev->base.dev, "mali-%s id 0x%x major 0x%x minor 0x%x status 0x%x",
 		 name, gpu_id, major, minor, status);
 	dev_info(pfdev->base.dev, "features: %64pb, issues: %64pb",
-- 
2.54.0 (Apple Git-157)



