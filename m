Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615186;
	b=QRSh/Np5r4kVd6z4/w8d5vPZidBKvhQlJ4O8BxpN+L/TQjuGYhBq+k1+wp7ovBhhx5VH
	 9wioqSwPFkTYWx6D128ofYCrnZTeMIgeScUau5rLfuEFTDHmor3jI4IIJYPNKVdIJynS8
	 wqqOz3YggT8PLQMxf9D21yA35K4yUWJExTFw14Rsy55RcTwLOVTP1eJWQ02XrxLjaaL2a
	 zNtKCGVZbtUgdi2Smgd3Xl3nN+qSMQRm/kysYUxIzQCu8pbpSH0F7GylnzwS+kCSOxa9U
	 Cbi/eh5sZf+ppmNBAfE9rzaTgCcwnqZN+02WuaX+zw4A8XxsShRwQrJx74dLfWRxodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YPuNOFu8v6AqxceOy3SkzI+b34v2ag44z3oZfDgeF2I=;
	b=O3kRQMHuKjV/ysydP2Iy73Fz/sALWbQSTC2250x7eDfPHc4avJyYX/dxtO+o3iaR6jIF
	 V0bMp3cMuw5UZZkK+qYs3ReCLA1EBuAQcFNog1v8MyM47lAc9JTajirCBuwsKg9zJCG7S
	 +Qb0m++XlQCYTULSqanL/faknrOs8t+bEK2U9SRLqo+aZVD5S4Er3AmAU1wLQYqHq4kyD
	 SjbNTcHl5ZrmeZzr8nr5m/O/vnw657dI7bI2C4Q3PiL+3w4HtCbzX2BFA9Vzm8gNFP85r
	 Q/oVVd5Gdgo1/JfhvXjV1e+YKewfGL2tEBdA+aNZzZchs7f3ZAuu9+EjMAx+5+4P7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tviwTePe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE09E606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE09E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tviwTePe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so4052361eec.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615185; x=1797219985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YPuNOFu8v6AqxceOy3SkzI+b34v2ag44z3oZfDgeF2I=;
        b=tviwTePeumkm5ECReIc9WszRCu/8PyuWFJpctU9FQNKXNsFK3GSTp9bbK3gP/omljH
         8EU9GIj2HmXDMUPxQ+Ldaj12KYdDKZVJH7Ghn9HtDjLXMyF5SQDcmEYdNSDpFnC2bzaY
         5c4u+I+UFwe83l169wMQKmA/2/EPH7xDxKITFC28T0VRPtq70pERRIH8gMrSeQ7fEVbM
         /kqaMRFG+uAYUnT4aC+ceyCg2c4JtwKfHTv+YQ1fVcDv09BmLSHg8IVvwS4lbTQZ0iXa
         siJfaDEs4uMljJaMM5PZMORCKk1wX+uss9SatRF6OEq3Qh8Pac+/14jEKuDfzLKqPWqq
         udzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615185; x=1797219985;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YPuNOFu8v6AqxceOy3SkzI+b34v2ag44z3oZfDgeF2I=;
        b=i6w7k0I0Acy19UmvsmRfG3NkeBXX3ix/JJkaDnL60i/tXT490zn657ELjaTuBsEyKP
         WTl3hYRm5hOMKReTU+XYEeYveZfX97UqjEdqBAoCOujotcPxyYyTSbEfRJHNqoxT6nMh
         FiF4EVMuD3FAWwsSFK5jyA2qWN9Pa6LIA9CGo5TtqdiXUTPq+swYqPAT7aJXjd2Io7HY
         2qgkBlz60aA3yzc32fE+wO/6GgDI0ef/+yTF8pBxNrmJs1AI6QifoZCUJNoDDRGpOy/9
         +yevT7bXwPfd/mTsWMiGUslnERgM3z5aV7xxLGX25keBW3+HksVE5SGSBI0NoZQKFHcB
         cxuw==
X-Forwarded-Encrypted: i=1; AL+hErGsqEJQh9aUiK8neE0tm91ufCoJ/tvVivFk23pbsn8lLpb6su77AscIjDcx8J6QHEeEndYvg+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB9dCUgajxHFD8TbFronEY7OeXG1pHULY0BTpker6QdHbu82L2
	dzCUDfDhZyMj67b22kRAltkcplcD82fYFc/ddVcNobZz//ggfJlRTzyH
X-Gm-Gg: AZFdTZcVEqjOtjcCqg1XEMXigzfjZRuoK0asg4bPbrPaTrBfHHozLI5r0CG+MpZX25K
	LjKJLlG+3lCQ4JZsNxeJ0+zgls7j6+ns8HcjQGRsR5Q4aife3TbewFcc4JizVRIiKuXLQ2VTHMu
	0alOdDq4iFlK3FjxqVyQ4yu2Yj9Vkh+S3tgxXqzj+HLQKf9gTir0cPJAoU3BsRaHrEEhF+HuG1P
	emdMl+HkRYhdv8KXGOlmNMhBAb4x6RKh5uhQOIbX9X/FYbD2sJVMQKO86KbXok3wirFwhCuhAbp
	1ybzM1QPe71DyuX13DtWKReCaZZ36itqwrdRW0DOKkgIbo4/ghSnTTHoF8DiYz/KL4BUboF6jQ3
	/P4qm1Vp3auRvArce7DOLOSaNwZnFIBcHebYkOIBlqQrOG2eXlMLKLCz9+NsOxWT98/C5a5ppQ7
	aB5CGrlFq8fCUVWu1JhLj6Hh53KgESPNLhdbQU5ETQ4+jfGNrCg3XwvkfI9ZpYvp450sGvDY6PR
	QAMXT6LFZ2i4z/DxyOA0nECEmlA2RwztEJ5btn2IvipOMqttDliSv3PsQ1ZWVgtnHA9sdQXAPkf
	bvQTBHdKMEqAOAanYcP8TdI8kFsmN4UtSoH5Cc0bcHgqkyW8rvx9Gn/nTbs=
X-Received: by 2002:a05:7301:705:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38752b8f28fmr9363771eec.10.1796615184715;
        Sun, 06 Dec 2026 19:46:24 -0800 (PST)
Received: from XP-PC-huhb1.xiaopeng.local ([98.98.112.197])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm56911178eec.10.2026.12.06.19.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:46:24 -0800 (PST)
From: Hongbing Hu <huhb04@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux5-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] media: uvcvideo: defer cancelled buffer completion until copies finish
Date: Mon,  7 Dec 2026 11:46:15 +0800
Message-Id: <20261207034615.2779-1-huhb04@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204103429.GC535199@killaraus.ideasonboard.com>
References: <20261009063432.1781-1-huhb04@gmail.com> <20261203161918.GC575190@killaraus.ideasonboard.com> <20261204093947.2612-1-huhb04@gmail.com> <20261204103429.GC535199@killaraus.ideasonboard.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 07:34:29PM +0900, Laurent Pinchart wrote:
> On Fri, Dec 04, 2026 at 05:39:47PM +0800, Hongbing Hu wrote:
> > On Fri, Dec 04, 2026 at 01:19:18AM +0900, Laurent Pinchart wrote:
> > > On Fri, Oct 09, 2026 at 02:34:32PM +0800, Hongbing Hu wrote:
> > > > The UVC driver processes frames in URBs. A frame usually is divided
> > > > into multiple URBs. The URB handler parses the header and the
> > > > metadata, but leaves the expensive memcpy to a workqueue.
> > > > 
> > > > At any given moment, while streaming we will have:
> > > > - the current frame with (0-N) async memcpys waiting to happen. The
> > > >   current frame is in queue->irqqueue. It has a refcnt of 1 + N memcpys
> > > > - Previous frames with (N) async memcpys waiting to happen. They are
> > > >   not in queue->irqqueue. They have a refcnt of N memcpys
> > > > 
> > > > With the current behaviour, when a URB completes with an error we flush
> > > > the queue->irqqueue irrespective of whether the buffers have any
> > > > pending memcpys.
> > > > 
> > > > There can be situations where the memcpy occurs after we have flushed
> > > > the frames and they are returned to the user. Instead, we should
> > > > exploit the refcnt mechanism to return the frames only after the memcpys
> > > > have been completed.
> > >
> > > How did you test this patch ?
> > 
> > The crash was reported by an end user in normal daily use, and I have
> > the original kernel log from the device.
> > 
> > Setup: MediaTek MT8676, Android 14 vendor kernel based on 6.1.115
> > UVC camera at 1-1.2.3:1.1 (idVendor=345f, idProduct=2132), bulk streaming.
> > UVC device info:
> > New USB device found, idVendor=345f, idProduct=2132, bcdDevice=21.00
> > New USB device strings: Mfr=1, Product=5, SerialNumber=7
> > Product: Haigibis
> > Manufacturer: MACROSILICON
> > SerialNumber: 20210621
> > Found UVC 1.00 device Haigibis (345f:2132)
> > 
> > The device rebooted once, after ~52 hours of uptime, while the camera
> > was in use. The log shows:
> > 
> >     [188166.491411] uvcvideo 1-1.2.3:1.1: Non-zero status (-71) in video completion handler.
> >     ... (repeated 5 times)
> >     [188166.493670] list_del corruption. next->prev should be ffffff8239588fb0, but was ffffff837ce977b0. (next=ffffff837ce92fb0)
> >     [188166.493712] kernel BUG at lib/list_debug.c:64!
> >     ...
> >     [188166.517717]  __list_del_entry_valid+0xcc/0xd4
> >     [188166.517724]  uvc_queue_cancel+0x88/0xdc
> >     [188166.517732]  uvc_video_complete+0x1b0/0x1e0
> >     [188166.517739]  __usb_hcd_giveback_urb+0xb0/0x138
> >     ...
> >     [188167.149087] Kernel panic - not syncing: Oops - BUG: Fatal exception in interrupt
> > 
> > The trigger was a burst of -EPROTO (-70) URB completions, which take
> > the non-zero status path in uvc_video_complete() to
> > uvc_queue_cancel(queue, urb->status == -ESHUTDOWN). As the status is
> > -EPROTO, the queue is not marked disconnected, so userspace keeps
> > re-queueing the cancelled buffers while memcpy workers are still
> > running on them. Cancel then walked an already corrupted irqqueue and
> > BUGged in list_del, panicking the device from softirq context. (44
> > seconds earlier, after a first -71 burst, the camera had re-enumerated,
> > so the cancel path can be hit repeatedly.)
> > 
> > The same log line is also direct evidence of the duplicate list
> > insertion. The node being unlinked, 0xffffff8239588fb0, still had
> > ->next == 0xffffff837ce92fb0 (the "next=" value; the same address is in
> > x23 of the register dump). But that successor's ->prev had been
> > rewritten to 0xffffff837ce977b0, a third node. So two nodes point at
> > the successor while its own ->prev names only one of them -- the state
> > a second list_add_tail() of an already-linked node leaves behind.
> > __list_add() rewires new->prev/new->next and prev->next, but it never
> > touches the old predecessor, which keeps pointing at the re-linked
> > buffer; a normal list_del()/list_add() pair cannot produce that. All
> > irqqueue mutations (uvc_buffer_queue(), uvc_queue_buffer_requeue(),
> > uvc_queue_cancel(), uvc_queue_next_buffer()) are serialized by
> > queue->irqlock, so this chain was not built by concurrent list
> > operations -- it was already inconsistent when cancel() took the lock.
> > 
> > The driver path that re-links a buffer without unlinking it first is
> > the stale completion: uvc_queue_buffer_complete() ->
> > uvc_queue_buffer_requeue() -> uvc_buffer_queue() -> list_add_tail() on
> > a buffer that userspace has already QBUF'ed again. uvc_buffer_queue()
> > also calls kref_init(), resetting the refcount that the still-pending
> > memcpy is waiting on, which is how an old kref_put() can drive the
> > count back to zero and re-enter the completion path at all.
> > 
> > The insertion itself is silent: CONFIG_DEBUG_LIST is enabled on this
> > kernel (the list_del() sanity check fired), but __list_add_valid() only
> > validates the two neighbours and does not check whether "new" is
> > already linked, so a re-inserted buffer that is not the current tail
> > passes it. The damage only becomes visible at the next list_del(),
> > which is the BUG in uvc_queue_cancel(). This is also why there is no
> > list_add warning anywhere in the log.
> > 
> > With this patch, cancel() marks the buffers cancelled and drops the
> > queue reference instead of returning them while copies are still
> > pending; the buffer is completed only when the last memcpy releases its
> > reference, so it can no longer be requeued after userspace has QBUF'ed
> > it again.
> > 
> > This is an intermittent, timing-dependent race: we have seen the
> > failure only once, and we cannot reproduce it on demand. It came from
> > an end user's device in ordinary use, where running KASAN, lockdep or
> > synthetic stress tests is not possible. The user is a consumer, not a
> > test lab: the camera is used through normal applications, with no
> > stress script.
> > 
> > With this patch backported to the same 6.1.115-based vendor kernel, the
> > user has continued normal use for about one month without a reboot. The
> > evidence is admittedly indirect -- the crash signature matches this
> > race exactly, but the fix so far has only been validated by the absence
> > of a recurrence in real-world use.
>
> I didn't ask for a wall of LLM-generated text, but for a description of
> the test procedure.
>
Sorry for the generated reply. 

I mean, I fixed this panic only to keep the device stable.
I don't have a UVC device, so I can't test the patch directly.
After the update, the user no longer reports this panic.
I think the fix should go upstream so others won't run into the same problem.

> > > > Fixes: 01e90464e42e ("media: uvcvideo: queue: Support asynchronous buffer handling")
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Hongbing Hu <huhb04@gmail.com>
> > > > Reviewed-by: Ricardo Ribalda <ribalda@chromium.org>
> > > > ---
> > > > v4:
> > > > - Reworded the commit message as suggested during review.
> > > > - Documented in uvc_queue_buffer_complete() that it may be called with
> > > >   queue->irqlock held when buf->cancelled is true.
> > > > 
> > > >  drivers/media/usb/uvc/uvc_queue.c | 24 ++++++++++++++++++++++--
> > > >  drivers/media/usb/uvc/uvcvideo.h  |  1 +
> > > >  2 files changed, 23 insertions(+), 2 deletions(-)
> > > > 
> > > > diff --git a/drivers/media/usb/uvc/uvc_queue.c b/drivers/media/usb/uvc/uvc_queue.c
> > > > index 3c002c8f44..c491735cfe 100644
> > > > --- a/drivers/media/usb/uvc/uvc_queue.c
> > > > +++ b/drivers/media/usb/uvc/uvc_queue.c
> > > > @@ -122,6 +122,7 @@ static int uvc_buffer_prepare(struct vb2_buffer *vb)
> > > >  
> > > >  	buf->state = UVC_BUF_STATE_QUEUED;
> > > >  	buf->error = 0;
> > > > +	buf->cancelled = false;
> > > >  	buf->mem = vb2_plane_vaddr(vb, 0);
> > > >  	buf->length = vb2_plane_size(vb, 0);
> > > >  	if (vb->type != V4L2_BUF_TYPE_VIDEO_OUTPUT)
> > > > @@ -289,10 +290,17 @@ int uvc_queue_init(struct uvc_streaming *stream, struct uvc_video_queue *queue,
> > > >   */
> > > >  void uvc_queue_cancel(struct uvc_video_queue *queue, int disconnect)
> > > >  {
> > > > +	struct uvc_buffer *buf;
> > > >  	unsigned long flags;
> > > >  
> > > >  	spin_lock_irqsave(&queue->irqlock, flags);
> > > > -	__uvc_queue_return_buffers(queue, UVC_BUF_STATE_ERROR);
> > > > +	while (!list_empty(&queue->irqqueue)) {
> > > > +		buf = list_first_entry(&queue->irqqueue, struct uvc_buffer, queue);
> > > > +		list_del(&buf->queue);
> > > > +		buf->error = 1;
> > > > +		buf->cancelled = true;
> > > > +		uvc_queue_buffer_release(buf);
> > > > +	}
> > > >  	/*
> > > >  	 * This must be protected by the irqlock spinlock to avoid race
> > > >  	 * conditions between uvc_buffer_queue and the disconnection event that
> > > > @@ -350,13 +358,25 @@ static void uvc_queue_buffer_requeue(struct uvc_video_queue *queue,
> > > >  	uvc_buffer_queue(&buf->buf.vb2_buf);
> > > >  }
> > > >  
> > > > +/*
> > > > + * kref release callback for uvc_buffer.
> > > > + *
> > > > + * If buf->cancelled is true, this function may be called with
> > > > + * queue->irqlock held, as uvc_queue_cancel() releases the queue's
> > > > + * reference on cancelled buffers while holding the lock.
> > > > + */
> > > >  static void uvc_queue_buffer_complete(struct kref *ref)
> > > >  {
> > > >  	struct uvc_buffer *buf = container_of(ref, struct uvc_buffer, ref);
> > > >  	struct vb2_buffer *vb = &buf->buf.vb2_buf;
> > > >  	struct uvc_video_queue *queue = vb2_get_drv_priv(vb->vb2_queue);
> > > >  
> > > > -	if (buf->error && !uvc_no_drop_param) {
> > > > +	/*
> > > > +	 * Buffers cancelled from uvc_queue_cancel() are forced to complete as
> > > > +	 * errors. They must not be requeued by the corrupted-frame policy even
> > > > +	 * when buf->error is set.
> > > > +	 */
> > > > +	if (!buf->cancelled && buf->error && !uvc_no_drop_param) {
> > > >  		uvc_queue_buffer_requeue(queue, buf);
> > > >  		return;
> > > >  	}
> > > > diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
> > > > index b6bcee4a22..1b611715fa 100644
> > > > --- a/drivers/media/usb/uvc/uvcvideo.h
> > > > +++ b/drivers/media/usb/uvc/uvcvideo.h
> > > > @@ -317,6 +317,7 @@ struct uvc_buffer {
> > > >  
> > > >  	enum uvc_buffer_state state;
> > > >  	unsigned int error;
> > > > +	bool cancelled;
> > > >  
> > > >  	void *mem;
> > > >  	unsigned int length;
>
> -- 
> Regards,
>
> Laurent Pinchart


Thanks,
Hongbing
