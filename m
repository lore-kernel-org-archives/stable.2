Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188594;
	b=gm1Wmvq6ftwVqYO4thNyaDw9ne0CbO/Ryfrfrg3UeSJQW2fjzhyJws/5nuQQ527ZIyTh
	 7xwvDYmRSvYFddFxlduvjKA9PEfBnOvNMqksLnjg004t5wBUF4k2YwiA5RmzKBjLuILrH
	 A88XVrH5bx00bRYqhFZysZrvzNDp8jAzfqa5JEbP1dHcmslWUhcV3W6vNfsEQq+qoXIOi
	 8bXtw6ihoc4GphOPqfDuULQgFxsTsfSg9MGqJr/yxaDtEEy92yvFufPNVE8rCzm2PGetC
	 gufhe98Zpoub00/wlW2U8YV8xgwd9WuuWIx1xwv+Wq46Lw/mC3HkRlCcvWekduY9YVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188594;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=78NzWPTW1lxyA4brbT4a4UKG2mmIwDtJ5lRJKqcOOgQ=;
	b=KG5zDej9H9haySWAB0WR3vj+ez+LbM5RqsVxLt5jcodP+z7Wrxeh+cE/DHXAAM4fFEsP
	 lanWf/xpt4ZQ1z18mbMRPaF5+M5TES7yoYWSCzjqPYxAHKuu8kKC15LjrVyNw3VqHqODb
	 ofSQBOnsIRT2S5e03Cq+tqaBlA6GgnOXjWUpSxUgrtgZrSZrUGinQ+15fk8QBj/k+uBA+
	 /mALBRyBGg8R/ggexcYejFywXg65mX2bXb43Q6eiPA/An8yAGgnsSYvjGg/83t2SlfNao
	 YZaONAYJ2EjsYIQv4/MwTZz/AE6ASPvKWMzXvvlUI3AzfjnPWWrGkFu+1/V35krv1fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Xn3oGTvV;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6313D606A31D;
	Sun, 13 Dec 2026 19:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6313D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Xn3oGTvV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:In-Reply-To:References;
	bh=78NzWPTW1lxyA4brbT4a4UKG2mmIwDtJ5lRJKqcOOgQ=; b=Xn3oGTvVjny5KurBZD5mBcfM0n
	w8uyBM3zkKTIRH7V8IaKH0erwuYBzzz+JDqcXxdRY6enm7Xr2748SzW6MyJuroCVi3V0+LxzASDaO
	mV7/d7AqLjHIGJtsN9+mvNd7fLh+2tMgeuO0Evkh9NEdLNwFooGHdu9KrE6w3ItZatd5gK2APFwN2
	l8+fQ5i67ina7yY6PTme4VsQR8srzmnCjqxuQdS7lKhb6MipbaHfvaIpYnM+cA/d6nnQtJ1rwclGv
	w3k9g6KVixiq508Y0Gml2v2IuHeidkK0qSgN8ES2HfGZmUe/EpW1cuUmrbJhXWGl5lfmcBDzKQs2o
	FYi0KAcQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: lee@kernel.org
Cc: heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	ejona86@gmail.com,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	sallysocial-int@yahoo.com,
	diederik@cknow-tech.com,
	sebastian.reichel@collabora.com,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] mfd: rk8xx: Move the poweroff handler before efi_power_off
Date: Sun, 13 Dec 2026 20:02:40 +0100
Message-ID: <20261213190240.3476278-1-heiko@sntech.de>
X-Mailer: git-send-email 2.53.0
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

The RK8xx PMICs are specific to Rockchip platform designs and Rockchip
platforms released so far do not provide firmware-based poweroff
functionality in trusted-firmware-a or any other firmware-parts.

On ARM64 platforms the EFI driver will always register its power-off
handler if firmware simply reports that efi_runtime_services are
available. Having basic EFI support i.e. from U-Boot helps of course
for things like booting generic images.

So with the current status, if EFI is enabled in U-Boot, efi_power_off
will run before the rk8xx-based power-off, preventing actual power-off
and instead the system will just spin in the final empty psci_power_off
call to TF-A.

In commit d40908f2621e ("efi: Fix efi_power_off() not being run before
acpi_power_off() when necessary") the EFI firmware-driver already solved
a similar problem with acpi-power-off and simply set the EFI poweroff
handler to SYS_OFF_PRIO_FIRMWARE + 1 .

So while not the most classy solution, use the same mechanism to move
in front of efi_power_off, by setting the rk8xx priority to
SYS_OFF_PRIO_FIRMWARE + 2 .

The rk8xx poweroff handler is conditional on the system-power-controller
property and if set we can be very certain that "we" are supposed to be
in control of the system power-off.

If future firmware variants want to do power-off-handling themself, we
should simply expect that the devicetree handed to the kernel does not
contain the system-power-controller property.

Fixes: 128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic phase")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Closes: https://lore.kernel.org/regressions/065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com/
Signed-off-by: Heiko Stuebner <heiko@sntech.de>
---
 drivers/mfd/rk8xx-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed671a..5c2af8ddf97b 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (device_property_read_bool(dev, "system-power-controller") ||
 	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
 		ret = devm_register_sys_off_handler(dev,
-				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
+				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 2,
 				    &rk808_power_off, rk808);
 		if (ret)
 			return dev_err_probe(dev, ret,
-- 
2.53.0

