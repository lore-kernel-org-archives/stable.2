Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383162;
	b=O6vzP7nqVYgIF41FT6fib1wlf5+BV0RAPblAIz7HppY5iIWbnfUbiyAYs/m9Zu3iqgQh
	 VzEf93l+Xe+UDg/VJZxg3ab5jVY4MMIeCSw2amIeaT8BduoGDV6e6z0Pi2ycbn+aISYXz
	 gW0ftqL0EcfCnFh2Y1vsyhUl3OF1kUyH5/MLRIq0nIJkSa5eg1r67XR/SIrKM/fXCoON8
	 rBpajtkvl4RzQUkWi/AOmGqD4WNv66YZp3ijVkLiH1sGNfLZ5Vx7B4HV4D7QBg5AHK6dH
	 Ii0off56dGKK1/zAXHPRFLTCH0c/GewYiYxPM8Re4KEKxWAEK43MJLSd8zyekbSMrlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MYk2mGA2KjZ/k88E8QN5bX64dJjWXBloEK+Wv1wqYA4=;
	b=Ti82rVeBgz9Ov5vbMwj1Jx3eeyWc9j93AnNImWwu+UU+P3z+VfmCS3ovek1LMDLJE/2y
	 jJUs1mx/hPXMANkBXVZVf250SMYm62Y8vPJQ5e1C8ypCAt+tXbCbtAfP3gUX6DIPNBPrY
	 haEnu0jNqgcsL5rnUIqfOe9N0U8Le9OjEWWzzHYCyN6HvU06/QIF/p+LVFauKl6UMHzea
	 bFrv+FWRfJ0kCkua2Xb896hiYV4jg/dw6xeNUpUSd1W0haDfwhKKbOVIuPFgbEZyH7Lse
	 z+dsDF/ts0kBi0Qipe3KtXGYBOvHJ8lLHfq0CTLrCvZU31T3wAEDrd079LHFx9lP9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GewEuxW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74031606A687
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GewEuxW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813B91F0156B;
	Wed, 16 Dec 2026 01:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383162;
	bh=MYk2mGA2KjZ/k88E8QN5bX64dJjWXBloEK+Wv1wqYA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GewEuxW1twF/6QVT9lu6vkQrMGYXX+EylrF9NCNR9Vqe+xayC8WE8j2J/m5A/viKA
	 ufPybAuI9pvwRF1FNT0o3Mmbwvzwbys+e9XGzMeVtZ+ochxcm41UlBcupMem3Jerrp
	 W2qyyR9UfzU0VcsjVaWS9A3kx14Z1eHsx9n1rqzQ9fqRhy3r9dGp3HW0P0TL0AzUfA
	 4qMsZ+gwBOBKfo6lEYozJ07yKJWVgOW1Mgot+OShHU7P5/lzusaX1yKhJq4008sqPR
	 rnghqckjQ9Hp+YhLv7BmsVNS7t7yQITWWgyXiA/lDXBLSdjZbGJa3ZSx7yKTLSgqQ7
	 fgS7m6cWrU/uQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yu Zhang <yuz08559@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] thermal: sysfs: take the zone lock in the tzp attribute handlers
Date: Tue, 15 Dec 2026 20:06:00 -0500
Message-ID: <20261216010537.1268247-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121529-wafer-jackal-59e9@gregkh>
References: <2026121529-wafer-jackal-59e9@gregkh>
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

From: Yu Zhang <yuz08559@gmail.com>

[ Upstream commit 52424a7805a05286743a5e9cb2dfe6548480b4af ]

The thermal zone parameter (tz->tzp) sysfs attributes - sustainable_power,
k_po, k_pu, k_i, k_d, integral_cutoff, slope and offset - dereference
tz->tzp without holding the zone lock:

	if (!tz->tzp)
		return -EIO;
	...
	tz->tzp->name = value;

For a zone registered without thermal zone parameters (tzp == NULL at
registration - the thermal testing zones, ACPI thermal and every driver
using thermal_zone_device_register_with_trips(..., NULL, ...)),
power_allocator_bind() allocates tz->tzp and power_allocator_unbind()
frees it and sets it back to NULL, both under the zone lock:

	tz->tzp = kzalloc(sizeof(*tz->tzp), GFP_KERNEL);
	...
	params->allocated_tzp = true;
	/* unbind */
	if (params->allocated_tzp) {
		kfree(tz->tzp);
		tz->tzp = NULL;
	}

bind/unbind run from policy_store() -> thermal_zone_device_set_policy()
under the zone lock when the governor is switched to or away from
power_allocator.  The tzp attribute handlers take no lock, so a read or
write of one of these files racing a governor switch dereferences a
freed tz->tzp or a NULL pointer.  The read side (0644) is reachable by
an unprivileged user.

KASAN, one test thermal zone, one loop switching the policy between
power_allocator and step_wise and one loop writing k_pu, panics in
seconds:

  BUG: KASAN: slab-use-after-free in k_pu_store+0xd7/0x130
  Write of size 4 at addr ffff8880064e5c94 by task init
   k_pu_store+0xd7/0x130
   dev_attr_store+0x46/0x70
   sysfs_kf_write+0xed/0x110
   kernfs_fop_write_iter+0x29f/0x380
   vfs_write+0x5df/0x950
   ksys_write+0xfd/0x1e0
  Allocated by task:
   power_allocator_bind+0x51a/0x600
   thermal_set_governor+0x86/0x170
   thermal_zone_device_set_policy+0x58/0xb0
  Freed by task:
   power_allocator_unbind+0xad/0xd0
   thermal_set_governor+0x57/0x170
   thermal_zone_device_set_policy+0x58/0xb0

Take the zone lock in the tzp attribute handlers, as mode_show() and
weight_store() already do ("Don't race with governors using the
'weight' value").  The governor already reads these fields under the
zone lock, so this also serialises the PID constant updates against a
running power_allocator.

Fixes: f5cbb182586e ("thermal: power_allocator: don't require tzp to be present for the thermal zone")
Cc: stable@vger.kernel.org
Signed-off-by: Yu Zhang <yuz08559@gmail.com>
Link: https://patch.msgid.link/20261113045502.68053-1-yuz08559@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
[ sashal: replaced guard(thermal_zone)(tz) with guard(mutex)(&tz->lock) ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/thermal_sysfs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/thermal/thermal_sysfs.c b/drivers/thermal/thermal_sysfs.c
index 0dea605faadbc..f8db18336de21 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -306,6 +306,8 @@ sustainable_power_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 
+	guard(mutex)(&tz->lock);
+
 	if (tz->tzp)
 		return sprintf(buf, "%u\n", tz->tzp->sustainable_power);
 	else
@@ -319,6 +321,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 	u32 sustainable_power;
 
+	guard(mutex)(&tz->lock);
+
 	if (!tz->tzp)
 		return -EIO;
 
@@ -337,6 +341,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	{								\
 	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
 									\
+	guard(mutex)(&tz->lock);					\
+									\
 	if (tz->tzp)							\
 		return sprintf(buf, "%d\n", tz->tzp->name);		\
 	else								\
@@ -350,6 +356,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
 		s32 value;						\
 									\
+		guard(mutex)(&tz->lock);				\
+									\
 		if (!tz->tzp)						\
 			return -EIO;					\
 									\
-- 
2.53.0

