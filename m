Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701787;
	b=xwK7OqPc1UV3Pe8TnpSunT5wwQTPBpTVzRGpalsqUmOmVNuPLoJLQA9I8SLR2Fi2+1Az
	 xzJ7FbRQNpVJkTWB3WgJU8x1yaeurFVuEP+4ct6I9wBhef5xI48Jhs8tNVl+rHhCzAxJz
	 mL/tEa1yf4h6Ll+f9q1ixHbG6+wQGWosYLYlQH/SnfmEL2U02vSZv5ltBorFUpcSvdhmO
	 e3BxUlJYfrWGnSMbUU2oS6oc64IrYCIEoZ38yHVZuLQ9tfypgPJvYfe3C9UoEFS9sTduV
	 LuFmUlAGedBw4l6pPQtQCfPFgbFlY+BmAn8gkx3cfiiItY0o7ignpHe94729fIKddnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l7FZBxGL52+fz+SXUN8OQizbRduAKOjzMXOhLOHe5iQ=;
	b=mVZi7HNRj3rEFDLeMep7AQuIT11VHzSOcVH5NveIK1vdNJ9p6Kg5XTKEHCXUA69wxD2e
	 Vjj5wLV7F7DxPaFNNkamXvu1tlnDW6LhUrXETs2jImyrpIgAIz4FnwCC+RZFYem1qOxJE
	 770fF3iCWkYSjkXo9tvtu0YpWs4dBS43eh7/BEgGs3Mrzor+nBAsjHKyt7xmiMYftIwWk
	 UBRvuOc1J+GHmPJA/PHpi7AIjgCGC9knSYJ2IneiqMEwfrWf8EPqjcEWWG8Rh+tWC/EXv
	 LpIi6bcSRKFDQbZEjjhUG265nOIUVskH5lCOxQao3Uno/BvfmcGlilGtKrgLE2wdqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a4cUIu7Q;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC5E606A6A1;
	Thu, 31 Dec 2026 07:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC5E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a4cUIu7Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798701787; x=1830237787;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=l7FZBxGL52+fz+SXUN8OQizbRduAKOjzMXOhLOHe5iQ=;
  b=a4cUIu7QUI9RfkOYkd/G/EvYlV5XifhHCLGuSmit8nJexQxT1HIpNMSX
   cRo0yuYwka+4QCFOazgFHeScZgh9g4gauSQTk3MtktJk15hu/eH/nITU7
   zbcK4g62L9pLjCyr+jCqWBAWML8ImwsqHCZwlWW+DKecEot+5qQ5nOFT3
   6ZbwWZKQIMa1x8yFMe4hGubDsPL7ItuSNzcz9lSKP3jCSgrn5P7+5CMN4
   Z5XHtFsc6BjFDZwEhyq7c2gNrziR5opFdwZuwBrJKiNokLYVrxVHaCekZ
   rFMzrW77wCaon/gDWTjGs6KnWitni4CbU/x/+vxiegTiaf99qfeYB8o5J
   Q==;
X-CSE-ConnectionGUID: 5EdCvNVFSsuR2/rqxAHxtw==
X-CSE-MsgGUID: d+5ceXwfR926R7WCubS/zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7626571"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7626571"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:23:06 -0800
X-CSE-ConnectionGUID: 0vj8SaOoSuWmlF0JMHQecg==
X-CSE-MsgGUID: 0oLZdyweRBapKDEtX+pxxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20888276"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 23:23:04 -0800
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
Subject: [PATCH v2 6/7] pps: generators: stop TIO driver from writing pps_gen->enabled
Date: Thu, 31 Dec 2026 23:36:16 +0800
Message-ID: <20261231153637.3736847-7-khai.wen.tan@linux.intel.com>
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

pps_gen->enabled belongs to the PPS generator core, which sets it under
info_lock after a successful ->enable() call. The TIO driver writes the
same field too, under its own spinlock and from the hrtimer callback,
and uses it to decide whether the hardware has to be started or
stopped. The field therefore has two owners that do not share a lock.

This can leave the output stopped although an enable request succeeded:

  1. An enable request calls pps_tio_gen_enable(), which returns 0.
  2. Before the core records the request, the timer callback detects a
     missed pulse, stops the hardware and clears pps_gen->enabled.
  3. The core sets pps_gen->enabled to true.

The flag now says enabled while the hardware is stopped, so the next
enable request finds it set and does not restart the timer. The output
stays off until userspace disables and enables the generator again.

Leave pps_gen->enabled under the exclusive control of the PPS
generator core. Track the hardware state separately in hw_enabled,
protected by tio->lock.

When the timer callback stops the hardware after a missed pulse,
it clears hw_enabled without changing the state recorded by the
core. A subsequent enable request can then restart the generator
without an intervening disable request.

The core retains the state of the last successful request and may
still call ->enable(false) during teardown. The driver cancels the
timer but skips disabling the hardware if it is already stopped.

Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen_tio.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
index d4b360ee279e9..c3f31d9dc7f00 100644
--- a/drivers/pps/generators/pps_gen_tio.c
+++ b/drivers/pps/generators/pps_gen_tio.c
@@ -44,6 +44,7 @@ struct pps_tio {
 	struct hrtimer timer;
 	void __iomem *base;
 	u32 prev_count;
+	bool hw_enabled;
 	spinlock_t lock;
 	struct device *dev;
 };
@@ -81,7 +82,7 @@ static u32 pps_tio_disable(struct pps_tio *tio)
 
 	ctrl &= ~TIOCTL_EN;
 	pps_ctl_write(ctrl, tio);
-	tio->pps_gen->enabled = false;
+	tio->hw_enabled = false;
 	tio->prev_count = 0;
 	return ctrl;
 }
@@ -93,7 +94,7 @@ static void pps_tio_enable(struct pps_tio *tio)
 	ctrl = pps_tio_read(TIOCTL, tio);
 	ctrl |= TIOCTL_EN;
 	pps_ctl_write(ctrl, tio);
-	tio->pps_gen->enabled = true;
+	tio->hw_enabled = true;
 }
 
 static void pps_tio_direction_output(struct pps_tio *tio)
@@ -150,8 +151,7 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
 	if (now - expires >= SAFE_TIME_NS)
 		goto err;
 
-	tio->pps_gen->enabled = pps_generate_next_pulse(expires + SAFE_TIME_NS, tio);
-	if (!tio->pps_gen->enabled)
+	if (!pps_generate_next_pulse(expires + SAFE_TIME_NS, tio))
 		return HRTIMER_NORESTART;
 
 	hrtimer_forward(timer, now, NSEC_PER_SEC / 2);
@@ -177,10 +177,10 @@ static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
 		hrtimer_cancel(&tio->timer);
 
 	guard(spinlock_irqsave)(&tio->lock);
-	if (enable && !pps_gen->enabled) {
+	if (enable && !tio->hw_enabled) {
 		pps_tio_direction_output(tio);
 		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
-	} else if (!enable && pps_gen->enabled) {
+	} else if (!enable && tio->hw_enabled) {
 		pps_tio_disable(tio);
 	}
 
-- 
2.43.0

