Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669596;
	b=mdxt8YWnDoL/lAxNYFbMmo80Lywm9w2ZWa4KCMvsaIrZCy/nc0Dvt/6K57PhIHCkLUmv
	 DJN6ZUfDy0/6ElrExHUqFUjDURuIHvBJbir7JA8fv9YAZqcOlFeXbO7XRAm0TUZv3FC8F
	 Gw2it54vp42aNqrCbHscqahXtbdiut34SmITlKvwlUWhKejC+BN9SQs7vLNrqR/42YRyO
	 ldgpvnxQDItxexOQgBexPV11QincQdWteqWWPaPOzMaA+lQLseHkYbA2p1KGhj1ONnBOT
	 Fun39FtGPdaRXaqCdwSsRq77bVABEcm6vFObbcn3XSbPScVDF7LcWq/QN8dxj0CyfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669596;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=au4EtCiSPlM1ttL1tMN/43uCiTGqQkk7R/BWQFKhCRo=;
	b=rq3R5UMRYeXKUMhfh19xrEanqUtWa7ypZh4YQ/SNNE8ElRfhltubI64aQJjzEmR/CLlq
	 zj3ASrM6gN9kYiH4YdAy7SZB0UrklfcPTxqomzYs9Ns+1ZmqIpIBO2OeXTKur+TTWUVtL
	 2NAFUtuGiCU9DAoNUCGt7ydLgIjWruJ3hVAHPupepFAj+NB4tkk5342auLCmF9ficFCF8
	 zIx7D0Qhi1/CcKzlQbfcnG/72VBXGfwcSvLI8ZUkyFX0sEqgIOH1VZAhr895wKwrDo2p2
	 0oL2NfIhnYiTVTLGLHv7hYSI+n7EY/jl9Bh9tohfWUZC8DovfPz98IHLB56oVcmLuYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kYnZXtjD;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F07606A32F;
	Sat, 19 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F07606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kYnZXtjD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797669596; x=1829205596;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=au4EtCiSPlM1ttL1tMN/43uCiTGqQkk7R/BWQFKhCRo=;
  b=kYnZXtjD2bZTjl/nRjEWhGbZzW04aAx5pt6u8qbaLMiTdnsLIw85bh5Q
   WTWRgiyJoo1v/HqwOeRy9qqAMUzz0pX5/Dqmo1YeSgZKR6soWckVnEaXu
   1glNwN7q/sOuK+PyDQ2mNHLV0IY2c9Kj7O2SQfX1Jg6464s2pmdtrL63W
   iaF1dmC0SdiP+HqL8jUoIH4yzxUYxJqO62ykLwpJfpCwL5kyNMSVKyaSn
   gpw605jBhKmDfe+X9+1PNUYXI3+X2IGddqQwQzLbCb3V3aks4lxRcepMZ
   vquqe3/t9gvNqFH16WEQh6xvN6pEOCDt42l9T8S1jc0OH8SPQghvAA7HB
   A==;
X-CSE-ConnectionGUID: HRqn5kwfRz2sNyE8UAVNgQ==
X-CSE-MsgGUID: F3wdPQkMTQ+8bJvFP3xSMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6834445"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6834445"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 00:39:55 -0800
X-CSE-ConnectionGUID: jMY1uoUATiafAbYNU1mm4g==
X-CSE-MsgGUID: xkN5MN/tTo2KJhF6tj0WUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18407655"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 00:39:54 -0800
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] =?UTF-8?q?mfd:=20intel-lpss:=20Register=20dummy=20?= =?UTF-8?q?IRQ=20handler=20for=20I=C2=B2C=20host=20controllers?=
Date: Sat, 19 Dec 2026 10:39:32 +0200
Message-ID: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some firmware leaves the GpioInt() pad of an I²C connected device, such
as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
the IO-APIC line used by the LPSS I²C host controller. Until the consumer
driver reconfigures the pad, the idle level on it is seen as an asserted
interrupt that none of the LPSS child device drivers claims. When the
consumer driver probes late enough, the kernel detects an interrupt storm
and disables the line, which leaves the I²C host controller, and hence
the touchpad, non-functional.

Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
when device is powered off") the problem was hidden by the idma64 driver
that blindly claimed all interrupts on the line.

Work around this by registering a dummy shared IRQ handler for the LPSS
I²C host controllers before adding the MFD child devices, so the line is
never disabled. All of the faulty cases observed so far are with I²C
connected devices, hence limit it to the I²C host controllers.

To achieve that, rename intel-lpss.c to intel-lpss-core.c and link it
together with a new intel-lpss-quirks.c into the intel-lpss module.

Fixes: 9140ce47872b ("idma64: Don't try to serve interrupts when device is powered off")
Reported-by: correctmost <cmlists@sent.com>
Closes: https://lore.kernel.org/all/51388859-bf5f-484c-9937-8f6883393b4d@app.fastmail.com/
BugLink: https://bugzilla.kernel.org/show_bug.cgi?id=219799
Cc: stable@vger.kernel.org
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/mfd/Makefile                          |  1 +
 .../mfd/{intel-lpss.c => intel-lpss-core.c}   | 18 +++++++++++
 drivers/mfd/intel-lpss-quirks.c               | 32 +++++++++++++++++++
 drivers/mfd/intel-lpss.h                      |  3 ++
 4 files changed, 54 insertions(+)
 rename drivers/mfd/{intel-lpss.c => intel-lpss-core.c} (95%)
 create mode 100644 drivers/mfd/intel-lpss-quirks.c

diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..b3deed57f2b3 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -223,6 +223,7 @@ obj-$(CONFIG_MFD_AT91_USART)	+= at91-usart.o
 obj-$(CONFIG_MFD_ATMEL_FLEXCOM)	+= atmel-flexcom.o
 obj-$(CONFIG_MFD_ATMEL_HLCDC)	+= atmel-hlcdc.o
 obj-$(CONFIG_MFD_ATMEL_SMC)	+= atmel-smc.o
+intel-lpss-objs		:= intel-lpss-core.o intel-lpss-quirks.o
 obj-$(CONFIG_MFD_INTEL_LPSS)	+= intel-lpss.o
 obj-$(CONFIG_MFD_INTEL_LPSS_PCI)	+= intel-lpss-pci.o
 obj-$(CONFIG_MFD_INTEL_LPSS_ACPI)	+= intel-lpss-acpi.o
diff --git a/drivers/mfd/intel-lpss.c b/drivers/mfd/intel-lpss-core.c
similarity index 95%
rename from drivers/mfd/intel-lpss.c
rename to drivers/mfd/intel-lpss-core.c
index 29f30ef0da99..4e98c769192f 100644
--- a/drivers/mfd/intel-lpss.c
+++ b/drivers/mfd/intel-lpss-core.c
@@ -427,6 +427,24 @@ int intel_lpss_probe(struct device *dev,
 	intel_lpss_ltr_expose(lpss);
 	intel_lpss_debugfs_add(lpss);
 
+	/*
+	 * The dummy IRQ handler has to be registered before any of the MFD
+	 * child device drivers registers its own IRQ handler. Otherwise
+	 * the interrupt storm, caused by a GPIO configured in Direct IRQ
+	 * mode on the same line, makes the kernel disable that IRQ line.
+	 *
+	 * See https://bugzilla.kernel.org/show_bug.cgi?id=219799 for details.
+	 *
+	 * It is limited to the I²C host controllers because all of the faulty
+	 * cases observed so far are with I²C connected devices, such as
+	 * touchpads.
+	 */
+	if (lpss->type == LPSS_DEV_I2C) {
+		ret = intel_lpss_register_dummy_irq_handler(dev, info);
+		if (ret)
+			goto err_remove_ltr;
+	}
+
 	if (intel_lpss_has_idma(lpss)) {
 		ret = mfd_add_devices(dev, lpss->devid, &intel_lpss_idma64_cell,
 				      1, info->mem, info->irq, NULL);
diff --git a/drivers/mfd/intel-lpss-quirks.c b/drivers/mfd/intel-lpss-quirks.c
new file mode 100644
index 000000000000..010861278ad1
--- /dev/null
+++ b/drivers/mfd/intel-lpss-quirks.c
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Intel LPSS quirks.
+ *
+ * Copyright (C) 2026 Intel Corporation
+ * Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
+ */
+
+#include <linux/dev_printk.h>
+#include <linux/interrupt.h>
+#include <linux/printk.h>
+
+#include "intel-lpss.h"
+
+static irqreturn_t intel_lpss_dummy_irq_handler(int irq, void *data)
+{
+	return IRQ_HANDLED;
+}
+
+int intel_lpss_register_dummy_irq_handler(struct device *dev,
+					  const struct intel_lpss_platform_info *info)
+{
+	int ret;
+
+	ret = devm_request_irq(dev, info->irq, intel_lpss_dummy_irq_handler, IRQF_SHARED,
+			       "intel_lpss_i2c_dummy_handler", dev);
+	if (ret)
+		return ret;
+
+	dev_info(dev, FW_WARN "GPIO might be configured in Direct IRQ mode, apply dummy handler\n");
+	return 0;
+}
diff --git a/drivers/mfd/intel-lpss.h b/drivers/mfd/intel-lpss.h
index 6f8f668f4c6f..ae786e6f7371 100644
--- a/drivers/mfd/intel-lpss.h
+++ b/drivers/mfd/intel-lpss.h
@@ -42,6 +42,9 @@ int intel_lpss_probe(struct device *dev,
 		     const struct intel_lpss_platform_info *info);
 void intel_lpss_remove(struct device *dev);
 
+int intel_lpss_register_dummy_irq_handler(struct device *dev,
+					  const struct intel_lpss_platform_info *info);
+
 extern const struct dev_pm_ops intel_lpss_pm_ops;
 
 #endif /* __MFD_INTEL_LPSS_H */
-- 
2.55.0

