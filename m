Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739471;
	b=Bq7rNcEiP63h08ZBrjh/C9Prico6cWLc/I6em1ugKNBmt5fGW2SE+rYFgR69AdosxRSO
	 PE8FV7iZmfbpauqDyaSBJXZ9K5RFS2TPw54uUlGfDwssTN2MiWWe4DyhMCPgZJhVxeT6g
	 lxSqRIIoVGRUi8FuUMRALAXkKEdz7fLMqbT25kr56hvU6f1kDWpHDIPqeidC8ozEPrfob
	 wz38fnDIBpjzatyNkYl5J7RzMHR8heNeJdsThSAONLRzLHByPE1/88tYNDRK80uiyPbo9
	 1rQ09ra4TJyV7lAW3iUazHw8+3WjcFN7Q1zQXoqfrNLj/XMFQHB5uLdi69Fbukt9Jqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739471;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GqlmeOiaeIjUEZEaOB2KatqrD75JKI5P2k8NqswrUo=;
	b=ygFTjIL8CIsuk5BN58ltZ0GwcsJ2DTxTJ4Gf5AvWsDsF6Wi7+UoTSaUSk6WL4x1kQ1I8
	 DuVecTlYrrj+WlT0nXf6abZtuRW+QXbS9+IQfMF1qTU/TbahZ7Nwo0x5H5RRuoHa9gozw
	 sBggLdfKtzMQGC0hHg30V0XCpIww8pgU5avocpX1L9UxAjQjvj6xVM+vPbNP0yZzifd2y
	 dTWyiIrrOTcsDz9WZQAatQSXzyBPU+t8puu6SZb8SyS0tlLQpjL/ZpqXEc6YZ5gt/hYKO
	 mdmVvFxJQjuK4XZ/ZCFUnC4YVhVQMYfm8Ep0aU7WL4tu1BHL1+GB44Vsc7WC/0Iis7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX2xlJMu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA29606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX2xlJMu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796739471;
	b=v4qBanakezsDYJ3oLID5MK65Sdhwp7DSgYPx5gknq3SmOGoQx99k8NKL8oEdND3jsjNg
	 CA9sWFpSv+ifVGnHRKS7elAaEPLNrjtm7ahCAb73x4qF8/B8pj93qUAFkL90zESqq9pWz
	 QPE62KGTtS9yRGPPe/9bd7NCsRNBGStxP+tmEjVwxdkXcbLPQgOU7csNgDG6ISDhIIpAH
	 FLmbu3R0sQfrjqJsrGl4EeWU+lqB/6BoAt6Al8c6duQ+vBHzuCG5IILGdvD2YihmTL/pr
	 jFqL7WluHZbY+O1hwv+GYAcm8aCBMTjpu4Zimg1WM8Susywjlq5OG1pm3+HjnjfVY5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796739471;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GqlmeOiaeIjUEZEaOB2KatqrD75JKI5P2k8NqswrUo=;
	b=gVqvwKn6HtD8URQ2jk6lcPEjhmnYjGMIBJCQNtWD3lcO8JyQV0BySc3dsyFOzakBreIu
	 hDfXEqR862k3Nnubme6vsdVtdcu5HHSCaxKS4CsOs9HpBf1bU+AO+jC1soJFasznhroed
	 NcQwllpv4BQCwA42lFu4+oFa9iwxYTsQyow5X96ACd7t5ae/axKPnt6Qowesv5OyOenSC
	 fpYMu72raR9hED0GXUVJ7FhX04BpRO0XuyiDz6y8elo9NYg8JH2O3LX3SeEdoRWyQxf1+
	 MF37NBqnCV1ZpsvvSX55dIx+cyJrsIiI1TobvRf6i1XjvmQRk5QsSw5+AlId5qO4szQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 568FF1F00A10;
	Tue,  8 Dec 2026 14:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739471;
	bh=8GqlmeOiaeIjUEZEaOB2KatqrD75JKI5P2k8NqswrUo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bX2xlJMuVugRzrPMsvcZlP0wVdLfgi47k0iUKcesO0mylJz3/23vsO0DQ6RMDNoCs
	 7IeNkQOcEA4KCXd5OC3ftCdbqyfG+eby2Pv2ExC+M2o/Z++gPEgf810mhyPV/VhjkV
	 91YbvqnxJfix4gEN98Wh/bjrQaDA9ACXjISeZV7pNEcQi2ae7wunaekMjzbDDP1UqG
	 GdcCS0H+4maHi4vGSg2Q5RCI7DH8/7XnsRIoQdyLm3jiCaaC+WZvuT+YZ0Y80ARlma
	 eOu4qgPBzB9LMbGpG0JcJPzvBhl7GeBTseeg5dmTBDAPdUsNByroZmyJNSxd/oc1rL
	 HkU5wXopG6Zag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C86E45137B;
	Tue,  8 Dec 2026 14:17:49 +0000 (UTC)
From: Enrico D'Alberton via B4 Relay <devnull+enridalberton.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:16:43 +0100
Subject: [PATCH] drm/nouveau/acr: bounds-check WPR patching and handle
 errors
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
Message-Id: <20261208-fix-acr-wpr-patch-bounds-v1-1-a089c99b189a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSwqEMAwA0KuErA20UWToVYZZ1DZqNrWk4wfEu
 w/MO8C7sYmpNAxwo8mhTbeCAXwHmNZYFiHNGADZ8ejZvWjWi2IyOqtRjd+00rTtJTfqh+w4Js9
 DL9gBVpNZr3/9/jzPDz/pXuZqAAAA
X-Change-ID: 20261208-fix-acr-wpr-patch-bounds-34d02ac1243e
To: Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Enrico D'Alberton <enridalberton@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796739469; l=7379;
 i=enridalberton@gmail.com; s=20261208; h=from:subject:message-id;
 bh=S14lzhT2vVeNl6Z3UvIl9kHz7fTjPSrtVLHehoe3VYo=;
 b=/jkf4XFGn2kgSy6AI/LHxg3oVlTX/AvZdvykcVaEEqpOmRZmtwtLJZKTPFARAG9ENfYU0j44v
 bFgA81Fu2z4C1gFuYl2y8uKGfgz7NYNQIrf5FAgFnVZO06JIWPh/w8x
X-Developer-Key: i=enridalberton@gmail.com; a=ed25519;
 pk=d9YPbtf5e3pEE+UmJG3AC0ESPFIsJ9WlbFkJSYKS9dQ=
X-Endpoint-Received: by B4 Relay for enridalberton@gmail.com/20261208 with
 auth_id=1798
X-Original-From: Enrico D'Alberton <enridalberton@gmail.com>
Reply-To: enridalberton@gmail.com
Content-Transfer-Encoding: 7bit

From: Enrico D'Alberton <enridalberton@gmail.com>

In gm200_acr_wpr_patch(), gp102_acr_wpr_patch(), and ga102_acr_wpr_patch(),
the WPR header loop reads sequentially from acr->wpr until it encounters
FALCON_ID_INVALID without checking against nvkm_memory_size(acr->wpr).
Similarly, hdr.lsb_offset is passed to nvkm_robj() without bounds checking.

When VRAM/WPR is uninitialized or corrupted (e.g. fb: 0 MiB with reads
returning 0), the loop walks past the end of acr->wpr and the mapped
BAR2 region, triggering an out-of-bounds MMIO read and a kernel page
fault Oops in ioread32() during gp102_acr_wpr_patch().

Bound both WPR header iteration and LSB header reads to
nvkm_memory_size(acr->wpr), returning -EINVAL on overflow, and check the
return values of wpr_build() and wpr_patch() in nvkm_acr_oneinit() so
it cleanly calls nvkm_done(acr->wpr) and aborts on failure.

Fixes: 22dcda45a3d1 ("drm/nouveau/acr: implement new subdev to replace "secure boot"")
Cc: stable@vger.kernel.org
Signed-off-by: Enrico D'Alberton <enridalberton@gmail.com>
---
Discovered on an NVIDIA GP108 (GeForce MX150, Xiaomi TM1701) when
2139cb633d48 ("drm/nouveau/devinit/gf100-: try to avoid double-running
vbios scripts") left VRAM uninitialized (fb: 0 MiB GDDR5) prior to
bf57105b00e3, causing gp102_acr_wpr_patch() to walk past the end of
acr->wpr and trigger a kernel page fault Oops in ioread32().

Testing:
- Compile-tested and boot-tested on v7.4-rc5 on the same NVIDIA GP108
  hardware (fb: 2048 MiB GDDR5, nouveau initialized cleanly).
- Overflow bounds checks across gm200/gp102/ga102 and the error handling
  path in nvkm_acr_oneinit() are verified by inspection.
- scripts/checkpatch.pl: 0 errors, 0 warnings.
---
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/base.c  | 15 ++++++++++++---
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/ga102.c | 18 +++++++++++++++---
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gm200.c | 15 ++++++++++++---
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c | 15 ++++++++++++---
 4 files changed, 51 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/base.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/base.c
index 7fd967a2554f..efff0627717f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/base.c
@@ -301,9 +301,18 @@ nvkm_acr_oneinit(struct nvkm_subdev *subdev)
 	if (acr->wpr_fw && !acr->wpr_comp)
 		nvkm_wobj(acr->wpr, 0, acr->wpr_fw->data, acr->wpr_fw->size);
 
-	if (!acr->wpr_fw || acr->wpr_comp)
-		acr->func->wpr_build(acr, rtos);
-	acr->func->wpr_patch(acr, (s64)acr->wpr_start - acr->wpr_prev);
+	if (!acr->wpr_fw || acr->wpr_comp) {
+		ret = acr->func->wpr_build(acr, rtos);
+		if (ret) {
+			nvkm_done(acr->wpr);
+			return ret;
+		}
+	}
+	ret = acr->func->wpr_patch(acr, (s64)acr->wpr_start - acr->wpr_prev);
+	if (ret) {
+		nvkm_done(acr->wpr);
+		return ret;
+	}
 
 	if (acr->wpr_fw && acr->wpr_comp) {
 		nvkm_kmap(acr->wpr);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/ga102.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/ga102.c
index a9f0090b2310..f10ee8420c9c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/ga102.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/ga102.c
@@ -30,20 +30,31 @@ ga102_acr_wpr_patch(struct nvkm_acr *acr, s64 adjust)
 	struct wpr_header_v2 hdr;
 	struct lsb_header_v2 *lsb;
 	struct nvkm_acr_lsfw *lsfw;
+	u64 size = nvkm_memory_size(acr->wpr);
 	u32 offset = 0;
 
 	lsb = kvmalloc_obj(*lsb);
 	if (!lsb)
 		return -ENOMEM;
 
-	do {
+	while ((u64)offset + sizeof(hdr) <= size) {
 		nvkm_robj(acr->wpr, offset, &hdr, sizeof(hdr));
 		wpr_header_v2_dump(&acr->subdev, &hdr);
+		if (hdr.wpr.falcon_id == WPR_HEADER_V1_FALCON_ID_INVALID) {
+			kvfree(lsb);
+			return 0;
+		}
 
 		list_for_each_entry(lsfw, &acr->lsfw, head) {
 			if (lsfw->id != hdr.wpr.falcon_id)
 				continue;
 
+			if ((u64)hdr.wpr.lsb_offset + sizeof(*lsb) > size) {
+				nvkm_error(&acr->subdev, "LSB header out of bounds\n");
+				kvfree(lsb);
+				return -EINVAL;
+			}
+
 			nvkm_robj(acr->wpr, hdr.wpr.lsb_offset, lsb, sizeof(*lsb));
 			lsb_header_v2_dump(&acr->subdev, lsb);
 
@@ -52,10 +63,11 @@ ga102_acr_wpr_patch(struct nvkm_acr *acr, s64 adjust)
 		}
 
 		offset += sizeof(hdr);
-	} while (hdr.wpr.falcon_id != WPR_HEADER_V1_FALCON_ID_INVALID);
+	}
 
 	kvfree(lsb);
-	return 0;
+	nvkm_error(&acr->subdev, "WPR header missing terminator\n");
+	return -EINVAL;
 }
 
 static int
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gm200.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gm200.c
index fd78965d841f..43eba659627f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gm200.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gm200.c
@@ -68,16 +68,24 @@ gm200_acr_wpr_patch(struct nvkm_acr *acr, s64 adjust)
 	struct wpr_header hdr;
 	struct lsb_header lsb;
 	struct nvkm_acr_lsf *lsfw;
+	u64 size = nvkm_memory_size(acr->wpr);
 	u32 offset = 0;
 
-	do {
+	while ((u64)offset + sizeof(hdr) <= size) {
 		nvkm_robj(acr->wpr, offset, &hdr, sizeof(hdr));
 		wpr_header_dump(subdev, &hdr);
+		if (hdr.falcon_id == WPR_HEADER_V0_FALCON_ID_INVALID)
+			return 0;
 
 		list_for_each_entry(lsfw, &acr->lsfw, head) {
 			if (lsfw->id != hdr.falcon_id)
 				continue;
 
+			if ((u64)hdr.lsb_offset + sizeof(lsb) > size) {
+				nvkm_error(subdev, "LSB header out of bounds\n");
+				return -EINVAL;
+			}
+
 			nvkm_robj(acr->wpr, hdr.lsb_offset, &lsb, sizeof(lsb));
 			lsb_header_dump(subdev, &lsb);
 
@@ -85,9 +93,10 @@ gm200_acr_wpr_patch(struct nvkm_acr *acr, s64 adjust)
 			break;
 		}
 		offset += sizeof(hdr);
-	} while (hdr.falcon_id != WPR_HEADER_V0_FALCON_ID_INVALID);
+	}
 
-	return 0;
+	nvkm_error(subdev, "WPR header missing terminator\n");
+	return -EINVAL;
 }
 
 void
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c
index 084f28449e52..3b272821d9de 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c
@@ -35,16 +35,24 @@ gp102_acr_wpr_patch(struct nvkm_acr *acr, s64 adjust)
 	struct wpr_header_v1 hdr;
 	struct lsb_header_v1 lsb;
 	struct nvkm_acr_lsfw *lsfw;
+	u64 size = nvkm_memory_size(acr->wpr);
 	u32 offset = 0;
 
-	do {
+	while ((u64)offset + sizeof(hdr) <= size) {
 		nvkm_robj(acr->wpr, offset, &hdr, sizeof(hdr));
 		wpr_header_v1_dump(&acr->subdev, &hdr);
+		if (hdr.falcon_id == WPR_HEADER_V1_FALCON_ID_INVALID)
+			return 0;
 
 		list_for_each_entry(lsfw, &acr->lsfw, head) {
 			if (lsfw->id != hdr.falcon_id)
 				continue;
 
+			if ((u64)hdr.lsb_offset + sizeof(lsb) > size) {
+				nvkm_error(&acr->subdev, "LSB header out of bounds\n");
+				return -EINVAL;
+			}
+
 			nvkm_robj(acr->wpr, hdr.lsb_offset, &lsb, sizeof(lsb));
 			lsb_header_v1_dump(&acr->subdev, &lsb);
 
@@ -53,9 +61,10 @@ gp102_acr_wpr_patch(struct nvkm_acr *acr, s64 adjust)
 		}
 
 		offset += sizeof(hdr);
-	} while (hdr.falcon_id != WPR_HEADER_V1_FALCON_ID_INVALID);
+	}
 
-	return 0;
+	nvkm_error(&acr->subdev, "WPR header missing terminator\n");
+	return -EINVAL;
 }
 
 int

---
base-commit: c3500c5ef648855b0063e763d3847688fe68711d
change-id: 20261208-fix-acr-wpr-patch-bounds-34d02ac1243e

Best regards,
-- 
Enrico D'Alberton <enridalberton@gmail.com>


