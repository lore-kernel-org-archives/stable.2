Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701772;
	b=ljIQoKSxMu8O4kd6I1W2EIjcrmY6kweGiQ6n1L9/IS7LdTREEjNFeO2EFAk3urRzVO7V
	 cgqqT0zmWaJG2G/zq3EqQpLUWK6klZJZnKLyh295UV5pQOKi2vGLQnDuzq8oX+ISMWjwo
	 nKFV+yQRbJVxvv+zxw3ZqwizL59308v7cpBMn9GBdszp2VqxRXBkGl45odW/1BKdStA1u
	 xiMyMZXPrCDfs9oM8Hx2DDedGdO3SudrKT0kJhVg1jASw6sGuUbVFQu+tuzN6BvyeNBgc
	 OEujCZ9ddBtq3EZtPd1m0o3abrdldRExmLcMreh839bALHA/x6eY6q3e9SpECGAvHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701772;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QvlmhExscDKAYFu0sRchgC3h3ZgPsYeFvjsUeY9ZeSo=;
	b=c6ODGGakvdDIjVkHz86hAw5ACYBiqxDNaWVmGjNI2fjFsGs1kX5kW/6Go5EQ4nmS+DVW
	 jMpXmSwynz3l5fz5Kk730CXYEe5b2rdXbXiuRaNd52rTdsj4wM2uCEi1GhdEEiUu4BZ8O
	 PR3M9LenxlA7BD5mMe4IcQRHl8B7mxQf02PDs7KLc3gq5f7VrGBKkDSn5IbyeWmesCsp5
	 4NH572tl168S48ZpDf2XccznTVJLTs1ZoaSYsK0WhDy1GsU8P6Joz3gUY9a7+GSML5Ekm
	 Md9Z9Op8vIIU2aiKCnDPwwcH59x+4J2Vqg0b79La0a/HmI4CzhY52HXTQkJlwjQUpmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iSBQkh/y";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FE4606A686;
	Thu, 31 Dec 2026 07:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FE4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iSBQkh/y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701772; x=1830237772;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QvlmhExscDKAYFu0sRchgC3h3ZgPsYeFvjsUeY9ZeSo=;
  b=iSBQkh/ycsxtY5X39CWjpnSYnFrtm1/8yy1i7zpk31G6guwesfKsN18f
   wxOF58E7Q0lYJEUzYYnJK8JMqFKF0AWQS7rzBSLs1OtIW1Jzsyqn+MC4F
   fEHyyRJsOUi9fLo298ALlqkcKDQR/LBCAwH/PMEOb59VBZPEQ70JDbt+u
   qi8L0Ro5mOPCo5YYp2j/xg43k3brdbmoMFehht2WX2QWmYzyIBl83+AtW
   ZjaQXHX9rXKXP9eyICAK8RoJqYaOlXHJspbW+AHzTWkiyNsTndZgLFBi5
   KqlKcEY+G8o4VLhw/1vsd1YCTg/OleEgx5H2ZnVjlfCcSgKqzDwijh9sL
   g==;
X-CSE-ConnectionGUID: LvL/ZRyjTnOuHjleqTMgWw==
X-CSE-MsgGUID: xocDwetbRDaPwRghkWNV+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626544"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626544"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:22:52 -0800
X-CSE-ConnectionGUID: l0rIYgvbSd6p3zFCEfm0Mg==
X-CSE-MsgGUID: BWsHUjM3RHS0z0la10pWtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888167"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:22:49 -0800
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
Subject: [PATCH v2 1/7] pps: generators: serialize sysfs enable requests with ioctls
Date: Thu, 31 Dec 2026 23:36:11 +0800
Message-ID: <20261231153637.3736847-2-khai.wen.tan@linux.intel.com>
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

Unlike the ioctl handler, enable_store() does not need to check for
a NULL pps_gen->info. cdev_device_del() drains active sysfs callbacks
before pps_gen_unregister_cdev() clears the pointer.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pps/generators/sysfs.c b/drivers/pps/generators/sysfs.c
index 6d6bc0006feae..14d8220a663ee 100644
--- a/drivers/pps/generators/sysfs.c
+++ b/drivers/pps/generators/sysfs.c
@@ -49,6 +49,7 @@ static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
 	if (ret)
 		return ret;
 
+	guard(mutex)(&pps_gen->info_lock);
 	ret = pps_gen->info->enable(pps_gen, status);
 	if (ret)
 		return ret;
-- 
2.43.0

