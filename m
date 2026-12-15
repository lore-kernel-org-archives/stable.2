Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350453;
	b=oFkQPtTkbvTc7kKiyUgNQyKf0q0sVBF+GOpBhfg2V7TkYgiFciOPqgeuqHfI/lic5EBh
	 mGNQiKanaZgD+lYxIW/6qBi/duZd2HBW4WHDYRCo82Efp3Zr+Qe/W0n1IVa20WsUCyx0V
	 TK9hhsor5BxEWip2YIJtL1CEH99FDySrdtF7gUsIbjTi4BUFHoRF00xPRNPr2gFRcjxWr
	 ZXLQNHY1Dq3sobwiVf6cbB6lFWKQfAQAkaglV6dQQcW+C7MOS3Op4E0kvpJJl1M0BcRDR
	 K/kdjakyexpjbIeljnt1zz1DaJTrF3ULHk6zj5PEyUjvvVq59od9Ul+rI7oOWkLz5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350453;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0p1BE6G2tQR/v2njioKtMitgwfj2RTGo0V5NW5bAfNk=;
	b=xlcvuWSAl2Cdre68W2vn8O6rnVM5+7CuixWqGjrOf6AxDZocoEk4Wu5Fjr1PI9ACYfao
	 Ga3HzeWMOzQZt5vx6wOX70xqBSiHOm34Di1WkEccpxCogb76b7Nvns/zh+q3x/2dMMlUi
	 xiRN/ALrArdPN537ymesA/flAPYZHmjvv4TGD1cAoLZnOOrSbS+Gpy/m3VOKB1EJic1WQ
	 pPsmo+v5wQTRQaDvLCIQHzlGzM/7iXxEB8qgYfZSHPAFe/Q6MLRp6/tU9dFytKzjqv9Tq
	 f4egm879NvvgwvXkfx6TSl7dzoQN4vXV0uuyg0jM9mj7IiAh+206/YcxcJlO3Yy0CPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JOHWuMA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A981606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JOHWuMA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577331F01564;
	Tue, 15 Dec 2026 16:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350452;
	bh=0p1BE6G2tQR/v2njioKtMitgwfj2RTGo0V5NW5bAfNk=;
	h=Subject:To:Cc:From:Date;
	b=JOHWuMA9LlwwrmCgvvyFPocUEAEkT7JD5+DL6sBSeBv70v3NBt0ymjks+unGaJMEn
	 t66GLYHtVLM1Xo65PukgZeLA74rDTxqj666klcdoVxqX6yQxbQdUDS9bNLuwBFNJw2
	 Ggp9N3/6oov5M0z9RA+lMWhoINRk9ABI9Fl/K4Go=
Subject: FAILED: patch "[PATCH] thermal: sysfs: take the zone lock in the tzp attribute" failed to apply to 6.18-stable tree
To: yuz08559@gmail.com,rafael.j.wysocki@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:43:27 +0100
Message-ID: <2026121527-gathering-cultural-9256@gregkh>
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
git cherry-pick -x 52424a7805a05286743a5e9cb2dfe6548480b4af
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-gathering-cultural-9256@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 52424a7805a05286743a5e9cb2dfe6548480b4af Mon Sep 17 00:00:00 2001
From: Yu Zhang <yuz08559@gmail.com>
Date: Fri, 13 Nov 2026 14:55:02 +1000
Subject: [PATCH] thermal: sysfs: take the zone lock in the tzp attribute
 handlers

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

diff --git a/drivers/thermal/thermal_sysfs.c b/drivers/thermal/thermal_sysfs.c
index 47daba943a76..0c2313c79427 100644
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

