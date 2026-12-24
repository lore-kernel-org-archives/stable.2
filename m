Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101979;
	b=3/TXeD8wMTqo4NAWCNu2oCyrTJFNZWU8tOKXwfRd+sJ42ZjmsrjyW7aVuiVJmSYBQrzT
	 E6zaJkuoTlbHw58MBEa7qFmo4fFZ+wGxSsSl1+ebJr8912pSlyhPDKUunFRx1PsTuTQbH
	 IjofqqqxEWUQ+sGNTau3OIocvsN8F0GOwuQzJ27wgVuxBvzG7HKeNa0+/jKzzQboMSvq4
	 YlTVkk1ZTEOL55BfPRuSrSgBvpU2hfoRgrkZ4oBuVSwRe9FKnGyx0GYzqvJ/iIc5baXBa
	 TQnt9+25BWEFY49tGlMqXbAPrbL6/J54z5M2q/UYwhb4C/pTBOxxNL6gUBqG/yWJRRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/yY7N5mcls3CZUb4T7DP8sMMf7UuoTegVtz9qedAFp4=;
	b=K1kWTCQHokkCmJtl3hbWq3yp7dcUNgK+qaruv6i6oGQS0zXJWmYQVDiZ+vMNPeAXYLyF
	 Z/fZlOTgRYiig1JJK+RltNSkEpgGyfF9LPeOw5T44riiCthi33zUkkDrfSlUP6TKpOVsP
	 l53jF/epA16oyMsVuFhMA9g583iTIeEj4yC2kTsJY9VqjVzaeuhOIH2mGA1JSEsC6kAvF
	 8vIujmjaUhAs5L5p+eCa+VpAtCJM97L+ZGl0fwize6Cd8Uk+SjEkf41kEKeHxiEDY0qFw
	 JBq4CpGPbTXaO6uhUkU7/i4VZDiBLBeCQPcHbDM/+GQ74udDytPaxi0Bx7Fs6YSeh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YbQBPL3c;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E8F606A334;
	Thu, 24 Dec 2026 08:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E8F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YbQBPL3c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798101979; x=1829637979;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/yY7N5mcls3CZUb4T7DP8sMMf7UuoTegVtz9qedAFp4=;
  b=YbQBPL3cqJeZ73WuH72qwUCaNlBHtd2O/belEq0I9EOhfxZ5fv4Pybnp
   w/rxYPaKchZUKlYi/rPyKDvUbB8j1DXtJyt3Hnhl3MqfDt/ZJZqryTsHJ
   3Xkz0XFrr+iiU464YaUJt1V4xMTrJZjJREoSdXK0VvPZdi7v2FI/cznqq
   G365bMuKtH2f3iFg1wZHrmhL5pRQQLPnXq3F714CbiyAfEsKv29+n/TUp
   EEoQXEbxwC/A9y+6Cv/klalUE7D8zYjmqbYwnHhIyNFCIQj2r1066Hx8A
   CYZIaz3+FqktfnRPwABsFy4mjEF8p546P2Vc3nGCzbM5F3O7NAiNOsiK7
   Q==;
X-CSE-ConnectionGUID: L0eIy1kkQNWuCOadAxr4zQ==
X-CSE-MsgGUID: MsN1dAeKRlm/Lhe8nNfaYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217755"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7217755"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:46:19 -0800
X-CSE-ConnectionGUID: PpPw8CLASVC5BfX0VYCw2A==
X-CSE-MsgGUID: JeXNZO8KRGSwThyzO7AOyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21422363"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 00:46:17 -0800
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
Subject: [PATCH 2/5] pps: generators: reject opens and report a hangup after removal
Date: Fri, 25 Dec 2026 00:59:19 +0800
Message-ID: <20261224170008.2261788-3-khai.wen.tan@linux.intel.com>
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

Keep /dev/pps-genN open while unbinding the generator driver. After
unbind, poll() still reports the descriptor as readable even though
PPS_GEN_FETCHEVENT now returns -ENODEV.

An open() racing with unbind can also reach the driver's open callback
after the source has been invalidated. It succeeds but returns a file
descriptor on which generator ioctls fail with -ENODEV.

Check the source under info_lock in open() and return -ENODEV if it
is already gone. Report EPOLLHUP | EPOLLERR from poll() when the
source is no longer available.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 474e17c36458d..9e1fa117a582d 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
 	struct pps_gen_device *pps_gen = file->private_data;
 
 	poll_wait(file, &pps_gen->queue, wait);
+	if (!READ_ONCE(pps_gen->info))
+		return EPOLLHUP | EPOLLERR;
 	return EPOLLIN | EPOLLRDNORM;
 }
 
@@ -134,10 +136,18 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
 {
 	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
 				struct pps_gen_device, cdev);
+	int ret = 0;
 
 	get_device(&pps_gen->dev);
-	file->private_data = pps_gen;
-	return 0;
+	mutex_lock(&pps_gen->info_lock);
+	if (pps_gen->info)
+		file->private_data = pps_gen;
+	else
+		ret = -ENODEV;
+	mutex_unlock(&pps_gen->info_lock);
+	if (ret)
+		put_device(&pps_gen->dev);
+	return ret;
 }
 
 static int pps_gen_cdev_release(struct inode *inode, struct file *file)
-- 
2.43.0

