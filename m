Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647153;
	b=Cbq4jVMLkIdd994G7NIiXe41uOe4G+eVWgwVRdoYWALXZrmwgRcvty2hSwFe3Y2ogBd+
	 Cj3C1YQyRr8JoWV+LlGub6//HowWjRaauGMSoJxIGOZ847mS5T5U1CVUdncCFrxQ8OluE
	 0jvV2mu1OLOzVlFjNaPjQS7V7e+l0nzth/eBi15XJkhUKfgSSK1CP3Wt45P25sdzqjm6a
	 0r4u8Y50xSk64NfkYN+9foQTm3iMKLUWG/mN+xcUhOYPthX39SE6PXjPm4uG7sCgE6KT2
	 3RTJ/9MnIPDX5O3FPF7Agk7MlSPwfxvfLH6YKUPDz0bVg/LmokiklMYYhdpLGm9IJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hUtgZB62aOMA6vSbqPBjEMyxt3YLJcKVCNvHjjxhOfw=;
	b=aWuSYXZay3Q59ode3rfiK02m5EnHYiP0bjD2K0jhi4Yk4Jt2kFlxnS2BgQlBmWQAHFUu
	 RaqS7ILK5zvd6wjCyDlWX6wIUoSaHe7eZCgYrdz5WIkPcwTFAlpbc57ZjTn/csH6wW4dB
	 7iIc95doNmEztGM9ccyygIGmgMt885nSQaDr1/ZxRzRIXfTy3ox/H+odKOzFTSqqVzyXh
	 zowqFYRExMKM/0OB6xNwVJHKR6iCdETTPdicfVs1rUx27SnRYFpsagbB+CUutuCK7wRQB
	 tUFvQeLhwuCgg31usF9xMOpPmRfGc3YZnI9MQKJZoHk4jzEjJc383SHH5GgjtwtKwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h5dYYtT/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA9D606A31F;
	Wed, 30 Dec 2026 16:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5dYYtT/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CECF1F000DB;
	Wed, 30 Dec 2026 16:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647152;
	bh=hUtgZB62aOMA6vSbqPBjEMyxt3YLJcKVCNvHjjxhOfw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h5dYYtT/47f1LzHtD7EFXSwzXC60G8p3IVKYqQDx1sUL/pcyuK6fSNR6L/RgjX7L7
	 m4jldz9/6G/fDzWzv4LYLKb2MG+Wbr1jjVwIwIuC32x6WzvC/jQs5fRBLv8Usz0X0b
	 eAk6YesKrBGg8AAxPRmFUuAJlR5kw+0kL6GFgoDBGTU75I+1Cn0DKjEEll2pPlNEf3
	 /vdaVQeI1bzbM3hWrUkjK/qocQotmgy6u8u9NRv+vXBuHx5V0MCxCO2QjO2BJAWWyi
	 CBMMyn/72vH3XjUrYANnv75vYZlX787gkk/m0nXuAPj5b+AC8f7WCv6N8r5rPxdWoZ
	 iTtctY8/o10yg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org,
	Michael Grzeschik <mgr@kernel.org>,
	Jayant Chowdhary <jchowdhary@google.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kuen-Han Tsai <khtsai@google.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] usb: gadget: uvc: stop the hw_submit work when the stream is disabled
Date: Wed, 30 Dec 2026 11:12:25 -0500
Message-ID: <20261230161227.2525169-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230161227.2525169-1-sashal@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org>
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

When a stream is stopped and started again, the hw_submit work of the
old stream can run while uvcg_video_enable() sets up the new one. It
then takes requests from req_free while that list is being filled,
which corrupts the list ("list_add corruption. prev->next should be
next"). Requests are lost or used after they were freed:

  WARNING: lib/list_debug.c:34 at __list_add_valid_or_report+0xd3/0x140, CPU#3: kworker/u33:2/415
  Workqueue: uvcgadget uvcg_video_pump
  Call Trace:
   uvcg_video_pump+0x3d8/0x4e0
   process_scheduled_works+0x974/0x11b0

This is from a VM with a test module as the UDC, while a SCHED_FIFO task
kept the UVCG kthread off its CPU for up to 1.5 ms at a time.

uvcg_video_enable() sets is_enabled and fills the request lists without
req_lock, because no other request handling thread is supposed to be
active then. But uvcg_video_disable() only cancels the pump work. The
hw_submit work can still be pending or running, and uvc_video_complete()
queues it after it has dropped req_lock, so it can also be queued after
uvcg_video_disable() has cleared is_enabled.

Queue the work in uvc_video_complete() before req_lock is dropped and
cancel it in uvcg_video_disable(), before the pump work, which it can
queue. Let the work return when the stream is disabled, as
uvcg_video_disable() now waits for it before it frees the requests.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: f0bbfbd16b3b ("usb: gadget: uvc: rework to enqueue in pump worker from encoded queue")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/uvc_video.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/uvc_video.c b/drivers/usb/gadget/function/uvc_video.c
index 4fd41bcb1a8da..4c74b2f841af1 100644
--- a/drivers/usb/gadget/function/uvc_video.c
+++ b/drivers/usb/gadget/function/uvc_video.c
@@ -442,9 +442,13 @@ uvc_video_complete(struct usb_ep *ep, struct usb_request *req)
 
 	trace_uvcg_video_complete(req, atomic_read(&video->queued));
 
-	spin_unlock_irqrestore(&video->req_lock, flags);
-
+	/*
+	 * Queue the work before req_lock is dropped: uvcg_video_disable()
+	 * clears is_enabled under that lock and then cancels the work.
+	 */
 	kthread_queue_work(video->kworker, &video->hw_submit);
+
+	spin_unlock_irqrestore(&video->req_lock, flags);
 }
 
 static void uvcg_video_hw_submit(struct kthread_work *work)
@@ -460,6 +464,10 @@ static void uvcg_video_hw_submit(struct kthread_work *work)
 		if (!video->ep->enabled)
 			return;
 		spin_lock_irqsave(&video->req_lock, flags);
+		if (!video->is_enabled) {
+			spin_unlock_irqrestore(&video->req_lock, flags);
+			return;
+		}
 		/*
 		 * Here we check whether any request is available in the ready
 		 * list. If it is, queue it to the ep and add the current
@@ -777,6 +785,8 @@ uvcg_video_disable(struct uvc_video *video)
 	}
 	spin_unlock_irqrestore(&video->req_lock, flags);
 
+	/* The hw_submit work can queue the pump work: stop it first. */
+	kthread_cancel_work_sync(&video->hw_submit);
 	cancel_work_sync(&video->pump);
 	uvcg_queue_cancel(&video->queue, 0);
 
-- 
2.53.0

