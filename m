Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763729;
	b=4XO+lNXyEHGHqANJA3duZcihQiNV3Lv0nmGsoHps+dUMPYgjYXuNz994mYuKRS7/6lbY
	 dmakd7gya8fGdKM5T2OVYgELt6Ks+yHrvG/dsN6BXUhPxp7BPFFLykaA3z2MOZeLIgDmR
	 +LOi2TMuVU3G98Et7X5oHPqLkBEq1dwh+g27YRw8FsQMUucFGuJiCo+Ef6Vk5u0Il+OFS
	 Lo+Kaviwm9bW9o5ixUOawcZUUow3n1/jxekNQJq0dmeaV0jqtU6aKKJzNrVB44WuybDJu
	 wcNf7BF4M/qy6yrppYzAe41umaGRl9rWjHh1zX3YpDmhOVGnyiahwJ27T57tuVQNfBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763729;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0kaEYghkmeXdb5yBB/0Qzk1KMxdyucrPRvECfQ+xErY=;
	b=D/lfknDbGcLsEvsVSX3OH9Ezev9ZJLr7j5jP8hDXfJpoxLSzIqrLKL4nurIN6E9oN5m+
	 uEQDE0P9RXNOYDxn43bk4ps3j8j04voMpBEhlH++GnnEEYzOYW13eaNms5mmyRExtuyjF
	 1UZPLS2bNVmE4OjAQmUzpPHDc51DHT9BoYFwOVrXSZmXgA8CWyL7hf4tqKl8NJ6UQlf8Y
	 pNjVjMyxwzdS5G3U10aTMT5JluA+hDoUOL9CaiGXdWrmxKvC1u8v0BNrY06ubRBie79Uy
	 k3MGZWzqSd+3okW+77F2s1c/eOE/CwuySd+55s8sKN+RYdcIEWW8AGfA/XKy1p3Zw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=enCI8NZx;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D70606A31F;
	Fri,  1 Jan 2027 00:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=enCI8NZx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:In-Reply-To:References;
	bh=0kaEYghkmeXdb5yBB/0Qzk1KMxdyucrPRvECfQ+xErY=; b=enCI8NZx7mQaUBIJkAY34YkSVI
	8AgnEnMwC2jDIvl4KgAdgfpaqNTEi5c9fnGthho/7+38W68n3FGI3DxaZcQHQVhMdKxYVAim0xL6t
	uwSGDF6LNYFsgkcAOV6NnvmwcaY0EjqNS36wIY8teQk+vT9KfGsVny4boDmUh0L+XgBS2GvmTumkG
	d4SsQa+8196I6GfIofLpo1O9Xygae3mClNIDd+mQRFe4USVQyVwe1Bwqmzcr+0YnS3ra7AscjTmPc
	Rt3mcJFzzNataBsXnr77EG/+p9FM/NQSIHQSfpXUQCnwegv550NY4XN+1cwTG87baJ2bHh8qbIp3d
	/NphJ31A==;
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
Subject: [PATCH v2] mfd: rk8xx: Move the poweroff handler before efi_power_off
Date: Fri,  1 Jan 2027 01:35:06 +0100
Message-ID: <20270101003506.929992-1-heiko@sntech.de>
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
spinning in the final empty psci_power_off call to TF-A.

In commit d40908f2621e ("efi: Fix efi_power_off() not being run before
acpi_power_off() when necessary") the EFI firmware-driver already solved
a similar problem with acpi-power-off and simply set the EFI poweroff
handler to SYS_OFF_PRIO_FIRMWARE + 1 .

The somewhat new psci_hibernate_init() uses SYS_OFF_PRIO_FIRMWARE + 2,
but as the commit adding it explains "This will allow hosting environments
to determine that a guest is hibernated rather than just powered off".

As we're talking about real hardware here instead, this does not create
issues now or in the future.

So while not the most classy solution, use the same mechanism to move
in front of efi_power_off, by setting the rk8xx priority to
SYS_OFF_PRIO_FIRMWARE + 3, to be in any case be before any PSCI calls.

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
Tested-by: Sally Haj <sallysocial-int@yahoo.com>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Heiko Stuebner <heiko@sntech.de>
---
changes in v2:
- add received tags
- move to +3
- explain how we don't conflict with the virtualization-specific
  psci_hibernate_init

 drivers/mfd/rk8xx-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed671a..a0d76cf1b7db 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (device_property_read_bool(dev, "system-power-controller") ||
 	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
 		ret = devm_register_sys_off_handler(dev,
-				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
+				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 3,
 				    &rk808_power_off, rk808);
 		if (ret)
 			return dev_err_probe(dev, ret,
-- 
2.53.0

