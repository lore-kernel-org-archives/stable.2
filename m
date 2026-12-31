Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701781;
	b=SbpNgvp5UU75vcE1H0qeI8V8e9EHzgYRMjPuufRyCvl9uO6oaPV8lo3PAfwOCzJpdLWd
	 xZMKHSEat0Jq8NR6G1xuFAYF0s6cDfPwJsDFBx/kRcCLw9W0dFHqB26h05/GZbN5nscp6
	 eV39NIhZPezU4sFIXub/ut4fzf/XInxEuG/6Z5VuOMqpZ8DBolMCbsH1ADfSzeW+tALgy
	 GgTIu/T5eNEyN3L7dY8LTB0GSXAqgDRVWU9QoJZ4tPN9WBaQ9iAyViKBOst2tiXMTdWSI
	 xeLM19RrXQ2PBLEaENZUgp8CKODQ0VoTkZNqLIZSPvv/tjYwd4N15BMVI4lDt0xkhmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701781;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6CqO9E02a/k4G5xV571elTnsaJEN9S8KhYaQ8UDSAxY=;
	b=TAfFEACa6hX6Az43026ZU/LVPFvsiQyTgIy2vlpzZtHV7ivpWrE0n2lO+m7PZEWh+Y0/
	 lLIttLjuv2K3Z17+1xp8hXsLxCqRLKCikrJs5nMOTyAxPTO+6ghDttZ3/7KUB3TYaMCen
	 w32NqHUa4kCwKsFgXhsRcXglBJj0ZVkFvq5cEDHpk4vusay12t32v1wsDGS/6yptfY9GE
	 cuzTOgkLnLjOBVNgRk28L1ASPhHl2EMH8mR1ddTWRHvPH7HQT9I0nfvkq9hig9+7sYTfl
	 Wudjuj4tHNEzW1en/Xwg//c1/wG0AR8y4JmjTJO4SZkF72t724+yoFweybSfgCOCUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NMyOzP4i;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFE3606A68D;
	Thu, 31 Dec 2026 07:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFE3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NMyOzP4i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701781; x=1830237781;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6CqO9E02a/k4G5xV571elTnsaJEN9S8KhYaQ8UDSAxY=;
  b=NMyOzP4i8gElZr4mhDvzAFtdVkJEFh1fJbKAOQDulzLcJYKZD21Ku7Nf
   AUaJBwDtYuBRW/sbxSnw6sqjqsev6ySGuCuQFQHPG2RNrLmDFa75mXjpu
   doVwLnKdH5Bxq7D5wksy0fXqnE1nbbXgfv0NUbZnwpUSj5gajROEJOZyo
   43zuepctZFsfUQhSdR/QzLFYedhpMZAHVA76kb+truYBasKNPlf7Y3xX9
   hjEn/7p4w/9P4DN8YIi+Jwp8C2zNgYaRNpS9qkjCdeybawbuWsSRN2fHL
   rshPFQg4ePQz3iqOEb/5X3TIhUBBuAZp/ZmaFznCtBLYs4kIqPqBOLlI6
   g==;
X-CSE-ConnectionGUID: 0DPDpYjSSHmFy6CsaOiDRQ==
X-CSE-MsgGUID: 3bUjrNl3TumLBYT2WMlX0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626561"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626561"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:23:01 -0800
X-CSE-ConnectionGUID: iemoHIZ2TBK4xfREG0hJ9g==
X-CSE-MsgGUID: eNyLyERsQ2yWxqiLPXOuxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888229"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:22:58 -0800
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	david.zage@intel.com,
	weifeng.voon@intel.com,
	hong.aun.looi@intel.com,
	christopher.s.hall@intel.com,
	khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/7] pps: generators: handle character device registration failure
Date: Thu, 31 Dec 2026 23:36:14 +0800
Message-ID: <20261231153637.3736847-5-khai.wen.tan@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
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

From: Voon Weifeng <weifeng.voon@intel.com>

cdev_device_add() publishes the character device before calling
device_add(). If userspace opens the device through an existing device
node and blocks in PPS_GEN_FETCHEVENT during that window, a subsequent
failure of device_add() can leave the ioctl waiting indefinitely.

The error path drops the device reference without clearing the source
or waking readers. An open file keeps the PPS device alive, but not
the driver's private data. A later ioctl can therefore access freed
driver data and cause a kernel oops.

Extract pps_gen_stop() from pps_gen_unregister_cdev() and call it
when cdev_device_add() fails. Both paths now stop the generator if
enabled and clear pps_gen->info under info_lock. After releasing the
lock, wake event readers before dropping the device reference so
that blocked PPS_GEN_FETCHEVENT calls can return -ENODEV.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen.c | 46 +++++++++++++++++---------------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 630bc8db53c84..dc3a3bfeb25e2 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -180,6 +180,29 @@ static void pps_gen_device_destruct(struct device *dev)
 	kfree(pps_gen);
 }
 
+static void pps_gen_stop(struct pps_gen_device *pps_gen)
+{
+	/*
+	 * An open file keeps pps_gen around, but the driver may free info as
+	 * soon as we return. The sysfs files are gone now, so wait for the
+	 * ioctls using info and make later ones fail.
+	 *
+	 * The driver may have stopped the generator before calling us, but
+	 * userspace could have enabled it again since. Nothing can enable it
+	 * after this point, so stop it here for good.
+	 */
+	scoped_guard(mutex, &pps_gen->info_lock) {
+		if (pps_gen->enabled) {
+			pps_gen->info->enable(pps_gen, false);
+			pps_gen->enabled = false;
+		}
+		WRITE_ONCE(pps_gen->info, NULL);
+	}
+
+	/* Wake up the readers in PPS_GEN_FETCHEVENT, they fail now as well */
+	wake_up_interruptible_all(&pps_gen->queue);
+}
+
 static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
 {
 	int err;
@@ -218,6 +241,7 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
 	if (err) {
 		pr_err("failed to add char device %d:%d\n",
 				MAJOR(pps_gen_devt), pps_gen->id);
+		pps_gen_stop(pps_gen);
 		goto put_dev;
 	}
 
@@ -235,27 +259,7 @@ static void pps_gen_unregister_cdev(struct pps_gen_device *pps_gen)
 {
 	pr_debug("unregistering pps-gen%d\n", pps_gen->id);
 	cdev_device_del(&pps_gen->cdev, &pps_gen->dev);
-
-	/*
-	 * An open file keeps pps_gen around, but the driver may free info as
-	 * soon as we return. The sysfs files are gone now, so wait for the
-	 * ioctls using info and make later ones fail.
-	 *
-	 * The driver may have stopped the generator before calling us, but
-	 * userspace could have enabled it again since. Nothing can enable it
-	 * after this point, so stop it here for good.
-	 */
-	scoped_guard(mutex, &pps_gen->info_lock) {
-		if (pps_gen->enabled) {
-			pps_gen->info->enable(pps_gen, false);
-			pps_gen->enabled = false;
-		}
-		WRITE_ONCE(pps_gen->info, NULL);
-	}
-
-	/* Wake up the readers in PPS_GEN_FETCHEVENT, they fail now as well */
-	wake_up_interruptible_all(&pps_gen->queue);
-
+	pps_gen_stop(pps_gen);
 	put_device(&pps_gen->dev);
 }
 
-- 
2.43.0

