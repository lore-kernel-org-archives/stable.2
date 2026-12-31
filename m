Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701778;
	b=y24UKe9fVHN6QXXyCkdNDpUTn8lOxM1Yhc+kq1OiDraOkA6m7+1fhB7spyZxizkpOt5L
	 A/wFK+OWTJZ99sYWakgTJyT/DPaS60O0T93TvLVikjuBzVDIHvufBZ+apfsr9gX/oRGG2
	 cGyxKV7oaBGOJZt90n2apQrWGT9AQhNUyGnfTMe8KSkSFNVM28FfkslBeHiGQBknBujrZ
	 HRsN2/3Phf/OhfM6SecCj6ICzXY0GvWzg54is7Q5GL9LDHfel4VlcUbNv+5KuBBM+ZXt4
	 FxDI/+SLsIanulXcmUgtQ2bFoIACdQK/mDJEzUpPlGEQ8CRgNGszYYMGWYZA8o4051A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s/ah3IDwEpOtTThcjG22N69f8wvMha8AZ8a4MpdGOwQ=;
	b=SQB6QZ1wT2824PiOanL0wye+yX810xOX45wWcAbMs0EzsXkaqEiOL+I15JLwmH6javjl
	 amPrwGJSe/7fIdVZ0O4VbQzJasTPVzWkrTHbG+GXaK0bZvRjQVEEnr1oMi623Ti7jKt6d
	 d3a75lME3W7lrfVdnNbPKzsUrtVcOOguAXvZEP/aKwC6iQIFcIUYGpoEvgZ1rf4ORHsxq
	 tLz6VrLMERC6EfwdGEzVTbHZztsvYhFFSOLIVT0SZyHwsdHkiCVjTA2ZYnn5JV/tdTjf7
	 9N1WZgWXffkkr3JB5Napslt3FteLpeCzbpLJHbDxLx3QbeFQtSfJHFziU+vH4fVg3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SzZun7FQ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED045606A68D;
	Thu, 31 Dec 2026 07:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED045606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SzZun7FQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701778; x=1830237778;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s/ah3IDwEpOtTThcjG22N69f8wvMha8AZ8a4MpdGOwQ=;
  b=SzZun7FQlP3PRsjSOkcU1jzTjzYUzfnNnp+ftfue8XmGNQAyENGmjMFH
   7zD1qRdyaUYndUysBDqUagv2D2YkxjGETzeG3saHBCHk1CBPg6ZmokggA
   U61rK+gf85TbDbqtN+LrGnG3H0rDIYboY7YPgeleA9/UcPC4CgXSQkD6Q
   SNXShD5lWfVMIxVVSpLOjBuUEr4AO6jxO7qQuHKqB5uOFJnCqRHoj51D3
   UJZXiV6l8RLdo7lEmvAsFUrol5DcgUUY5hI/v8QO8JcK2Ztvnzph1LcQp
   SGHG2EINVyhnD87PTJStTNaS+Dh0FzD9PuhPRe/jmXGrcHsbt388S6PAS
   A==;
X-CSE-ConnectionGUID: GrlZMumgQXuUZJ3mRAapKw==
X-CSE-MsgGUID: 8tjgI0E8RzapV9PskC2hyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626556"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626556"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:22:57 -0800
X-CSE-ConnectionGUID: N0bNR8MWRwmyFixTtJXtrw==
X-CSE-MsgGUID: +WV4kGqtRLSJCDRZEsTN9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888197"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:22:55 -0800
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
Subject: [PATCH v2 3/7] pps: generators: fix poll support
Date: Thu, 31 Dec 2026 23:36:13 +0800
Message-ID: <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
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

From: Rodolfo Giometti <giometti@enneenne.com>

pps_gen_cdev_poll() always returns EPOLLIN, so poll() on /dev/pps-genN
returns at once even when there is no event to read. The program then
calls PPS_GEN_FETCHEVENT and sleeps there until the next event.

Remember the last fetched event, as commit 12c409aa1ec2 ("pps: fix poll
support") does for the PPS sources, and report EPOLLIN only when there is
a newer one.

This is not enough, because PPS_GEN_FETCHEVENT waits for an event that
comes after its own call: it would sleep even when poll() has just
reported one. Make it wait for an event newer than the last fetched one,
so that it returns at once when there is an event nobody has read yet.

Found while reviewing the TIO fixes with Claude, an AI assistant, which
also wrote this change and its message.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Cc: stable@vger.kernel.org
Tested-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
Signed-off-by: Rodolfo Giometti <giometti@enneenne.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen.c | 5 ++++-
 include/linux/pps_gen_kernel.h   | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 2a9406232742d..630bc8db53c84 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -44,6 +44,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
 	poll_wait(file, &pps_gen->queue, wait);
 	if (!READ_ONCE(pps_gen->info))
 		return EPOLLHUP | EPOLLERR;
+	if (pps_gen->last_fetched_ev == pps_gen->last_ev)
+		return 0;
 	return EPOLLIN | EPOLLRDNORM;
 }
 
@@ -100,7 +102,7 @@ static long pps_gen_cdev_ioctl(struct file *file,
 
 	case PPS_GEN_FETCHEVENT: {
 		struct pps_gen_event info;
-		unsigned int ev = pps_gen->last_ev;
+		unsigned int ev = pps_gen->last_fetched_ev;
 
 		dev_dbg(&pps_gen->dev, "PPS_GEN_FETCHEVENT\n");
 
@@ -117,6 +119,7 @@ static long pps_gen_cdev_ioctl(struct file *file,
 		spin_lock_irq(&pps_gen->lock);
 		info.sequence = pps_gen->sequence;
 		info.event = pps_gen->event;
+		pps_gen->last_fetched_ev = pps_gen->last_ev;
 		spin_unlock_irq(&pps_gen->lock);
 
 		ret = copy_to_user(uarg, &info, sizeof(struct pps_gen_event));
diff --git a/include/linux/pps_gen_kernel.h b/include/linux/pps_gen_kernel.h
index c4d22b1af1186..5ea34195deb9f 100644
--- a/include/linux/pps_gen_kernel.h
+++ b/include/linux/pps_gen_kernel.h
@@ -52,6 +52,7 @@ struct pps_gen_device {
 	unsigned int sequence;
 
 	unsigned int last_ev;			/* last PPS event id */
+	unsigned int last_fetched_ev;		/* last fetched PPS event id */
 	wait_queue_head_t queue;		/* PPS event queue */
 
 	unsigned int id;			/* PPS generator unique ID */
-- 
2.43.0

