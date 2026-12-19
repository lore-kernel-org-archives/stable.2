Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716886;
	b=rgikmGraQjXsFLOlDUDCh+WeDXjAJuSUTW9fHgTc/dijXsI3TL7QJD5G+cxrD40TVgXV
	 MMG535Igc5ds0IatMqsYEM7j0w6M9KqSIeqq3BH+70sB1ilOGEmKMeeavJzjGqX5bGu3s
	 +oyqu1sHS35PN75jJ7IXEmL9coMQ1uhg+zY2wrWq8IK0TpSX9OnQhULayRXnpjTG0E7Hz
	 PBMIlr0h/TQLErD0y8U80bifebsfyeAyWdPsM+o3NqX8lo4WBfP7va9qCy14a8uCBbMgF
	 zjlivPWmU8Q8Rc8uSROVtK0k8jCOWEpbnBp8mg7i4t6ds2BQg5jF/VeSmAX2ax59boA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EaZLOP0yixxSeA9/0C6KIT1jsXAwiqbSNCQNUEAkUnI=;
	b=sdEBGgXmqt/zJji+0V20ZRVtGwK1navYEfjOry5Vf1zrdyhFFyFsjvfFqLmMZTqhgV0+
	 DfipuiH1EnVWqaiDlhnaYJT0xsG465V+K2aTITj+1geqA1xvOBd4usolFTfGdZsmyJ1Vx
	 8i4MfMijleQ2jWiSbPh07w2sftqP9NqvjXLbDOspmWJO9wPNuMbie4xm9BWnuKvbC0s0/
	 rTHJTizrb27vAHZYlZlJZCCeT++M/znq/JX3lFMYvzYt+N9F9hNJWNHxTTvUi5q3HXbG1
	 ERK2XVRHOhO0nySAh8tWfO6+O+GnNkWgVSclsP1SmzIS5m99/LdRA/eTQW4l1BM5YQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1pUgq0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAFC606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1pUgq0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263951F000D9;
	Sat, 19 Dec 2026 21:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716886;
	bh=EaZLOP0yixxSeA9/0C6KIT1jsXAwiqbSNCQNUEAkUnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e1pUgq0bverAnQwF6tjqSrmxqwDhikCTMTl7DhL7o9x5uCQ1lzy/bcowlDjMDeW6U
	 pkiDNWJu0ZwltC/Gu0kYdsQkWVQ1erIIfnDHc8MYjQuMQVeafygzq5oLrion9+/1gX
	 CAyJEAIP2MKIPUZ75zqWBwfPDJs5Pki+Hy06HcF2EL4eX6rq+7bG7kk1xRBaW7aN1u
	 0bw4dCAWt9nxhSb2bikAXxGqQdA7XLF3gVcBc5rRTuIahYjSJEZ9FiIRi/kThI0bmJ
	 PZzK6htrv8ffM/DokN/vCtA/lOZelXIAwy+BgntHx/Y5pRZHvKj8zDNBsjpfB0FuAx
	 BMNTEoRBExsWg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Emfox Zhou <emfox@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] hwmon: (core) Only set show/store callbacks when permissions allow
Date: Sat, 19 Dec 2026 16:48:05 -0500
Message-ID: <20261219214747.2646746-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121919-vocation-backhand-4c40@gregkh>
References: <2026121919-vocation-backhand-4c40@gregkh>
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
[ sashal: Used show and store instead of show_const and store_const. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/hwmon.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 9ed34b2e1f499..bb6526141a0a5 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -429,8 +429,10 @@ static struct attribute *hwmon_genattr(const void *drvdata,
 	hattr->ops = ops;
 
 	dattr = &hattr->dev_attr;
-	dattr->show = is_string ? hwmon_attr_show_string : hwmon_attr_show;
-	dattr->store = hwmon_attr_store;
+	if (mode & 0444)
+		dattr->show = is_string ? hwmon_attr_show_string : hwmon_attr_show;
+	if (mode & 0222)
+		dattr->store = hwmon_attr_store;
 
 	a = &dattr->attr;
 	sysfs_attr_init(a);
-- 
2.53.0

