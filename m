Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688388;
	b=CZmUjLzAsOr8MDkY/62tHZ6rDrJyIcq+vfGIQZQSDPf80yGDW9MyjUpYnQB9nk9K+T1o
	 mzacEF53jNjFNOIjaQMSshIGCzpeVKBKGE4cyBZCSERlxmK7Mz1+PTlZyo09BQ41XeTzX
	 EatbY9jqqcf0E+AXS65/enKaM0gybJ7K4IPmWWMxEP0yVP5B6CnaPWTCAAwp91uws+zED
	 LyY62zxBAyYCfBI4UoIXVTb/nWqVyUsmbtLtA6xzE2AlXI2cZ7JTNLKHPTr28EpSq8Vgf
	 HNxBELXh3+3pqzUg1j4LHJPOg0ta0sDcIHE2WHaw4LktVS8p1vueh1QyqzlBIb7SVXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688388;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rTO1k7WYcmWubkfUbz3yAg1sfnybVvivrcpxUdfvDj0=;
	b=l6Z8khq0dNCKOJGLDrf82BNuRgdZ70xekXfBHGbM9FQVcKcBm3/RsIt11X5rNZxyaCkF
	 Qa9vz60r9bxZdCdok1IbuaX0vGl864F2x3RngDKDHUaGSB0GRQLMctKT8ACCsiyQgcdz7
	 27hik0oncV43Ou0YD/p1mDerHvIZW8eF03iKEaHkeyD2wl33dUOSBIduH8zKrtiOtT9FO
	 XFIuNzyMzPsuSfwcwMkI5MFKd5E14IBeaeoX7j0x5VB+Gb26UaSwNDRhN2yszTRkQMn02
	 0rRsPSiCENDGtnSTYoCFI2gqpg2QhBMAcOwV2ddIMSQBX7itFQUBnyd1m6Bfp2K6cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMMOTUVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99987606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMMOTUVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA911F000D9;
	Sat, 19 Dec 2026 13:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688388;
	bh=rTO1k7WYcmWubkfUbz3yAg1sfnybVvivrcpxUdfvDj0=;
	h=Subject:To:Cc:From:Date;
	b=tMMOTUVT4hbHCGcVDSCFrYM5TftdyH5R1RP7KzSf0HCYPfWZ6AmYyyDKF6aTYcz37
	 aheaGiHgF+Pcb12NFJriLJNcebmwSEXnBEXlH0p3pW2USK/so2b4Yf8+c+qCBBG21p
	 9Qrn5dS4cgkjRuAHZTlJix90C/df+1usDUgKo4wk=
Subject: FAILED: patch "[PATCH] hwmon: (core) Only set show/store callbacks when permissions" failed to apply to 6.1-stable tree
To: linux@roeck-us.net,emfox@debian.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:40:19 +0100
Message-ID: <2026121919-vocation-backhand-4c40@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x b52d535e548a87ccb0fe8e3c263c22d6e6b41570
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121919-vocation-backhand-4c40@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b52d535e548a87ccb0fe8e3c263c22d6e6b41570 Mon Sep 17 00:00:00 2001
From: Guenter Roeck <linux@roeck-us.net>
Date: Sun, 13 Dec 2026 17:37:39 +0000
Subject: [PATCH] hwmon: (core) Only set show/store callbacks when permissions
 allow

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

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 6cfcdb9f60b7..8ada16c61c46 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -560,8 +560,10 @@ static const struct attribute *hwmon_genattr(const void *drvdata,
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

