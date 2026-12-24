Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101977;
	b=EWu1+Tty+DhIwJxOLJqlbBXSswEn3qt1oYP99/dH6+sV7Up2Urtz/cPLBGzsfCwRlxPY
	 ZQ9E739gqBtgMXqZxUnzV4aXGnzLgQM6/em11xuXW2idOcyBpKJIC9FOoJlftIBwylWwH
	 PXuYa03C334XtaSTxrEfm/8N9+GJ9mctW+/KSdQ/bbFIt1yP8NrjA7FIYSPAJ2DnOAVWB
	 3KtHgibf/YrG0oDnBkcVgMpntS5uEGyhXO4Ufo+UWLvYO4l4mMFLgNB1NX8Kn1Vism5BD
	 ipFMzeaWsmLsMwK+4ESpMyJw58GKPJrAwqdvgYzuPXxMO0EBOwWa24cy32Zu9BDiXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s4NkQgV0Cy9jNojU/bl3jSN0Y1Aff4gGdgqzHJ/1LK4=;
	b=Vn1ds7WwDbpLCSIPIxx7r3BDClsWV0iQ+O9RfC9kd6hambS++B1hIL54SPBHJ7e3IRZq
	 c7ZA9QGz9d0PzwFVvR5Oq4dQA/AMz5Z/C0zdixqX1A8Thm++3UinrhIlm4BXuwqmW1Zlh
	 MFWDOkKjL4RMwBybq+Ia37kckcIzDsScFLqeK9U0B8D5fIMS3uRB0GpkJop29RYe9YsYW
	 bHL1K6HzWEqi0NtGkPkkv7whlHKFVSTaT1joOIzRzPFPXdWdx9fZQ8MwR028ZZcdkZHFs
	 xTiwZ7zc3iHOlwsIHDNXBzaDvXb6+T28lblqEHBshS4Vpd+ae3aWT6etd0GaHL6WIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gM5rqa7b;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD5A606A32A;
	Thu, 24 Dec 2026 08:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD5A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gM5rqa7b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798101977; x=1829637977;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s4NkQgV0Cy9jNojU/bl3jSN0Y1Aff4gGdgqzHJ/1LK4=;
  b=gM5rqa7bs06drb3G3kt9G3Me8DwON5BjzDQU2yuENLSR7mKtXwQQqzR6
   NwYkJmclWkvrp0hW1TCEECMdNZtjr7a1eZlgyKZonmDyfwN0TtazhgSUT
   3L9HR0kdHWKX65auuk3aOzctqUuvbbDi5fAkr+WW6sEBz9tmbbk6+YVJM
   Qk5J8btycAbREYO5TTPIZHaCCLEGQy+DwJw16+3CaN1NMtE3IJl81CPvK
   A9r8m0o/2Y+8A3kcQWET9XobUfL2URS1JL12n0sp8O98JyJmNJSEMEdJq
   pJU5fnZf+5d2jiFjmqr3LUzKXWjRIaIcIlK980OedwTFCe8yVw430I5ko
   Q==;
X-CSE-ConnectionGUID: 7YqXjB33QryO04QVPQoyyQ==
X-CSE-MsgGUID: p65URJKtSOuIVBqi9dYOkg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217751"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7217751"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:46:16 -0800
X-CSE-ConnectionGUID: keHfHl9vQymbmK6ZlWDfAA==
X-CSE-MsgGUID: EesBZtnLTzuuWwDyk9u5Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21422360"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 00:46:14 -0800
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
Subject: [PATCH 1/5] pps: generators: serialize sysfs callbacks with ioctls
Date: Fri, 25 Dec 2026 00:59:18 +0800
Message-ID: <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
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

On a disabled TIO generator, writing 1 to the sysfs enable attribute
while another thread issues PPS_GEN_SETENABLE with a value of 0 can
leave the timer stopped even though pps_gen->enabled is true. A later
enable request then succeeds without producing any pulses.

PPS_GEN_SETENABLE holds info_lock across the driver's enable callback
and the update of pps_gen->enabled, but enable_store() does not. Once
the sysfs callback starts the timer, the ioctl can cancel it and clear
pps_gen->enabled before enable_store() writes true back to the flag.
The TIO driver then skips restarting the timer on the next enable
request because it sees the generator as already enabled.

Hold info_lock across the driver callback and the state update in
enable_store() so that PPS_GEN_SETENABLE cannot run between them.
Use the same lock in system_show() and time_show() to serialize their
access to the source with enable and disable requests.

Unlike an open character device, a sysfs callback cannot outlive
source removal. cdev_device_del() drains active sysfs callbacks before
pps_gen_unregister_cdev() clears pps_gen->info, so the callbacks need
no NULL check.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/sysfs.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/pps/generators/sysfs.c b/drivers/pps/generators/sysfs.c
index 6d6bc0006feae..3a6ac27e4da7e 100644
--- a/drivers/pps/generators/sysfs.c
+++ b/drivers/pps/generators/sysfs.c
@@ -18,8 +18,12 @@ static ssize_t system_show(struct device *dev, struct device_attribute *attr,
 				char *buf)
 {
 	struct pps_gen_device *pps_gen = dev_get_drvdata(dev);
+	ssize_t ret;
 
-	return sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
+	mutex_lock(&pps_gen->info_lock);
+	ret = sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
+	mutex_unlock(&pps_gen->info_lock);
+	return ret;
 }
 static DEVICE_ATTR_RO(system);
 
@@ -30,7 +34,9 @@ static ssize_t time_show(struct device *dev, struct device_attribute *attr,
 	struct timespec64 time;
 	int ret;
 
+	mutex_lock(&pps_gen->info_lock);
 	ret = pps_gen->info->get_time(pps_gen, &time);
+	mutex_unlock(&pps_gen->info_lock);
 	if (ret)
 		return ret;
 
@@ -49,10 +55,13 @@ static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
 	if (ret)
 		return ret;
 
+	mutex_lock(&pps_gen->info_lock);
 	ret = pps_gen->info->enable(pps_gen, status);
+	if (!ret)
+		pps_gen->enabled = status;
+	mutex_unlock(&pps_gen->info_lock);
 	if (ret)
 		return ret;
-	pps_gen->enabled = status;
 
 	return count;
 }
-- 
2.43.0

