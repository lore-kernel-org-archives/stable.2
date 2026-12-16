Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383325;
	b=pfcLQ1H24i9PaC57f3mFGT3XC2cSPvrtlty/Xf3zo6lqgfToqfyA+ahpIZ+VYsLhkV6C
	 cRol0Fh+Rxhx3BsU0VaaA/frmTsJPL3WvaLlsFPAm1YW0Z8bmAdQVX6Jc0XktmYSvnk+9
	 oxEygtqQPw1H1jLl1AH5gyrb/qZYvxKmgFl+UgIvXcGAUk1ZFDU7hrp3nklPNYs8FfHXM
	 qsetdZ8kFu1J2/k3WFLxZufO1ivJC8/fhuF9NQfUW7r52xnSsdMubvcprS9OAFGfssJAo
	 DqGIjy0/C8uJ4+JM5cKppLaU0QNaanfTzsVzN1BMXKLbecmD/8+WxleY6WINZEZkzBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hC77bOWzCmQXkLSjR8swrDLHv1c/YopJ/+nUMSSdbG8=;
	b=eA6inunm1yW/Kearyz+cicJ3QJXdNNlfdvdhkvzomNInQOSn4af6PfWKRiFhIKmPpLe7
	 TqJENvqm+Nt38B1gYIlbz6ItOo7mAAHUY32hnxzjeVVWkeHNMKLpLAGCo4XSIhx269pEx
	 PwjuNUELertf/s4G9zJYk96RzzHaqaXhgnR9HuyyNGBN56n7ln0G0p351xCD0p4loLbGJ
	 kM1WvQuTu1ADpS1rnBC0dyJUVrx+3TmlJRSe8IVFaINk1kqLMe4NK8LVIUiNiTQkDR/eB
	 XhH/EpHcLEXRjD8Wm+oamt78UYMXMdeYf3fbeQZEkH2SIhZaMcqQAHsROeQohXuyXUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy228Ai9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D1B606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy228Ai9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B596A1F00936;
	Wed, 16 Dec 2026 01:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383325;
	bh=hC77bOWzCmQXkLSjR8swrDLHv1c/YopJ/+nUMSSdbG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jy228Ai9P5uukmIPrUluYp8m59pK2MAx5yoZgQ5jhJrDf9KxiGspMPeoSRJAnGYSl
	 0aFn3zxFxKeJlP62rWnL/9InXvJfQ9LPw+J0bnChfh6/P31LTe0IcdkLNgcIKu4fkc
	 snvHqXpke5Dv+2aRzwrlxq4/z4gYk9qUOOHrp+Bnw4bRF35wAriySOksSNNypT8dKG
	 BzT29lTWxJTW0bK3k7hLSkH5I2JMc+0NUlRSzJ7y5mRmN9IAgWGoOa2oLD6m7m2lx4
	 niaPDlPPU/pZt6MAjsc3q7kDA9Cq4OuaLhieRmmrFugxZIx1wtFYsW8tRCKauJ6mx+
	 1Qt0cZAA9BmMA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yu Zhang <yuz08559@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] thermal: sysfs: take the zone lock in the tzp attribute handlers
Date: Tue, 15 Dec 2026 20:08:43 -0500
Message-ID: <20261216010818.1276415-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121530-abrasive-detonator-b032@gregkh>
References: <2026121530-abrasive-detonator-b032@gregkh>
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
index 7ee89e99acbf9..ec29ef878c98c 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -294,6 +294,8 @@ sustainable_power_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 
+	guard(mutex)(&tz->lock);
+
 	if (tz->tzp)
 		return sprintf(buf, "%u\n", tz->tzp->sustainable_power);
 	else
@@ -307,6 +309,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	struct thermal_zone_device *tz = to_thermal_zone(dev);
 	u32 sustainable_power;
 
+	guard(mutex)(&tz->lock);
+
 	if (!tz->tzp)
 		return -EIO;
 
@@ -325,6 +329,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	{								\
 	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
 									\
+	guard(mutex)(&tz->lock);					\
+									\
 	if (tz->tzp)							\
 		return sprintf(buf, "%d\n", tz->tzp->name);		\
 	else								\
@@ -338,6 +344,8 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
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

