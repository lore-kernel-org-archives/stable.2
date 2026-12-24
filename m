Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101984;
	b=xFC22o5FeP83L654KVMLATQkKsiB7aF+LASr/pDP/1vAFtgKQDh7Sph4340HIbGuacew
	 CxyISPJn+9mtmRUlm7cNdwZaYZ+kufJWIGI0frj6vS27OL+4R0sKk/exSxUkYhzZYJFw7
	 kQizmzV1iL7L7AbyaMlMpis37CX75S4WkgoGZsJoWxynqtQVUTP3vDKIG5kiuGCLmZh7d
	 IF4wPplT6lmKjdIjDWArqIRr9Z9mU/Et48zGSavyqASOK2gYukLWVr8GWdISiKDc+d0ei
	 HEu3DTOAGOJ53qzaH26xOtV5NwcDs7uKsj+YimSDqbtsZX12BuGmA1x4x+/GNUS2krg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L2/6AO963t5mpyaiFpkwqtkebIw/85FWaef+4QK9n8Y=;
	b=uPM5EUjmbCcX8LU5fxEtmINtz/hIFxJXcMEeTM3ixTYFz1bJERGBLMV8fApr38Tz6l4k
	 iVTIz6sGuiF6fqa/r3G6tLxBVI/d10hzrcjM4d1E/0+PnyvGpedFDsgcIA69K4acyB1BL
	 M6JKIQ+JM6culWH0PsudaNSfgyZ13QfbpKXS+7ctfbAQs7Xt5GW2tHawY9vbfPAf4k+Ld
	 dht4On0ghZjZ1x0jloDPApqnUdkOEyaZfiIvm3RWq9Xd4le8TjeB6Dl9G/5UOSv2/HLEA
	 DcU/Wa50gawPtQxWUi+Hu80AEkIc5auJdP4ldVO8vYZGicREcZpqimqIa8vQhtmeMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GLkNR+rD;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E26D606A692;
	Thu, 24 Dec 2026 08:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E26D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GLkNR+rD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798101984; x=1829637984;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=L2/6AO963t5mpyaiFpkwqtkebIw/85FWaef+4QK9n8Y=;
  b=GLkNR+rDNdFigoSft4O1ToNQRn0ehQ4sU//h7XI4z5Z1MqvNsAFd9gXh
   re3AxGpkwBSHt7oy+a1PhOivC4FXInW3RwyOCG8o6gbQV1S42iYo9MCUV
   mDH5Z7EgT4C3fYjshxXjiTfF7kJV03EI2prjbBIx704drDNci+pHIFV7j
   XeGTYV+jk6RVpN+aPcN+ucIFcMwuJApsyCBDoos9QHsEhj2mmwODDAqsy
   zMNh6azQwcXmzBgynm7D7z0EEUencUkJPhuIxJj3fwFMNoVTClFvGcyxJ
   CEcOGhxhL74r/MpzAerOL5At/2NjPubWgo6p4ApEji+9pfl0BKspaROaD
   g==;
X-CSE-ConnectionGUID: b2/jACgNRuCE1q+OjG81WQ==
X-CSE-MsgGUID: Gbeu1x5wTIeik+5VYaydiw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217767"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7217767"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:46:24 -0800
X-CSE-ConnectionGUID: wJG/7li0TAKWSHkG9naC8A==
X-CSE-MsgGUID: xMQpDBiFQnq6dhl5PutDWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="21422371"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa013.fm.intel.com with ESMTP; 24 Dec 2026 00:46:22 -0800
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
Subject: [PATCH 4/5] pps: generators: cancel TIO timer outside spinlock
Date: Fri, 25 Dec 2026 00:59:21 +0800
Message-ID: <20261224170008.2261788-5-khai.wen.tan@linux.intel.com>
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

Disabling the TIO PPS generator through sysfs or PPS_GEN_SETENABLE
can hang if the timer callback is running on another CPU.

pps_tio_gen_enable() calls hrtimer_cancel() while holding tio->lock.
If the callback is waiting for that lock, hrtimer_cancel() waits for
the callback to finish, but the callback cannot proceed until the
caller releases the lock.

Cancel the timer before taking tio->lock in pps_tio_gen_enable().
Use the same ordering in pps_gen_tio_remove() by taking the lock
around pps_tio_disable() after cancelling the timer.

Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen_tio.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
index c6d41fb2105f4..30b5682642053 100644
--- a/drivers/pps/generators/pps_gen_tio.c
+++ b/drivers/pps/generators/pps_gen_tio.c
@@ -167,20 +167,24 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
 static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
 {
 	struct pps_tio *tio = container_of(pps_gen->info, struct pps_tio, gen_info);
+	unsigned long flags;
 
 	if (!timekeeping_clocksource_has_base(CSID_X86_ART)) {
 		dev_err_once(tio->dev, "PPS cannot be used as clock is not related to ART");
 		return -ENODEV;
 	}
 
-	guard(spinlock_irqsave)(&tio->lock);
+	if (!enable)
+		hrtimer_cancel(&tio->timer);
+
+	spin_lock_irqsave(&tio->lock, flags);
 	if (enable && !pps_gen->enabled) {
 		pps_tio_direction_output(tio);
 		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
 	} else if (!enable && pps_gen->enabled) {
-		hrtimer_cancel(&tio->timer);
 		pps_tio_disable(tio);
 	}
+	spin_unlock_irqrestore(&tio->lock, flags);
 
 	return 0;
 }
@@ -233,9 +237,12 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
 static void pps_gen_tio_remove(struct platform_device *pdev)
 {
 	struct pps_tio *tio = platform_get_drvdata(pdev);
+	unsigned long flags;
 
 	hrtimer_cancel(&tio->timer);
+	spin_lock_irqsave(&tio->lock, flags);
 	pps_tio_disable(tio);
+	spin_unlock_irqrestore(&tio->lock, flags);
 	pps_gen_unregister_source(tio->pps_gen);
 }
 
-- 
2.43.0

