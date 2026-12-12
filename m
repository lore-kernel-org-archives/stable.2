Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797086479;
	b=s37T8IjvE2xaJVTZnKhIke/zzOpYm21RKPoueiMmbylcWzJxMbfMyP/9a7XR3yd/gPmU
	 ruX/b/34e+3NAO+j32Kwvw4UmL2PHoOVYm/jndlfUUaMt3Iz0mE4yq8zwIwKCvE1MdwzT
	 BB5EnlRvJW+8tgEDa73regMAFNTvF9gH6GxzG/LxizNwpwbDbYjQo3Ajys7fsgCmket1r
	 lp2gpuy7iJZfVFxIXggG8utLXR5HdKIQd2wi3l1FbY57z40ujfmgwe5yZ0ug5XtFxDxdx
	 0+X8aECwNoNbJaDr0X03/sydwhH355K7TrN1i0iRkD7LAVxC8vjAMky4LUpiucQl5bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086479;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PCtNOaQyX7x+PH0rZwL+7hCKGipS7tN65GDuhAJC4+g=;
	b=em5qbs/b1p1ux8OT0nleYTl5gKr7OQ1rxA3BlVwaSEwVvSP7RvVEyeYdXSK45JTOVCqa
	 Ay6RfvKqj9pC4Wxn7GfI1C7naQ+efk1XWNLs1WHtYH/s38RT5Q4zW1L1CzgiM7MfIO+1/
	 if0eB3rr1slsNvwptbu+qV2uPbS6+H8Ax3MsaeHC5oXz0TclaL76VxnZErlldPyFEwBHX
	 5v6L2Q80MOYtcFg806nkGDhlTNx0GM/rwkIXHlDEAwXVcajvPF5HhH+CnRzdThnwOns27
	 YBOufpWrjxX5++4zFxTtX/ErsXwAQHtab5kqtUqR+6IjKZfMnE7a6vimD6E4k4ByDmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLDY1iA6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66AC606A325;
	Sat, 12 Dec 2026 14:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLDY1iA6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797086478;
	b=bscuuQ8XWaHOEGA8avPozXOaczJwoNpugouBUMk9oJBv2H2u/8dkamYGnM6J8/G2cfZK
	 nXb9X3c/y4pjP50kHZ5YzjWY8Hy7Ld7EPM9ZBrCgOCm/cHSgXnnJJUJeKD5mujVWxwleK
	 +GhrUP3/0RJwj2a220JAWJF8Sf8/c1B7Y09dcjGhePPRtHgiwK9O84NmDnEbfDRhN9aZ+
	 GNAqAIIrbf7ofFxvEqAPDBXdJnDF59uMf2tG7GfJQGYqHBzM1hXvyGaTmWke/Meeyd5bi
	 dkKz8IsX2gDoSdAukJiUOCrZOmW0lM0JoK6WnJE1Tp4an2ybfZrvnasdT5TWpM6dPlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086478;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PCtNOaQyX7x+PH0rZwL+7hCKGipS7tN65GDuhAJC4+g=;
	b=rXvY0kX3eVAmiAfm5LaDEnvGeWdwWGhBbAPTO3wY8jdiFuJoeSxd5We3G8T654LDG9mb
	 LbpR2uGzX/WW/HkgpTk2pAv4GBzG7vIvqWzisj1mRImnFYjKrAQh4vTSfXg3C/wEUBkqJ
	 LqVcgr2tOYPtVAErkY9pGWKBuy69VM6iIbyXQAtTsvkVQuWrj2Xm6P5h6bPFTfZ+njkkM
	 OyFwKdXvGiDDwhoj/jp93+3pQquwpE5YLtKduubbFf6eLygrFNSoaEn/FfXL0FfiLFIV3
	 pcO7w09eHdCsR3mtnklSvXhPpm+hz5Gm/jAsXBarB1eUL18Yrh0hKl1bMvmKaBZdg/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D720E1F00936;
	Sat, 12 Dec 2026 14:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086478;
	bh=PCtNOaQyX7x+PH0rZwL+7hCKGipS7tN65GDuhAJC4+g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PLDY1iA6NmTO05gi3bBL90xEPYNupt9cbu2dSQmdq+Ru7Qr8wQlD8UKxqsn68TGSW
	 nrdNd1YO/ZkIdN+DHv+tv9U0VmzN/4BE7s9Zf7NXg2sH+pvJzScr6P8YqRwr8CPJmp
	 UdqXwN047dt8PbMi3EqQ0PemjPxNJKQRMgtJ042sH3qaOCrD+wPoWxg2meAo5MdrIj
	 BtTQIF7agq7PtETDOY0RaAbfvf7tosAGYbAfq/qhA+jAry9bhGI+8m8gU0mB5wohYC
	 ZNve/Gvx2fVrhHkqk9/UG8VeYu+5eTu0sQddz1kSBRvoMFmJftvVYrCeuFBPAsWHCP
	 oUYZkK9FxforQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36F9852F15;
	Sat, 12 Dec 2026 14:41:17 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Subject: [PATCH v11 0/6] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Date: Sat, 12 Dec 2026 23:41:14 +0900
Message-Id: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAApdHWsC/32NQQ7CIBREr9KwFsPHgtaV9zAu6OeXYrRtoBJN0
 7tb6saNLmcy783EIgVPkR2LiQVKPvq+WwLApmDYms4R93YpmBRSA0jNnbGOxiZyGgRvUEqldkK
 ZvWILMgRq/HP1nS+fHB/1lXDMjrxofRz78FoPU5V3P9Sp4oIfoC51iZp0CSd3N/62xf7OsjqB+
 EeDyLixVtsKDZL8xud5fgM3FdJz+gAAAA==
X-Change-ID: 20261126-gadgetfs-ep0-fc2255305a75
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797086475; l=4162;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=XFz7vOupYMfcs9cgy5E7LnAy4JlRbmQTqU5YjMIWn6g=;
 b=VF/t4uPBFU9cuzOtJw5Slrfo0EQQ8GwVs5zO1fwCMh/Igl92k17HkuFI/nQk2/bxGRkRtgecR
 5BOoPe809JcCEg62HoSFoCX3xacACFZM3a8t8WeDoLU+G4b1HrWuN6d
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com

This series fixes the ep0 request lifetime on unbind, control buffer and
setup_abort state races, lost completed control-OUT transfers, event
counter underflow, and the const cast in gadgetfs_setup().

1/6 tracks active ep0 requests and waits for completion after
    usb_ep_dequeue() in gadgetfs_unbind() before freeing dev->req, while
    keeping descriptor buffers out of kfree().
2/6 copies delegated control-IN payloads into a private memdup_user()
    buffer before touching dev->req and drops responses superseded
    during the unlocked copy.
3/6 fixes setup_abort tracking across ep0_poll(), gadgetfs_disconnect(),
    ep0_read() event waits, and early returns or in-kernel requests in
    gadgetfs_setup().
4/6 preserves completed control-OUT payloads until ep0_read() collects
    them, leaving ep0 unqueued so the controller NAKs newly arriving
    control transfers in the meantime and replaying the deferred setup
    afterwards.
5/6 dequeues ep0 events before dropping dev->lock for copy_to_user() to
    prevent dev->ev_next underflow.
6/6 removes the const cast on ctrl->wLength in gadgetfs_setup().

The setup() callback runs in atomic context and may not sleep, so a
mutex cannot serialize it against ep0_read() and ep0_write(); shared ep0
state remains protected by dev->lock.

---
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
Jing Lin (6):
      usb: gadget: gadgetfs: fix ep0 request lifetime on unbind
      usb: gadget: gadgetfs: isolate ep0_write() buffer and reduce setup race
      usb: gadget: gadgetfs: fix ep0 setup_abort tracking and reporting
      usb: gadget: gadgetfs: NAK new setups until control-OUT data is read
      usb: gadget: gadgetfs: prevent ep0 event counter underflow
      usb: gadget: gadgetfs: avoid writing through the const setup pointer

 drivers/usb/gadget/legacy/inode.c | 528 ++++++++++++++++++++++++++++----------
 1 file changed, 389 insertions(+), 139 deletions(-)
---
base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
change-id: 20261126-gadgetfs-ep0-fc2255305a75

Best regards,
--  
Jing Lin <kayano050408@gmail.com>


