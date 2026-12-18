Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628945;
	b=BivbCETpVT0wUpqA7jZ0iEm06KlR4zltVA/c92Sy/B151338gTreGoCWtSYTEgKcMEd3
	 /nrcYk6zMGEYAy/iKDOVsPrGHNGVFunQuil1xaz5DMa2K76yNgrYE22UcO6FZwoNG83q/
	 M3HiHk3WtiWCel+4ThCFJ12chOe3uwhaTbf3HaxeBvO4bGdzyZ1I6a45FcbZXKltaVsH/
	 DJP5jy/irlCctYXil7waPMts23zUO+LzaUkjcW8l+XCXKTDmIZlpcJP+nLcNhpVpSCRnI
	 o9dFNK3v9m/wCaNEkk4Rha4JwKLVwbihbASIDxMkMX32F9xIHgnBDp/KEuU1XCeJVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lXGceNFoni9OKNDNrvq75mTgbJRW/m6a/DIcDI1OMEE=;
	b=GxqEdHXI6zLrXJGZ/i3WqVAmFblTEmCseHiRHKKaSQSJ1GYkQKpoi+ckasoAcUPXtYCB
	 yHWq+wwrfJP0g5ZqpVvwCemB8rlGeEWuzd6K+/ZCc5PcrvFrkxTasw45KPM3UU3QYh7Bf
	 fxiPcySjvAtr4TIEgcry6jJ9i0nITR7kC9bGt5uQMrpfCuVFDj8yhHp3dkmLFkTrXyqVD
	 yrDGcgdiov0CZRbOaFPgyDYqyh0Fayedu1gQ5RmoPw8eQvl8BMSDvLqMeXPu7TkQp7+m5
	 l8M6/F7YrurH3Zlr+wiKk4MS5NUo47pbGpoaujzuNxRN3qeWlfqnS2RgRvtQ1ufcaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="QKc7BjA/";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9427A606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9427A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=QKc7BjA/
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fc7e8596fso28505931cf.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797628943; x=1798233743; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lXGceNFoni9OKNDNrvq75mTgbJRW/m6a/DIcDI1OMEE=;
        b=QKc7BjA/HSoSZwnNtQSNrGKwa+scJlMVEKROiCB7V/NSxo5zctEyWoNTH5cB5anlMV
         L9wqOhg3OlQfOQ9X2iUCDn29bLjVJxIAes9TNRjVHvxqrf14c0uY1WmHgjSvKM9VfUFw
         JCEvYQqRpXZM1PLXAP5qNBPYuwOl9e3bkByN7y7UqDgRDrwcBylwrxUARxSpmx09famQ
         FSL8XpB+9vAFG/9KiZKOiE8Tj7ndhG/Vf2c0Y8xz3/EcWsPCrbaOg2AHm5Is0SAJfEtg
         +Yc4n4nWzILnVxvlTS5qlvvqHH8DIPUKu8nNYitC8q03SV+bosvJRUHYJlu4Cxis2+jj
         kvAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628943; x=1798233743;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lXGceNFoni9OKNDNrvq75mTgbJRW/m6a/DIcDI1OMEE=;
        b=fEF+Zm6UUnIVFvFCKGykfx7K3kKNOUSGd5OueGfBzGrtqB4lk3suH3t/VIz/9wQwKM
         8xbyUewqGEzJFSG60iua1NlxEt5n8NSWCTa1+qZeqVLaJUDDTjokkxHJ74R9QRswfdn1
         vEt/tk7v3jjXj8OQFRCTO9eeWVU23kOFfqiuOpLeTy4Y8FLCv+jJkXmHDK5n3k3B6VNW
         aMRXXpts0MXI6jOtiLjEXH8tDHDAjbR515Y7kuneEZwMUr9Cnq+XCGFd43jr2JV54zUo
         m/AZWRVLz/jFWLzQ+sBexHDOTtxyBz4CS9K3n+/d3YcmNHl/AuwEj1lsBlVRDJv6c+y0
         lG4w==
X-Forwarded-Encrypted: i=1; AL+hErHbZEHWsqo7qQ8qpO3oNpcLXx+lbIM6tWPFrkDS37ImZuceHKbI7JpHz+X9hAa67jRBVFL4HtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmctpqWgLSTleTEUuzE6q0GaeTM1aZoUm451AQZHhLELEeO7ng
	QmvfM7i6ZXd7TBwPvGHTME9408CnmcWByYFePaiy+WdX6oiQ8xAJZTSTacZO45b/sicOc8XMWbR
	vMNU3QQ==
X-Gm-Gg: AZFdTZdwZn8jlb3X6XDjAstJnl2/aKlrRmvcOlgANMyxGSPAc1ysYO2PX7T25ZhveBW
	qkf0lrH/OBFnkKprpT3vu+RppNkthtTCWAFucbCGYm5fIAvsda7HxgB2EYwJ7t5YZxFIUfWpq1s
	mp830vYqJu+Dk0EHByq17sLa6uOu4JlPakvlvis8bGBiAB2yI4H+iaOrNoRcz09MiZVNxbqmF2v
	9B9plAf/pXxTkwAqMxORLwFVPvDXrIKjGbWonxDeR+onnjL3bAnL38HT+Zd80mygfJ9kbPYKhLy
	tDaGW6Q+UbvFmIgCZ8dMsD+Gi5ax12aS6yJMQKm+cBBtKOaeF+ihkIOc01Qu1F08k7MbP0PjVsq
	fVAiT8SdwS6wwlXUURoMOE3U1pfVUEsZglXU8+Q1iAzZWcGffzgcBN1vdxRXXVXJYikzZLBrYi7
	M9iv/E1GDVStPQw3JaYC9cqAyaCVA8kBJZxnSdsJ/9lQbeGMHeasmP5sR6WFsKA5w+WnYdUIp7P
	cTzw49VpZCUZxWYVVgu51gnUdFFUEUSzHBNyns9r2BnMLsJ4s+TrGHYdQyGVLRwvt3UJm2MNhJ9
	7sSQjVr9uhwdOs+4bAU7ZLbAI7JjX1je4Cc5C7D7QH8ZAxWn87k=
X-Received: by 2002:a05:622a:8d05:b0:55d:2e32:fea0 with SMTP id d75a77b69052e-56050b4a5bcmr99467421cf.67.1797628943260;
        Fri, 18 Dec 2026 13:22:23 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8060sm79232151cf.3.2026.12.18.13.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:22:22 -0800 (PST)
Date: Fri, 18 Dec 2026 16:22:19 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 1/6] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Message-ID: <8bcbbeae-e2f5-4523-9bd3-f618d2ef3157@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-1-a3b194680dd5@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-gadgetfs-ep0-v11-1-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:15PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> gadgetfs_unbind() frees the preallocated ep0 request after disconnecting
> the gadget, assuming that no I/O remains active.
> 
> With controllers such as dummy_hcd, disconnecting does not necessarily
> drain ep0, so a delayed userspace response can leave dev->req queued
> when it is freed.  This triggers the warning in dummy_free_request() and
> a use-after-free when dummy_udc_stop() subsequently drains the endpoint
> queue.
> 
> Complete all ep0 requests through ep0_complete(), using
> dev->setup_out_pending to distinguish delegated control-OUT data stages,
> and submit them through a shared queue_ep0_req() helper that tracks
> dev->ep0_req_queued under dev->lock and wakes dev->wait whenever the
> flag clears.  Track dynamically allocated ep0 buffers separately in
> dev->ep0_req_buf so clean_req() never frees descriptor storage inside
> dev->buf.
> 
> In gadgetfs_unbind(), tear down non-ep0 endpoints first, then dequeue
> any active ep0 request and wait under dev->lock with
> wait_event_lock_irq() for completion to finish before freeing dev->req.
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Reported-by: syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=c73e1942197af9f54ca3
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

Here are my reactions to the patch, plus comments on the Sashiko review.  
Overall it looks like relatively little remains to be done.

Perhaps the most disturbing comment Sashiko made was that some UDC 
drivers don't ever call the completion routine for certain 0-length ep0 
requests (the ones signalling the delayed-status stage for a 0-length 
OUT transfer).  This certainly should be considered a bug in those 
drivers, but we have to live with it for now.  This means we can't rely 
on ep0_complete() being called for these requests, nor clean_req().

The simplest way to make this work seems to be this: Have clean_req() do 
nothing but deallocate the transfer buffer.  In particular, don't touch 
setup_out_pending or setup_out_ready.  Those flags will have to be 
handled somewhere else.  Then it won't matter that clean_req() isn't 
called, because 0-length requests don't use a separately allocated 
buffer.

Similarly, ep0_complete() won't be able to handle setup_out_pending, 
setup_out_ready, or ep0_req_queued.  Nor will it be able to call 
ep0_readable() or wake_up().  I don't think we need to worry about 
setup_out_pending and setup_out_ready; since the request length is 0 
these flags don't need to be set at all.  Likewise, there's no reason to 
call ep0_readable() after one of these transfers completes, because the 
final result of the status stage request doesn't get sent to the user 
program anyway.

As for ep0_req_queued, its purpose is to prevent the driver from 
deallocating a request buffer while it is still in use.  That doesn't 
matter in this case, since 0-length transfers don't have a buffer to 
deallocate.  So it doesn't need to get set; queue_ep0_req() can set 
ep0_req_queued to 0 whenever req->length == 0 (and there should be a 
comment explaining why this is done).

Finally, the wake_up() call matters only during unbinding.  As discussed 
below, this isn't critical because (for other reasons) the wait added to 
gadgetfs_unbind() has to have a timeout.

>  drivers/usb/gadget/legacy/inode.c | 181 ++++++++++++++++++++++++--------------
>  1 file changed, 117 insertions(+), 64 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index cc059a6ee..f2047e9c0 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -135,11 +135,14 @@ struct dev_data {
>  	unsigned			usermode_setup : 1,
>  					setup_in : 1,
>  					setup_can_stall : 1,
> +					setup_out_pending : 1,
>  					setup_out_ready : 1,
>  					setup_out_error : 1,
>  					setup_abort : 1,
> -					gadget_registered : 1;
> +					gadget_registered : 1,
> +					ep0_req_queued : 1;
>  	unsigned			setup_wLength;
> +	void				*ep0_req_buf;

Sashiko's observation that gadget_registered is written without holding 
the spinlock is a good point, even though the problem is in the original 
code and not in the patch.  There are two obvious ways to fix it: 
acquire the spinlock in the two places where gadget_registered is 
written, or move the flag to its own word in the structure.  The first 
seems safer.

>  static void ep0_complete (struct usb_ep *ep, struct usb_request *req)
>  {
> -	struct dev_data		*dev = ep->driver_data;
> +	struct dev_data		*dev = req->context;
>  	unsigned long		flags;
> -	int			free = 1;
>  
>  	/* for control OUT, data must still get to userspace */
>  	spin_lock_irqsave(&dev->lock, flags);
> -	if (!dev->setup_in) {
> +	if (dev->setup_out_pending) {
>  		dev->setup_out_error = (req->status != 0);
> -		if (!dev->setup_out_error)
> -			free = 0;
> +		if (dev->setup_out_error)
> +			clean_req(req);
> +		else
> +			dev->setup_out_pending = 0;
>  		dev->setup_out_ready = 1;
>  		ep0_readable (dev);
> +	} else {
> +		clean_req(req);
>  	}
> -
> -	/* clean up as appropriate */
> -	if (free && req->buf != &dev->rbuf)
> -		clean_req (ep, req);
> -	req->complete = epio_complete;
> +	dev->ep0_req_queued = 0;
> +	wake_up(&dev->wait);
>  	spin_unlock_irqrestore(&dev->lock, flags);
>  }

As Sashiko pointed out, ep0_readable() already calls wake_up() so you 
don't need to call it again.  This region could be rearranged to be 
cleaner.  For example:

	dev->ep0_req_queued = 0;
	if (dev->setup_out_pending) {
		if (req->status == 0) {
			dev->setup_out_error = 0;
		} else {
			dev->setup_out_error = 1;
			clean_req(req);
		}
		dev->setup_out_pending = 0;
		dev->setup_out_ready = 1;
		ep0_readable (dev);
	} else {
		clean_req(req);
		wake_up(&dev->wait);
	}

> @@ -1072,14 +1108,10 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  			struct usb_ep		*ep = dev->gadget->ep0;
>  			struct usb_request	*req = dev->req;
>  
> -			if ((retval = setup_req (ep, req, 0)) == 0) {
> -				++dev->udc_usage;
> -				spin_unlock_irq (&dev->lock);
> -				retval = usb_ep_queue (ep, req, GFP_KERNEL);
> -				spin_lock_irq (&dev->lock);
> -				--dev->udc_usage;
> -			}
> +			retval = setup_req(ep, req, 0);
>  			dev->state = STATE_DEV_CONNECTED;
> +			if (retval == 0)
> +				retval = queue_ep0_req(dev, true);

It would be better to put this call before the change to dev->state, so 
as to maintain the ordering in the original code.

> @@ -1483,6 +1513,15 @@ gadgetfs_setup (struct usb_gadget *gadget, 
const >struct usb_ctrlrequest *ctrl)
>  	}
> 
>  	spin_lock (&dev->lock);
> +	if (dev->ep0_req_queued) {
> +		/*
> +		 * An earlier ep0 request is still being submitted or
> +		 * completing; leave ep0 unqueued so the controller NAKs
> +		 * rather than reusing dev->req or halting the endpoint.
> +		 */
> +		spin_unlock(&dev->lock);
> +		return w_length == 0 ? USB_GADGET_DELAYED_STATUS : 0;
> +	}

What if dev->setup_out_ready is set?  You need to return early in that 
case too.

Also, it's notable that this routine doesn't call setup_req() in the 
non-delegated pathway.  (In fact, it was by comparing the code here with 
the code in setup_req() that I noticed the missing test.)  You might 
want to add such a call at the start of the routine (assume the length 
is 0).

> @@ -1509,7 +1548,6 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  		dev->setup_abort = 1;
>  
>  	req->buf = dev->rbuf;
> -	req->context = NULL;
>  	switch (ctrl->bRequest) {

Here and below there won't be any need to set req->buf if you add a call 
to setup_req().

> @@ -1664,20 +1696,17 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)

The line just preceding this hunk is:

	if (value >= 0 && dev->state != STATE_DEV_SETUP) {

Is the second part of that test really needed?  If dev->state is 
STATE_DEV_SETUP at this point, it means the user has already read the 
setup information for an old control transfer but the data hasn't been 
written or transferred yet, and so dev->setup_abort must have gotten 
set.  In this situation, don't we want to go ahead and send the response 
for the current control transfer?

>  		req->length = value;
>  		req->zero = value < w_length;
>  
> -		++dev->udc_usage;
> -		spin_unlock (&dev->lock);
> -		value = usb_ep_queue (gadget->ep0, req, GFP_KERNEL);
> -		spin_lock(&dev->lock);
> -		--dev->udc_usage;
> -		spin_unlock(&dev->lock);
> +		value = queue_ep0_req(dev, false);
>  		if (value < 0) {
>  			DBG (dev, "ep_queue --> %d\n", value);
>  			req->status = 0;
>  		}
> +		spin_unlock(&dev->lock);
>  		return value;
>  	}
>  
>  	/* device stalls when value < 0 */
> +	req->buf = dev->rbuf;

Should be unnecessary.

> @@ -1784,12 +1814,32 @@ gadgetfs_unbind (struct usb_gadget *gadget)
>  	spin_unlock_irq (&dev->lock);
>  
>  	destroy_ep_files (dev);
> +
> +	spin_lock_irq(&dev->lock);
> +	req = dev->req;
> +	dev->req = NULL;
> +	if (req) {
> +		if (dev->ep0_req_queued) {
> +			spin_unlock_irq(&dev->lock);
> +			usb_ep_dequeue(gadget->ep0, req);
> +			spin_lock_irq(&dev->lock);
> +			/*
> +			 * usb_ep_dequeue() may return before the completion
> +			 * routine runs; wait until completion finishes.
> +			 */
> +			wait_event_lock_irq(dev->wait, !dev->ep0_req_queued,
> +					    dev->lock);

Sashiko mentioned that some UDC drivers won't dequeue requests on ep0.  
IMO that behavior is a bug, but you can work around it here easily 
enough.  Just add a 1-second timeout to the wait.

> +		}
> +		clean_req(req);
> +	}
> +	spin_unlock_irq(&dev->lock);
> +
> +	if (req)
> +		usb_ep_free_request(gadget->ep0, req);
> +
>  	gadget->ep0->driver_data = NULL;
>  	set_gadget_data (gadget, NULL);
>  
> -	/* we've already been disconnected ... no i/o is active */
> -	if (dev->req)
> -		usb_ep_free_request (gadget->ep0, dev->req);
>  	DBG (dev, "%s done\n", __func__);
>  	put_dev (dev);
>  }

Sashiko mentioned two other things.  The matter of setup packets getting 
dropped should be addressed in one of the later patches in the series, 
so we can ignore it for now.

The other was the matter of unnecessary wake_up() calls.  Sashiko's 
suggestion that the new calls be made only when dev->state is 
STATE_DEV_UNBOUND sounds like a good solution.

Alan Stern
