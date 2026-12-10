Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879871;
	b=Tce88ogQ1q/tvm1bDOn77LH2wQWkEk3sD/rmaTsVJgipeetZZENbxAeH9kpAOVz6F6xd
	 8IkMqInYS9VATCp3lka/0fE54xkgLqs0RevxISqjyw89K1ptoQ32zHFAADitpOqRupZIx
	 RPFmS6RgeRVxwKF3Yv33RDMIGyQDo+qwdt/rRt1/MvDoJISc0liLG1uQvuuGtHn5829s0
	 5uBXkvRGcxIywxYE/IrZV0/kZfuWMpyhuvCURFBnc7VyhPQ3n0ApCbSwuwE2s2nldyL6r
	 smgEb4VBRkT0d3CQ6rYataYuauxl1UturD9X4QYAzZrKrVq+U+26iRf90Ov5mFfJ8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSw2btI9kKijDyj8VbSGPQW0lQFRZpM53xbi/7iRgmg=;
	b=pWWEit3JsmRR5gZGAluM6TLjQYBsmIdMZnwjyWQnpacnQDnlnWQuvw6wAxeSFwDxwmnt
	 UHxpMN3JefSQ3uA2VldNknNrOWqABZGJQfzm1gWruep71N4azWZlTCj+M6xtPtM1TEalj
	 VT2VOnfN2BjdL4iT/edyAHp3rtvQmUPOXHJFUPLGRorzsPn9rTbxK3cDG1gjphAAm13ht
	 GCHwY6aHQ4lBAF9jjVf3BFqrRQH7qAdC9/v023FvcGJPkVEcBqxIc9fVryolMlPssIzMW
	 LVisAasORaZXAntonhOjomE+eevHCc91w/6HsXIb+gz1eVAUTzJiY/1FXjwmzdVwIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H7EtSK/l";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0CA606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7EtSK/l
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so130240b3a.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796879870; x=1797484670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSw2btI9kKijDyj8VbSGPQW0lQFRZpM53xbi/7iRgmg=;
        b=H7EtSK/lcRfoiCNbiCe3rE4iItDutP2PxC2SRJQfEq50p6o2DhWk3dHy9oY7NF+4L3
         pLXWc/2mJKgOM8pN99SfrA7yGgPhJI4u2Eh0B9Noeke7FY6NCmMGUy4QVlBYwY4tN4xt
         MOTouyFQcGvGaRH3EVMk+3cvWg0sK6zUOUon6eBUlM9Yc9EhBYs5+zIMS1idRzVJbqe9
         cYxWqSmeck8qQgZb5iz9K01yKbQeRiUNhJMkvDnaWx/mXfdhry5FWTnFWesW+i85RdpE
         MO+uZsjAHxVJDcGfX/PanehO/tZ+Y+bNxYjxcPeo4SXBydzQCEvkpWNEGvYM0pyDXoli
         Hwtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879870; x=1797484670;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSw2btI9kKijDyj8VbSGPQW0lQFRZpM53xbi/7iRgmg=;
        b=uITVu7TQo7yhOCRIeM0itcEDhBTZdx90Hv37tBmxht1jS9Ur+2xgiiptU/GPmkkoYI
         2XV9NqTJxiR66uZO+Ez4IU7vO6ndNui9OTkZjM0fzOcxarXOp1DNfO6vrOkp1NDhn+su
         DQ4Slfec1ftXyB9CJ9P2ySFldyBvReA797IMi/bkhPFalUi0aenFLAeeLPvv/vRo99M5
         QtDFqUUT/hq1h6zSR2cb61n5HEZaTFwgrDuY2EXtdaWqchIfVi3663AUMvtaZTTegxpn
         YarL2HibHG4FHI1+ITPABK1qlAeV/dqK5AFPzO085FgQqDRyYpJP9qZxiQMUGwLV9ON/
         tyKw==
X-Forwarded-Encrypted: i=1; AL+hErEW5AlUfDnzijydI2SXzE8xqGpYS6pwiTM0sFuW8smcE6uugWoJrF4d+0+p06KaRx9coZS4ORw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYhvColLp858u5CFIy7HUokmoBXoZCPagog2cFZXvWomOH1+hn
	Cxc3Nl+TBZE/9gLjZq5OVGS3nDGeIH6FhbkNg0xpPCQKkYFvGuM3t2gH
X-Gm-Gg: AZFdTZdgiUS+jbjLMRS7hxpYDfarIjL2QsPtqU9ana7Xd/fXSAoxzuV+YkhUJPxUEuH
	b8P5zFIUeqpZc08bfrAqrZ/vlAO7/FwhwFPJz+csfuZcBsrOpZ9MGQ8HLvYUVlAN6ZP8wII31c+
	2Dd2TZiodhrfBlYHSvc0b/nxBIbBMq/gahwCA7WOtG56ljyN6FrDS37SDeHAGdfV43DnkyvIP3i
	456Ku5jOE7i2puRR+MojctWZkCPpRUyij5Ze+9F2GT7nZVh0z9m1CzIE4G7UjGJs8t3zq0q3Afe
	9kEaPgrHfLgr/FKVhUtkDS6VimSDotzk7APoL22QYc4uW/pylc4dhWBzloHIIH98DkDtua1w3iA
	rIRF4EYzG0kiR+lbdUqgozoQim/O7ARWPdEcSr4T6MlmO456JIK+M3VIK7kM9iHzHdQfS+6PukL
	REfecdKt9RlgU27l6AA5+nhfQ6vAdXo/WrG0NSz4ftzlB8iS1bslatJcqJ87s7GB6q/8dQuhO6i
	XDCVp/itbN12hswa1NXU8xKlD6NHLyHEdxKmiPUk46hQYq0OBU6Ho/9L7cxTpPtKK1PosMQcXDE
	44E/TgiOieM=
X-Received: by 2002:a17:90b:28c8:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b86f6ec85dmr4759938a91.26.1796879870170;
        Wed, 09 Dec 2026 21:17:50 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f7155sm1090536a91.0.2026.12.09.21.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:17:49 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	Jameson Thies <jthies@google.com>,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Thu, 10 Dec 2026 13:17:40 +0800
Message-ID: <20261210051740.598462-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Mark the connector as being unregistered before tearing down the
partner and make ucsi_con_mutex_lock() treat that like a disconnect,
so the altmode work bails out and cancel_work_sync() can complete.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Cc: stable@vger.kernel.org
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 7 +++++--
 drivers/usb/typec/ucsi/ucsi.h | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index cf5d3d2fd17a..ccea4e8bfe47 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2030,6 +2030,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		WRITE_ONCE(con->unregistering, true);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
@@ -2348,7 +2349,8 @@ EXPORT_SYMBOL_GPL(ucsi_set_drvdata);
  * ucsi_con_mutex_lock - Acquire the connector mutex
  * @con: The connector interface to lock
  *
- * Returns true on success, false if the connector is disconnected
+ * Returns true on success, false if the connector is disconnected or
+ * being unregistered
  */
 bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 {
@@ -2357,7 +2359,8 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 
 	while (connected && !mutex_locked) {
 		mutex_locked = mutex_trylock(&con->lock) != 0;
-		connected = UCSI_CONSTAT(con, CONNECTED);
+		connected = UCSI_CONSTAT(con, CONNECTED) &&
+			    !READ_ONCE(con->unregistering);
 		if (connected && !mutex_locked)
 			msleep(20);
 	}
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index c695b7e7420d..134ca769f7a1 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -537,6 +537,7 @@ struct ucsi_connector {
 	struct completion complete;
 	struct workqueue_struct *wq;
 	struct list_head partner_tasks;
+	bool unregistering;
 
 	struct typec_port *port;
 	struct typec_partner *partner;
-- 
2.53.0

