Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712585;
	b=EnYY0VG01ZhCRmhJrsfWl1GV/82K0tIh62kzyOgz/4gjDbvG9ROWYDg2fXDmQ2cbgBdh
	 KeaaeoBhn8Aau3Ly9OS1+bRRpt6E10csJdpKh3SbADitBG2H7sDwFGAYWGe9h7JCGvVlo
	 dr5cX8klUOL3jGnqvtEDniL+CxZpiooVcy3PN1fre5EvAEdfxAI0UdscP7Dw2hFnu39Ax
	 HqwQ99kJCJYiXU85+m1RLGCWeYo+L1V3REEeH65A5BbXA4crC52M006+lXEMXa1vrXh2I
	 IlA4iP4tpHeBdZUnwgVM8ObXDLUAU5rzK73h9U6EnoJN8VaTMdKakkCPYGqxYN1wW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cCQPSZNWsWE/vd7rxUsjqpDzvacZ1ysa8OmL5icB1z4=;
	b=WDyL5iwU4dgCcX52c+JrFY75yVfeddbf5aX5u26DC9NEx3+nDO+7RLm/7c6cPNoPtSRA
	 6fwZr7N6bVQAhTKVMi1dncuJRh0Zx4vPoFkYh1VpGYHClMPsB7UwACctunom/zAn+vH8x
	 FT0v453ZUNATqKWSDG9lXuqeENigC4FQXJjwkiPS3BWwvkCrg0GQJJXq78HpOrLfgEF/Y
	 QeOoTpFtGqmuckvPpaHX8saMJlqvPvJ87mPjid/dK+tIRG3K1BfvpHWcfWR07kmB3D21s
	 kQBf9/dt0/69LQ9kZPtwZ0ZdH9x5k9wfgl90TiohrXOkKS8hmFkP8Jz6r0WECSdwUYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFkKFaNS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C65B606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFkKFaNS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF791F000DA;
	Sat, 19 Dec 2026 20:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712584;
	bh=cCQPSZNWsWE/vd7rxUsjqpDzvacZ1ysa8OmL5icB1z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VFkKFaNScDCZf2+Fxlcue2FBsY2KemgnoDV+TsCbBPQhGj9sHFjabf8IVOwdEhCRT
	 6mEl4nT/7MAbsrsIXO4s6RWzOOQJgzdyRaN+AL85HO1jN9quxV441fF0B3u6TPJg8y
	 pPL8U4LZeiBe4PHeYoQeuStFjTXIRGy/R1jkTVTMm/Rd904FgjQsM7gxv5y4dcBNeP
	 cWhtznznCSIOAUui7J2U2SGxa9iF3xHfLLvOcNi3kXJ7xe+BUM2cmrUf47+EyYlXXt
	 I9dqPuZTQX9TpxY09TVOyvxYMfM0fuYhs0sOgIVH00v37Y+cUor/MGlrrO4+5aT3o7
	 IH45PS3SJzUMg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Emfox Zhou <emfox@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 8/8] hwmon: (core) Only set show/store callbacks when permissions allow
Date: Sat, 19 Dec 2026 15:36:17 -0500
Message-ID: <20261219203609.1965468-8-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219203609.1965468-1-sashal@kernel.org>
References: <2026121944-freedom-enjoyably-0210@gregkh>
 <20261219203609.1965468-1-sashal@kernel.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit b52d535e548a87ccb0fe8e3c263c22d6e6b41570 ]

When generating sysfs attributes in hwmon_genattr(), the hwmon core
unconditionally assigns both dattr->show_const and dattr->store_const
regardless of the file mode returned by hwmon_is_visible().

Sysfs and kernfs do not prevent privileged userspace from broadening
attribute permissions via chmod (e.g., "chmod 0644" on a read-only
attribute or "chmod 0444" on a write-only attribute). Because
dev_sysfs_ops always provides both dev_attr_show() and dev_attr_store(),
opening a chmod-broadened attribute succeeds, and subsequent reads or
writes invoke hwmon_attr_show(), hwmon_attr_show_string(), or
hwmon_attr_store(). This passes unexpected operations to drivers that do
not expect reads on write-only attributes or writes on read-only
attributes, and causes a NULL pointer dereference if the driver does not
implement the corresponding ops->read, ops->read_string, or ops->write
callback.

Only populate dattr->show_const when read permissions (mode & 0444) are
set and dattr->store_const when write permissions (mode & 0222) are set.
Because hattr is zero-allocated, unsupported callbacks remain NULL, so
dev_attr_show() and dev_attr_store() reject such accesses with -EIO
without invoking hwmon callbacks, matching the behavior of standard
DEVICE_ATTR_RO/WO attributes.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/sashiko-outbox-266975@kernel.org/
Fixes: d560168b5d0f ("hwmon: (core) New hwmon registration API")
Cc: stable@vger.kernel.org
Cc: Emfox Zhou <emfox@debian.org>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/hwmon.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 019a3634bd731..7ebf619b3808e 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -554,8 +554,10 @@ static const struct attribute *hwmon_genattr(const void *drvdata,
 	hattr->ops = ops;
 
 	dattr = &hattr->dev_attr;
-	dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
-	dattr->store_const = hwmon_attr_store;
+	if (mode & 0444)
+		dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
+	if (mode & 0222)
+		dattr->store_const = hwmon_attr_store;
 
 	a = &dattr->attr;
 	sysfs_attr_init(a);
-- 
2.53.0

