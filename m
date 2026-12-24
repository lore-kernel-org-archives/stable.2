Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101982;
	b=n0Glz3Ny+pyMd58KVnQgLKaU7HVkfiAOzY4eP2VrsYMbXJVwH1kXILaSKNW6BhBeewU2
	 sZ98KtP78ttP8pa2lME7YGaAA4Pvsej2Efg9UGzidEvqWt8/2uKM7g2kYAbm1gs0M1e8/
	 Afd6yUU01VGRqfhIk7HqunhnzQopAiCnk35ia5CsDjYE4DdB6m5BQAUuWqdaeJgJwn6Wy
	 c6VVwl5uGifanDG92L08q8Mpood0GJ/nt2Q2SFe1w7L28LB2d3nMW/mq7aOFx5xdOVMnL
	 7xfh2LAH/4VUCs7QL7SMnTpczdKhHBuNUYgw8bfTzg7GACFcD+eI5JmHC/b1p0jNI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101982;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/0hIvMMzrR+wg3rWScyy+IS6v8qPPox2KrVecKk4a3g=;
	b=XTAw76tUmSoldWgWA2/zMQPwk3zotkv+ZcDtfUk3mWb0pPxv181v2TjVQ3oTo4Vuf8Lw
	 1bW1yHguOIKRHYdJ8J95HtsrCi5RQlJPiLmPG9nR8mq4gAPPA0t984eT4RxkvhP2Yixie
	 KJmvgip2WT+USeIWlFPlIA5chFgH6VRYUPbVZTEebet0CPm/R8UM1Wo5n7Hub2fpR+ehe
	 UWbPXtU5FOZipMmJvyb75HNGjO+/AUQV8bRI8wvGUN2DZLcl5Z9QIX89dMyv2Mcj5C+Hg
	 09vIpcRaBT0Mi/T/BdyR/kgW3/CsuN/CFovCgEOQ0PH6+qCP70H3PlRYNIN9RbNF4lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cSByyJRV;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F56606A685;
	Thu, 24 Dec 2026 08:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F56606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cSByyJRV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798101982; x=1829637982;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/0hIvMMzrR+wg3rWScyy+IS6v8qPPox2KrVecKk4a3g=;
  b=cSByyJRVhKQEV2TiM9R4HkPsNTLfIwNLQysGSdhuz4T0rJlEIlcuHzrX
   LuDqfl7IOinpcnH8VPCXtOBZRnMxw2kW8tDa29hGPID/eJSEhrdg70jXf
   eOqOvuCx+iKDytJGB6sasbOacVT7wgFcsnvc8PEm8BXlQagYQviXLEtrZ
   slqD87dXd1iWajhujLDgEhfOanaRG+rimHhBts0heobeFoCX1ZKo6Al7C
   +mljFvjomcbJ4kT+7p5+llAnMDULe7Cy6/cY2X85YFPXcRfdxsJIMMboT
   CEjLe4P2XU1RqUmqtj4+SS+esDOGGjxHprLqsoEv8EIKzqqGjohBKbew6
   g==;
X-CSE-ConnectionGUID: Z4FptnVBSmWe9ermtjbnbA==
X-CSE-MsgGUID: 0bHeVXlrSIeFCvmzB7nL+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217761"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7217761"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:46:21 -0800
X-CSE-ConnectionGUID: r/r8uENoSS+4JpR01EzRgA==
X-CSE-MsgGUID: owvmhxj+T5+Sev95nXbXrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21422366"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 00:46:20 -0800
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
Subject: [PATCH 3/5] pps: generators: handle character device registration failure
Date: Fri, 25 Dec 2026 00:59:20 +0800
Message-ID: <20261224170008.2261788-4-khai.wen.tan@linux.intel.com>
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

cdev_device_add() publishes the character device before calling
device_add(). If userspace opens the device through an existing device
node and blocks in PPS_GEN_FETCHEVENT during that window, a subsequent
failure of device_add() can leave the ioctl waiting indefinitely.

The error path drops the device reference without clearing the source
or waking readers. An open file keeps the PPS device alive, but not
the driver's private data. A later ioctl can therefore access freed
driver data and cause a kernel oops.

On failure, stop the generator if enabled and clear the source under
info_lock. Wake event readers before dropping the device reference
so that blocked PPS_GEN_FETCHEVENT calls can return -ENODEV.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 9e1fa117a582d..8f68061b86984 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -219,6 +219,12 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
 	if (err) {
 		pr_err("failed to add char device %d:%d\n",
 				MAJOR(pps_gen_devt), pps_gen->id);
+		mutex_lock(&pps_gen->info_lock);
+		if (pps_gen->enabled)
+			pps_gen->info->enable(pps_gen, false);
+		WRITE_ONCE(pps_gen->info, NULL);
+		mutex_unlock(&pps_gen->info_lock);
+		wake_up_interruptible_all(&pps_gen->queue);
 		goto put_dev;
 	}
 
-- 
2.43.0

