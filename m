Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710760;
	b=UCqQKGDTDD2UA8VpyhQTbmJt0UamR10gzgyEAq+NOqdqi9YXy08SBjN+s/NDUbZY8Tts
	 2Nzi3ismK3Oc7KNMzFQMDpJbtT9xEuwwrdwImUEBn+RO4WTdUKpZFbtYq0gvXfSEwOUG5
	 iKmNzmDdN2FcmkzHkET9AW9gnrkGv/xMNoVR0W0gxq8G0kH2jueMY24FNoBir/fPkhgmt
	 G5QHV/Ob3f6vMZMdkj6VYVtXGITK7xV6VTGgYV3+5gG/JVtpAyycBJscfLiIZM/eoJp5N
	 5fOKGbGWlSQmiyZourqnhnsYBkds4ZVQgLHH/5L42yAOQsofxq5Fp22Vy4PP71PpnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PY8al4JWn6FSeuyLcccN7Z3kbOtL7wWtsbDX9p4d1Ho=;
	b=n8CEnVXfBmpF5G3zpndEFnJkbODvYBF5GL1atG4MIMD1/RgedAC5Alb7LfTiPPrQ/4AA
	 kQp5NzkxaAY5eqR4HmT+Q4Ikbl6/LP6k+9r51WJotqt1DOrYLK7NVnmb+AC58JwvFNx2Y
	 UOAXkYDflv9O2Qt5qNR/HJi3u7OCZDp4f7IlkYDmkDO298SPMrX7dMB1mqsfHNk9WaY5C
	 hpPR3I9wxFzMRA1j/DDjgdmbuAwc2tksSYjbTUjccBc7Jj0Cf/jz47VwEFFHRjWgb4tFz
	 yCVVPOZY/fekNdIbD8Suemlb1IERkzbCttymVZ8iuD8PoTd0lGa8UIDUhBdR1gf0zaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgeNITL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD20606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgeNITL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3601F000D9;
	Sat, 19 Dec 2026 20:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710759;
	bh=PY8al4JWn6FSeuyLcccN7Z3kbOtL7wWtsbDX9p4d1Ho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NgeNITL7g+2R2RRwlEAn3bl5iEvwp0TeOiXwfcyYUkH9BscMxHBUDXqqtXSu2eb64
	 gzIIvkaWmgGb1IASLc9t196lAN/BkotIBjtAi7RjlhcwYkS3K+k8kCYH6pGB0ZSRHV
	 McSLe2nzYEvforG5MiDsRzTBPHghABD2eYEb+RBLp33KSriWVvZV3BN4k/sgoTWmSe
	 RZSPppH856+PxqQGggoACYo44NUhMjBlqs/H9ImctMM5f2DTUdDeb/18UcLMsZPoMZ
	 Jplj1840PyH9NPjGbXSkr3c6QTeRs+VlotYnY+qbWJkxcNYxQDeZGXEJiSYAlhUgd3
	 ZpAWzTt5Hnxug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Sat, 19 Dec 2026 15:05:58 -0500
Message-ID: <20261219200545.1789394-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121954-delirium-carnation-4051@gregkh>
References: <2026121954-delirium-carnation-4051@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[ Upstream commit cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc ]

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
[ sashal: Retained devm_thermal_of_cooling_device_register() instead of devm_thermal_of_child_cooling_device_register(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/aspeed-pwm-tacho.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 4c62487336db0..13a0d90fa93ae 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,14 +841,14 @@ static int aspeed_create_pwm_cooling(struct device *dev,
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_cooling_device_register(dev, child,
 					cdev->name, cdev, &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;
-- 
2.53.0

