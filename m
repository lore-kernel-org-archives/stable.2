Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588632;
	b=pSz+O/tGB2TK+s3JrOpZ03FlKZ5aCzNMxPNeyA6J5+2Hil5kiO6RFOutiBdHL09FkKpj
	 LVFNXGqlFjKlusNu81peZadM1m1OjNapshu5DDftxkvC8grNEwWJEJc0SLCYt+IjEwXLl
	 IDFIf//F44ph+lEF9Hb4Jpth+s2+SBh6jofWkLr3cjs9bmQKbjb02PU2gYSjwvPc6h0Tt
	 oBPSrKaDuex5Q/P5UdoElcRROgRPDHJxsPZF1z6a1bmxfY7q20v87Z3qWvJ2Lt7tJE/Dg
	 HUtlSLx5OIrsOZweGyR5LPlZl0Nri74pQECXdjms2/PkDUERqEKtiEQo8ilPIJac+Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588632;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ro/0hWdOT4srNdEgMOJ1rD6vqho4SNHtpY8rd4rHbAU=;
	b=WEsBjz4tDZT+PXbRUIP6J8eYhthFLu79CUIzp1zk6iH3EkPz81QIP0xzRtAIGpuTqRgE
	 VDN0fMstHds+rcHijS3vJjPjqHpdqQEkgGHRlQHV6P71w96p9rC3UOMBFH05QP96+SFB/
	 4Wso6Vss86Fh1jI9YwZoF7TcWwhGTImq9lHxm1a9qhqaapW8Wtq8iGlnZ2np5S9zoq8H7
	 h5EyfFe7AxnDP4WI8+CXE6kgqlLkVD0BPu5IWgBIU0du9HbUPgRpps2QIBkdV96zDPz/T
	 XdljTe4zSm0HwbKeXJDk1dhi4UAimVynhcglPqfvg+oWpgy61Yoo2NZbghYs4Te5zFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (na1pdmzitismtp02.tibco.com [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C267A606A32E;
	Fri, 18 Dec 2026 10:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C267A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from cdev-nkg (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id F2591896ED83;
	Fri, 18 Dec 2026 05:08:09 -0500 (EST)
From: Lin Liu <lin.liu01@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: linux-kernel@vger.kernel.org,
	Lin Liu <lin.liu01@citrix.com>,
	stable@vger.kernel.org,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [PATCH] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Fri, 18 Dec 2026 10:10:04 +0000
Message-ID: <7e7d9e58ef7404cdf6e582bd3ca2091a394e9bd7.1797588454.git.lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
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

xs_reboot_notify() wakes all threads waiting for a xenstore reply so
that they can give up when a local xenstored is no longer able to
answer. However, the reboot notifiers run before system_state is
updated, so a woken waiter still sees SYSTEM_RUNNING in xenbus_ok() and
goes back to sleep. Nothing wakes it again.

If that waiter holds a device lock, reboot deadlocks in
device_shutdown(). This was seen in dom0 when xenstored had already
been stopped while xenwatch was removing a netback device:

  INFO: task xenwatch:57 blocked for more than 120 seconds.
   xs_talkv+0x248/0x330
   xs_single+0x4d/0x70
   xenbus_gather+0xd8/0x1a0
   xenbus_read_driver_state+0x39/0x70
   xenbus_dev_remove+0x9e/0xf0
   device_release_driver_internal+0x19b/0x200
   bus_remove_device+0xc2/0x130
   device_del+0x158/0x3e0
   device_unregister+0x13/0x60
   xenwatch_thread+0x99/0x170
  INFO: task systemd-shutdow:1 blocked for more than 120 seconds.
   __mutex_lock.constprop.0+0x371/0x680
   device_shutdown+0xee/0x200
   kernel_restart+0x36/0x90
   __do_sys_reboot+0x10d/0x200

Record that shutdown has started in the notifier before waking the
waiters, and fail XS_LOCAL requests once it is set, as the comment
above xs_reboot_notify() already intends.

Fixes: fd8aa9095a95 ("xen: optimize xenbus driver for multiple concurrent xenstore accesses")
Cc: stable@vger.kernel.org
---
 drivers/xen/xenbus/xenbus_xs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/xen/xenbus/xenbus_xs.c b/drivers/xen/xenbus/xenbus_xs.c
index 62274d377b3a..0c8600a04b84 100644
--- a/drivers/xen/xenbus/xenbus_xs.c
+++ b/drivers/xen/xenbus/xenbus_xs.c
@@ -72,6 +72,9 @@ static int xs_suspend_active;
 /* Unique Xenstore request id (protected by xs_state_lock). */
 static uint32_t xs_request_id;
 
+/* Set by the reboot notifier: a local xenstored may never reply again. */
+static bool xs_shutting_down;
+
 /* Wait queue for all callers waiting for critical region to become usable. */
 static DECLARE_WAIT_QUEUE_HEAD(xs_state_enter_wq);
 /* Wait queue for suspend handling waiting for critical region being empty. */
@@ -178,6 +181,8 @@ static bool xenbus_ok(void)
 {
 	switch (xen_store_domain_type) {
 	case XS_LOCAL:
+		if (READ_ONCE(xs_shutting_down))
+			return false;
 		switch (system_state) {
 		case SYSTEM_POWER_OFF:
 		case SYSTEM_RESTART:
@@ -897,6 +902,9 @@ static int xs_reboot_notify(struct notifier_block *nb,
 {
 	struct xb_req_data *req;
 
+	/* system_state is only updated after the notifiers have run. */
+	WRITE_ONCE(xs_shutting_down, true);
+
 	mutex_lock(&xb_write_mutex);
 	list_for_each_entry(req, &xs_reply_list, list)
 		wake_up(&req->wq);
-- 
2.52.0

