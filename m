Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798457607;
	b=Ic7wzUYT0CDU0WpfdzS5NuH3hVKlKmbz0T1dGD2CMrOqiH8EKCkmGS07WDaS4vPUi2c8
	 5ZuZsvnMbosy+9soN1FHv5SQxEb6QUhcEmg5IUAkLiQoQnfEWIk2bqOcKT87lnAnfuxc9
	 5nBZwf/Bp91AvteGSc4eEAO5wOTwhicerCFqTx/iLEBi8UEIaD/zENylzk2lazZPRPO2I
	 Y4IfDPNJcjLluDWMCevNCSI2DsZQYG1RKnxQuRG93cyThbxoZWbNlR9MFHw8NA5onEUQb
	 0BlqP+M3ggr+3XTvk8lLphz0FnFTTt3CylKUuVgkjgG6R9+7Ztc5wD6XlW9+L/6PNgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457607;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8m62cXOU4VIEtCvg2sn3OhHN5gMRnBdgDFkE27B2JkY=;
	b=ljnXQvVnKauXufHRS7gdC0nW7DgCrBsz8D89YvrEeopt3iM/FJk/niF2Qkri860Ac/1W
	 FUP2zui3Xc9+NUxTngRDx5TQwkKTO0v9l4Yg7mp2p4ydgTLs6P19Mr0vRKwdx19CLbgmy
	 3vcZY3kf9QEfRri/mX9fy+tk9T+oaM7kha32upjUhzsSq3dk7blw4imwY8zxpfI4N7cn+
	 7s1bAonEZSpoGRQ0C2RgqbSEZl4/mmeeJ2TdjMCNor75GVo5P3zzWSkPidd8b3PEqrFI8
	 OqoCYXCsT+raEDFeabAiO7g00BOl4TXvpnCOklKvyjBdYtBuu9SzBRIGijqGzvEKk+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7vy2M4T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784E6606A31F;
	Mon, 28 Dec 2026 11:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7vy2M4T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798457607;
	b=3GxJxvIXTYHxwROfMhYc1jPXBMDS7qXQaw91SZfPl1fyXXH/7dKTc8I/b5iHUORKYtED
	 sAV88Ys6ZKzMSa/anFmozhrunfWCucnaddGe94RIluIllt3Puorkujl8k5cUWTuBxjh0A
	 nzi2Fw7jB8NVuY/e62HOXGTU5fbFTe+lL6YWJ06ECbWnHxkK1jsDRgpV6rA2LV3awZWx9
	 dfg6VolXAbG4612ecbY5Zue0XGctVS+KHQj6Rh0soIp2dEmdk7XX4o9cE+wMwLFPiiQjZ
	 jgrmOA1B4TBUYs3ro+tp3JVJ6/XvkpLllJGbDl+qBTEGGRg5zez10tqn/P6jn86TvYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457607;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8m62cXOU4VIEtCvg2sn3OhHN5gMRnBdgDFkE27B2JkY=;
	b=l/IFYxp9KXXlFqOWn4YzSfDEpTuBWSHftQ9wnHK4d/N8ZLT2hYN8rcuf9Yx0QwDP+Mpg
	 5W+bAtlwe9Yl8Poin3s00R1xEYI22YRm8G+YJg2cevxzJFP3ZKOuH2Kebc+R/Do6WWJkN
	 hs0o2MzkysDexghLHN7L6ymTVHzFlfxegkR1NGZW+2cCXK0HjSTUmNuCSe1iC/G6sHokw
	 ZyrNz+wuWlDMD1BPoe32/bA10TwODkQi5fk2LY6ddA0482L8fwbBkUj5UKSg5sIpgRK64
	 6vx+ZjybKqDxcw9CPzIXqtDmxGCOhtt7kQaRej8gbjiZAIE+Guz6hoUWJsKk7vGINJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69D5A1F000DB;
	Mon, 28 Dec 2026 11:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457607;
	bh=8m62cXOU4VIEtCvg2sn3OhHN5gMRnBdgDFkE27B2JkY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=n7vy2M4ThnTTKI3FLpzi7RB9aLKLz0J3IG1TaA2pZb5CWwuJ5utnqLi+TelPcqZUc
	 f6J0Yj7yJ2/LGR4mw4QYhqmAyiq2XV1W00C1moWCMiMX3pS3jPpQBTWkkI9T3dYOqV
	 D0M0Hfk2yrbro10DH0A9pPYTMuLQyPDrUST6UMNBbIQj29bECPiO35afMorAUBW3eu
	 RteJusEFKJitOhhFmf9GO2ue13j7+RHJmwWZFEr40rZJ3hw4UoZGa8aPqUGCnGQzJ/
	 Fs9T4QloAycm9VRR7JXMcoJsdotOf7QJF//7AR8sACT82WbtYc5oK/0rIqEOI7l8/8
	 aTcRYG415plJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE02558326;
	Mon, 28 Dec 2026 11:33:25 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Subject: [PATCH v13 0/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Date: Mon, 28 Dec 2026 20:32:53 +0900
Message-Id: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOVIMmsC/33NQQ6CMBAF0KuYrq3pDLRSV97DuCjtgDUKhiLRG
 O5uiwuJRpd/8t+fBwvUeQpss3iwjgYffNvEANlywezBNDVx7+KBoUAFgIrXxtXUV4HTRfDKIkq
 ZCWnWkkVy6ajyt2lvt3/lcC2PZPu0kRoHH/q2u08PB516P6YHzQUvoMxVbhWpHLb12fjTyrZnl
 qYHEP80iMSNc8ppayzhF4c3R8BPDpGbrASdq0I4J784zjjKT46Ra5BakFzrrHBzPo7jEwZTwiV
 4AQAA
X-Change-ID: 20261126-gadgetfs-ep0-fc2255305a75
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798457604; l=9233;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=1orBB+17Wz08zNgo6EUKNt509SPwvw5iJ0gyOeK3NFM=;
 b=GaqKBZnJ2eEFEQeZbTOGZLytWK4TDKs3vL0hHPquYzTl9NDuI4wSBzk4HyOHFU+1gRd/EU2sN
 dl2AzhaL6THB5rRc22TmSBJD45VBdQ7zKlhvZhJ6oqMs7Du20prsLOU
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com

This series fixes the ep0 request lifetime on unbind, setup_abort state
races, lost completed control-OUT transfers and control-IN copy races,
event counter underflow, and the const cast in gadgetfs_setup().

1/5 tracks active ep0 requests with separate dev->req (data stages) and
    dev->status_req (0-length transfers), removes dynamic ep0 request
    buffer allocation and clean_req(), unlocks dev->lock around
    usb_ep_set_halt() (guarding UDCs without ep0 set_halt), protects
    dev->gadget_registered under dev->lock, and dequeues and waits (with
    a 1-second timeout) before freeing ep0 requests in gadgetfs_unbind().
2/5 fixes setup_abort tracking across ep0_poll(), gadgetfs_disconnect(),
    gadgetfs_bind(), ep0_read() waits, and gadgetfs_setup(), while
    preserving active ep0 transfer state across gadgetfs_suspend().
3/5 saves newly arriving SETUP packets in dev->pending_setup while ep0
    is busy, while ep0_read() or ep0_write() is copying to or from
    dev->rbuf, or while a completed control-OUT payload has not yet been
    read, and replays them once ep0 is idle (asynchronously via
    gadgetfs_wq from completion and setup context).
4/5 dequeues ep0 events before dropping dev->lock for copy_to_user() to
    prevent dev->ev_next underflow.
5/5 removes the const cast on ctrl->wLength in gadgetfs_setup().

The setup() callback runs in atomic context and may not sleep, so a
mutex cannot serialize it against ep0_read() and ep0_write(); shared ep0
state remains protected by dev->lock.

---
Changes in v13:
- Preallocate a dedicated immutable 0-length status request
  (dev->status_req) with ep0_status_complete(), ep0_zlp_queued, and
  ep0_zlp_seq separate from dev->req, preventing 0-length transfers or
  late status completions from clobbering active data transfers while
  still working on UDCs (mtu3, bdc, at91_udc) that never complete
  0-length ep0 requests and preserving unbind tracking across
  was_queued/completion races (1/5, 3/5).
- Remove usb_ep_dequeue() from queue_ep0_*() so UDCs that stall and
  reset ep0 on dequeue (dwc3, renesas_usbf, aspeed-vhub) do not abort
  newly arrived SETUPs and UDCs without ep0 dequeue (mtu3, musb) do not
  lose track of queued requests.  In gadgetfs_unbind(), unconditionally
  wait with a 1-second timeout after usb_ep_dequeue() for both dev->req
  and dev->status_req because -EINVAL on SMP mid-giveback and
  -EOPNOTSUPP on bdc do not guarantee completion has finished (1/5, 3/5).
- Check dev->gadget->ep0->ops->set_halt before calling usb_ep_set_halt()
  in halt_ep0() so UDCs without ep0 set_halt (such as aspeed-vhub) do
  not dereference a NULL callback (1/5).
- Return -EBUSY (instead of silently dropping SETUPs) from the ep0-busy
  guard in 1/5 for bisection and standalone backport safety; 3/5 upgrades
  it to save-and-replay (1/5, 3/5).
- Defer replaying a pending SETUP that arrived during queue_ep0_status()
  via ep0_zlp_defer_replay until ep0_status_complete() runs instead of
  replaying while dev->status_req is still queued on ep0, and replay
  pending SETUPs asynchronously on gadgetfs_wq from ep0_complete(),
  ep0_status_complete(), and gadgetfs_setup(), with cancel_work_sync()
  in gadgetfs_unbind(), avoiding UDC re-entrancy and recursive UDC
  spinlock deadlocks (such as cdns2/cdns3 pending_status_wq invoking
  ep0_status_complete() under the UDC lock) (3/5).
- Check STATE_DEV_UNBOUND before setup_abort in ep0_poll() so EPOLLHUP |
  EPOLLERR is not masked after disconnect+unbind in STATE_DEV_SETUP, and
  reset dev->setup_abort in gadgetfs_bind() so stale aborts do not leak
  across unbind+rebind while the ep0 fd stays open (1/5, 2/5).
- Preserve active ep0 transfer state across gadgetfs_suspend() instead of
  clearing it and discarding GADGETFS_SETUP: unlike disconnect or reset,
  USB suspend/LPM does not reset UDC ep0 state machines or dequeue
  requests, and halting/dequeuing in suspend is unsafe on clock-gated
  UDCs such as dwc2 (2/5, 3/5).
- Link to v12: https://patch.msgid.link/20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com

Changes in v12:
- Drop v11 2/6 (per-write memdup_user() in ep0_write()); instead guard
  ep0_write()'s copy_from_user() on dev->rbuf with dev->ep0_copying and
  the SETUP deferral/replay path in 3/5, and transition dev->state to
  STATE_DEV_CONNECTED before copying without holding udc_usage across
  user copies (1/5, 3/5).
- Reject len > sizeof(dev->rbuf) in setup_req() and drop clean_req() and
  dev->ep0_req_buf since gadgetfs_setup() already clamps transfers to
  RBUF_SIZE (1/5).
- Avoid leaving dev->ep0_req_queued set for 0-length requests so UDCs
  that never invoke req->complete() for delayed-status requests do not
  wedge ep0; track 0-length submissions in dev->ep0_zlp_queued while
  serializing usb_ep_queue() with dev->ep0_submitting, dequeue a raced
  0-length request before replaying pending_setup, and add a 1-second
  timeout to the unbind wait (1/5, 3/5).
- Protect dev->gadget_registered with dev->lock, release dev->lock
  around usb_ep_set_halt() via halt_ep0(), only wake dev->wait from
  ep0_complete() on STATE_DEV_UNBOUND, call setup_req(..., 0) and drop
  the redundant dev->state != STATE_DEV_SETUP check in gadgetfs_setup(),
  discard queued GADGETFS_SETUP events on unbind, and keep
  dev->state = STATE_DEV_CONNECTED before queue_ep0_req() in ep0_read()'s
  0-length ACK path so disconnect/unbind cannot be clobbered and a fast
  follow-up SETUP does not falsely trigger setup_abort (1/5).
- Report EPOLLIN | EPOLLOUT (without clearing setup_abort) in ep0_poll()
  and EPOLLHUP | EPOLLERR in STATE_DEV_UNBOUND (returning -ESRCH from
  O_NONBLOCK ep0_read() once events are drained), remove the redundant
  local state variable in ep0_read(), use wait_event_interruptible_lock_irq(),
  clarify the ep0_check_abort() comment, and discard GADGETFS_SETUP and
  record setup_abort on GADGETFS_SUSPEND (1/5, 2/5).
- Simplify pending-setup replay in 3/5 (remove setup_generation and the
  extra generation checks), allow STATE_DEV_SETUP in replay, serialize
  replay and setup with dev->ep0_setup_active, clear dev->setup_pending
  on disconnect even from STATE_DEV_UNCONNECTED and on suspend/unbind,
  and abort ep0_write() if suspend/disconnect/unbind happens during
  copy_from_user() (3/5).
- Link to v11: https://patch.msgid.link/20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com

Changes in v11:
- Declare ep0_req_queued and the new ep0 state flags as 1-bit bitfields
  in struct dev_data, and drop unrelated whitespace changes across the
  series (1/6, 4/6, 5/6).
- Drop the unused ep parameter from clean_req(), unify ep0 completion
  handling in ep0_complete() via setup_out_pending instead of adding
  dev_req_complete(), and simplify the buffer allocation check in
  setup_req() (1/6, 2/6, 4/6).
- Avoid returning -EBUSY from gadgetfs_setup() when dev->ep0_req_queued
  is set so ep0 is NAKed rather than halted, and defer and replay setups
  arriving while dev->ep0_req_queued is active alongside unread
  control-OUT payloads (1/6, 4/6).
- Clear setup_abort unconditionally on generation mismatch in
  ep0_write(), drop the redundant !dev->setup_in check, and prepare
  dev->req through setup_req() instead of open-coding the busy checks
  and request fields (2/6, 4/6).
- Link to v10: https://patch.msgid.link/20261126-gadgetfs-ep0-v10-0-8add6d9cace2@gmail.com

Changes in v10:
- Re-check setup_abort and dev->state in ep0_read() after waking from
  the event wait before jumping to scan: (3/6).
- Track the active control-OUT request with dev->setup_out_generation so
  ep0_complete() ignores requests superseded before completion, and
  check setup_generation in the ep0_read() control-OUT wait path (4/6).
- Recheck dev->state and dev->setup_generation after queue_ep0_req()
  re-acquires dev->lock in gadgetfs_do_setup(), increment
  setup_generation on disconnect and unbind, and verify generation and
  state before calling usb_ep_set_halt() in ep0_process_pending_setup()
  (4/6).
- Link to v9: https://patch.msgid.link/20261126-gadgetfs-ep0-v9-0-81b464c6e641@gmail.com

To: Neill Kapron <nkapron@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Jing Lin <kayano050408@gmail.com>

---
Jing Lin (5):
      usb: gadget: gadgetfs: fix ep0 request lifetime on unbind
      usb: gadget: gadgetfs: fix ep0 setup_abort tracking and reporting
      usb: gadget: gadgetfs: NAK new setups while ep0 buffer is in use
      usb: gadget: gadgetfs: prevent ep0 event counter underflow
      usb: gadget: gadgetfs: avoid writing through the const setup pointer

 drivers/usb/gadget/legacy/inode.c | 788 +++++++++++++++++++++++++++++---------
 1 file changed, 605 insertions(+), 183 deletions(-)
---
base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
change-id: 20261126-gadgetfs-ep0-fc2255305a75

Best regards,
--  
Jing Lin <kayano050408@gmail.com>


