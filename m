Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848815;
	b=Q07YHgK9johL5QlK8SbUc4o5PRKP2phprMNJmmvaok7aZAY1r3HsR9CqyFWBFFIn7143
	 QgyYlwgT1RCFzjS8wb2S2K0i92W4V5lfWOVcd3nk9bgPZaFdlVNiruuggcyv8FZKbDHa5
	 X4yw2i0My+QbtVTkxX0LTyzbkcf9Qg6f//PhO7epXJwdWssYOiAlDZTaIvDXOHjFX0aOV
	 ty6GE3jxY+vlw6cEEV01SJFdJN5o0MEAMVH4dMehd295IJHTJdTbYqxo34syUd10/4agF
	 deOK7XgTae6YWfZOI62uw8FC2X4Dh47UWei6yDi1BxuCUEH/1DdQfU+fNDYLgJi3BHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848815;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=xdH5lgU7uwrUIwyVHQ/KsSiaqbvjTvMnfWgOCt8sksc=;
	b=TMNCao0IZmYLlQzuWimCZetB3MsG4KATyGWu/gYLZ0AILkCQCLu05T+QwlUmlxSWKYbA
	 /OgachHt8JzREAf+wsoN96CNBN2TenZBx1RekSE3a5q3JlffvrNG7B4jI6/JtTT4l5Hcx
	 6WBbON7Z32HaCK3OXdT/0mD94h0VQHR/CUQC9CHfKoQHt/tNkSokTdqVldNL9sETC6elr
	 PK8ZVMU4IJFd1f9hQ/RGTqeeruJJBLsZY27oqW9/HTpB0dgm3CfL2VQBklwNTDHIWTvKD
	 2gLTf3NtG72t/mlUjoCSyB0RjT+AZj6Xv0kDPOGv3PxGCroLj6pFoTkueJhMhhhv1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=L3dXqT6t;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F54606A33A;
	Wed,  9 Dec 2026 20:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F54606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=L3dXqT6t
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c000:c46b:42a7:e360:499f])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7058b3d5f;
	Thu, 10 Dec 2026 04:40:09 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] drm/meson: encoder_dsi: assign priv before drm_bridge_add()
Message-Id: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
Date: Thu, 10 Dec 2026 04:39:59 +0800
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: dri-devel@lists.freedesktop.org,
 linux-amlogic@lists.infradead.org,
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25c88f68703a1kunm3ed79bd95d2ca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQhofVhpCQ0gfGUMeHRhNHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0tBGE9NGUFPSRpMQR5ITUtBT0
	JCHVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=L3dXqT6tRIwxk0/LUrYf1Zr9171mTZm5rvM18GUXyT1NCalTOdr0De/zJYkCFU2UxdL33dd38RZMX4gth4ItOt11yo0DkTwXEGU9VBm1/K1GlbfEd2izNZqBaGrwdX89x0zufXNgnZ5p/cc/Y0hDIDrE2FwaCdhgrHxsGLG7SH0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=xdH5lgU7uwrUIwyVHQ/KsSiaqbvjTvMnfWgOCt8sksc=;
	h=date:mime-version:subject:message-id:from;

meson_encoder_dsi_probe() publishes the DSI bridge before storing the
driver private data: drm_bridge_add() runs at
drivers/gpu/drm/meson/meson_encoder_dsi.c:135 and the assignment
"meson_encoder_dsi->priv =3D priv" follows at :137.  The bridge comes
from devm_drm_bridge_alloc(), which zero-initializes the whole
container, so ->priv is NULL until the assignment.

drm_bridge_add() links the bridge into the global bridge_list and
releases bridge_lock before it returns, so from that point a concurrent
of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
meson_encoder_dsi_atomic_disable() loads ->priv and then writes
priv->io_base + _REG(ENCL_VIDEO_EN) with no check in between; an
atomic_disable() that runs while ->priv is still NULL reads
NULL + 16 (offsetof(struct meson_drm, io_base)) and the calling task
dies in the oops.

A v7.3 KASAN kernel with the unmodified driver, with a test module
looking the bridge up from another CPU and calling atomic_disable()
inside the window held open by a kretprobe for 1000 ms:

 BUG: KASAN: null-ptr-deref in =
meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
 Read of size 8 at addr 0000000000000010 by task repro/80
 CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
  b85_kicker_thread+0xfa/0x130 [b85_kick]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

No in-tree caller reaches this bridge inside the window: the
atomic_* callbacks only become reachable through drm_dev_register(),
which runs later in the same probe.  The window itself is two
statements of probe time; the report above was produced by an
out-of-tree, root-loadable test module that looks the bridge up and
calls atomic_disable() directly, with a kretprobe widening the window
for testing.

Assign ->priv before drm_bridge_add() so that the bridge is only
published once its private pointer is set.

Fixes: 42dcf15f901c ("drm/meson: add DSI encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the meson modules built from the unmodified v7.3 sources and bound to
stub platform devices (no Meson hardware in the guest): a test module
looked the bridge up with of_drm_find_and_get_bridge() from another CPU
and called .atomic_disable inside the window held open by a kretprobe
for 1000 ms after drm_bridge_add(), producing the report above in 3/3
runs.  With this patch applied, the same flow gave no report in 1/1
run and the callback returned normally.  checkpatch --strict is clean.
The probe order is the same on master b83b037f934e, where this patch
applies.

A reproducer is available privately on request.

 drivers/gpu/drm/meson/meson_encoder_dsi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_encoder_dsi.c =
b/drivers/gpu/drm/meson/meson_encoder_dsi.c
index 912cd676bbe2..6c6c6194bf03 100644
--- a/drivers/gpu/drm/meson/meson_encoder_dsi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_dsi.c
@@ -132,10 +132,10 @@ int meson_encoder_dsi_probe(struct meson_drm =
*priv)
 	meson_encoder_dsi->bridge.of_node =3D priv->dev->of_node;
 	meson_encoder_dsi->bridge.type =3D DRM_MODE_CONNECTOR_DSI;
=20
-	drm_bridge_add(&meson_encoder_dsi->bridge);
-
 	meson_encoder_dsi->priv =3D priv;
=20
+	drm_bridge_add(&meson_encoder_dsi->bridge);
+
 	/* Encoder */
 	ret =3D drm_encoder_init(priv->drm, &meson_encoder_dsi->encoder,
 			       &meson_encoder_dsi_funcs, =
DRM_MODE_ENCODER_DSI,

