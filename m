Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701775;
	b=OLpLjHUYrpLQqSTRDpGvht69254zZXRScI3oLgw//vyEFOmfHIXbDR+YuuaDxY5WSekC
	 0JoGzvl8SolZbF0T0HeKSy/pJFcE1PZ8cW0avkMlr9pWr6JtDHlthFZLvhHi9UZGDkp4+
	 LAvS9Dpcx11wEFEZVcU1WzgIkVbtExOY6ZS2EMjQt6/LcuJBLcd0sMHoFWNFsNKjOMJO5
	 X37Daic5/tz2ZQuXesCqXAZ4L9LZSvqcPOD2Irx/PMLiaUsQ7w9DkV5VNvr4d9V9ADoxg
	 LkqJUQJGtaNNJ7WFBMqAK69BOmoRHyrigfvBt5k6D4V6dFs0RroY5jdlLTHpSudOgeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1iwRd/PNB1DN8oLRiw+1hyLRujUQAi18LoHUNCc6S4c=;
	b=5hAcD0J5plGer8L3g5OhvBDPenq+KwQEvgNgbiPbDJLAjveUGQIQQfgRRZYz48b5GrkM
	 GU23YKUYmy629LHZzizvjzEoY8FYBR7ZIwzcZbN6MiRfKiJke6h43TglE8gekIUYe/THY
	 ti9JfMTvyvMlP4+CNq5yC3yEkdwbnCE6R/0uUOhAkYYBj4+VQvUn42iisbbYTPzCbWbc4
	 uFd8UXoDmYvvLMVuGjPk7ah6LE0Er2w8Yo5APqxx60bpy6KuTofDTpoi9qFqcp0jOrlYU
	 fuX9E6DWQhqlXyG7UmgtMQWx1HpU1/pbiaCEOH7mSbha3Q6OHhm6iGo8v1Ej+Dt6T3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PKPzv36o;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C556606A688;
	Thu, 31 Dec 2026 07:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C556606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PKPzv36o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701775; x=1830237775;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1iwRd/PNB1DN8oLRiw+1hyLRujUQAi18LoHUNCc6S4c=;
  b=PKPzv36o0e+WfEEqFBzuHZGiJ0eR+apVOKt9WfwA8K6t6JDirnVxIqTu
   0A1dfvOr80fH4MtFQz++7k+dMUE4bDFmFm6KLnm9WOtA4yhQevFE5rc9v
   wfFYLLk6uUhf5ASYK6xe/IqY5SAeDmzbf1pPkZfs7I1Bpw/xMJmzjR6dN
   iaeT7NSfoyEK1FogS10oDLIRk6kFCQawxXtrucsmv+VpR+8CI/lCINDez
   rj+aqMHpeEfVKhPu4zqtcAZU9dChUHJV7uuU/jgShTnW/7Loo1v6UN5Hu
   C/m4I7f4ND21BP2q9Z5VAjliKw5zxauoW02KwQoL0BM2Zoze5yP8n/PwA
   A==;
X-CSE-ConnectionGUID: hGnj4iQBQ3GzRbyMB27piw==
X-CSE-MsgGUID: D5xRnETnQ4WzTCEkAOxBnA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626549"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626549"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:22:54 -0800
X-CSE-ConnectionGUID: +/F/HTzfR5eZjB7MwoLovQ==
X-CSE-MsgGUID: Grq9FWyKQb6Y0WbLbXPWLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888179"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:22:52 -0800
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
Subject: [PATCH v2 2/7] pps: generators: reject opens and report a hangup after removal
Date: Thu, 31 Dec 2026 23:36:12 +0800
Message-ID: <20261231153637.3736847-3-khai.wen.tan@linux.intel.com>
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
 drivers/pps/generators/pps_gen.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 474e17c36458d..2a9406232742d 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
 	struct pps_gen_device *pps_gen = file->private_data;
 
 	poll_wait(file, &pps_gen->queue, wait);
+	if (!READ_ONCE(pps_gen->info))
+		return EPOLLHUP | EPOLLERR;
 	return EPOLLIN | EPOLLRDNORM;
 }
 
@@ -135,6 +137,10 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
 	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
 				struct pps_gen_device, cdev);
 
+	guard(mutex)(&pps_gen->info_lock);
+	if (!pps_gen->info)
+		return -ENODEV;
+
 	get_device(&pps_gen->dev);
 	file->private_data = pps_gen;
 	return 0;
-- 
2.43.0

