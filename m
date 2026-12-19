Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688347;
	b=h7/PGrzluTgtkPM2AjQ2+iKneoYJeqslg5KIz1uPlmyoLBdy2zfv9Y6amD3LjkuxNE2M
	 Jn8nlOGp/Bz+S7IL5osxa0b0PGCM248ZLBaVvJpsqGoA4dNiQjwfHixEgMgl2koH5nnaK
	 vYH6jQCjYv7JWyAb83EiOATq6Gy+nKpzQYVkfGrHEgIEOD4W3kfMxUwraRqD07LCrepH1
	 M3SKI2IP+usv3S7FCEqN6Tuhdm7NMKoYre9YXDFDZ1As4W5/HpwLK0IlQX2+84fs5zG6I
	 pdfK0PCqRv3Mr0IHg5I0/KLYCJfIS+FEwmwp5UxY/5yOU6ageKbtSD3nLptuHLVAh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688347;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ht4umRdn07xXuof7SbsL1Fyzkymyc4xqYnKKMvy9hsc=;
	b=yD9XkSitbpJWfYW1wO2uAUL7Gjum24T7l3trjDyHfOipfd1avqvVhtVyLBOi4qdbgyMR
	 hGl++nXJ11ybhtmNTPXQfpEYQxqRGkVX+8Wh/vMtEFsII7PWsFF8OQ/2xXmiIiDKfXW48
	 dZKcqpds+/wZ32WrBoPA7gX8mHf5juc/uPxv2mysu+CiYzTx+ClZrYQwT4/bnUViKVvnq
	 y7szRgjW8EDlr8tM0IHRT3ob2n/LuCGuePYsmnoyK2kZf+nN5cmnKPr9bWeatB2cEJnvU
	 sg1Qym4WSeTxElhEpDVla9vFaGa6DbsBAaORt5T359xlBO24elYalCAFCjCLB5iDfxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aS5PC2dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2878606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aS5PC2dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4281F000D9;
	Sat, 19 Dec 2026 13:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688346;
	bh=Ht4umRdn07xXuof7SbsL1Fyzkymyc4xqYnKKMvy9hsc=;
	h=Subject:To:Cc:From:Date;
	b=aS5PC2dcHNwuAb5Bwl8jHPwJpzk1YAMnylRPxNYjuE9Onpf8CoTt7K9QGr02QTQEg
	 K5ZQt0rQIBvlXP0BI5L8EDHBZmhnD1DcPlGqC5aY5BrRCBe5Y9+DqeAaumkZVyLxQv
	 HO+zwwTFtbopLOfZfgamNAYH13+V0CGcFXnQ+WTw=
Subject: FAILED: patch "[PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before" failed to apply to 6.18-stable tree
To: yuanfuxie@stu.pku.edu.cn,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:37:54 +0100
Message-ID: <2026121954-delirium-carnation-4051@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121954-delirium-carnation-4051@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

