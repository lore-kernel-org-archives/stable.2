Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101987;
	b=Cnx/OuLgf1mzpeB7ymTZ7eDm+KncOC3T46WJaG4s6f9Gt6XZ6K4RHPFpKU8A09qdvMwT
	 Jml5QaqrfZ3t7ztES4FJKzqTFlbKosGWKHbozj9aCSGTjVrBAR5OmKh7UFrYzq3jM5Nh5
	 xIvwvgu/DLBkUIkeQxti+trfT1Fe4RmNRiVChpi9L6y499xixST5xuRyW5y4fpFPKN+Jm
	 40B0vCvm54x8nftaXMNIgVc9nPisgfYijeWRzQ1VEcC1Jw3wZRM9woh7wqpPTJyur0aio
	 dSQS+7oARLRNw9EiH396IqcJQTLJfGeKTzXT9RKanQ0vEKmn5y/PUK62EClSNwzPebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sxa9vIC6yL5zKkdwCorMmLvpy5KdXmCJecMKyOP/KBM=;
	b=q42Uvo9EWrzuBPoZSJ7v3y8N2TVCten+2mh49vKKUWgYzfK34rpU1cFz3JQI3aFT0K2C
	 urHn+6rE12EHySJ8KBaW6zLcXqAtdCx05V5GDCXnnCu9DvIoPIsUvkhwTtQYCqBY7Kwhk
	 t60kiaBpVrBNOPZX4S8tldfAtAYKHlrst1W/M2PMnhjIgISrUFZ8LVziB1UZ6xYttSUTc
	 XFAbNuehMNuFdfUJgKP9x6G/5M3PvolOFunNXFcp7NTbv56ZzhR5MggScXnpm6Uz7TYmo
	 Cp3PAd6aJqV6YWcBrEBCr1dBSSxANX7aK45s5bHx2kbJSTCyrI8Thbly2NUp8760jbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SVk6x3ay;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E2B606A6A7;
	Thu, 24 Dec 2026 08:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E2B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SVk6x3ay
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798101987; x=1829637987;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sxa9vIC6yL5zKkdwCorMmLvpy5KdXmCJecMKyOP/KBM=;
  b=SVk6x3ayluaWzckVHcO8IbGp1LIGTjxSv+hKRGMbL9BVBOccKHNUrlyd
   W5RrAee5k0EU9sKryIfYmYbES4GhsgDqnmU6p6t98tTBiBUWUwY/71gpR
   IP9HQhdwm6pyBSkXAfLumAWgozeIkMJA6WsuVyGW8y4a0mkKMt6vCagUY
   Ga1LCc49yGifUgQk8EXlktK0f1BrKzSVj927qhQ/YDZS5yI2uHN+K49Bc
   V67efaIwE4tTicPzsX8GoFDKkDg9j6JMeELldDNH5XgHqtQtKJTzpQIFX
   Lc5hSjrKJ5jOVvwn4xgYNQyqug6NVx/j62uOZ8buvcssYGpJ3syMziRE+
   g==;
X-CSE-ConnectionGUID: tKt3aTBQRr+YIn/n+70dfw==
X-CSE-MsgGUID: kGizQ5VbTym7Y4Ba/KjBMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217772"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7217772"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:46:27 -0800
X-CSE-ConnectionGUID: uC3qf14AS5WtYBiVMeqHBw==
X-CSE-MsgGUID: 5jzkpLDWS02OqBi2Za0KOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21422374"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 00:46:25 -0800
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
Subject: [PATCH 5/5] pps: generators: stop TIO driver from writing pps_gen->enabled
Date: Fri, 25 Dec 2026 00:59:22 +0800
Message-ID: <20261224170008.2261788-6-khai.wen.tan@linux.intel.com>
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

Stop using pps_gen->enabled in the TIO driver, so that the core is its
only owner. Track the hardware state in a driver private flag,
hw_enabled, protected by the TIO spinlock, and use it to decide whether
to start or stop the hardware.

pps_gen->enabled now only holds the state that userspace last
requested, and stays set when the driver stops the hardware after a
missed pulse. The core reads it only to decide whether ->enable(false)
is needed when the generator is torn down, which does nothing in the
TIO driver once the hardware is stopped.

Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen_tio.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
index 30b5682642053..215b784a130c7 100644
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
@@ -178,10 +178,10 @@ static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
 		hrtimer_cancel(&tio->timer);
 
 	spin_lock_irqsave(&tio->lock, flags);
-	if (enable && !pps_gen->enabled) {
+	if (enable && !tio->hw_enabled) {
 		pps_tio_direction_output(tio);
 		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
-	} else if (!enable && pps_gen->enabled) {
+	} else if (!enable && tio->hw_enabled) {
 		pps_tio_disable(tio);
 	}
 	spin_unlock_irqrestore(&tio->lock, flags);
-- 
2.43.0

