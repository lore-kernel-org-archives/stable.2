Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921596;
	b=cX75xJOV/7l4puwQagZ3hxkg7mA6BkYqFiLsDy/jvQhQDSsCq/MYIbmqpvKR89WJwT4a
	 0h4Bg5HEqlz2ii3Mk3HpcLH3QH3+VO6V6QYakkron/OKogYD+TvzExmOTbLqGRjT8xhgc
	 IyLezxbirnC+Lxw+aIX6FDIK9xxqLhVlXUkEVkX+hhlf6mUWKVQSIka3db8/qAjJxSrsZ
	 kpdCtEgPLUQDFhPJnmRxX9GHEMwhsy4EFxbgEynTTSQIxqhCg33q5POWPIqBfhx2Xa2Fo
	 rtPQvEOO9UILDThCqwlvhHGDSboSSCYAjX0hCG8xZfbL0yTLPXgI21j+x5DqB2jWkgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F3HODbdrzRmHYsiYTNnXvf4z0Za5UKpDm8DBG8kZ2Ag=;
	b=RpmqeCL8bPyfrtrgkLbljK/fh2Y58nePyaFjXyP/txz76fZpA/CBhfwqGhjdkqPGWrlC
	 RRvgg5au6LCHBODR8Pp9oV1ZoMWD8E9h/hksCdFS9S4zCK0tiVI/0Kf3PLYChedbWBr2O
	 URa7Pb+ZeyRF3xgYOQRc4Zg7NcGiNpNsaPsgBoY2iH1KGAzM0wljdu81N80KbvLQaBrRw
	 o1lOcS9oHfsfP37JBgnfl2jFHJkLsNwRK5Y8ZslzJXBsykdfdjbku+zbmOOal5Puwg1WF
	 PRV3h3wOWah5MYjvQsOAU8ugyEv5qz3RKE7kFcpLLJICdXmfGOcpGVnWl73G494V0nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n7Ykjt/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2CD606A335
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7Ykjt/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8270D1F0092B;
	Thu, 10 Dec 2026 16:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921596;
	bh=F3HODbdrzRmHYsiYTNnXvf4z0Za5UKpDm8DBG8kZ2Ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n7Ykjt/Ajhf5c7POqEglchQrSoLI5IzXjUGKcm8ukLI/jp1my6lDyO1hpFkKgPyFE
	 exOqO6sPlDDFzZ+LVrO0q+jZhOqX/ZaxbY7mxdT8pQnArbo0jFPOZR2PYCCUEuRnub
	 VCbHXhe5uKFqJR2+mpqA/nAexbe+iwH/PWX4i9mBf0ZURYB3soCgz/6PpBgIOBVQi2
	 vl7+gMgwTNo5mqoc/HThKrTjH11Pu6slV8WyOhfRN1DMVG2HwA2OPIm+VT0w0AAxcO
	 /4ufWYPNnleOh14HF3xFy4HgNDR28Bwb+kDzQF0tq+RvoJXCpn92jf8gIJmSg5qYOz
	 eN+s56KL8hQHw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nhat Tran <nhat.tranminhk2@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] watchdog: core: Don't report time left for a stopped watchdog
Date: Thu, 10 Dec 2026 11:53:14 -0500
Message-ID: <20261210165241.3879601-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121014-situation-jet-d3e7@gregkh>
References: <2026121014-situation-jet-d3e7@gregkh>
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

From: Nhat Tran <nhat.tranminhk2@gmail.com>

[ Upstream commit 7ad760b1be330ae39e67fa0f405bb6518f82c861 ]

watchdog_get_timeleft() calls the driver's ->get_timeleft() regardless
of whether the watchdog is running. It is reachable through the sysfs
timeleft attribute, which is world readable with CONFIG_WATCHDOG_SYSFS=y,
and through WDIOC_GETTIMELEFT, also after the watchdog was stopped with
WDIOS_DISABLECARD while the device is still open.

Drivers may not be able to access the hardware while the watchdog is
stopped. omap_wdt only holds a runtime PM reference while the watchdog
is running, so on a BeagleBone Black (AM335x) reading the counter of a
stopped watchdog triggers an external abort. Any unprivileged user can
hit it through sysfs:

  $ cat /sys/class/watchdog/watchdog0/timeleft
  Unhandled fault: external abort on non-linefetch (0x1028) at 0xf9e35028
  Internal error: : 1028 [#1] SMP ARM
  PC is at omap_wdt_get_timeleft+0x4/0x14
  LR is at watchdog_get_timeleft+0x24/0x130
  Call trace:
   omap_wdt_get_timeleft from watchdog_get_timeleft+0x24/0x130
   watchdog_get_timeleft from timeleft_show+0x3c/0x80
   timeleft_show from dev_attr_show+0x18/0x4c
   dev_attr_show from sysfs_kf_seq_show+0xa0/0x138
   ...

and the same happens with WDIOS_DISABLECARD followed by
WDIOC_GETTIMELEFT on the open device, once the module has idled:

  Call trace:
   omap_wdt_get_timeleft from watchdog_get_timeleft+0x24/0x130
   watchdog_get_timeleft from watchdog_ioctl+0x494/0x668
   watchdog_ioctl from sys_ioctl+0x128/0xbcc
   sys_ioctl from ret_fast_syscall+0x0/0x54

If the ioctl comes before the module has idled, the read succeeds but
reports 59 seconds left for a watchdog that is stopped.

A stopped watchdog will not reboot the system, so report 0 time left
when neither WDOG_ACTIVE nor WDOG_HW_RUNNING is set, without calling
into the driver. This matches the software fallback for drivers without
->get_timeleft(), which already decays to 0 once the watchdog is no
longer pinged.

Tested on a BeagleBone Black: with the watchdog stopped, both the sysfs
attribute and WDIOC_GETTIMELEFT after WDIOS_DISABLECARD return 0; with
the watchdog started through /dev/watchdog0, timeleft counts down as
before (59, then 56 three seconds later).

Fixes: 452fafed839e ("watchdog: omap_wdt: implement get_timeleft")
Cc: stable@vger.kernel.org
Suggested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Nhat Tran <nhat.tranminhk2@gmail.com>
Link: https://patch.msgid.link/20261121052950.287506-1-nhat.tranminhk2@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Changed the bare return in watchdog_get_timeleft() to return 0 because the helper still returns an integer status. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/watchdog_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index 8369fd94fc1a6..91103cedda6b5 100644
--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -432,6 +432,9 @@ static int watchdog_get_timeleft(struct watchdog_device *wdd,
 {
 	*timeleft = 0;
 
+	if (!watchdog_active(wdd) && !watchdog_hw_running(wdd))
+		return 0;
+
 	if (!wdd->ops->get_timeleft)
 		return -EOPNOTSUPP;
 
-- 
2.53.0

