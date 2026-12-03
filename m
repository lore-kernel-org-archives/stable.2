Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280421;
	b=SjWAOYi7lVRIxRXlA/L1n7Ss/k4m2ssDbv2lb4RiMc0F5jQ37aSURHn2HgIXeYj25RzG
	 6LQZ+Lia6QnmMPLWHFwQw/elCYApYJPNCmwcI9EnS1OQ6rHjVARCKN8wVN5IVerrJu3fg
	 s00D8RBq8gRfoZPJgh4JDokPeu3tbfJhpBGj3UFZnV+90L915T5kDPz7kJ8SA27w1GAnh
	 s6rJVmMkqObNKEYlYz7IFE42xotv9CpiAorUCJndp0vBFN9mF0yRgQuItKZU1nqZOsIMX
	 gv1wt+Jz9whU++V6ZJh/kcEfv7UAtEGOgFwGX3R9t41bq6W2plrAA4XIRvNfWvRHQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uPQkCEoQach04X8eCuJ55L5ZP/JMfjnJDD4ekxkwAj0=;
	b=xPJdC+Dr6dV8pbzS+14e73Qox+Jzv0qtpqrAp4Kn87i/XaoSsUl7r+VPu9b/RAwy5WZ+
	 Z9TaUWoiijvfmLv9kYeXWWYg7a7gyQ4lAqIYKo72/lQGuh6giycgMRgbUq0s1JlQ2anR9
	 K18KZkjNAqiDDjYEAHxfWxtFMUUAHKziXMOcM44aQdC3A+fjE2JUvewvRqWvBsGkw16LJ
	 4b63c/3k5vmdlsLNEkZk4WfGqz09kO6nFSxbepqoOV2uBiza/GeB8kannOg8BQrrd/ETn
	 D/Blp9OVTI5SIZQD2x+kSsDMzr/FEr09RKP8OLyRzMZefA2ogmpOSO878oBbb87biBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw3I2H5g;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358B4606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw3I2H5g
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6027748a12.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280420; x=1796885220; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPQkCEoQach04X8eCuJ55L5ZP/JMfjnJDD4ekxkwAj0=;
        b=Pw3I2H5gBae/P930BesY2GDeTJ091DVv/E+medR8u+FIlCZ8VTySYIlh+JMaYQcoP7
         767+qf3W+fvppCrHKWA4CIsxSlfEtN/+MYW/jZyse0mpJJuRzgpOl4f6hhnRJGwWQg2K
         F/Koyq8Iuyhs2wr2Y7PYC2KiSGWuIDaBD0GPdyiaOz66x1eK4saqcME5imaZkxAOu+3F
         a7jbh8kJmLyaWRhT8gX6CYE4wwjPFAmid1NbQg6SWRkp/rf4hq2Gx+EyXNlVBVzqCCfx
         jxdid7oGe7iQOaIion8JyQZs7I8lxkkMs/xS/VaOKbh03lqgW476ASnRVR+Fx6Y/rBvg
         wT6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280420; x=1796885220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPQkCEoQach04X8eCuJ55L5ZP/JMfjnJDD4ekxkwAj0=;
        b=BWHbKVMxMvf/O6+ciGDgukxJBZQSXqQhB/pObP88CwS8OrLl45QbeaZi6sEM86bFe6
         k1gWKNz9Za+iiiNyfhMfRH0W3kjn3AQQAVN7W4fz/ExrrIL5fw5EQRl5+jzS1C2LaEEt
         eDL2+0BaTnv97W07cvQaEYfSO+U/QYPalIGhetCbAFYDdrzKX43WEEuv1S6K5r6CxfLa
         PlIXarGd+6a/yJaZOzEJMzuh/HB4gXMA6r5NNQbEF/CNluUCm7/wBce5ou2xkbIICcIt
         GXOaapp219lztPhVVvxXkSTYTxaCj7RsoT1GAkTxOrk9088OOZgYN3ZJU0EfjaxBf3eB
         quag==
X-Forwarded-Encrypted: i=1; AL+hErFYcMQsUlJmzSWS+oIJi9XJsK6wX77BTqx0h/bZmEAv3diXapzxia+EzHC4jtXaBi0WmKCWx94=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QrxW3fOGDvJtBhIvswv/hW19SXYVh4F4f+ZXwxkWY6qjg6g5r
	sFvRbWY5qAN4ZNZ3MjEPJUgZdCkxj3zs04fBmmwsdjwXc0PUpOzfa8Ow
X-Gm-Gg: AZFdTZegrpRpWxnQp1XgaTuLqstlj8xHEMixfLQ/tPTOqAMWJyBUxoMk7UGzR6q4cDO
	m0OJd/q6X8jxPCBZyzhBfaJEyIrWx4vaEz/o1JNbvBk7OfzL3SmmVtL5iz2pwXrX3nCtkA7yClB
	VjmIDux5LwtAmr/wE5NFgbfdABlg3pB5eZ6g3NYy4oe2iioy5KOSnPU9aFkGywgH/iPsmkHbHdj
	fmL/VeFRmR1O+2hTeSzrCr/vTkYfl23O2KzZ88YnwE7odxSrgYUEmJRZokCrSCFV5ZgeR/6VjFv
	YJhQGJuPAOxx7mBgpwHalOupubDlCOrzxNd8enqRnlMTWW8WNgHHqMSaezSV5u/qH/NAtrjPE86
	gYKQkZwqHeKhIZG8XszIAMBqOzWjS36x59uIU26Y92L6N4JAVSQ69r1TC3NMGmbc0QA1aqdmsZ/
	vCLxiKrFxzxwhxEilgyItc0NnbWnp5icLh6YzTTiWqbUDNXpkT/AyB1KRrP9TDWUtkvwUKTOPxH
	2X6B4ViL2IJEZSY7Y9s39qEW+Jcwk+0/8THLt+CBsEGjW4OLo+U1sPiuMc0sLs8AJz8lHvgWpAl
	4G2uICYay+46REsvjmgBrCT3c1sJB2ArprsKdOXP8qCDa8CMma5fM+ak5kZdjxLT77tuzkt2wof
	QDWwFAj78zT6ETd4v
X-Received: by 2002:a17:90b:578f:b0:3b5:175:5aa8 with SMTP id 98e67ed59e1d1-3b501755ac9mr28660485a91.11.1796280420372;
        Wed, 02 Dec 2026 22:47:00 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:59 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:51 -0800
Subject: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count
 underflow
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

cros_ec_gpio_probe() attaches the underlying EC protocol device's
firmware node to the child platform device using device_set_node()
without taking a reference. On teardown, platform_device_release() drops
a firmware node reference and removes any attached software node,
underflowing the protocol device's reference count and prematurely
tearing down an attached software node.

Take a reference with fwnode_handle_get() when attaching the protocol
device's firmware node if the platform device does not already have one,
and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
before devm_gpiochip_add_data() to clear the platform device's node and
drop the reference. Because devres runs in LIFO order, the GPIO chip and
acpi_gpiochip_remove() on the parent device finish before the node is
cleared, and device_del() unbinds the driver before
device_platform_notify_remove() and platform_device_release().

This preserves ACPI companion attachment for acpi_gpiochip_add(), which
inspects the parent device while cros-ec-dev does not propagate it,
while gpio_chip.fwnode is also assigned explicitly.

Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-cros-ec.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-cros-ec.c b/drivers/gpio/gpio-cros-ec.c
index d06d74bd86d8..4a77ff3acd54 100644
--- a/drivers/gpio/gpio-cros-ec.c
+++ b/drivers/gpio/gpio-cros-ec.c
@@ -155,18 +155,39 @@ static int cros_ec_gpio_ngpios(struct cros_ec_device *cros_ec)
 	return response.get_count.val;
 }
 
+static void cros_ec_gpio_put_fwnode(void *data)
+{
+	struct device *dev = data;
+	struct fwnode_handle *fwnode = dev_fwnode(dev);
+
+	device_set_node(dev, NULL);
+	fwnode_handle_put(fwnode);
+}
+
 static int cros_ec_gpio_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct device *parent = dev->parent;
 	struct cros_ec_dev *ec_dev = dev_get_drvdata(parent);
 	struct cros_ec_device *cros_ec = ec_dev->ec_dev;
+	struct fwnode_handle *fwnode = dev_fwnode(cros_ec->dev);
 	struct gpio_chip *gc;
 	int ngpios;
 	int ret;
 
-	/* Use the fwnode from the protocol device, e.g. cros-ec-spi */
-	device_set_node(dev, dev_fwnode(cros_ec->dev));
+	if (!dev_fwnode(dev) && fwnode) {
+		/*
+		 * Use the fwnode from the protocol device, e.g. cros-ec-spi,
+		 * so acpi_gpiochip_add() sees its ACPI companion. Clear it on
+		 * unbind so platform_device_release() does not drop a parent
+		 * reference or tear down a shared software node.
+		 */
+		device_set_node(dev, fwnode_handle_get(fwnode));
+		ret = devm_add_action_or_reset(dev, cros_ec_gpio_put_fwnode,
+					       dev);
+		if (ret)
+			return ret;
+	}
 
 	ngpios = cros_ec_gpio_ngpios(cros_ec);
 	if (ngpios < 0) {
@@ -180,6 +201,7 @@ static int cros_ec_gpio_probe(struct platform_device *pdev)
 
 	gc->ngpio = ngpios;
 	gc->parent = dev;
+	gc->fwnode = fwnode;
 	ret = cros_ec_gpio_init_names(cros_ec, gc);
 	if (ret)
 		return ret;

-- 
2.56.1.915.g69d5ec7298-goog

