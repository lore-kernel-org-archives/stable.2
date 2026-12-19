Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688359;
	b=3e9Til2Z8WiI92WGmgsFC+5zRPnrMoeQeW3oR70znY7oSaQf1HcVh2Cv7oVqbFpZRq0z
	 JSnXF6Ul3/PVPSNmmzJnBEJoLcQlRdiLLFWIERoXB8Pv5W3sNcDdEBue+crInsSw6ABWm
	 yxuplsjWtsta1McocTHcs8+qQffcTgPF7Aq2yVV0V9GMoZXy+avifI+Va+kf3XgW4pKs/
	 DSwdtFCha8azVFeVrhUw+eOTPbWc/7nT0oswyw316cF+sGC8jOwE1qeN0JN8P6lzcc+gJ
	 rIqZgHvTZ8zJXexeZqDlwqFUeDopzc/uMhZg2fs2KwC2XRmk/L7ijANGAYI07V+yLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688359;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xa1Gh5DLT9pFV09p0iLyucXGaK0irDiu3wM2VGdBfDM=;
	b=0WSYhomDkGWpv4RhQOBFkRo7RJdOzq97Y7NWFyykxnW2FJiA2OY/exQMQVRZrcbFbFIK
	 LBy8ESaVGoW2gaR5BpRg36U/NsJj8ORy1a/x8gxhiO3E3acgs0PL2VptlOS4lU5m0waqB
	 3axi1D4mNB1jhVrMDEuOF6cxNOl1wvdbcp/XojPM+Z92y8gL9eObDUIb4J8wPyAqjo87a
	 glPdgsl7rFq6QMdSFdgdPR6ubIPT2bn0Q2NMlsi6SlpKnlP/RHXjQZAuLeDp1pVQB32WO
	 l12KXlv+uGbUi6NWMsxBfpVhdTvG4QUovuDb8D873NCZkrmz0fdYkAKG6ABWTsq+Uvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BPRzyz18;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27BE606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BPRzyz18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BA51F000D9;
	Sat, 19 Dec 2026 13:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688359;
	bh=xa1Gh5DLT9pFV09p0iLyucXGaK0irDiu3wM2VGdBfDM=;
	h=Subject:To:Cc:From:Date;
	b=BPRzyz18SIhgBoiVdr05rbJ0ATrx23gWun7LtH6PNBXpVtSt3DXBDE6C/73LQIfhL
	 YQT8NvTryeMrDp8yaoiBS7ju6VaKcI1IsgS+squTSy9RlvGPjCZqIaJtk2ps2zQ1rD
	 1xmZv7EeOVlztAwHrWTFIa5fJ1RoM1yUdiMbSLZU=
Subject: FAILED: patch "[PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before" failed to apply to 6.6-stable tree
To: yuanfuxie@stu.pku.edu.cn,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:37:58 +0100
Message-ID: <2026121958-knapsack-preachy-efb0@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121958-knapsack-preachy-efb0@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc Mon Sep 17 00:00:00 2001
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 12:19:15 +0800
Subject: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before
 publishing

aspeed_create_pwm_cooling() publishes the cooling device to the thermal
core with devm_thermal_of_child_cooling_device_register() before assigning
cdev->priv and cdev->pwm_port.  The registration reaches
thermal_cooling_device_add() and completes device_add(), so
/sys/class/thermal/cooling_deviceN/cur_state becomes writable while
cdev->priv is still NULL: cdev is a zeroed devm allocation
(devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
dereferences cdev->priv to store the fan control value and crashes:

  BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
  Write of size 1 at addr 000000000000004e by task sh/81

  Call Trace:
   aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
   cur_state_store+0xe1/0x140
   kernfs_fop_write_iter+0x1f3/0x2b0
   vfs_write+0x5fd/0x7d0
   ksys_write+0xc9/0x160

The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
uninitialized priv pointer.

Move the two assignments ahead of the registration call.  They depend
only on the function arguments, not on the registration result, and no
failure path between them needs to undo them, so this only removes the
window without changing any other behavior.

Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Link: https://patch.msgid.link/20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 9e64b3d5a787..4b3ccab0cd87 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,15 +841,15 @@ static int aspeed_create_pwm_cooling(struct device *dev,
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_child_cooling_device_register(dev, child,
 								    cdev->name, cdev,
 								    &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;

