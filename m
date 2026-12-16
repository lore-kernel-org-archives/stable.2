Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383004;
	b=tT5zjTvVkUY1TrN3DWlZ5n9Ts0x8KMh5i2ITYZCLkeGeGsLrkPnssFUN8BTIGakGuaQe
	 WxGlWhE0jeSb5/RrUGsXqxY5xgpiG6TEeGMSKuBUJo5WVpcocv5UVlQcWMbOvFDPbj8dE
	 WE/7NPxkf/1X56sRl1U5oPJRz4ryYguI5w3juadQjmscAdZpUATtR3uNodlo6pnmzLwEy
	 KUT5lLk1d62V3BU5Gz6WZjak3u9ZDgI32tCTWWTazViX6p1wMPZHUuOzU879rWdVtOgjW
	 hjFJRQ2hBQTXMyZey6lY+CBqkKp41CNWyonFzhJMREGCyDcJFnqtuyhIXZjPUmLpHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m204YB5kGlCeeYIGF7thO6EIqud+yto13R/gob36xio=;
	b=ROh1trEApbKtD47I6w5ZTneGf7ekNxZSC+tw6LjgmaF7SIToxt2WA8pwXpBempKXzI1p
	 Xn6syMq7ViV4sxJwsO0THAeKRdYE1fehhaNVsKGlG71si8kv2EW3wadh4h2jLpnjz7+1E
	 /1VIBZpZFI9F5Cirsi78wNYKvELFVYKTe5Y2X9kD33eRZ7BpgjefHewivd8vO9xnjwbqe
	 QzHqCVAS93+GPFWSNkO+9GVFQKqmdeYarYL2/qgZFoKoWtBMkRaLhWE+wBUAMr6ccJrq4
	 UGx6pKL/Wm9eNsJg7oHArwpJQbtPaKrLI+R2BpHE7x0wF0KxmB/uMSS9LmwoEEI7Hjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvdJhsvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292DA606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvdJhsvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8564E1F00936;
	Wed, 16 Dec 2026 01:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383004;
	bh=m204YB5kGlCeeYIGF7thO6EIqud+yto13R/gob36xio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DvdJhsvmd4BIPSkDvUfYrha/K93fg1b/3NU3TtJqMzhq48anUes7Tf7En/FN+Hpi4
	 54Gyw3hAk52dX4ooH6GctJgIjyoifTEgrKICxh2t8FiAL6KUdN9dvCjcHUeK0w1JZD
	 uKEtS1jJ6ktF4S1dklH3TuxcLekA2NMswFm1SY1i8fJ+EuF4GNUp4Nc51/tnx8lv3h
	 DpRUNJgC6C7UOlmoU1aJ1oSppSzZMKMKBkBGgKjcICYM+0AB+DZoCw3ILY30VzFCjf
	 elNy3KfRPfK+iB1R65jYmhmmyGb26KFP0sHoXpPgkT8e+kzQIeq6liRw6boN48CsTd
	 6oc3xFb3rLppQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yu Zhang <yuz08559@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] thermal: sysfs: take the zone lock in the tzp attribute handlers
Date: Tue, 15 Dec 2026 20:03:22 -0500
Message-ID: <20261216010300.1252539-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121528-quarterly-outshine-89a5@gregkh>
References: <2026121528-quarterly-outshine-89a5@gregkh>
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
[ sashal: Replaced guard(thermal_zone)(tz) with guard(mutex)(&tz->lock) at all four insertion sites. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/thermal_sysfs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/thermal/thermal_sysfs.c b/drivers/thermal/thermal_sysfs.c
index 95e4f28189487..5082b9227e624 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -268,6 +268,8 @@ sustainable_power_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 
+	guard(mutex)(&tz->lock);
+
 	if (tz->tzp)
 		return sprintf(buf, "%u\n", tz->tzp->sustainable_power);
 	else
@@ -281,6 +283,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 	u32 sustainable_power;
 
+	guard(mutex)(&tz->lock);
+
 	if (!tz->tzp)
 		return -EIO;
 
@@ -299,6 +303,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	{								\
 	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
 									\
+	guard(mutex)(&tz->lock);					\
+									\
 	if (tz->tzp)							\
 		return sprintf(buf, "%d\n", tz->tzp->name);		\
 	else								\
@@ -312,6 +318,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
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

