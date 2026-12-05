Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796533829;
	b=QepUg5N0BKGikeATY/KpBS6yNthP2leyQUZ2QASyBUAyRKW1khEQafSUB4dMlJ+EM7ii
	 uMB5jbbUgzGd1WOlm3vL5pHFu6R6MKZroVDmqpALj3cMZDCKM/ckvGVQlEoOIb/RhqvEg
	 SyA0y/r1YUPzsT1aO9asZK0e0t3hIh4PUlMV0zsxiFaUHK5QaO8LTzYHyP1HI7tjG/fnb
	 Sm2UnIHNGuFraaNKU/QXdETU24mLBz9xRT9/Pf2uZe1TDo5wr+z0SAPScM7VF0R0wzxTr
	 r9smR+5VuNS5GZu8cUqaAzQmZbD+6o6GMqI5tJ1vCZ30jR7zGi6WoAczAovp7M2c1XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EyNwRBrQvphFw7jEC3Lgip1XIf3oDcDUx/WU51zbBXg=;
	b=OUvnuabnOUyQbDyPYP0j1S1g5T7VektnptM3jhSDfqFhjCs4VSVF5SPczOEPXIOyvdpE
	 CpBS3A7/ESMuA+2Ufo6a2geJfI0nmq28/i5w9oiZQ/ZeClGxdrUZUmZ/MDewrD+UX6g/Y
	 D2NjNJ7LbdsSgxt3cqO4oKqAWe3CWaaJoh9E2qEzHoJRhEjo/WDuM7IPCZ5tBLDVV2CD5
	 57LN2aUq75kQJnBznTegIQ71+/wCeNpiKAMLrk/ar1O96kL12lmX7PFt/+WIG01rij6dr
	 EXjZPCH6HSLcv0nqoBybPz4ewrQm9Zd9nnTkZP+WWBex4bZjhCcGIswaVbZcJR835Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAXZKsm7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15355606A31F;
	Sun,  6 Dec 2026 05:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAXZKsm7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796533828;
	b=KZW0tHEpJDHZ2pCEXPzZLCN1a2ItuPQhbnWVpVivdYPzUaEdBaTz5wFfTmpZ4HfKfF8y
	 caOL8HE/cVEvIcDB7Yi9ptPV4XeE+BqsYzUXwhBXoygSS1AVnwqqsf1R8ihl+D6fDqC3q
	 umcnEZylRX8CI7a9QgP9aJrscZ8vCRHZeczUFBzzhMrhIcEiR8DHqzfZaibwO1Vepbwst
	 1K/w8o4fD/Bg5ePDzAVqfDI/9cx0GRhfUAS81QHQyFU18puoEHZTCW9GEcY12dMKCJ5jg
	 Jx7XO0JFKPKvtObfOF9ZQakdZA5MdjnykV62Pn62fa+VTU6wBroIuX0A3soQKfhUz+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796533828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EyNwRBrQvphFw7jEC3Lgip1XIf3oDcDUx/WU51zbBXg=;
	b=xHoMUfPBiLLyO/zRRHCpV7rdxxBJDwtU4onVobm1ui1qQlA+2dQ0uuhWI9b8xl2gQOeN
	 yCZWh8Gzmexhoieff4NG3fdI08MZrpnSDgkrfFT+bobf25a6Ohp2/q4UXFclwoVD3/dw7
	 5NQ39ScChFqCsonK3aHZf4HZlL4ArCOX+R/c6Sj+SazoR7qvLUW+fHl/uMWm0CUSD8KHC
	 Ga3wrgfGNICGYSL5rra2F4/E0yHf+99ew5FpNCFZQgWEy/jwhd5BptDXG/y4P9DwdMXyv
	 8DPNqfig/Azl3ep9IvK0gmGTndd8P7fmSeOoHUud9ffI+AAPAqpDBslNI9/bBDEUfMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20D181F0092B;
	Sun,  6 Dec 2026 05:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533828;
	bh=EyNwRBrQvphFw7jEC3Lgip1XIf3oDcDUx/WU51zbBXg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lAXZKsm7y8q5TR9OQqCwsBcu1Wf/SlOl9ZgPZ2EdMCHbJ92SdfMR303+st305tMlb
	 ZDfXSbjmVvsjhHCAxRY8KVKTLBg4WHU4XEMJJlhfHCUzv2HU4qtJB0pjEN6ViPkulc
	 SdhXAvv3/qj/0xVf5FpMO32DDrP1fJqYD3WDDljgbKW3wJV1bLxSaGjoV6AeOGKoFe
	 E6GJKmyIuJlG/wqfl0iiJkYEDUw0L9ft+GdOA6hwfbdt9btSpyfrgAXDVDbV4DQ/3t
	 1aR8c78dmyOSb+NhkfJ+RoVa6H1X1G7xXcbqFrKPbfqAOLpM6A2qOJhrXf54f3FWUa
	 1+LFiGUniZLcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7448D505F7;
	Sun,  6 Dec 2026 05:10:27 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sat, 05 Dec 2026 19:02:05 +0100
Subject: [PATCH] drm/nouveau: fix NULL pointer dereference in
 nouveau_abi16_ioctl_get_zcull_info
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
Message-Id: <20261205-drm-misc-next-v1-1-c650fab79cf9@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SjVq4ilhoOxiJkg4iEXdXL
 N/i/wuEIpNAnV0Q6WDhJSQUeQZu7MJAyD4ZtNJVoZVBH2ecWRwGOjc01tveqtKUvoPUrJF6Pr9
 f0/6W3U7ktncC9/0AniX2RXEAAAA=
X-Change-ID: 20261205-drm-misc-next-5bdbfb0454da
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Mel Henning <mhenning@darkrefraction.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796493743; l=1409;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=oEyV1chq+Lvx4mCrPalE+GjP4u/bq0bP27nUiJjFlfA=;
 b=LJuamRgbxlyK/UwnqNYWrJ24pjC9jw4Dk9kunkldaQ8fvqWab3NRjZX1d/1OYNw8STzRsdiK7
 0DwBArx7SXgBr/FieLRVkJVYjnKTTiIGWy9e/B6PWAdJAecjE1+5HM3
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Reply-To: jakub_ludera@tuta.io
Content-Transfer-Encoding: 7bit

From: Jakub Ludera <jakub_ludera@tuta.io>

When the Graphics (GR) engine fails to initialize (for example, when
the required signed firmware blobs are unavailable), nvxx_gr(drm)
returns NULL. Calling DRM_IOCTL_NOUVEAU_GET_ZCULL_INFO from userspace
then dereferences a NULL pointer when checking gr->has_zcull_info.

Check that gr is non-NULL before dereferencing it so the ioctl cleanly
returns -ENOTTY instead of triggering a kernel Oops.

Fixes: 196b2b95fec4 ("drm/nouveau: Add DRM_IOCTL_NOUVEAU_GET_ZCULL_INFO")
Cc: stable@vger.kernel.org
Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..2bd5fe874e3b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -340,7 +340,7 @@ nouveau_abi16_ioctl_get_zcull_info(ABI16_IOCTL_ARGS)
 	struct nvkm_gr *gr = nvxx_gr(drm);
 	struct drm_nouveau_get_zcull_info *out = data;
 
-	if (gr->has_zcull_info) {
+	if (gr && gr->has_zcull_info) {
 		const struct nvkm_gr_zcull_info *i = &gr->zcull_info;
 
 		out->width_align_pixels = i->width_align_pixels;

---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261205-drm-misc-next-5bdbfb0454da

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


