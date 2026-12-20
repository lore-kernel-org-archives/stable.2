Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786614;
	b=kbWGn85AciysByVWRCVFqVMK/2Ei/engwSK76KwCgTolnzcKtL6r+BlY7XLYTvDuwzwI
	 2aH9qTO8DeU5qDa39zlE82YkuPXd41bM1dnRVG6byWvY9rmN46VdoHb8peQlVpcAlS2NW
	 1sc5xR2fupUumR5rZlKZQkiVXdua7tOnNHdGH0JUMYtX/gVM1BXIumQ4gHrSVaFuZoccz
	 UjpA05NiZUWRSQCdvhx6tp/jLviuxfRpw8Xz65ygY2S0gXQ0cMHZ1BNrVDDB/jK7p1VFz
	 syHgfUqOSr1PwCWlLl/sUAREVqlfxq8NwknVy+2/gPXVBpmLaY3dQOhBCR18A3lyyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786614;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m+TsNB/hrX8Uex31f+pDDrNj02KeDrdOy9dVotnLqvo=;
	b=yrA1i4ZT2uapP+LtUWxpXiBqawUXfXbyOoSt4j0uaUG88kYDbdPrBXMMJ1GCuXGgft7g
	 6qL37Z07GM6KRWD71CRZH5YalcpJQuR4rMiKOEsTufw1IZxqbocwsCGyklOU/1EyZ7r4s
	 sLgSfNupxyXiHcvACb+TA+XNIhIniQireQ2XD+WASrdI6pVuMMoE3pIp6LYtk+3zw1hsX
	 GEUM2ljtcwT45sqdQXZdrcCAaCZY8yNBAmqfWS/hK8hLJ+Vg+D9kwrsa/ImS/8RdtwRfg
	 WGx3XV7VQtoxF+xMt++CyaYntNo/hyRUaG5v5K0Zc/QHo8ZKfB2YGQQSZFjgZbM7v/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTFCVvR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC06606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTFCVvR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327A51F000D9;
	Sun, 20 Dec 2026 17:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786613;
	bh=m+TsNB/hrX8Uex31f+pDDrNj02KeDrdOy9dVotnLqvo=;
	h=Subject:To:Cc:From:Date;
	b=oTFCVvR+ypCK10CRE9eDkKxyNLAhHW0PPfwFRgROisddWGYOwx+vbBdae1ylUQaeU
	 Qc57W9BZ2XXdWPBGMA/XKZAcYI4nfYJmnKcYnU4QGI1vil2vr0/GQBsC59CaLYgeRk
	 F3iZCKPZKKpm8cGUXCu0e0W3+UHAOqWWmbVNnKJI=
Subject: FAILED: patch "[PATCH] drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is" failed to apply to 6.18-stable tree
To: Prike.Liang@amd.com,tzimmermann@suse.de,ville.syrjala@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:06:23 +0100
Message-ID: <2026122022-quicken-grieving-1bbe@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x ae39eae1ee001c33057fd07bd3b6cea232073f31
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122022-quicken-grieving-1bbe@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ae39eae1ee001c33057fd07bd3b6cea232073f31 Mon Sep 17 00:00:00 2001
From: Prike Liang <Prike.Liang@amd.com>
Date: Wed, 11 Nov 2026 10:46:33 +0800
Subject: [PATCH] drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is
 turned off
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drm_crtc_vblank_off() turns off the vblank interrupt even while someone
holds a vblank reference and waits for a vblank. It then wakes up the
vblank wait queue. DRM_IOCTL_WAIT_VBLANK stops waiting at this point,
because its wait condition also checks whether vblank is still enabled.

drm_crtc_wait_one_vblank() only checks whether the vblank count has
changed. Once vblank is off, the count doesn't change, so the woken
waiter sleeps again until the wait times out after one second and warns
"vblank wait timed out". This happens, for example, when the fbdev
damage worker or FBIO_WAITFORVSYNC waits for a vblank while the driver
turns the CRTC off for suspend or a GPU reset.

Make drm_crtc_wait_one_vblank() also stop waiting when vblank is turned
off, and return -EINVAL if no vblank passed, the same error that
drm_vblank_get() returns when vblank is off. The wait condition is
checked before going to sleep, so this also covers vblank being turned
off between drm_vblank_get() and the wait. Waits that see a vblank or
time out behave as before.

The two cases differ in that drm_crtc_wait_one_vblank() warns "vblank
not available" if drm_vblank_get() fails, but doesn't warn if
drm_crtc_vblank_off() ends the wait. That is intentional: it's a
failure to call the function while vblank is off, but a waiter, such as
the fbdev damage worker, can't keep the CRTC from being turned off
meanwhile. The error only tells the caller that no more vblanks are
coming.

Link: https://lore.kernel.org/r/20261119082424.554841-1-Prike.Liang@amd.com
Fixes: e8450f51a4b3 ("drm/irq: Implement a generic vblank_wait function")
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Assisted-by: Copilot:claude-opus-5.5
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
(cherry picked from commit e858ef4ccce94bc1a766efe7a5f7c352e2a0fd9a)
Cc: stable@vger.kernel.org # v7.3

diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
index c26464ca4a12..a3544e6b913a 100644
--- a/drivers/gpu/drm/drm_vblank.c
+++ b/drivers/gpu/drm/drm_vblank.c
@@ -1303,7 +1303,9 @@ EXPORT_SYMBOL(drm_crtc_vblank_put);
  *
  * This waits for one vblank to pass on @crtc, using the irq driver interfaces.
  * It is a failure to call this when the vblank irq for @crtc is disabled, e.g.
- * due to lack of driver support or because the crtc is off.
+ * due to lack of driver support or because the crtc is off. The wait terminates
+ * early with an error if drm_crtc_vblank_off() disables the vblank irq before
+ * a vblank passes.
  *
  * Returns: 0 on success, negative error on failures.
  */
@@ -1323,14 +1325,22 @@ int drm_crtc_wait_one_vblank(struct drm_crtc *crtc)
 	last = drm_vblank_count(dev, pipe);
 
 	ret = wait_event_timeout(vblank->queue,
-				 last != drm_vblank_count(dev, pipe),
+				 last != drm_vblank_count(dev, pipe) ||
+				 !READ_ONCE(vblank->enabled),
 				 msecs_to_jiffies(1000));
 
 	drm_WARN(dev, ret == 0, "vblank wait timed out on crtc %i\n", pipe);
 
+	if (!ret)
+		ret = -ETIMEDOUT;
+	else if (last == drm_vblank_count(dev, pipe))
+		ret = -EINVAL; /* drm_crtc_vblank_off() ended the wait */
+	else
+		ret = 0;
+
 	drm_vblank_put(dev, pipe);
 
-	return ret ? 0 : -ETIMEDOUT;
+	return ret;
 }
 EXPORT_SYMBOL(drm_crtc_wait_one_vblank);
 

