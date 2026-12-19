Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712545;
	b=o0FoEzV06Rrwob1l1JfoRP4noMqqMuP2aKodv9AcnwKUzOpszFTtoK6OU/B43p8t2nd3
	 AFCHt7Npgv2UYx5QzCEPgz5PYyUnGCc9uSjTQKcF6K6hM7RvDtOevKK2M4JTi01yOkvqV
	 Gzfw965K2KQKHKlnrMNGwJpuWLMLjVcTxyP6qF74xonr5V9UW4YxWrRnr00PCfoANTMX0
	 LQO7bns+KEPS9DncjD/lt9/dSCIpB1egWFEju/ejSgqEkqrSas1/3iwv4YJ5IxMUEtwnR
	 IDHH5RHdwQDMkz2hRjQER8EQx/Yh4mhVN2zsyaNREKuOBHEJBjOWFeDB3KGbuQboR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jlDGfMR/SO/2+uOU4K4nNFHa+XxaYRoVvGOsvZdilmI=;
	b=IwyR0rCbLpXNzRFbKnc9jcLsX0lLsVvZrt9V3qs6NzZqlzM2r/s1zvW4vFF+sENgFZnk
	 iirLtF6ODArrPhQDsU8xcGTyQsQOUr4bkzld/uUl81HC+Z7yeUJgfgH1dwDSxJKxOMg4k
	 K7YGFWG0AlQAGMhB/kczXfGwjtCcsdxBNua84pNiev7SyLft2d8+ihleIkaVnh/6OEVw8
	 0H/41kPXGo9a3VBa3lQsx+2faZt8H+OsSWPCdXevPnyKBH8I0YGc4TQbpZMdOYBBacpfZ
	 1OhAXgJUs+L5X1cIjgIsMaDyomIvhpK/ZHt+DBsby0tHRjYz6gJdfvTSuufdrKGh09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMJJmBs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81391606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMJJmBs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9345D1F000D9;
	Sat, 19 Dec 2026 20:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712545;
	bh=jlDGfMR/SO/2+uOU4K4nNFHa+XxaYRoVvGOsvZdilmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iMJJmBs17j+slG5JmPIvDtOUU3yT3gzFgTp1W07vPVEvUjDkmnBP7zhj7Z7wyDbIN
	 fcTnUcT1KQKv2iIC3/h6YQIyOsDDqx5kUQniNyXwclQ0/dM1F2C2BWqPSHkKSadkj4
	 ocKgAO/kLuEJmM9MSBJbI8f3A1Am355mubHfSQd/zk/i7kbBlUPoryLyFWOh0NP9yi
	 Rb7J34Ss+P+lPJ0553C0wl+EI2hN73Wz68OAN0sLRB2Mr13CET5hdM7zdlkT0kG8kN
	 hbKEXpCA0zMttmnTg2W5ulFYmwOl+JK1UdwaUeOOqrJ71reBSft3gXVanN/a3w+NQc
	 6ziRL3zSXHYDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Sat, 19 Dec 2026 15:35:43 -0500
Message-ID: <20261219203529.2004892-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121955-unwitting-starlet-4876@gregkh>
References: <2026121955-unwitting-starlet-4876@gregkh>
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

