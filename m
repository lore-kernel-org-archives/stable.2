Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382530;
	b=jYH5tQnM799YDZQX4+6iuJ+wrZtvz3HfXDGOr4KrVPsaZefn3u5KMFoEvxWeXQFHA6k5
	 U5qVkC9EK5SyOYPMX2O9SEUWbypJQfxnYbaaRkgQdJib+SPQQECoa3W48q2E1X11wfTtz
	 xJrnI6oDOZv/0PL+WYn7h4vpMPySZexOga2KJBELROa5z4WGIX+LuSyTHRQBcwapCnvmN
	 3mmmQ++LGGKyWz67dWXBH6Rsv7AuIGNu0ZDeiShA2vMvg+nskcthQ/xGJWaSX8E69TpnM
	 iHRPGcMUwDqpNvdUeaYYHHkSwVyaIc3hs9y2wEMyQ6m/bJcXuym4OV5JQCv9Y/Mw60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=55lKZL85dzG7zt07BCnnTj6UiY5HmgyoEeA8DWxMkgI=;
	b=JJOcBZe5sw256jTo2nGLkuFEmkfZSw2RoyZBlbS0AvESZh1XTF5qQc+r1UJeYa3pBMu5
	 ivmGFc4ikFe8JH4MQVonLiaBzVP7sfSmQ2ko2efTmxEx1n1mjU62EFSlf3iRaCw0ryuZG
	 9c/KefoSwh5vBsYNYn0AvGdYyDg4U3GsiYxGkjbZZnA+s8o3bY4w/0Gvmg6vj580MVf08
	 EXfVMB4hwnjONb2Iv6sJA+jOMnicw+GVDNVTXe7/VIeYzMcXrvihTtVBLzjmgUtghTx6F
	 AtFkQbnxsWoMwmUOVI7vYOpNIq7rcjLd0VZOhHyFodPX4XNCS0OYbABCml5csCqDCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqLAbGW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02E8606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqLAbGW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DA31F01567;
	Wed, 16 Dec 2026 00:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382530;
	bh=55lKZL85dzG7zt07BCnnTj6UiY5HmgyoEeA8DWxMkgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqLAbGW2eznsI0TF2Y1XCH4fRaNyZ4z8tOwTWBR75e8bpmOEuT2FOM4ZxzMNrrvBV
	 db/oSuP4dNpxAG3lXKW62kausufLho0NRq60JgvOC5BeinTB1pU8vTjRWRhRcCiCiw
	 3DAcTUkrGGJ31Im58OLjDVi2sgSMQlm7+AD2iTXvh+a4HmPrT5vrdS4jNTP3qsuvsT
	 DmBRJdQEm4RZVJugpbOEJioJNE2zKOxhHWhmR9+rv5C2i4JWAUAJqBogROlwA4X4HT
	 ryVCPvTJ+QczVdvzGbQeGTo/FfgcGy+Z8td69G4GPp/CPJe1L6ySbZm9NxCNKhKU9t
	 SFXeLtiYGXfBg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yu Zhang <yuz08559@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] thermal: sysfs: take the zone lock in the tzp attribute handlers
Date: Tue, 15 Dec 2026 19:55:28 -0500
Message-ID: <20261216005522.1224160-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216005522.1224160-1-sashal@kernel.org>
References: <2026121526-thinning-grab-3fd4@gregkh>
 <20261216005522.1224160-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/thermal_sysfs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/thermal/thermal_sysfs.c b/drivers/thermal/thermal_sysfs.c
index 47daba943a764..0c2313c794272 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -258,6 +258,8 @@ sustainable_power_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 
+	guard(thermal_zone)(tz);
+
 	if (tz->tzp)
 		return sysfs_emit(buf, "%u\n", tz->tzp->sustainable_power);
 	else
@@ -271,6 +273,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 	u32 sustainable_power;
 
+	guard(thermal_zone)(tz);
+
 	if (!tz->tzp)
 		return -EIO;
 
@@ -289,6 +293,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	{								\
 		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
 									\
+		guard(thermal_zone)(tz);				\
+									\
 		if (!tz->tzp)						\
 			return -EIO;					\
 									\
@@ -302,6 +308,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
 		s32 value;						\
 									\
+		guard(thermal_zone)(tz);				\
+									\
 		if (!tz->tzp)						\
 			return -EIO;					\
 									\
-- 
2.53.0

