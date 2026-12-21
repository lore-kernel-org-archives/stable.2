Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880786;
	b=UPWy9K4acHErEOkfJVqhYupasPN+3UhpQp+ma35t+R0hnd9OydYz6AX+wOsdWLYuVvOd
	 ZoFHkC7UqpOrMKhhLm5m4HCYdJSq7Ki355zrr3huZkgXIab0jUWOaNx1ob0zBqoF7Ew5Y
	 OCQjq+kgwbSg7nzSRSYb9Z+Aw5RSfhZ5ncZs3yrKO6GVAo4XCtKWwASGZCUwfL1zUnd/V
	 0or1rs3owz/dC6ok4huAy2hxnFv3Pu1pvm8ke+XzpLHE+eyRvZJYKOd9lRHjuOUBMlLfh
	 foI1FruDRKrZDa46mpZN8VrJ02CMgdtOZmiQ7Ze1hA0sjoqJWJH3fRSh/iwxrYcX/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
	b=yyz7sNNX7mGgzEekvyBo/91LlWKqum49Rc1BAVzUWdSfTicMeL46OEozmIw/PqVzeMKE
	 WBf+HwZnPsSjeTze5Sq8NX4lA1N1XWGsyJ25OVCbEI0udXHiUXQPUPFPxkg/XvJ+ffZlA
	 uglVbyemZxqHBpvTM6cWAVX7X0PjqiLLz+CE2YKm+9QQboKLpGNQPUhLWOl2n8qRvzuiR
	 QD1C4SHeRxxTBcIRrhnv2SWfY8gW5mOEOm7wTSBZTC1D68FBajTLYP0yqa0PN3bxVizEf
	 e2xgiNludPHCkOy1zbRaK55iB6nPrpLQVcUb1TTWYDFXl8Qj4oRWXOj4ARd2Z5mGrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="I3ngL8/G";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6928E606A330
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6928E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I3ngL8/G
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0361b7cfso445377185a.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797880784; x=1798485584; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
        b=I3ngL8/GlOau0YH+WXsNLQ+JoMgJ9xuc5N7WMDgcQiiRyqv3yyjq6BtEVvpbLlgQ1x
         pUOb6CUiivs8Hw5Alkv8XU1ySZi+orEfG40vq2lfbZR7REBbQ+D2n6xg/FIgLcQe/6tf
         YyibDxzMHhzJxvi2if1qcL05WothR+Z81naVpMTLytgVDBuqhN847F8pqq9MZNv+1rGz
         Sb0SaYWcBoH4/3ydLtTVNbV14uwnN7OOJ/K4z22g4LRR/nLPlf2TyZ0/+DU60aH/+h0F
         dgwgMOxF+fTeWx1i4d2SYqYdi33X61vwEIisQLuzANfm9/2PrEbdT9NZLXkCXxUaHm7h
         Z1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880784; x=1798485584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
        b=l2VRNmDON+r7v/sJx5zqyubJvGLHn3f3ch0/qvRbPY9dcFYz9myHpxAQ2vahF2xvDB
         vU8oEEKzFapwvpHR4+ib04Ie1OhLe0SGOW24OYWmWKcG7AVirWRAaUNsnVTAL2FhJg+O
         on4SUwNCtCqTRhn03pJboJgP0OzjLGXTZEqBPchaSWjdA5OIoLmU69T1DbR5eRCQG1lG
         ctODoKLNlC2xXhD9nEuPuzGuu8lFwhkIXIv+7NLTUolV95p7YZNgAWQiipUqWf+sy0q0
         BlDZk3ciNS0eZy31O3CMRZx56k2CpN7iBaUqwYvmWiokXuOYg7hG7zzCcXWqRrwqtsEv
         SdEw==
X-Forwarded-Encrypted: i=1; AL+hErEGLrW2Q2AkZ6OXhrEtVdEW2/5Q6yJZo6Oqcb8SEHkesY8eS5tHX2L30veM55tRxCOVmm3KjV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRiF/NLjntZg/dr++JiVoxXj92Pz3Z4ttchuuxV9ltylQ4iKR9
	3GCTlxctMkm9nBgVxVvO7w7Kbi7/YbIdrEH5mG9BkXdfmiz2E8vELaFGrSTVtgGeOA==
X-Gm-Gg: AZFdTZeuU+BX41GgRPdgxPcvDV242p6PQNns204s6U9O9JZI5TtW4H9icGSKy95SBrC
	Nc6wKrvTqa1Zz0ObUw+MQaFXY36yU+Xi8+E0t76ibyRM27hqtsbrdiaJpvLtwi6HGc5DiQwpepr
	ZcwNaa7G252gRLjSOFQ/UImz8LcY8BMdFYYC2nU90lGrqgR0GMsH3Omkjoc05J7sApWKb2zcXep
	Vkqtg4pTTPr2EmpZ/Y0sRYss8+M/NmbfHwgwzK/73RaQRHaXvvpho7tdskLRWDb5MektOTCJ9cq
	p7bLNyPahXyd8m86XC2HGjWAbLjbbWdXtI4zwtSmG3RYdNZscW9pyUkx0j7j68H1uAclAEjINJt
	ONkDfibSBrBWRVFUoBpDdy6D7yzyoEBvIrhFhfikku2NJfGd7S1JlkL6N1VpCeK+DaNQtbcBXUP
	uo/I+Mhnursl4gaLKHvnRWPErQL4cgW1HZOtK8mcNojY+vqtgj+4NUaydSPkikUmifHjRiI6jWB
	iCPwY6J6hPVA7hrnbmCwRq/ESq8RyVH7QgwvCLgdp6q1v3K1zPtGvoNCcMcfbfK4yyYX//EP1Xh
	Ud5AxKG6krLP9JSKVA7vLM2Bz88a/09hYZ3GkwS0+6G89Th1qNJIlcUQQRAnL0MCIXt1aM/TY2+
	pWj6kgNzt/EeJPBsyKVl6FiLyLFC1wzGltb16e4s=
X-Received: by 2002:a05:620a:230a:20b0:93f:5ab9:fda7 with SMTP id af79cd13be357-951de08a300mr1133123985a.42.1797880784183;
        Mon, 21 Dec 2026 11:19:44 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm614293985a.24.2026.12.21.11.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:43 -0800 (PST)
Date: Mon, 21 Dec 2026 14:19:41 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:16PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> For a delegated control-IN request, ep0_write() prepares dev->req and
> copies the response from userspace with copy_from_user() after dropping
> dev->lock.  A control request that arrives during that unlocked copy can
> point req->buf at dev->dev or dev->config, letting copy_from_user()
> overwrite a descriptor buffer, or supersede the transfer that userspace
> is responding to.
> 
> Copy non-empty control-IN payloads from userspace into a private buffer
> with memdup_user() before calling setup_req() or leaving STATE_DEV_SETUP,
> and count setup callbacks in dev->setup_generation so ep0_write() can
> discard a superseded response after retaking dev->lock.  This eliminates
> the copy_from_user() race window, leaving only the unavoidable window
> after dev->lock is dropped to call usb_ep_queue().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

A few comments...

>  drivers/usb/gadget/legacy/inode.c | 69 +++++++++++++++++++++++++++++----------
>  1 file changed, 51 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index f2047e9c0..024bae89f 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -143,6 +143,7 @@ struct dev_data {
>  					ep0_req_queued : 1;
>  	unsigned			setup_wLength;
>  	void				*ep0_req_buf;
> +	unsigned int			setup_generation;
>  
>  	/* the rest is basically write-once */
>  	struct usb_config_descriptor	*config, *hs_config;
> @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
>  
>  		len = min_t(size_t, len, dev->setup_wLength);
>  		if (dev->setup_in) {
> -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> -			if (retval == 0) {
> -				dev->state = STATE_DEV_CONNECTED;
> -				++dev->udc_usage;
> -				spin_unlock_irq (&dev->lock);
> -				if (copy_from_user (dev->req->buf, buf, len))
> -					retval = -EFAULT;
> +			unsigned int	generation = dev->setup_generation;
> +			void		*kbuf = NULL;
> +
> +			if (len > 0) {
> +				spin_unlock_irq(&dev->lock);
> +				kbuf = memdup_user(buf, len);
>  				spin_lock_irq(&dev->lock);
> -				--dev->udc_usage;

You should keep the increment and decrement of dev->udc_usage around 
this memdup_user() call, just like the code does for the copy_to_user() 
call in ep0_read().

Also, add a comment explaining that we need to allocate kbuf separately 
in order to prevent interference from a new setup request arriving 
during the memdup_user() call.

> -				if (retval < 0) {
> -					clean_req(dev->req);
> -				} else {
> -					if (len < dev->setup_wLength)
> -						dev->req->zero = 1;
> -					retval = queue_ep0_req(dev, true);
> -					if (retval == 0)
> -						retval = len;
> +				if (IS_ERR(kbuf))
> +					return PTR_ERR(kbuf);
> +
> +				/*
> +				 * Reject the write if a new control request
> +				 * arrived while dev->lock was dropped.
> +				 */
> +				if (dev->setup_generation != generation) {
> +					kfree(kbuf);
> +					dev->setup_abort = 0;
> +					/*
> +					 * Do not overwrite STATE_DEV_UNCONNECTED
> +					 * or STATE_DEV_UNBOUND.
> +					 */
> +					if (dev->state == STATE_DEV_SETUP)
> +						dev->state = STATE_DEV_CONNECTED;
> +					return -EIDRM;

It's not entirely clear when dev->state should change to 
STATE_DEV_CONNECTED, and the driver doesn't say much about this.

My feeling is that if the memdup_user() or the queue_ep0_req() call 
fails, the user program isn't going to retry the transfer.  It'll just 
wait for the next ep0 event.  So dev->state should be changed before 
either of those things happens, right at the start of this hunk, rather 
than here.  That's approximately what the original code does.

Also, I don't really see any benefit to clearing dev->setup_abort here.  
That flag means a new setup packet has arrived since the user program 
read the one it's responding to, and this fact remains true even after 
the -EIDRM code is returned.  (Of course, the same reasoning applies to 
the code at the start of this function, and the two places should behave 
the same way.)  In the end, the only difference it makes is whether we 
return -EIDRM or -ESRCH if the user tries writing to ep0 again before 
reading the next setup packet, so it's not a big deal.

The rest of the patch looks okay.

As for Sashiko's complaint, I think we can agree that this driver is 
meant to work properly only if the user program doesn't make multiple 
concurrent accesses to the ep0 file.  If you want, you can add a comment 
to that effect at an appropriate spot.

Alan Stern

>  				}
> +				if (dev->state != STATE_DEV_SETUP) {
> +					kfree(kbuf);
> +					return -ECANCELED;
> +				}
> +			}
>  
> -				return retval;
> +			/* Pass 0 so setup_req() does not allocate a buffer */
> +			retval = setup_req(dev->gadget->ep0, dev->req, 0);
> +			if (retval == 0) {
> +				dev->state = STATE_DEV_CONNECTED;
> +				if (kbuf) {
> +					dev->ep0_req_buf = kbuf;
> +					dev->req->buf = kbuf;
> +					dev->req->length = len;
> +				}
> +				if (len < dev->setup_wLength)
> +					dev->req->zero = 1;
> +				retval = queue_ep0_req(dev, true);
> +				if (retval == 0)
> +					retval = len;
> +			} else {
> +				kfree(kbuf);
>  			}
> +			return retval;
>  
>  		/* can stall some OUT transfers */
>  		} else if (dev->setup_can_stall) {
> @@ -1500,6 +1529,10 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  	u16				w_value = le16_to_cpu(ctrl->wValue);
>  	u16				w_length = le16_to_cpu(ctrl->wLength);
>  
> +	spin_lock(&dev->lock);
> +	/* invalidate userspace copies started for an older control request */
> +	dev->setup_generation++;
> +
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
>  			/* Cast away the const, we are going to overwrite on purpose. */
> @@ -1508,11 +1541,11 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  			*temp = cpu_to_le16(RBUF_SIZE);
>  			w_length = RBUF_SIZE;
>  		} else {
> +			spin_unlock(&dev->lock);
>  			return value;
>  		}
>  	}
>  
> -	spin_lock (&dev->lock);
>  	if (dev->ep0_req_queued) {
>  		/*
>  		 * An earlier ep0 request is still being submitted or
> 
> -- 
> Git-155)
