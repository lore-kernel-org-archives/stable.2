Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382790;
	b=3EBD+cPB7v3TO2MQmUxGXJuZeWwS9UIqsoPABmFnfE93nN/r6Zg0L9DPD37Tm9a3Xsbi
	 QD3w0a5yfEJjZU2QYb3xjgnofDXtNHNRWj9QcsQIkilOrtyZZsMan6oLShXarXovpZL5X
	 kQtwrmzt3rPw6K6bwxu1OxqSgSZlfOTD2O6GYWUV2kxV+/FzpSkb91MI61ouQJa7kpyrx
	 1AE3saUxqXnm2cZ+c+fVPvPNQxpAdkcORsJAjLu+PDOJei+4YGgnjbDdS4IVnfWOR6iz3
	 QrEF9ssvzLbDPhvQGZDHSbzTK3Q+RYXKw0/h6qYaOM6Ii/LMrx54BCFitlwgwRKjI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lzbj0YixWl0zW8tYIqhAEFj+n5sWr7hHBhaa7U4o0/w=;
	b=hFkGsYqbIg9vDrgEai4EiJpLUFvI5nrXuUG0Vm8/7+ciw0ryKVgDiPByANCDppCbrQEo
	 C5FY4TezCQaPqLq2GTRoN2A8gI1HC/QIXzv1OyVA/lDaU9jOXdFUWFoIr8DvxlLzmLwwh
	 36Qldw1KNvSPlsca8e5+ndyYEv4YeF3AbhCAnY9n2x4BLTKyI5qIzJkRonQk5WTYq/UIx
	 dkXyJBsaKO0CWKI/i5mIcDm4iaO03PQxEuoGWz833V0z+lH8cKBbmBgFjiDc9VxZHsP+l
	 pRWr1I2fLnpG58c6iVwNl9uNlXQ1FlCaEGmx1+OHz/40Q0o9LQ9kswhnQinixsgNgIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5nPp+ZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49E4606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5nPp+ZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00BD51F01566;
	Wed, 16 Dec 2026 00:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382790;
	bh=lzbj0YixWl0zW8tYIqhAEFj+n5sWr7hHBhaa7U4o0/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D5nPp+ZMIjzcsNdNUdAlZKdjgOneuIzkXYUf07/ZNT6NLzWzEnz+GrZiJzQ2I9Gih
	 xB5W2umh/QnkHFu4rxtOtTRcy13Y25grUahzO9ARMNZN8ftWwdTWF1dYg1pztVQGvz
	 Cb3yfMnhySQw6wGgqi3n+efhJggiMll0vcVHGxPG+jSotRcGZh62wq/fZkmvV6pe5e
	 b+dRyaFG9NQXOALvSvbe3PY4HO3aWGR9CuDhwQfRmfBjEzfTsiHq+jpEHEtjV/8vK0
	 MGsK2BY6hy6ucbJmuqqdvuWUQTSnQA8kjD9XlNtLvWqXYfY3x0x8m6DARMaDZ1NZ6z
	 v81AcauoSho9Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yu Zhang <yuz08559@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] thermal: sysfs: take the zone lock in the tzp attribute handlers
Date: Tue, 15 Dec 2026 19:59:47 -0500
Message-ID: <20261216005939.1235785-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216005939.1235785-1-sashal@kernel.org>
References: <2026121527-gathering-cultural-9256@gregkh>
 <20261216005939.1235785-1-sashal@kernel.org>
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
index 456def8b32dea..d40af33d8d582 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -259,6 +259,8 @@ sustainable_power_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 
+	guard(thermal_zone)(tz);
+
 	if (tz->tzp)
 		return sysfs_emit(buf, "%u\n", tz->tzp->sustainable_power);
 	else
@@ -272,6 +274,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 	u32 sustainable_power;
 
+	guard(thermal_zone)(tz);
+
 	if (!tz->tzp)
 		return -EIO;
 
@@ -290,6 +294,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	{								\
 		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
 									\
+		guard(thermal_zone)(tz);				\
+									\
 		if (!tz->tzp)						\
 			return -EIO;					\
 									\
@@ -303,6 +309,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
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

