Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940737;
	b=TivI9hQNN+T3/K8/gSXcJaVSLviIg/AD/izgk3DmUtr/BQYJH+qUE1X+lcQ3f09V2or6
	 FtJX1fnlSbf3EFhT5D5tflH/kKZRpziTBJp+pPb3cHc59S47b0A0s8RNxERafSnF3Qz4R
	 1CRLff/bZdHjkleE+ws+VZWHMXyCeDn0QDZjkYtmtbPtYZJnhHSy2Zcew/deCbS0eSJxp
	 c/7ip+QVByrwCQPZw5+3O/upBjl3dqyEKdK1+jKXgoPavssWb3ysITM7SMDkE/m9i5XHc
	 iaYmFQ55cO9khN7tz5FaLLdGqq+h5MMBG8yeFglSFdWojeNmEd8b9J/PBuVTb4Aqkpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940737;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7E7PFS2xsz6lzjVufR3LH0fdJL3TszDKGhm2c2oaxp0=;
	b=N9RaeMDfRZyGfg6uzrapoQJrtjPikbPDmvuBDS6NcnpLI7sn0LALAdsFCbVivF9gsqWM
	 MKriE7ObVm2KG9NUHp290s77U4EeL2V5Vh5kSUDN1ytbLWgvzspz1oL2Q9cDFTyI2cufO
	 /KXQ0uszVdYWH4i8AnRIscHJzt3an/heccNVAIjzxuPW82v6EQvBsgP38nWUShV9mbk4c
	 rq0BFLyYNf2buN9QL/J2QpkizHoorMnMozl62wE2bYRDxXYrfFCy4z3APTXjfuFz3pz9J
	 KFNhO3L24VFNNRfywp9PlwRo7QNc4BnK0H0bWgKSSBsVfeIY/xXnRUpyhH8UeIiC38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oCCnqV0J;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C996C606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C996C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oCCnqV0J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797940736; x=1829476736;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=7E7PFS2xsz6lzjVufR3LH0fdJL3TszDKGhm2c2oaxp0=;
  b=oCCnqV0J1Ii+FpUL+gi8pRE7X/z0fm6Y+8AjWV/4sWeS5rAVI/Yen1x5
   SnKQwGrCOVvQHRL6uPPq4oM/9gPVFfwsvyeHJn80glyM/HaL5RMdx2Xv0
   QoVZFDz3s0j4PNKaB0ONn856vKZVTwrcgVcHzo+RQ2NoX1I/79Pc3yJLb
   eVhwohZvYjC3+WhOoInFT1XH2zlLK4mQ3FoV7LmnaXycN1MtwigOUlk1f
   kg3/wKXLWjNH032XMYIVuQRSGpaLJUwACA5aZtg3WqUIRFjLlV4TZMk60
   ppeWWsVNGEKKZNN0xlXCgExzSQbGQl/4Wj7ZB6FoU4GgWy+hNo+V5STOT
   w==;
X-CSE-ConnectionGUID: yBz6AnEKR5GDuh+jwXhHLg==
X-CSE-MsgGUID: rrXb6EWZRFqANaGb9Z5DXA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7086272"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7086272"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:58:55 -0800
X-CSE-ConnectionGUID: HfUnaAwGR5mm5hIntIr+Ig==
X-CSE-MsgGUID: KmT6Uum1RHW7G8hzaYomyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16159758"
Received: from intel-nuc8i7beh.iind.intel.com ([10.223.163.88])
  by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 03:58:53 -0800
From: Arun T <arun.t@intel.com>
To: Sakari Ailus <sakari.ailus@intel.com>
Cc: Miguel Vadillo <miguel.vadillo@intel.com>,
	Jimmy Su <jimmy.su@intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Arun T <arun.t@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] usbio: raise bulk-in completion timeout to 1 second
Date: Tue, 22 Dec 2026 17:18:24 +0530
Message-ID: <20261222114824.226424-1-arun.t@intel.com>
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

The USBIO bulk-in completion wait can time out while the bridge responds
to I2C requests during runtime resume. Increase only that wait to
1000 ms and keep the bulk-out transfer timeout at 100 ms.

Convert the bulk-in timeout from milliseconds to jiffies at the
completion wait call site.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Arun T <arun.t@intel.com>

---
v4:
 - Add Fixes and stable tags.
v3:
 - Increase only the bulk-in completion wait; keep bulk-out at 100 ms.
v2:
 - Use a millisecond timeout value and convert it to jiffies for the
   bulk-in completion wait.

 drivers/usb/misc/usbio.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee3..8a3191ce8ff9 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -13,6 +13,7 @@
 #include <linux/completion.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
+#include <linux/jiffies.h>
 #include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/string.h>
@@ -40,7 +41,8 @@
 #define USBIO_PKTFLAGS_REQRESP	(USBIO_PKTFLAG_CMP | USBIO_PKTFLAG_ACK)
 
 #define USBIO_CTRLXFER_TIMEOUT 0
-#define USBIO_BULKXFER_TIMEOUT 100
+#define USBIO_BULKOUT_TIMEOUT_MS 100
+#define USBIO_BULKIN_TIMEOUT_MS 1000
 
 struct usbio_protver {
 	u8 ver;
@@ -292,7 +294,7 @@ int usbio_bulk_msg(struct auxiliary_device *adev, u8 type, u8 cmd, bool last,
 
 	bpkt_len = sizeof(*bpkt) + obuf_len;
 	ret = usb_bulk_msg(usbio->udev, usbio->tx_pipe, bpkt, bpkt_len, &act,
-			   USBIO_BULKXFER_TIMEOUT);
+			   USBIO_BULKOUT_TIMEOUT_MS);
 	dev_dbg(usbio->dev, "bulk out %d hdr %*phN data %*phN\n", act,
 		(int)sizeof(*bpkt), bpkt, obuf_len, bpkt->data);
 
@@ -305,7 +307,8 @@ int usbio_bulk_msg(struct auxiliary_device *adev, u8 type, u8 cmd, bool last,
 		return obuf_len;
 
 read:
-	ret = wait_for_completion_timeout(&usbio->done, USBIO_BULKXFER_TIMEOUT);
+	ret = wait_for_completion_timeout(&usbio->done,
+					  msecs_to_jiffies(USBIO_BULKIN_TIMEOUT_MS));
 	if (ret <= 0) {
 		dev_err(usbio->dev, "Bulk in wait failed: %d\n", ret);
 		return ret ?: -ETIMEDOUT;

-- 
2.34.1
