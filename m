Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715659;
	b=Bq78irlIhIAKQFZz3yqjDaoD9kOuxTvSjZTlqBlJvR7JSKwMoTh2IZjM0yf/XD2lb2/C
	 DG3RVkUA+QevIDBXyjmY0Yh2cMXJSnr4CBK7MKCKOaZXZhBCHKCyNd5gQY5UmNP2oe7nE
	 fBFoFa3DDJq8X+Ptypu0lhtNLCz+lm8nSlJNnJsduWeLF3AIVJFfGKW2lQWzGVngIyv87
	 oqUu+SG/A4h86TZo13k2gh6edmO8uuglZcTrpBYhdRvmlES/ZhH2uMi8Dh7m9+6E7Oy47
	 k+nTDYe1GF0GPvWR35jfWmZIxecXNFBEWC5He0p+BpzrdmYCcZtYbbGr59jXMmvb7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F/fUuFwn+QWWfwsU3QtlfIF3BzKkzJnvZSIOH7TuDwA=;
	b=qYFe6JNlDdkAC6WB3g5WIHgZssTnPpbPIvJOKOEFvYBW2LNqTanr4dhLqXlOQsffAboE
	 ejuLuggBGzqOnvBVa8SKbfSLqpM/AzE03xz5JlDj0KXR277hFbfra5umFG+7XU63qSBNO
	 wsUDFs41EGi1AnN+ytVua097xx81AOAQtREZDdDDegylakP5gfmRTddvA4Kt1ET1AXyTs
	 aZfAVmJb7ISsoEf7i9tUr8xUu4dct4jz7ZfK2rH1KF3V30zuAHLWPMbMfxNVbZwA7LzJ3
	 /0nEtbY1bzrPL1l8eUFV6f5E3Jd25jNbCxxQ+Q+0GtsjwjgmRO7HnYT7W9N3xDFA0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIsdMCDW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A35606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIsdMCDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D7E1F000D9;
	Sat, 19 Dec 2026 21:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715658;
	bh=F/fUuFwn+QWWfwsU3QtlfIF3BzKkzJnvZSIOH7TuDwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YIsdMCDWns7w/P4Lp6J7XrlIi9DHhKmOO3b4H+1tBlgVjpMOfLGecR4HVGp/JyfOE
	 BC/SEaMmBRMFsVl5swonmcmBRZNtrQ1lalbOTdGoZish5yBePKR+LBXV+0rKFS8uT2
	 WmTwtU/hUiCrzM0reicm3SofKEpVcrkvd3wJm1GUzvpdZB7IwIuHrhlULBS/uKuHyh
	 5SxKDcE2uHEPkm+qjhag6gl/e7r+0c5Oxz07q8vLGBOKRWgAiEhibvnvISsegpU3Je
	 TRMlG/rICUJQ13dXzHWucNz0NDKZI6LrUjAp06KIZJqwLlufV+yyI8lcVXRThPikWO
	 Jf1Ozxgr4vStA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Sat, 19 Dec 2026 16:27:37 -0500
Message-ID: <20261219212726.2298949-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121904-emblem-subarctic-4fc9@gregkh>
References: <2026121904-emblem-subarctic-4fc9@gregkh>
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
[ sashal: Adjusted context to match the existing devm_thermal_of_cooling_device_register() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/aspeed-pwm-tacho.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 133453938e9ad..b09f79543495c 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -833,14 +833,14 @@ static int aspeed_create_pwm_cooling(struct device *dev,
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

