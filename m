Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048146;
	b=1/sGMUZZAR1o+o3H5vutRW+cUvZz91QNY2nSJZGRxq1CIS3zFlEe1W3UEQ2zojKDnc6B
	 qn28CsUCFSYCjOgtg7GeTKdPAzImSWB2sUK+1dd3N3Bueke77MmCcQtc57PPfTOj3VhOi
	 F0GGP33xCRVuxY9oElcJlzMOvQ6zcwhygjuwmn0wqi7OiE7KLiEnU4IxYdvxHmWTQcED/
	 NUT5PEsJ77KB3xa85HRhaDK765BoM9Uk/+Z0KE7ae+0cob9gjjC6aUH8fDM89f5Qiql1b
	 1KnKbuRzKlVPCIDzYuRPkIuIe35n0vEWqtD+VryJvaF4a02H53zpesbFGGyTE9OaF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048146;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Fc3Nl3QrAs8gYxLYSYnnpqU0nX/dr8atFiWyOEaicEg=;
	b=ZOrmhYCb+pD0GKV6EU47gKndEoIWUF6FxCfIZoxCak1fYdr0YtwdFHUvGVKB/dNuEgIK
	 Qx1bKI1MlWcKCJ9QQQ89VkdkTNxVD6zd0fVSGrrAJoUAIhCraZ74fS5ZBOAjyZ6wZpgQh
	 DImAUvDWqo8z0BKM2Runz00kXfZ6M/rI3tF1OoMT4e1ittmb5+s2yR1OWl8DcQfosopB+
	 DNL1NrM2ddfYs+/We26kXGNyaiuiPy3r47KfMAEn5edLfCyiILWmZhyI3mNxYj3zEGDFz
	 wsp7SfFo7phkbnG2P6am1RH9QnvP9QzEyCzgonwZe2Prp+6gps23gk5MIgc4B0kHscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n1zS7ocs;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD42606A31A;
	Sat, 12 Dec 2026 04:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n1zS7ocs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fc
	3Nl3QrAs8gYxLYSYnnpqU0nX/dr8atFiWyOEaicEg=; b=n1zS7ocs5DsUbhEEKG
	cjuTqmEbtvTBStZngMTV7gwtbSbNeLNmlNREOmwAcRWom9DVdU7pHqIoSrZHOpqp
	zgIrx10v6OdtDKqcwh0RbKOvPSBPPqJNXW/A88mYNouptlZALCyBqT5AALgq+34O
	rUlwAoJYE3hJsRJcpv9Hhxf9Q=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBHJhJDxxxrP0yHOA--.55146S2;
	Sat, 12 Dec 2026 12:02:11 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: vim2m: allocate platform_device dynamically to fix module-unload panic
Date: Sat, 12 Dec 2026 12:02:10 +0800
Message-ID: <20261212040210.44352-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wBHJhJDxxxrP0yHOA--.55146S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryrWr13CFWfZF4fZrWUurg_yoW5WrWxpF
	W0yFWY9rW8GF4UGws7Aw4DZFy5CwnxK34S9F4UAwna9a45Ar98JFWvyFyYy3WDJ3yxXa18
	tw15Jr4xZF4DZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGrWwUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gPjNGscx0PFKAAA3k

vim2m statically defines struct platform_device vim2m_pdev in the module's
data section with .dev.release pointing to vim2m_dev_release() in the
module's text section.

When CONFIG_DEBUG_KOBJECT_RELEASE is enabled (as in Media CI virtme runs),
platform_device_unregister(&vim2m_pdev) during rmmod schedules
kobject_delayed_cleanup() on the embedded delayed_work timer inside
vim2m_pdev after vim2m_exit() returns and the module is unmapped.  Once
the timer fires, __run_timers() faults on the unmapped vim2m_pdev memory
or device_release() jumps into unmapped module text at
vim2m_dev_release(), causing a kernel panic.

Allocate vim2m_pdev dynamically with platform_device_register_simple() so
the device object and its built-in platform_device_release() callback
outlive module unload cleanly.

Verified in QEMU x86_64 with CONFIG_DEBUG_KOBJECT_RELEASE=y and
CONFIG_KASAN=y: unpatched vim2m panics on the first rmmod, while patched
vim2m passes 20 consecutive insmod/rmmod cycles cleanly.

Fixes: 96d8eab5d0a1 ("V4L/DVB: [v5,2/2] v4l: Add a mem-to-mem videobuf framework test device")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/test-drivers/vim2m.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/media/test-drivers/vim2m.c b/drivers/media/test-drivers/vim2m.c
index 459fd4aed..421f86106 100644
--- a/drivers/media/test-drivers/vim2m.c
+++ b/drivers/media/test-drivers/vim2m.c
@@ -78,13 +78,7 @@ MODULE_PARM_DESC(multiplanar, "1 (default) creates a single planar device, 2 cre
 #define dprintk(dev, lvl, fmt, arg...) \
 	v4l2_dbg(lvl, debug, &(dev)->v4l2_dev, "%s: " fmt, __func__, ## arg)
 
-static void vim2m_dev_release(struct device *dev)
-{}
-
-static struct platform_device vim2m_pdev = {
-	.name		= MEM2MEM_NAME,
-	.dev.release	= vim2m_dev_release,
-};
+static struct platform_device *vim2m_pdev;
 
 struct vim2m_fmt {
 	u32	fourcc;
@@ -1616,20 +1610,20 @@ static struct platform_driver vim2m_pdrv = {
 static void __exit vim2m_exit(void)
 {
 	platform_driver_unregister(&vim2m_pdrv);
-	platform_device_unregister(&vim2m_pdev);
+	platform_device_unregister(vim2m_pdev);
 }
 
 static int __init vim2m_init(void)
 {
 	int ret;
 
-	ret = platform_device_register(&vim2m_pdev);
-	if (ret)
-		return ret;
+	vim2m_pdev = platform_device_register_simple(MEM2MEM_NAME, 0, NULL, 0);
+	if (IS_ERR(vim2m_pdev))
+		return PTR_ERR(vim2m_pdev);
 
 	ret = platform_driver_register(&vim2m_pdrv);
 	if (ret)
-		platform_device_unregister(&vim2m_pdev);
+		platform_device_unregister(vim2m_pdev);
 
 	return ret;
 }

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
-- 
2.43.0

