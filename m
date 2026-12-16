Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797388399;
	b=Ew17cwcELaKshtnlm8UpM5Zum39EGyXDD2VZRPCOm/tOxMF9XYRlsljeTMJP8uvWtUfr
	 B8QICZrLox47EtNLNjZP5VsLGzNA8sUdGlcNS0vcRzRw3fGvA8VLpKiMu8ShKgs6Oxy63
	 oU0Q2tOWIJrZxSB02BNEst7lo9uk+jH0avnx0Gc+EDa7fqCCJf+jXUGi73Bg7fp9va1Eg
	 GNZvaDI9UGs6wiW2NPpB5iTsgOOQ0zaS3gJL5+fy4JxUlF2qCV8a3eNyogXMxie6MSS5S
	 mTRpKJFuqoJk6mMoFzUPUrsLHfJbR4aKF0rqyFMjoC3hdOnMydKcJo8j/bJ8o3TdbVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388399;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D5n4UEe2UgHJKTCwnlMGmo/zZyxt9Z0jp0N1ve3AiL0=;
	b=D3B4EY1PXiWKYmN8mNAF08inn7b2/4zTh8L5njcD2k3ajm6m7Fgt9IAScFqCDGKv2+T2
	 AkQwu63ke0PZvJVnWLyoq89QVXHr1yPI7zLgaYUp6Y6Jh296XK+IxHoh4YyeJnHHPEkrW
	 JpZk0nZxNxnP4pLIH4s670MlDyi6s8d/AnYgOs85kKgeRYl/E6mBwQnKUIw6AaCTn6agV
	 /8cRcm3CHYTVet0sjoDG9f5KiDTg+qXp0W7xXHmLcUvCxYfIYrVlfFb4vgLrfvazdKRnw
	 6aVsQAlbpV6bxUe8lPrJWpahvY1NHDnRZB+elx2zWiYd5MHs+zebzVq++O/Wyhpf+DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKZCl9EJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D147606A698;
	Wed, 16 Dec 2026 02:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKZCl9EJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797388399;
	b=XycOCTFlXSKHoi4vC/uNXOixvPOPz9mJm31qzZ1+S3xi8umkeHQF29tEalsimM6e5FRy
	 dif6Escc4OmdnaEEMJHlJkEG7QSIHAAi8zaWZGXNpa5szZL5W6f2PBxLqKhtWM1T9qWwA
	 FBkxd/wk8t/YWo1sQNIvW4kdZkeKjACWCzheQ+OrRJzmtVznOJFt2SoQxnHt82h8KiQ4r
	 azlUgiv54rCNJj0A+qZzW3PKz2+Pz34swzgnYFlaBBwr3m70OD7HnnYx9FKLs+D4uUQZk
	 3Bzj/pzTii+t4g+HKXOOFGfSQ8IaFqCKojVriAz439I9YnTPfYIkHvSibQ88rgVwrMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797388399;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D5n4UEe2UgHJKTCwnlMGmo/zZyxt9Z0jp0N1ve3AiL0=;
	b=z6q8xoK+DFPt/LeasWcOGQaQVrwD844vgbdLWuJJaSmvnMbVAN/cHMgVdZoCMYi838fn
	 gkal4zf1Ym+jNyu++mMFGImHoSfFpblEesPIIwbNwnMZbD+WonnhGVbJKxp/HyOv0+Uos
	 W+pkpvNlCwU4Hh/Ct7LwrxwbNqhoRUJ+ZOtEOsXwSGtvGbs8ihyu3qk6p8793Gm7cFcHG
	 HURxeHIgFeqYhB62NUu8CvkJboBXVEK/x8Yrft/uRgCErJO6IK9/ijLjJOsexsfSjmy74
	 1vuXPz7Velem13xVdlBkB9c3BE6RDaegRsBKf0xik/5yb63rdghMTTYnqkUyeVzMefA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E6781F00936;
	Wed, 16 Dec 2026 02:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388399;
	bh=D5n4UEe2UgHJKTCwnlMGmo/zZyxt9Z0jp0N1ve3AiL0=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=hKZCl9EJ1CP1wah4emPCVLzy/9OqCr/ZWwgeM740l5taHreJPoFuZLbXTonOa0jHB
	 uhlJwAfwoZ8+pdRjr7Lpc8iNQbvx6CtqTDJqtUoIlVRuQpOD4+znvgGBzHNckAkKf6
	 eJzbQk7cKe0VYtoutMpwiokX1uyiZZTrk1DEk5MvXQ4fU9/gpzgn/uaNfNNHpnvNaq
	 Eij4Su9T4TVlk4rcm9liiICPsn9kXUjPKiTUmAGSctUnKfobqQogknQ7ef8m7UxcR+
	 4tiWlHzEKeDu1NmhA+G+GySQQH23PWtqOv5xKSDebuQLrjc3uk2KZ437ZRKKY7iy40
	 bPYDzXVWRFE1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20AE15443F;
	Wed, 16 Dec 2026 02:33:18 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] media: vivid: stop CEC bus kthread before unregistering
 CEC adapters
Date: Wed, 16 Dec 2026 10:33:16 +0800
Message-ID: <20261216023316.511-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797388396; l=3278;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=didJTiJ1dQFYYDzeXjLg4Uiorev1AdE6vTzq8ePGLpw=;
 b=2KiNvFBmvl15Zf+JmJDdTaPG49wGeEhXC97KugTYOiUTZ0uB1MtNKPb58nX9KOTmB5GJo3Ojj
 9gc018Ds+PgAySNDXLuS5ERFYotswwhdHnbQ+wRxSXl7/PvLvrlGjlJ
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In vivid_remove() and the vivid_create_instance() error path,
cec_unregister_adapter() is called for dev->cec_rx_adap and
dev->cec_tx_adap[j] before kthread_stop(dev->kthread_cec).

When no userspace file descriptors are open on the CEC devices,
cec_unregister_adapter() drops the last reference to the adapter device
and immediately frees struct cec_adapter via cec_delete_adapter(). If
vivid_cec_bus_thread() is currently simulating a transfer on the bus, it
wakes up from usleep_range() and calls cec_transmit_attempt_done() and
cec_received_msg() on the already-freed struct cec_adapter:

  BUG: KASAN: slab-use-after-free in cec_transmit_done_ts+0xdbf/0x1330
  Read of size 1 at addr ffff88800cefc739 by task vivid_cec-vivid/77
  Call Trace:
   cec_transmit_done_ts+0xdbf/0x1330
   cec_transmit_attempt_done_ts+0x8f/0xd0
   vivid_cec_bus_thread+0x7e6/0x12c0
  Freed by task 174:
   kfree+0x303/0x530
   device_release+0xc8/0x240
   kobject_put+0x14d/0x280
   vivid_remove+0x546/0x8b0

Furthermore, when multiple vivid instances are present (n_devs > 1), one
instance's vivid_cec_bus_thread() can deliver messages to another
instance's cec_tx_adap via vivid_ctrl_hdmi_to_output_instance[].

Stop dev->kthread_cec across all vivid instances in vivid_remove() before
unregistering any CEC adapters, and likewise stop dev->kthread_cec before
cec_unregister_adapter() in vivid_create_instance()'s error path.

Fixes: c6c709ee55ec ("media: vivid: add signal-free time for cec message xfer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/media/test-drivers/vivid/vivid-core.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/media/test-drivers/vivid/vivid-core.c b/drivers/media/test-drivers/vivid/vivid-core.c
index c042d92..bc35071 100644
--- a/drivers/media/test-drivers/vivid/vivid-core.c
+++ b/drivers/media/test-drivers/vivid/vivid-core.c
@@ -2062,11 +2062,13 @@ unreg_dev:
 	vb2_video_unregister_device(&dev->vbi_cap_dev);
 	vb2_video_unregister_device(&dev->vid_out_dev);
 	vb2_video_unregister_device(&dev->vid_cap_dev);
+	if (dev->kthread_cec) {
+		kthread_stop(dev->kthread_cec);
+		dev->kthread_cec = NULL;
+	}
 	cec_unregister_adapter(dev->cec_rx_adap);
 	for (i = 0; i < MAX_HDMI_OUTPUTS; i++)
 		cec_unregister_adapter(dev->cec_tx_adap[i]);
-	if (dev->kthread_cec)
-		kthread_stop(dev->kthread_cec);
 free_dev:
 	v4l2_device_put(&dev->v4l2_dev);
 	return ret;
@@ -2154,6 +2156,16 @@ static void vivid_remove(struct platform_device *pdev)
 	struct vivid_dev *dev;
 	unsigned int i, j;
 
+	for (i = 0; i < n_devs; i++) {
+		dev = vivid_devs[i];
+		if (!dev)
+			continue;
+		if (dev->kthread_cec) {
+			kthread_stop(dev->kthread_cec);
+			dev->kthread_cec = NULL;
+		}
+	}
+
 	for (i = 0; i < n_devs; i++) {
 		dev = vivid_devs[i];
 		if (!dev)
@@ -2220,8 +2232,6 @@ static void vivid_remove(struct platform_device *pdev)
 		cec_unregister_adapter(dev->cec_rx_adap);
 		for (j = 0; j < MAX_HDMI_OUTPUTS; j++)
 			cec_unregister_adapter(dev->cec_tx_adap[j]);
-		if (dev->kthread_cec)
-			kthread_stop(dev->kthread_cec);
 		v4l2_device_put(&dev->v4l2_dev);
 		vivid_devs[i] = NULL;
 	}
-- 
2.43.0



