Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798457608;
	b=2yDOPcmsDC4pmFVgr82ahzGrjAq8KScxIlggoL0EcqWvIvWo257xvDR6wVImXuJW5gug
	 ziVYMZQm2lGdzkjDOePYC9U/ZWybCARoPccY7aNO1lzuiy+zheVuVH8IxXlq0SyvHIIVe
	 8aU0dA2R8alz6BpkroKIrfo9B2tNuLYHTol7uDqiyx6RTlQL7hHCrU0EJTRmt2JtGTM9h
	 XnwbuwL6LpVAvK5t92/7OvHHLX5vmWKudXDnjdsTXi+NzXYfu0YJVziezeejHf/yGi5nm
	 lNyaONFX28NvwJC6W06RiRC0ftPtfSY5CLgMpE4otqRv2S/OM6b/rUfgBcrCw4evUMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457608;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=flsSURsj5Xa1W9hPsT0KIf+IAxiH99YATFe9NockCsM=;
	b=GfW58aeTJewmD2GyZrl6w5L8Y8YCd9p7Q5hRzCUFF2oY1ftIhXCuv5TXpgD5DzgZXg4p
	 IM8mGzJfmAgwYUmv5xCnKNZSbAMLwLe1f9YHbMttCLLhb/BT5f2nclaYdZZRM9XOlrUXF
	 Fz5d7qfwdrt9RzlGuDRuQ/YF+ho2MnSfg0VijS2amwsxO5/8JBks9oj5mg4cBTYzimG9t
	 el2CJTRd/L/PESA8wcbR5NAoNTWtkPv9p8voUAZPCC+RY+l2GXsBlf9Ujo+CmLGDGWgEL
	 YUEp5fpQkpBqrHcCPUpazcIhDmQ2RMYDK/xQvXHN9iWHedST5NaxOihaNsKo7x5KZ8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeNFVN3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C677606A686;
	Mon, 28 Dec 2026 11:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeNFVN3k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798457607;
	b=L+GkT7EmZppGoOfdp2jcAvJ1NLVdu4WCDemRGl228T1RwP5xDs6sF6w4my/nvQQERFkO
	 Fk1oF7WbuDls6ZDuIUeFLgo1HtMyIh3S6hFI11hpDBZ0YEasT1BPQUjAMmzWMbTjGkxIC
	 Bc5Og1UVPs7yYfdIiCkxkSxUhTfcMv/BJj5rAdRVN2D10wueG2qaBPD9c+VjjAJYlhBY4
	 bcINR4+ph3kyqu7CpWGmgN0ZnbpOXx8wHYryzkgxOO7oUjqc5KS5BIfts6z/ajNagXzMv
	 +ZPSoC/2syYQEk+j8WpsOvm/YtFt/lp7NLkmS0UhlthiM6FR4RRKVE+XHN6gUCacFUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=flsSURsj5Xa1W9hPsT0KIf+IAxiH99YATFe9NockCsM=;
	b=UVw7h7/u9CZAPV5CFdjxwK65X9UtC75Li2oYay0bUXVca+BC7Qu0hTUghMQleUhnKTrx
	 S5xJxcAMytma6DwIhx9BHSeJGyTnsqD0kicbcLs95WjhaprknRR4WnlJxtFP4i6Bh61su
	 pe7pAcJ9eDshnZshPgxi5rpgFr9MowRVJhu5XlaeVNtv+B2eFZV+yURh4cNDuPtTd9wi2
	 BlCg5TOHzN+WstZ7SxEkUGS2atIJ7WswgswSjZN+v5NJiuHoaCPDjw5UUHQe3or1MuquT
	 YZe7vQB1E+gU6xNLSBtQJgs1n64ZFkUbNMkRoPm4v4VV9LnVA931UT+Kjp6Snr8MQgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 406771F000DC;
	Mon, 28 Dec 2026 11:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457607;
	bh=flsSURsj5Xa1W9hPsT0KIf+IAxiH99YATFe9NockCsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GeNFVN3k9OaHwwnjfRxYOrjmzsPypyHDP/QhLOciP4Zg0e2kC1YDZXAM0oOz4jM/o
	 SVpO6Tedf82vsbwZWG/iJ/SXv6L0Ww1qYsI9SBEI05Xg6JS02Dh90qqKPsVxsj1Plb
	 URZNeRQILhHoKttmR8ZQYtc8RkOru+6VzPOdPdAsgLDWz4bZx+xfzG4d6YnywMkTTm
	 bkCx3kmK7E1ObpaUh8WfTsMwd1BkXYHkwNzrGGXC5ZIfgPf9iNUly+oSzXjWrIzrMr
	 NWIjBfNgvp6MmP5mP0thyrV33nHb4vL9XElmU77euBbHgy3Az4RfzBjRBjlUOPnmty
	 rmWQNvxHrpuQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF9595832A;
	Mon, 28 Dec 2026 11:33:26 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 20:32:55 +0900
Subject: [PATCH v13 2/5] usb: gadget: gadgetfs: fix ep0 setup_abort
 tracking and reporting
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-gadgetfs-ep0-v13-2-f8b718b57bc1@gmail.com>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798457604; l=8436;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=1sUuSdjNcQMMAE6arbWiOSRfrvIh4mjjQabamAHLhO4=;
 b=Ix+i9Bm5BxPz5yP6HyjNMrpa4Av6jg1lQBjkFuG3UeUb7mWgCJmDNzsEkbRhCvpV4GHOSGlKx
 WMC1cQE9JDpDGIXeIXNEn4yLS53ppS6HSQ3g76QRmwcmW40exKyVqVc
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com
Content-Transfer-Encoding: 7bit

From: Jing Lin <kayano050408@gmail.com>

Several ep0 state transitions lose setup_abort notifications, leak stale
aborts across rebinds, or leave dev->state stuck in STATE_DEV_SETUP:

1. ep0_poll() clears dev->setup_abort when reporting EPOLLHUP, so the
   following ep0_read() or ep0_write() never sees -EIDRM.  Returning
   bare EPOLLHUP without clearing it would break select(writefds) and
   busy-spin poll() loops waiting on POLLIN/POLLOUT.

2. gadgetfs_disconnect() sets dev->state to STATE_DEV_UNCONNECTED before
   calling next_event(GADGETFS_DISCONNECT), skipping the STATE_DEV_SETUP
   check that sets dev->setup_abort.

3. gadgetfs_setup() clears dev->setup_abort on entry, leaves an
   uncollected GADGETFS_SETUP event queued when a non-delegated request
   supersedes it, and skips setting dev->setup_abort on early returns.

4. ep0_read() sleeping on event delivery or control-OUT completion does
   not wake on setup_abort and jumps straight to scan: without
   re-checking setup_abort or dev->state.

5. gadgetfs_bind() and gadget_dev_open() do not clear dev->setup_abort,
   allowing a stale abort from a previous binding to leak across an
   unbind/rebind while the ep0 fd stays open.

Report EPOLLIN | EPOLLOUT in ep0_poll() without clearing setup_abort
(matching ffs_ep0_poll(), after the STATE_DEV_UNBOUND check so unbind
EPOLLHUP | EPOLLERR is never masked), consume setup_abort via
ep0_check_abort() in ep0_read() and ep0_write(), clear setup_abort in
gadgetfs_bind() and gadget_dev_open(), update dev->state after
next_event() in gadgetfs_disconnect(), and discard stale GADGETFS_SETUP
events and record setup_abort at the start of gadgetfs_setup().  Leave
active ep0 transfer state intact across gadgetfs_suspend() because USB
suspend/LPM does not reset UDC ep0 state machines or dequeue requests.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Jing Lin <kayano050408@gmail.com>
---
 drivers/usb/gadget/legacy/inode.c | 87 ++++++++++++++++++++++++++++++---------
 1 file changed, 67 insertions(+), 20 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index 8729ef1de..ccde61177 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1118,6 +1118,23 @@ static void halt_ep0(struct dev_data *dev, unsigned long *flags)
 	--dev->udc_usage;
 }
 
+/*
+ * Consume a pending setup abort.  Called with dev->lock held.  Return to
+ * the connected state so that the next event read is not misinterpreted
+ * as a read of a control-OUT transfer buffer, but don't overwrite an
+ * UNCONNECTED or UNBOUND state.
+ */
+static bool ep0_check_abort(struct dev_data *dev)
+{
+	if (!dev->setup_abort)
+		return false;
+
+	dev->setup_abort = 0;
+	if (dev->state == STATE_DEV_SETUP)
+		dev->state = STATE_DEV_CONNECTED;
+	return true;
+}
+
 static ssize_t
 ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 {
@@ -1132,8 +1149,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	}
 
 	/* report fd mode change before acting on it */
-	if (dev->setup_abort) {
-		dev->setup_abort = 0;
+	if (ep0_check_abort(dev)) {
 		retval = -EIDRM;
 		goto done;
 	}
@@ -1181,13 +1197,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				goto done;
 			}
 			retval = wait_event_interruptible_lock_irq(dev->wait,
-					dev->setup_out_ready != 0 ||
+					dev->setup_out_ready ||
+					dev->setup_abort ||
 					dev->state != STATE_DEV_SETUP,
 					dev->lock);
 			if (retval)
 				goto done;
 
-			if (dev->state != STATE_DEV_SETUP) {
+			if (ep0_check_abort(dev)) {
+				retval = -EIDRM;
+				goto done;
+			}
+			if (dev->state != STATE_DEV_SETUP ||
+			    dev->setup_in || !dev->setup_out_ready) {
 				retval = -ECANCELED;
 				goto done;
 			}
@@ -1276,11 +1298,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 
 		/* wait for events */
 		retval = wait_event_interruptible_lock_irq(dev->wait,
-				dev->ev_next != 0 ||
+				dev->ev_next != 0 || dev->setup_abort ||
 				dev->state == STATE_DEV_UNBOUND,
 				dev->lock);
 		if (retval < 0)
 			goto done;
+		if (ep0_check_abort(dev)) {
+			retval = -EIDRM;
+			goto done;
+		}
+		if (dev->state == STATE_DEV_SETUP) {
+			retval = -ECANCELED;
+			goto done;
+		}
 		goto scan;
 	}
 
@@ -1348,8 +1378,7 @@ ep0_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr,
 	ssize_t			retval = -ESRCH;
 
 	/* report fd mode change before acting on it */
-	if (dev->setup_abort) {
-		dev->setup_abort = 0;
+	if (ep0_check_abort(dev)) {
 		retval = -EIDRM;
 
 	/* data and/or status stage for control request */
@@ -1470,10 +1499,9 @@ ep0_poll (struct file *fd, poll_table *wait)
 		goto out;
 	}
 
-	/* report fd mode change before acting on it */
+	/* report fd mode change without consuming it before read/write */
 	if (dev->setup_abort) {
-		dev->setup_abort = 0;
-		mask = EPOLLHUP;
+		mask = EPOLLIN | EPOLLOUT;
 		goto out;
 	}
 
@@ -1602,6 +1630,24 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 	dev->setup_out_ready = 0;
 	dev->setup_out_error = 0;
 
+	/*
+	 * If userspace has not collected a previous GADGETFS_SETUP event,
+	 * this SETUP supersedes it; drop it before any early return or
+	 * in-kernel handling so ep0_read() cannot enter STATE_DEV_SETUP
+	 * for an abandoned transfer.
+	 */
+	ep0_discard_event(dev, GADGETFS_SETUP);
+
+	/*
+	 * Record abort of an active delegated transfer and return to the
+	 * connected state before any early return or in-kernel response.
+	 */
+	if (dev->state == STATE_DEV_SETUP) {
+		dev->setup_abort = 1;
+		dev->state = STATE_DEV_CONNECTED;
+		ep0_readable(dev);
+	}
+
 	if (w_length > RBUF_SIZE) {
 		if (ctrl->bRequestType & USB_DIR_IN) {
 			/* Cast away the const, we are going to overwrite on purpose. */
@@ -1615,7 +1661,6 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		}
 	}
 
-	dev->setup_abort = 0;
 	if (dev->state == STATE_DEV_UNCONNECTED) {
 		if (gadget_is_dualspeed(gadget)
 				&& gadget->speed == USB_SPEED_HIGH
@@ -1631,14 +1676,7 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		event = next_event (dev, GADGETFS_CONNECT);
 		event->u.speed = gadget->speed;
 		ep0_readable (dev);
-
-	/* host may have given up waiting for response.  we can miss control
-	 * requests handled lower down (device/endpoint status and features);
-	 * then ep0_{read,write} will report the wrong status. controller
-	 * driver will have aborted pending i/o.
-	 */
-	} else if (dev->state == STATE_DEV_SETUP)
-		dev->setup_abort = 1;
+	}
 
 	value = setup_req(gadget->ep0, req, 0);
 	if (value < 0) {
@@ -2020,6 +2058,7 @@ static int gadgetfs_bind(struct usb_gadget *gadget,
 
 	INFO (dev, "bound to %s driver\n", gadget->name);
 	spin_lock_irq(&dev->lock);
+	dev->setup_abort = 0;
 	dev->ep0_req_queued = 0;
 	dev->ep0_zlp_queued = 0;
 	dev->ep0_zlp_seq = 0;
@@ -2049,10 +2088,10 @@ gadgetfs_disconnect (struct usb_gadget *gadget)
 	dev->setup_out_pending = 0;
 	dev->setup_out_ready = 0;
 	dev->setup_out_error = 0;
-	dev->state = STATE_DEV_UNCONNECTED;
 
 	INFO (dev, "disconnected\n");
 	next_event (dev, GADGETFS_DISCONNECT);
+	dev->state = STATE_DEV_UNCONNECTED;
 	ep0_readable (dev);
 exit:
 	spin_unlock_irqrestore (&dev->lock, flags);
@@ -2070,6 +2109,13 @@ gadgetfs_suspend (struct usb_gadget *gadget)
 	case STATE_DEV_SETUP:		// VERY odd... host died??
 	case STATE_DEV_CONNECTED:
 	case STATE_DEV_UNCONNECTED:
+		/*
+		 * Unlike disconnect or bus reset, USB suspend/LPM does not
+		 * reset the UDC ep0 state machine or dequeue requests.
+		 * Preserve ep0 transfer state so hardware and software stay
+		 * in sync across resume; a subsequent disconnect, reset, or
+		 * new SETUP will abort it cleanly if needed.
+		 */
 		next_event (dev, GADGETFS_SUSPEND);
 		ep0_readable (dev);
 		fallthrough;
@@ -2258,6 +2304,7 @@ gadget_dev_open (struct inode *inode, struct file *fd)
 	spin_lock_irq(&dev->lock);
 	if (dev->state == STATE_DEV_DISABLED) {
 		dev->ev_next = 0;
+		dev->setup_abort = 0;
 		dev->ep0_req_queued = 0;
 		dev->ep0_zlp_queued = 0;
 		dev->ep0_zlp_seq = 0;

-- 
Git-155)


