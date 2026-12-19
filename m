Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713053;
	b=xNJ6szMD/GWOGG55sLK/R532dLr2egXiJHNLcpyIMfI/DJV3PiylszPhkAi00TgZVNuL
	 c/4snjINB1bCcH7U0mnXGX2LgnxOgQW/oM+gPALvi6PiwrCKB+wTsfcfnB1Rj3lweCq1F
	 vfQUvMxy/n8SFP1LobwaKJ6k4Zzx1LPPgUOfgJI/oi6aVca5FwB3mH5oKvmGsmUdE0kcT
	 Qwl6FX2BM3CGjyQQpz4iaUTsc4f2xIB24BEm/NATG5aRk1KBLybaUdpQmguhTe75pVyWC
	 r+2fNqG/GbqLvqlzX9n+lYNp1t1RYSC1vw1LwUhE9PftEBODoBwY/Xa/HJ/teMmRTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cvh35NmNp1BDo7ca3ciu6s04jWAtbTZFQ8fa7PrODzg=;
	b=AOpvrYVBVlGbGc2CY3cuiYAILMWjYpJx07BbeNbjYNy/zMgrwuCbfpiLaZVJB7eajvIN
	 LCPz4Gn9670xo8RpCQ6bNdn8hOM8ZTgknsN6GQGfnSkuMNyEE5jFCiZWy7kMD9m/6/RxF
	 5u/roaEABFBk4fbWn/2+cATtW+q9UMqe/CLk9XYjC3F4PKhIvKKFfF8fBOwj4Vx3yQy4B
	 80X/qRGqPrQMnLaiigtNOvBWmBwW/j1SCJT/wjQUp57HwATxw3YjtHhgyCtb8q2J23cTi
	 c9UmpFgM3jxoiwCBKpal9VyouSjmjDm08j/ShkqTO1itijhCsdjEwX43XnHb2H5Pnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FBo/SWwU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D6A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBo/SWwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FAC71F000D9;
	Sat, 19 Dec 2026 20:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713052;
	bh=cvh35NmNp1BDo7ca3ciu6s04jWAtbTZFQ8fa7PrODzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FBo/SWwUSoHDstGbz7BQWhE1iEDBecAWjeH4zPfLpfrH5p3oGsZm2ofZX7js/oqGc
	 +pYSSKycEYWGP1HBgbhkkYlDzrb68GP9sCU4DnKbiQb0tL1ROVHDm0oUn1XGSU2ITZ
	 h4F2M3gkpHHiF4v6p6kfz2DHcZ7wLCDnTV74delybZ//o1QKjLjo8qu4cMkiJynzI5
	 ovtwLWjKUWjBoYrfiDt618cdrozAkerW0pgZyent/zPgth9DgbiFvRZgHlgF8NQgkt
	 XBu/Y/mQ3xUzYDmdpsQR734oLfxHHfyl2jIIii68HQ14OkXz2d54aE5/QE0Inr1guc
	 iYwrivUCG+Nqw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Emfox Zhou <emfox@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] hwmon: (core) Only set show/store callbacks when permissions allow
Date: Sat, 19 Dec 2026 15:44:11 -0500
Message-ID: <20261219204401.2140219-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121957-dander-reveal-73bc@gregkh>
References: <2026121957-dander-reveal-73bc@gregkh>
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
[ sashal: replaced show_const and store_const with the existing show and store callback fields ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/hwmon.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 4ce18b9418783..ee7faa8542915 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -538,8 +538,10 @@ static struct attribute *hwmon_genattr(const void *drvdata,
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

