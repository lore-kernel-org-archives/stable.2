Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613053;
	b=bV8UmcxkibZ7SGqQGSiPepzHVE49WQAkc8N6+WOmTfHYmhZQ+uUPMCBbdlv1nyNbu9MB
	 WJx7Pj7IAXcyBa21aKciMT409MtMy6hyqRH/8VdyuCSlbu+hPFagyAjgkodV4+5uUurEB
	 f3XV1/nTrgIGOW1eByBwZz0lo7ktLWQlRWCKYDlyTafjDMdO0XMg6NsMUmfNRsTpSkKXw
	 1bxDTkEVoYAIWu/0j0jef7Jx4kPFqOkTWFkr3ACt1WAtdW7E3+tn42qsw5RNeR1y7afx6
	 N9xm6QM57HI3/4AQCgtvoermvBZOmH3DpbQY2D76piBo5sGcHvv0KjQyQSdDZ/tBMhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=osQ/r9TUanQtdlknT6CUHTA5ctRBZ57QhvenVVG9jb8=;
	b=g3x2PKiCbdTpIEssnGLOagxvCDTARguoZu07XU3p0H7DTOIfFiCHa4JMlv4c24BIsWug
	 Ww8ase3Lj1jxJLA1Q08LK31vs6HNSw/GCVZHkA4OQjezWYapQfL7kaB70YCKtEA2wNikH
	 jSa5pXgMaE2LkSmuia0MUtfxM+KA21iTQOsYAGjoO3Dd9fPqNa5uP/3o0Mf5GPJl44PU+
	 qgSlVzY5+WZC5R7hDrtzJyh9HKYqkQhZ6IWTgeKEqXGVsotJ4rbFdVbQWluF1Kck+w//K
	 TOdSgsD9NwY8ufERQ3WrAIQg+IUkhRfe4ctbZxU5IEDH06GSUEvyQY/jUILZ9kp211A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdJCKRTv;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D759606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D759606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdJCKRTv
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7309e15a4so56542165ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613053; x=1799217853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=osQ/r9TUanQtdlknT6CUHTA5ctRBZ57QhvenVVG9jb8=;
        b=kdJCKRTv7qez4zehk0OHUEF1evkIZxeIe9E0S7hAz01KwtiBPwVBVcG9Ty7MCmg8+U
         jPPsvKgrmKHQMNDpa/LKaMM2YDQFi7z0+HKB9JgMHcyaDWNiAs8zIFR7LRYV8quzMV25
         R2iUResOLRYERP7WwE+Jr3/m+V0Sjn+MEp/Fm5PT+L72nnF2DiQH3Y5cBflhzHfTTuGq
         xhPBVwI2b1l2GoqiAORpvfYfhAsu8ZQLwqG9LY3/uMHkq4zHC31Nv+iAtjMP7bg98Q0i
         341WfFvYwjD098T6UrCjaeAVZgKBVBdwTZkCuZB1ZMpwXCGPPV4jnjMvdVNZeF7dmKWf
         rztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613053; x=1799217853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=osQ/r9TUanQtdlknT6CUHTA5ctRBZ57QhvenVVG9jb8=;
        b=wL4txEC0BXJgYtNrh9qqp0VD2f8cHFFvnvRdjMrekfUgoxOhQ4HHE/xdhIzy2VLM65
         /SxwUp4g5ai4KflRzo6SIwj57NavX1F1hHopaatyJN8gAvOP7m8d4SshshdS9501N54L
         Ic3vK6XsHYFF7H+vdb86BfAwV/xfwTyOOW6N1IsZXbu2ONOK7O2OZ/VVtHfPpBDyBoO6
         L+cxx6JXjFQNo1CY0VXTN4mcXK1YVH5rEkFPBQIOgmplGoaMKvnGPxcZ55ROg2NG0TJX
         9/SToBabSOaoUI7OsN9h0Q/iaKn//GYVZn3lGR/hncmvz5sg4FYcjU1kacqSNvA2FOyb
         pG+Q==
X-Forwarded-Encrypted: i=1; AL+hErHXty6SuZUt3bDgCzfgXfIuqJmh8FQORvKU0EK+psSyPuZLqaYeICDuU12n3F0ZUeSM8uA9oxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhIx0NxiKn0BFPU6arutWL5qCSaGhbaLXcwyQCW9UIK5yHC4da
	qyeNqhWRrUSHL753Gxp5XXmoBh5NFt981X7bj10QjKjeOJ44yqpyreihN4JQppB69fsyMw==
X-Gm-Gg: AZFdTZfT4hTYq6JWiAAS9iE3BvXt0oHHVdzNsvdps/usmv1UKhg4+v7njpRdHUVxU8R
	kwFl5dmB7JMEVOyQD6GyN2/P8u4EaakBrroHqcNSMranjYvKpmFSp2dqkmMHlHRyus6HvZa+16o
	Y0IL1wqUHJsrEzEMfGGqEJj8UUHOvvqhPuRE2pRKvrTmRAeyvP9K8vDKOg40fFfA7TCikIDf9dZ
	bKVzwJ0eDzBXjZUMv6p7IKOruP+ujs/AQ3+l/K0MA8r8QYtXRhoH8JhQmTo/YO3akiebXuSTJIl
	ulg+kmFjTqzKmJqBRHvwRj5bxU2Dw851r6kMUldDZchiPxkTofvxS2u/waWNxK5O+7O3QjOpgmc
	hQYd1bVIQR7nlkkZlegjKcp9DBp9Wq5wDDFo5vTSiEvK2iyISj94ox+7N1xFK1QymqynDox52iA
	T1hreqliu/4yjpbVzqIUhiPVlW0cnaUcHvMX8YmOfDPRd2c/TlEjLUUmfsN/gUo+Yf9+FVxbPjP
	uwOVl1qjl2BzpVcp7RBqd+dm0odbfsgvxpOZBSxh8XB0dXmQZOpiE54dGFy0C17PFgcrxIku3wL
	OFno/zdD4xvK/pWR1Toz/h+awbeEwmukZvY=
X-Received: by 2002:a17:902:ec8c:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f772372c65mr226149695ad.33.1798613052752;
        Tue, 29 Dec 2026 22:44:12 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74e12be35sm185340095ad.68.2026.12.29.22.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:12 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: xhci: dbc: remove sysfs groups before stopping DbC
Date: Wed, 30 Dec 2026 14:44:07 +0800
Message-ID: <20261230064407.1395592-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

xhci_dbc_remove() stops DbC and drops dbc->enable_mutex before removing
the sysfs attribute groups.  A concurrent write to the "dbc" sysfs file
can acquire enable_mutex and call xhci_dbc_start() before
sysfs_remove_groups() runs, re-enabling hardware and re-queuing
dbc->event_work right before kfree(dbc).

In addition, dbc_poll_interval_ms_store() modifies dbc->poll_interval and
unconditionally schedules dbc->event_work without holding enable_mutex or
checking dbc->state.  When DbC is already in DS_DISABLED, xhci_dbc_stop()
returns early without cancelling event_work, leaving the work item active
across kfree(dbc).

Remove dbc_dev_groups before acquiring enable_mutex and calling
xhci_dbc_stop() in xhci_dbc_remove(), and serialize
dbc_poll_interval_ms_store() with enable_mutex while checking dbc->state
under dbc->lock so it only schedules event_work while DbC is enabled.

Fixes: 534675942e90 ("xhci: dbc: refactor xhci_dbc_init()")
Fixes: de3edd47a18f ("xhci: dbc: Allow users to modify DbC poll interval via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Read dbc->state under dbc->lock in dbc_poll_interval_ms_store() to
  avoid an unmarked data race with xhci_dbc_set_state().
- v1: https://lore.kernel.org/r/20261229100907.2935134-1-0xbeac@gmail.com

Notes:
  Found by code review; compile-tested with W=1 (not tested on physical
  xHCI DbC hardware).

 drivers/usb/host/xhci-dbgcap.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
index 60ab1cb..878e2fc 100644
--- a/drivers/usb/host/xhci-dbgcap.c
+++ b/drivers/usb/host/xhci-dbgcap.c
@@ -1474,6 +1474,8 @@ static ssize_t dbc_poll_interval_ms_store(struct device *dev,
 {
 	struct xhci_dbc *dbc;
 	struct xhci_hcd *xhci;
+	unsigned long flags;
+	bool enabled;
 	u32 value;
 	int ret;
 
@@ -1484,9 +1486,16 @@ static ssize_t dbc_poll_interval_ms_store(struct device *dev,
 	xhci = hcd_to_xhci(dev_get_drvdata(dev));
 	dbc = xhci->dbc;
 
+	mutex_lock(&dbc->enable_mutex);
 	dbc->poll_interval = value;
 
-	mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	spin_lock_irqsave(&dbc->lock, flags);
+	enabled = dbc->state != DS_DISABLED;
+	spin_unlock_irqrestore(&dbc->lock, flags);
+
+	if (enabled)
+		mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	mutex_unlock(&dbc->enable_mutex);
 
 	return size;
 }
@@ -1559,12 +1568,12 @@ void xhci_dbc_remove(struct xhci_dbc *dbc)
 {
 	if (!dbc)
 		return;
+	/* remove sysfs files before stopping so callbacks cannot restart DbC */
+	sysfs_remove_groups(&dbc->dev->kobj, dbc_dev_groups);
 	/* stop hw, stop wq and call dbc->ops->stop() */
 	mutex_lock(&dbc->enable_mutex);
 	xhci_dbc_stop(dbc);
 	mutex_unlock(&dbc->enable_mutex);
-	/* remove sysfs files */
-	sysfs_remove_groups(&dbc->dev->kobj, dbc_dev_groups);
 
 	kfree(dbc);
 }
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

