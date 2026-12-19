Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713780;
	b=K971STKzf5YhdJSKslew9tiBbhrIC5iZRrxGZGrsL3x5592tziqMDNpMBdM7bOjVpchV
	 WacjMmQ3B3su6ZbIVbB4D+6NWxWxytKz//fuJFko/JDbpWcgPniNisOd6d2y0rUxfZO4f
	 KQUt2fs06/Y490Vn9xWfebIyS+MK+S7xWzBbsF9vJbsXidZihIr2HqS7wGMWhQcbYvmj0
	 gpaPFu8xfbpdDCQXsTA8OHaHbhEkAKDpziBAbj5MtGvydlhTorqCqp1vPTSsDj5akBFdb
	 +0FMCAaP8wRddfuZwCUgWsRmSX6YEP9wHPLv+NzJckyauAus/uUSSkNEhQuonhnjQpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E/VwwEOrtH3m2yL7/JF1N+73V8VnUOS7d8BCH/LXDo8=;
	b=30ztwOuXZi8pb0YHPPYXMVcrkcQn9jrQuwdJEb4t/P+xHij6SODrfjLvO38IrNMAcMMO
	 zER+hyeDVXAzKpDcfeWptZJDubBAY39uzpIxy7HPKGWHTOFkiNZ71gI2lp54ouZKJcQNR
	 a0gwm6Z1EfXz8TLakXBU4DuLC/I+Svno4fyjhZ7VMYc09O7rbr7Z/K6az85+4ls3o2kiv
	 eFiAN1Qc5xVVwjX4xgYWrgiDiObrSHNt/rza+SO+LwOzJp0+TNa7IaybfJ3KCYiTIK7Ce
	 VAzm0V7rqrOkuCMb5l7BE3nm3KNQ71vtL0Izh/ZC5LBib3bTsUL/3H1u+2sfUOQYD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REKTidEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AB9606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REKTidEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12A71F000D9;
	Sat, 19 Dec 2026 20:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713779;
	bh=E/VwwEOrtH3m2yL7/JF1N+73V8VnUOS7d8BCH/LXDo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=REKTidEsPlSJujc07uq1YWBIxCjtvE7j9D+/twI/TdxUTdqPS/TJwbT/VWj7IQYQD
	 8B93lgjDNQFvWD2vLuDL6sviDeqNyMZZsoJXcSsadSCsqwhyuOxa+TFcZRpeDUkk2r
	 Q1kN+kysywoZ6iFONDIAvNBeimV0b8b8JBRsFJ8/lBVn5uqHTkyh4y/KbMxrfpOtYP
	 dBkXepNA22U/Kll3SMVpjz//Mkc5lSwM/24Bo34D8HrQNlhN3t/Yau5YUxHGyfuA2V
	 BsIUzEWXesvpEycTCkOMcTSi+ptcWRtjDLzFY6ixmK+57lR66yXFHzxZ9lnxWCMLqF
	 1RSCylW1xaLQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Sat, 19 Dec 2026 15:56:17 -0500
Message-ID: <20261219205605.2137572-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121958-knapsack-preachy-efb0@gregkh>
References: <2026121958-knapsack-preachy-efb0@gregkh>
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
index 3b314ce8dc956..e32560ba928d5 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -832,14 +832,14 @@ static int aspeed_create_pwm_cooling(struct device *dev,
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

