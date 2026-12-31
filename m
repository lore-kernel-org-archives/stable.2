Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701784;
	b=Wpngz2CmA1Lw8uVIMYbIsdosQhNnUJopN3KjFlE+NFgyUGca3og0GRFflBTz/w41DhjS
	 aeQi2v8XaWbDDGTTXVDfeqUEbqyEvGA2QPhQ0RZNmIl7yD/ZPFwN109idq+g7u2BObeTO
	 rdfBmpOt2naFpl/nusSp0uwc/mZySThaRhBE5NpkulbZREAhFs5dkekkcoZYicf+ErsIF
	 cadmDuBLt21LPKe762hq6BFOADncsITbTKQ023NBtiIg93r8TZoTtyFitCWfiDnj65kPM
	 5JF4SBmGsd2fz1DO22jZjVBq1y1ZGP6+R7i7fncZbULYF7g5SG7TtJ2BpHLF4tVXaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CVAca0aFNjAwv9IIIuz61jJ2y5QPbsG/W9obrWsa180=;
	b=qgrzZRLLQWAh9FyML6FOv0sKh9lOqU22LOaXoKqNgABeNjVBRjNqpSEJU+hBdnliEVZD
	 1IrdSgD0y7AX5KCTWPZDoLa4m0gHIuFZbvqU+ALLY1XsPOwGaMvRZshi3XOJgiVwsUyc5
	 YbOmW8919QI5HDUuYHJLIjgYJiRqYNW2GumayATP3C95+Bi5imVtX9Y5/GHkjJ7U6RxGU
	 1ZCj9tK3M8e4coe0h8jobldH6xihXqbfedwVTu3HWXWOEVdo0HqoT8e/Z3NXL12VfeElh
	 y09QgBZhuPDnDO9RV5QOmuUHsYrQI3zncWBuPXOScFop5lFH0LV4ibgAuIUH8MvWyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DMzBI8yJ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2588C606A689;
	Thu, 31 Dec 2026 07:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2588C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DMzBI8yJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701784; x=1830237784;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CVAca0aFNjAwv9IIIuz61jJ2y5QPbsG/W9obrWsa180=;
  b=DMzBI8yJTaUk0kzLuWrI7R3/wdJnjDVw/CQYICyYj2osE6fKYpz4ZNNK
   KofYLCXpUj6BWn+rTYLUAOj7929on6uaV3jRFhjha5MXnkxfEhRoZmg0g
   LCcMKilEgqlPfU7wJ5nYcYqZEzrKQc1wi0ctW4llPbmsQmD0UHSjW2izv
   tSJZ00FnkRTCPWO3PWZmP//gjZc+rXMiGQ+w6LqaoBYkYHU1ddXNXMHO4
   +4DxOc43/Lgs/ntZc5TwaV+peQ7vmhS3yD48r2NSEx4nJT1A+tdZcXqMH
   Wfrof2TX9l4y8NTEE+AZLOujaArsMvawZMvoAmOzGzz8WsMhBV6VUFzs+
   g==;
X-CSE-ConnectionGUID: pUGijJEeQlm/Z5guWTgINA==
X-CSE-MsgGUID: PU0rfMlMTIGVaMxQO+bPSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626567"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626567"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:23:04 -0800
X-CSE-ConnectionGUID: Ay7G0tKhRxCViLmGdxIqug==
X-CSE-MsgGUID: /jWo5zFFTguOVtQsJXge2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888251"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:23:01 -0800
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
Subject: [PATCH v2 5/7] pps: generators: cancel TIO timer outside spinlock
Date: Thu, 31 Dec 2026 23:36:15 +0800
Message-ID: <20261231153637.3736847-6-khai.wen.tan@linux.intel.com>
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

Disabling the TIO PPS generator through sysfs or PPS_GEN_SETENABLE
can hang if the timer callback is running on another CPU.

pps_tio_gen_enable() calls hrtimer_cancel() while holding tio->lock.
If the callback is waiting for that lock, hrtimer_cancel() waits for
the callback to finish, but the callback cannot proceed until the
caller releases the lock.

Cancel the timer before taking tio->lock in pps_tio_gen_enable()
so that the timer callback can finish.

Userspace can still issue enable or disable requests until the source
is unregistered. Protect pps_tio_disable() with tio->lock in
pps_gen_tio_remove() to serialize hardware access with those requests.
Keep timer cancellation outside the lock here as well.

Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen_tio.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
index c6d41fb2105f4..d4b360ee279e9 100644
--- a/drivers/pps/generators/pps_gen_tio.c
+++ b/drivers/pps/generators/pps_gen_tio.c
@@ -173,12 +173,14 @@ static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
 		return -ENODEV;
 	}
 
+	if (!enable)
+		hrtimer_cancel(&tio->timer);
+
 	guard(spinlock_irqsave)(&tio->lock);
 	if (enable && !pps_gen->enabled) {
 		pps_tio_direction_output(tio);
 		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
 	} else if (!enable && pps_gen->enabled) {
-		hrtimer_cancel(&tio->timer);
 		pps_tio_disable(tio);
 	}
 
@@ -235,7 +237,8 @@ static void pps_gen_tio_remove(struct platform_device *pdev)
 	struct pps_tio *tio = platform_get_drvdata(pdev);
 
 	hrtimer_cancel(&tio->timer);
-	pps_tio_disable(tio);
+	scoped_guard(spinlock_irqsave, &tio->lock)
+		pps_tio_disable(tio);
 	pps_gen_unregister_source(tio->pps_gen);
 }
 
-- 
2.43.0

