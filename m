Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002908;
	b=SUV1DrRqB2f2kySB9GrKB3VO/g6Qab9kX/2gBm6Xa43IyQxky+dE3CO0fe3+/Lnfq34+
	 dQLO6OZHkxN0IH935YhC6Ilaz8QbJfcLnp8uSSN2XmywkKM+jQ9HF6xWztbrUYceUvrh+
	 LQIMTgyD5vgG5/v2lLZXZHsa2tpxoF58ucHQbV/8qsYPkyDgLedsE0A8u8c43FWIBw8OO
	 6RozXZq9IJxEP6UGPvPZJ9ySLBBeFctYLIxxcLFCZa4g8ElAwX83LmPUta+LMo2u9mc51
	 PPaWGNRNyxT0K07TdkuFkE44XYQTb4yAGzGzdsKary9fz/K6PNmjGSFOg2TyvMsRKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=t9f0sjCPcxpdkVND7n5qlm2LOS6nDOpPf742UsB9sGs=;
	b=v9OMFp/B0PYmskWG630muAXwaCeSwAdx3/GhL0Xm0zUhGLz7IXBMQCrXWpnR+c1kpQqI
	 Q3vmvXrZQa7IRkIk4vf5ymaRYb4vVRYSINhzcxYqHFGcXnYIWJthZME/VSuz5wgbOHtmK
	 gy1yWE2ggQX4vI3XzESmb3YYp9f+yOSGwvsu12ndO2atuaLG5tSFdwoz8XrmwR3FUR4E/
	 TyCeAKDrHEyfKFWsm/9W6xIoFwgY0QL50svyQ6CCJZAGcffGcJama+76289zcD+NwNVm7
	 eu/HxacxstwVWe8HBbElDU++0gp1cwSy2pFGCud9J6iP7aB991/5j4/j7cB4+DRD/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GJEwoxgO;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE72606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GJEwoxgO
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so16193815ad.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797002907; x=1797607707; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9f0sjCPcxpdkVND7n5qlm2LOS6nDOpPf742UsB9sGs=;
        b=GJEwoxgOEJHXTWheRNTFaqaj/2G1cgqYFKaVNWY6Wz+SWGZyR2SVtvGZLJdPQ7uIcP
         qVBja7DJKeAFHXtCTUOU06BZuv1rAX4zORdO4tLfMT58DAcm81QEi0mzossY+7qlTl6X
         4LGzElkCzOgC106QlIZDvxpYXQcKztQi+S7sCgyY2MHCk3zBENo9ybBOgDkRPUlTZTMC
         3vRM0w4ZTlZweeVDUeC18LB2IgABt5/QyZ9mVTSievlHeyReYRm45RFCIU82V/0q3y7L
         SRKkhWwOCuDsssT1iG4zmwout2cpXUdHhqc37U1+qvsWr3+kY8ErpXHprAogn64OkVgo
         AYAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002907; x=1797607707;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t9f0sjCPcxpdkVND7n5qlm2LOS6nDOpPf742UsB9sGs=;
        b=WHAY5kYxF15s2Wbabu+vhdHHnlnM/HFdHhjoE8LLVR5v64e7RCwcIhyUtLl3mO/hPw
         Dcjn8ceXoRCv4MQsoRLCRpyAsfUlFIctyXlRYe65Wj0JXabdk0/o5t2j0D+FsFXAv2ld
         M+lrrXPrnTzasvf0gX4f7UdnxEKmZ8Z7DsOCZxdiDdjsAnBy5bI8O3Cot2hrLNG1legO
         gEy8YE191sAafuZMhjKGGETHFesR31+tWhIO0u/HNPlY3k5RfMGicAsujq+3T3ssL4Pk
         8W9Cu6Lfzmw41n4fJI3wSmEgQ3FwL9H6aQyode9H7AucLH1YFNLVFpygTkJJYA/1stj7
         gDvQ==
X-Forwarded-Encrypted: i=1; AL+hErF42JMYJ5ceIpVj9WpakVrj8epZyp3gQdCdgaSoPn6Qxqaq5+mieIKry82onx6m+Y+iUGcqwyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuWrNPAmYpZe5GgS0ZI7AWAJrjUtXYf2xKzcvTIJY+F14oBamE
	u5/jDCBzqD9po1t/Pav9wNImsB1PEcF5Eyzx7b5AuDTDSHt4FCVfKrzJ0ICkGh70PG84KCzbS1M
	KdNGKudNdWI/XSELEtkthKA==
X-Received: from plbkx5.prod.google.com ([2002:a17:902:f945:b0:2f4:2a8:a71f])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1905:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f47bb229d7mr29705295ad.61.1797002906948;
 Fri, 11 Dec 2026 07:28:26 -0800 (PST)
Date: Fri, 11 Dec 2026 15:28:25 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211152825.652122-1-ericchancf@google.com>
Subject: [PATCH] PM: sleep: core: Skip inactive links when clearing direct_complete
From: Eric Chan <ericchancf@google.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <len.brown@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pin-yen Lin <treapking@chromium.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dpm_clear_superiors_direct_complete() clears direct_complete on every
supplier link, including DL_STATE_DORMANT and DL_FLAG_SYNC_STATE_ONLY
links (such as cyclic fw_devlink links).

Because those links do not enforce suspend ordering, a supplier can
enter suspend with direct_complete set and then have it cleared
mid-cycle by a peer:

  1. device_suspend(supplier): direct_complete is true ->
     pm_runtime_disable() (+1), is_suspended = true
  2. device_suspend(peer): dpm_clear_superiors_direct_complete() sets
     supplier->power.direct_complete = false
  3. __device_suspend_late(supplier): direct_complete is now false ->
     __pm_runtime_disable() (+1)
  4. device_resume_early(supplier): pm_runtime_enable() (-1);
     device_resume() skips the paired enable

Each S2R cycle therefore leaks +1 on power.disable_depth (+2 - 1),
leaving runtime PM disabled (keeping power domains on) or wrapping
disable_depth and triggering "Unbalanced pm_runtime_enable!".

Skip DL_STATE_DORMANT and device_link_flag_is_sync_state_only() links,
matching dpm_wait_for_suppliers() and dpm_wait_for_consumers() as in
commit 632d31067be2 ("PM: sleep: Do not wait on SYNC_STATE_ONLY device
links").

Fixes: 05ef983e0d65 ("driver core: Add device link support for SYNC_STATE_ONLY flag")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Chan <ericchancf@google.com>
---
Tested on an ARM64 SoC (Linux 6.18) with unbound AMBA CoreSight devices
holding cyclic fw_devlink links across repeated S2R cycles: disable_depth
stays balanced and later probe succeeds without warnings.

 drivers/base/power/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 994ff30..d42f83a 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -1927,6 +1927,10 @@ static void dpm_clear_superiors_direct_complete(struct device *dev)
 	idx = device_links_read_lock();
 
 	dev_for_each_link_to_supplier(link, dev) {
+		if (READ_ONCE(link->status) == DL_STATE_DORMANT ||
+		    device_link_flag_is_sync_state_only(link->flags))
+			continue;
+
 		spin_lock_irq(&link->supplier->power.lock);
 		link->supplier->power.direct_complete = false;
 		spin_unlock_irq(&link->supplier->power.lock);
-- 
2.47.0
