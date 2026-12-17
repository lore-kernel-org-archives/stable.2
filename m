Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537496;
	b=00V5+lviGyr0omTfbQakTwZ4PJulCTiwwy7vMDAAV+ZiSpmriWyLty2ViEMOib+1i/G9
	 fsY1PVE4080uG4pVs1Wojs/H1Ha4peJ0NbcTROPaxJGRUI/+z5wR5JCd1MFhbJiA1gTYC
	 OeI4GQDzWrsNy/2KePUN6mhdYoA5vD4JWqaaDqfVDC4e+DYxQ0CLe6t5Pnc2/M9TTkChx
	 PwtlpCfEzkRei+G6n3xVwAqYrmJ/u8nK1K+s5EWxDSflGodLHI8XkVbWNArpYD9ejt5LC
	 Zdo2HAiHIKtlCtBweXHtfsPUn3M+kFTPpiyBQ6sLXQpY9DWCQSOkXaOgJH7zbd7AePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eWL5SzNAvj7tfo6CcffmhMtK8WatArscEDIdEIDl9vI=;
	b=EAFYhe+4yCRZJOcGWoTwzau1+wlaniFwsNn/K4i2g91lGytchimAgRUUXJjhjplnY4fa
	 M0hGtpGSg3pA8dD+HIpArY+uukMK/DoUVqRyUhK5rf/OfQpuS1hG75LiHi3yJdfc4ulYL
	 5ERZ7fXQKbpkrwgeZmxa1Gv9dErPi54dNJ9scVNKMD+fTzCIMWj5vrgyQMHX9yNipWWm3
	 I3iHd64Ya1mohloPZH7oloafZctKsY6/bZ10MCT0ly4KXx4hKYwpFR3tfyvJVcUEMUhwa
	 7Z2JIxTtT/ezcGLGR/3/aM0WoePHtXBs7xero4yncEbAjQX9E6XQaw7YpmzO+a6wk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTJHsugU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D4C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTJHsugU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076551F000DA;
	Thu, 17 Dec 2026 19:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537495;
	bh=eWL5SzNAvj7tfo6CcffmhMtK8WatArscEDIdEIDl9vI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GTJHsugUQ1Z39icwkYoDhx79gtb8VKS0ABUOLUtuL8lW5cWQ8ww81GEMB0kq2HbPX
	 p9FiodolLpWHaIr8Iskwy5dB5bsHSqfExbnF8slgkDJEgHOkQPXixDZU0luB14ufuo
	 pAKptqRRmpq7H6axOTA5+qQoxCNRKEjENeWrE6kG+IPQN+5u0wsvTmg1nnFV0HTJ8w
	 PNMtvVWWlq7IS5WjD09t52bL0LGbdBd1Cmubk9swfKwDQ5BduVSLSebfeMbMma4vM5
	 NucsnkNRIhblAm+U/HJp5wE/JSg+vOLegcKvF3DbF3Vp8ePC71ix2UB9jXwr8A/KU/
	 dSzYvyXVNf1qw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Manuel Ebner <manuelebner@mailbox.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] driver core: platform: provide platform_device_set_of_node()
Date: Thu, 17 Dec 2026 14:58:12 -0500
Message-ID: <20261217193756.3704487-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121632-manned-swipe-6ccc@gregkh>
References: <2026121632-manned-swipe-6ccc@gregkh>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 714cfe9e143feb2136e9dc331c43e2453b3c3d4d ]

Encapsulate the reference counting logic for OF nodes assigned to
platform devices created with platform_device_alloc() in a helper
function. Make the kerneldoc state that this is the proper interface for
assigning OF nodes to dynamically allocated platform devices. This will
allow us to switch to counting the references of the device's firmware
nodes, not only the OF nodes.

Reviewed-by: Manuel Ebner <manuelebner@mailbox.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Link: https://patch.msgid.link/20260706-pdev-fwnode-ref-v3-2-1ff028e33779@oss.qualcomm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 42b59cfdc681 ("pmdomain: imx: gpcv2: Take a reference to each PGC node")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/base/platform.c         | 18 ++++++++++++++++++
 include/linux/platform_device.h |  3 +++
 2 files changed, 21 insertions(+)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 019d3f26807d9..e01bd3c0ca847 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -646,6 +646,24 @@ int platform_device_add_data(struct platform_device *pdev, const void *data,
 }
 EXPORT_SYMBOL_GPL(platform_device_add_data);
 
+/**
+ * platform_device_set_of_node - assign an OF node to device
+ * @pdev: platform device to add the node for
+ * @np: new device node
+ *
+ * Assign an OF node to this platform device. Internally keep track of the
+ * reference count. Devices created with platform_device_alloc() must use this
+ * function instead of assigning the node manually.
+ */
+void platform_device_set_of_node(struct platform_device *pdev,
+				 struct device_node *np)
+{
+	of_node_put(pdev->dev.of_node);
+	pdev->dev.of_node = of_node_get(np);
+	pdev->dev.fwnode = of_fwnode_handle(np);
+}
+EXPORT_SYMBOL_GPL(platform_device_set_of_node);
+
 /**
  * platform_device_add - add a platform device to device hierarchy
  * @pdev: platform device we're adding
diff --git a/include/linux/platform_device.h b/include/linux/platform_device.h
index bc843d76066a5..4be42dadf3785 100644
--- a/include/linux/platform_device.h
+++ b/include/linux/platform_device.h
@@ -19,6 +19,7 @@ struct irq_affinity;
 struct mfd_cell;
 struct property_entry;
 struct platform_device_id;
+struct device_node;
 
 struct platform_device {
 	const char	*name;
@@ -224,6 +225,8 @@ extern int platform_device_add_resources(struct platform_device *pdev,
 					 unsigned int num);
 extern int platform_device_add_data(struct platform_device *pdev,
 				    const void *data, size_t size);
+void platform_device_set_of_node(struct platform_device *pdev,
+				 struct device_node *np);
 extern int platform_device_add(struct platform_device *pdev);
 extern void platform_device_del(struct platform_device *pdev);
 extern void platform_device_put(struct platform_device *pdev);
-- 
2.53.0

