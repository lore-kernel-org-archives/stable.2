Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715087;
	b=UwH0XzjtoHur+o/70if80UTpgx4eWJx4kGP3hR9HJM3GdCiQ/H01O0zQNUB/2kbe/asw
	 9Wug86n1ej7Z10fPv8bsnkA/Z0YqB5IW5B30ZUOAjCCZPGuA/3Y4U+lyXC11oJFWbNPhp
	 WuPHlDAtW8KRoX7bZIJko9jmcBa11maM1FU6LZhlmlpBoApYCzKCNZW37QXh6ox4/WOw5
	 hLAjUftQ5384pk871oMMQjko+CVwJyyS95JeKJCOoZlfX8THbJUiZCL3DgqlECpAqQ1pl
	 ooAI7CJXOytEIpPhZgfaq7QPit8tuu4pf1mjDXVzYW5RhwEbgfHIUkqoXnAUj7IiVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SzM9kV01P/Jizj+fOmu9wvFvNkyuWqezrvdCXmjezuA=;
	b=o8crmxIQi0VUOVwvCutgcRUpvUQFjZ/t48q4VnPP/HuO3KeUxw+oRLTUxaq5PZx93T8N
	 4DQPU8z7oEF5gTr5LvrFdI9syUa9l/MWtCS8IbAJNYGPVDnHvfe91UC90HNVdDtV13z/G
	 kMcwnqknIEeh/7rdN9s5+zDpiPfWGn49Fvemk2dA0HvfNjQsivUp7upy5ILxqI0I5tWi5
	 w7j2y8OWhoJ7jtzVK9pjo5fe82Fv+NPdS/bZ0cT/XQYJL1BtRUHzjjEnIM/KZ6F8mhmz7
	 ObN1X36PCdZlJZoh0vTojSpP5cs3IXVCwNfp67Vf8zOFuikpA9xcw+gwHD2tjWCmpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYnxSj8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EC2606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYnxSj8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8681F000D9;
	Sat, 19 Dec 2026 21:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715087;
	bh=SzM9kV01P/Jizj+fOmu9wvFvNkyuWqezrvdCXmjezuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYnxSj8mPQM4PaxCpmgU9aqQYf5PnmeVr/r8g1FVtYpb6b1sBjc2LtLCiLdb5dBpz
	 6ic+JNQjJk/uMm4jzj+d4kDfUmDtHaqGs5c9l8CNBLCdiqz0bavFuWXWdTHpOyINLm
	 Iv0k5U8B8DlZVSXVmvchm5YfhoRGaHHV2DNiMaJ5sAgqKYsgyhouI0ccdeu1+w/2eO
	 HxrjTpvrj7iiegS9NZTT08HUHRjxv6Bp5KJz08vtJZCj9Sbq+qBzEAUD4To/V9UPX/
	 KKxZiSjE+U6LusiuGp3Y4XVOpxJYk0YnfA/8fC8fBVw1TlqcXAwqjPFv1cfoNuZj99
	 +OmiAp+w+qZmQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Emfox Zhou <emfox@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] hwmon: (core) Only set show/store callbacks when permissions allow
Date: Sat, 19 Dec 2026 16:18:05 -0500
Message-ID: <20261219211755.2242270-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121909-marrow-backlash-b514@gregkh>
References: <2026121909-marrow-backlash-b514@gregkh>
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
[ sashal: Changed show_const and store_const to show and store. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/hwmon.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index c7dd3f5b2bd54..1689ba56ae1d9 100644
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

