Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786619;
	b=FOMuY9/JrcSl5qk4cpkFMHSeJNLIKblPrzwHCHPggJSJJk6DVOwOoKtptuLTLB01Na8V
	 SvE3nYWEO3PvPl+FfgyurvtA+cqYz4HZSMixO2F1Xq9eOfcAV/CbbPdC/b0CRvRY5sUAR
	 23vqLHP4rke7UdNmskZN9j6q8ZlPCSwBzQbcHcolKLplrDsxJ0JR3nUUgsoMGPfDDpnIG
	 pQv7KJBCU+EjhRMQtA6QeLRqoDembOaM4siJ8PXzKt+7ASOpyYHarWtkVBnTbhrCFRQ/d
	 VhKI+Dkt5GPKGvrjrq9dLNF3SnQFB0+ypOQA/F/oxcBTG8OEv2ghcIzYvjd3RWoH5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786619;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FrHFMlC4b7AdSZj7fKBu4fM3/iRi3/PJFgqVJKLy0To=;
	b=YehxF/ciWGP0E0k1/Rfpk5/8Z3eHkosu6FihrfQF1E48aLqiquSTfjotdkuWhKVfF6Cj
	 RdX/U65OuGf8kUsWmO3gVY53IN1NHS4ht8iPAph0fCEUIF9Gpswnpycx/m4k7ZUgjAVjq
	 MJr7wuS0xamUgONXVpN3BOxPWiturfdww95cOJ99DfeJ0CWGPBYG54m9+ISkLnMgYVEGB
	 KS4F/VJhDNJjvUNxfmUsLCMBCoTqHB1PjSi0Fyp5yOEJhFKRjvVAr6TvRt3uR2ERo+xFX
	 hzBVnOk18Cn5KmCM8yMiqQkyFA//O+YNpTcm0udpNddH8eDPpRXW+o1/FDKnDYPIBGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="C1f3u2/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28652606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C1f3u2/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4411F000D9;
	Sun, 20 Dec 2026 17:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786619;
	bh=FrHFMlC4b7AdSZj7fKBu4fM3/iRi3/PJFgqVJKLy0To=;
	h=Subject:To:Cc:From:Date;
	b=C1f3u2/R9/5/C8nFNP15oC89G6Amj65HWq1XPImsY37ePDsSGRYCDylllm6+2gNJx
	 6gE9ICpUHrVgl6kCXQz06xhOGdu11NbaPN+roc4/X3C4A0ygWyVgCsa7hyeTkMXLKt
	 XSHYUvKIPOONjw77XoemC3zBIU/+w0dIP5KRzV8E=
Subject: FAILED: patch "[PATCH] drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is" failed to apply to 6.1-stable tree
To: Prike.Liang@amd.com,tzimmermann@suse.de,ville.syrjala@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:06:25 +0100
Message-ID: <2026122025-obsessed-lunchtime-a918@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ae39eae1ee001c33057fd07bd3b6cea232073f31
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122025-obsessed-lunchtime-a918@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 

