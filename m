Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701789;
	b=g1gu/B3hj53lLAhlptFRF9DbNQJ1Km+XcSsfSnE+b/ANhYnYn3qMfHduHhrfob2SPzmn
	 xQug5gO1R5OcaxtMNtEr8LXiP8cqmfWP2EpmYVfcWB/c8TXzdgSnEo8k5LYnt9Dqc3k6W
	 OsrOSuqSbA/JKCAbvtpGdMAaZFZJsdrY5k33D948s8u8biOV/JNtHbuC4X4YOv6ZXiUEN
	 oj11GqxabIZvTr85PutfoZ0wkj7Chn3QlUoqVFMjDkhHA7NPHMDZ6rYUaSQX7qE0unc3J
	 ye4vagxkuW3fMRm8dZz2rZsvrpqIwjPgHS7XBDO5LKQbvNlJls5K3qn2DBT7p1nWzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701789;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v5eDx00EtiI1hjhuT0t4nuHJBzr1Zt/RJcnK60/SH6Q=;
	b=CUi5+4G/0+yWVO8CE4cJd8EJokAhv6z2eQFBFExjFy94Y9OnM5vWRG2nDnekzhtRes/e
	 tqm92bPT/379eu+aF/iCNCtVWO4CZhB2fCEjFCgbtq+GlbX6Ra7u2i811wm+GDoRakdvX
	 v3vQfU4a/zY1lrzjkQVdS8w6pvZKmMc3mjHJjV6HLczNNqEJU1iel6tHU25GPLX2M9gcY
	 mlJ/pmybzXmgwpF569wIPZd2StF/HE+ccUE53VWJWe7qHYC+H0vHq6uEH38gr2U4RI3De
	 vX8KOCunIsR47hfYQrdXmEjaVQw2hY250oMJJwam3hnzqYEIHN5oaWRdV1tZaDlgolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lv4K3RSn;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804BF606A6A5;
	Thu, 31 Dec 2026 07:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804BF606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lv4K3RSn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701789; x=1830237789;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=v5eDx00EtiI1hjhuT0t4nuHJBzr1Zt/RJcnK60/SH6Q=;
  b=lv4K3RSnKS9PsIM5e1BrENvHDSw3EhrS0/LMJZ1DoGCYD+g/wp42XAEL
   TDu0T+0WWIJJeH3Cl8xzLGzay/vTH4wEFRILrZS3GauwbPtTDLv6VAMZZ
   KzL5ElQBmzmnB9vHr4J3Va+ztiVC1yeLGthnbIODgvRVC4rNFABH2gQnM
   dzBBVoJ1Ewd+lTKrPDPapyafgFnxl37S/ylPY3En2PmypeqjlerfhpMiZ
   qwiE6zbzmHFpJ1hbhW5Dv3w4kzlP6BWtikhFWZ90KhB7G+eKgeWSe+YJH
   XizV7xtZI7dOqpg3mpOdSg0M4xEG1LmoV0MnqXuBy8JBMlqN6KWUkF5DT
   w==;
X-CSE-ConnectionGUID: lSb86XwTRwOszGoHDh6B8g==
X-CSE-MsgGUID: 44GCG2lRSZ6fZRIhg/61AA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626578"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626578"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:23:09 -0800
X-CSE-ConnectionGUID: FzK4Flt5RSS0URwPHa9oOg==
X-CSE-MsgGUID: WQsa/nwOQx28T8zsGq+AMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888290"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:23:06 -0800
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
Subject: [PATCH v2 7/7] pps: generators: register TIO source after initialization
Date: Thu, 31 Dec 2026 23:36:17 +0800
Message-ID: <20261231153637.3736847-8-khai.wen.tan@linux.intel.com>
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

Registering the TIO source makes it accessible to userspace before
probe has mapped the registers or initialized the timer and spinlock.
An enable request can therefore use uninitialized resources. If the
mapping fails, probe returns without unregistering the source, leaving
it pointing at driver data that is about to be freed.

Now that pps_tio_disable() updates hw_enabled without dereferencing
tio->pps_gen, disable the hardware and finish initialization before
registering the source. Return the registration result directly.

Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen_tio.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
index c3f31d9dc7f00..24905af393bd9 100644
--- a/drivers/pps/generators/pps_gen_tio.c
+++ b/drivers/pps/generators/pps_gen_tio.c
@@ -214,10 +214,6 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
 	tio->gen_info.get_time = pps_tio_get_time;
 	tio->gen_info.owner = THIS_MODULE;
 
-	tio->pps_gen = pps_gen_register_source(&tio->gen_info);
-	if (IS_ERR(tio->pps_gen))
-		return PTR_ERR(tio->pps_gen);
-
 	tio->dev = dev;
 	tio->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(tio->base))
@@ -229,7 +225,8 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
 	spin_lock_init(&tio->lock);
 	platform_set_drvdata(pdev, tio);
 
-	return 0;
+	tio->pps_gen = pps_gen_register_source(&tio->gen_info);
+	return PTR_ERR_OR_ZERO(tio->pps_gen);
 }
 
 static void pps_gen_tio_remove(struct platform_device *pdev)
-- 
2.43.0

