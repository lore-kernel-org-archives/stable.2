Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747676;
	b=Xdg22YW9HvqjdMuWJCYtwnSmfqtMpo5rsKfkLEO3xCJvFZw1p3jqMTD+BSXyagx/FBsw
	 1iB9M3kUef4vUcz4INWOZhsLOlUcprIb7KiT7N9jm3AiakJQFIvp3UfXq7GR/hI5E6wPl
	 Dl4OVjZ47PhYIF4306Hrxf/ujyTk8gNOZ2TclSDHiMmdJN6c1VhkEX3Uw21uXHQyKO2/X
	 /vdLkaxfvR2G0vRzhM80a/Y8BmY1UoCO7u4s64rXZs7rimVUu1w5voL16j+zv7a25jT7A
	 ZLb1CQS5HKEI6ym0CmD+khh18aZJxrjjaE5JBvZNCqBScygYUxESfwMTMFZfaZiBRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xtO5jZ6OLcQQPbkBZg6/l9T1Phpd0M6Y2t9bp6LUOqg=;
	b=sTnF59H9nuvcXU68i+Ruh36fZqm15NDE98w1gZOg0D/CrTuZxL/nHrQJxpkyPBqTgBhB
	 9j44DmZaLBjobH8txtzUQLTnMvVRxX63X/GLfHnEMcOUPBlscge8v526kmhJrv6vpAm9n
	 C3BME+ASHClOAfXs31ulf+ja+4FEuzeOPL3bG/+6iTOfbQjqv2xVjIVxPqHQDk+ypAtTG
	 MRJgSX75N3U+1uAs7FoH1KJP/kcJikF05blnTg+4uM9rlLVoQecZoE+VGrOlHuzuiUHMg
	 j2bjHBMsDiPM1NtcnWTq1Dbel5USzna+iP5VJvpi853fGhxovtLlVRfqDQbcXWzb0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DTVdxE6C;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C523C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C523C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DTVdxE6C
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94ac21de8efso772985a.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796747675; x=1797352475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xtO5jZ6OLcQQPbkBZg6/l9T1Phpd0M6Y2t9bp6LUOqg=;
        b=DTVdxE6CSLHLdyuRkvKPKEFnW2n+SkjTij5Q9hYgLRUk8RBgt9PSbg+MSHyxF7WHZT
         iGUZMaCmkFHRVF6dH7cCWpHm9tjQzbTq1/mLM1f6QgKrl6cYE4OwQNF87JEusrHdzY+1
         xescSyAYroTh8huGPT5nGJI/G87OGH+e+dd6GbR6fGBhZjEuu2xyMmCYGSsg7YQUJ3Fv
         Wg8zX5qPIr8zPnMu9Y39DL3cv0UjXSDVFPBkx/3Tt6mmGLX1Mc9z/BLy/Bn6UdOGP2Yn
         cKlPiTfvUiAFPMHnSIAdtMyH26TJG3Yws8a15TNHXQM8xDa3j56HzPTv+H9fe1D9FXad
         OQ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747675; x=1797352475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtO5jZ6OLcQQPbkBZg6/l9T1Phpd0M6Y2t9bp6LUOqg=;
        b=NJLyObXhJ0vqIKWXBduhyBvBCQbMPO8H3nkI7ozqrXUjKBCThSIRiA/o1fKX2DSwa2
         FOqVDESUdNkJPXyQ2k23lyTltV2u2fiT0qyPPpn/ayMWdNDXQi2vu4Sb2lTsJ31KBAL2
         X4VmKsPXTOf2TgB+a2OwGgh5o6853YDsjMdebMz/bvcttSv27KLpZa4iH2m0btKXsmD3
         /Fxsql2hMrj4TTzs3eFRdjysZ24wbDhQDbv0weUM9oQg4Z2iX8gzcWcTK1pDIy1+Kuit
         lei+XuIlZjWJueBdLhMjK4WMi0tPG+8lYyiCZfz2a7zJIp9ln6R4RLAVqMEKKtfK4hrb
         od+Q==
X-Forwarded-Encrypted: i=1; AL+hErGQbgTjjyISVqswdDz/m/5V1MB5jA0wWJNKpzwfaCS/TYSncm/L+RrOF8Zupgh5uyhGMbSUKw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mal3mzs5C2Vzv6XS3eHIGf7QF+c30P2HjGf/VWDLHLasdHyzz
	NqKsUCzSv+RfxvS8zRcRjjlI+uCfiKd5S35qSfPpBxYgE8JWKhZ34jEjkJjRcU3XR61J8AjbIwh
	ITlf/uA==
X-Gm-Gg: AZFdTZft7/Ci3JXlO/kssFnCuR2tRK4XSxjr6jMGQ2QPp8K1ItZFzPrda+AM3sTCC5h
	SyqvnNAnctl8dsdCb0T+CCIaaEYfg6vlwE0d3s139defagPvtJ79TU/JbWyZ9fZW3b2BfDhvIIA
	Mjrk6CVRY0WY4JH8kx7sAe/u0yFSlW4PaqkgNwdlp5r32tfmV5b9P+BisxrIpFWAslpQUXF77sz
	T7y9vx7LgRE2HnNa8kSFHIGW89Sf8wz5z1hxVhkrlTNf6dIDF9iqnoBklQLbk2bantzDjSODvQM
	E+T6J5a9JrABJkr9kNkk/taOck6XF3W0aenl9VBFun/0MroRh2YdpssTRwVARV6LXFEszaM4dNK
	Ws7BjmeTlDohuWAJQxZCDr5WUQZjISUgvA4QE52ElXV+tTakymL4d46nZehjHCUH61mdmNRsyOB
	c5zgMvxNQrk23WED+ALHPybRPPCjXfS5orpJvsbG0zJEMy+1Nm05ntyi/o3lhh8JjCgsUuYAcIT
	PPTVSkZ5zdl+PvbngVNC7d4UX3OrYFBv3bKL4R6+MSdG3B/7FFMyHkfolvUvrzUxgHcmQt4Tnz6
	iDnGNO8c/DzOl7JKq5Xgv5j5VOha
X-Received: by 2002:a05:620a:40d4:b0:93e:7ddb:4ee1 with SMTP id af79cd13be357-94ac2e64260mr16713185a.31.1796747674413;
        Tue, 08 Dec 2026 08:34:34 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cd33sm1212416285a.11.2026.12.08.08.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:34:33 -0800 (PST)
Date: Tue, 8 Dec 2026 11:34:31 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v10 1/6] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Message-ID: <e8969474-ace8-41ea-9812-ff6097ef6345@rowland.harvard.edu>
References: <20261126-gadgetfs-ep0-v10-0-8add6d9cace2@gmail.com>
 <20261126-gadgetfs-ep0-v10-1-8add6d9cace2@gmail.com>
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
In-Reply-To: <20261126-gadgetfs-ep0-v10-1-8add6d9cace2@gmail.com>

I'm sorry for taking so long to reply to this.

On Thu, Nov 26, 2026 at 09:44:51PM +0900, Jing Lin via B4 Relay wrote:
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
> Submit ep0 requests through a shared queue_ep0_req() helper that tracks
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

Overall I like the way this looks.  But there are several relatively
small issues that should be fixed.

>  drivers/usb/gadget/legacy/inode.c | 199 +++++++++++++++++++++++++-------------
>  1 file changed, 133 insertions(+), 66 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index cc059a6ee..911419a4e 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -140,6 +140,8 @@ struct dev_data {
>  					setup_abort : 1,
>  					gadget_registered : 1;
>  	unsigned			setup_wLength;
> +	bool				ep0_req_queued;
> +	void				*ep0_req_buf;

Obviously the lines just above the ones you added declare several 
boolean values as 1-bit bitfields.  Why didn't you do the same for 
ep0_req_queued, and put it before setup_wLength along with the others?

The efficiency (in terms of space or time) doesn't matter here; what
does matter is consistency of style.  Inconsistent choices like this
make the reader wonder why they were done that way.  For example, if
ep0_req_queued were ever accessed outside the protection of the
spinlock, that would be an excellent reason for making it a separate
variable and not a bitfield.  But that's not the case here, and
instead you force the reader to expend mental effort trying to
understand something that doesn't have a real explanation.

>  	/* the rest is basically write-once */
>  	struct usb_config_descriptor	*config, *hs_config;
> @@ -984,21 +986,39 @@ static inline void ep0_readable (struct dev_data *dev)
>  	kill_fasync (&dev->fasync, SIGIO, POLL_IN);
>  }
>  
> -static void clean_req (struct usb_ep *ep, struct usb_request *req)
> +static void dev_req_complete(struct usb_ep *ep, struct usb_request *req);
> +
> +static void clean_req(struct usb_ep *ep, struct usb_request *req)

For a similar reason, don't do things like this: whitespace changes
that have no connection with the purpose of the patch.

Yes, I know that Dave Brownell (who wrote this driver originally)
liked to put extra spaces before the open parens and brackets in
function calls and array subscripts, and I've been bothered by them
too.  But going out of your way to change them just adds needless
churn to the patch and makes it more difficult for readers to follow.

If you're changing a line of code anyway, then fine -- go ahead and
remove the excess spaces at the same time.  But otherwise just leave
it as it is.

>  {
> -	struct dev_data		*dev = ep->driver_data;
> +	struct dev_data		*dev = req->context;

Once you've made this change, why is ep an argument to the function at
all?  It doesn't get used for anything.

>  
> -	if (req->buf != dev->rbuf) {
> -		kfree(req->buf);
> -		req->buf = dev->rbuf;
> -	}
> -	req->complete = epio_complete;
> +	/*
> +	 * req->buf may also point into dev->buf, which holds the
> +	 * descriptors; only the buffer allocated for the request may be
> +	 * freed here.
> +	 */
> +	kfree(dev->ep0_req_buf);
> +	dev->ep0_req_buf = NULL;
> +	req->buf = dev->rbuf;
> +	req->complete = dev_req_complete;

What's the reason for this last line?  The value will just get 
overwritten the next time setup_req() is called.

Also, what's the purpose of making dev_req_complete() and
ep0_complete() be two separate routines?  Can't ep0_complete() handle
both jobs?

Is it a question of whether or not to free the buffer?  That doesn't 
seem like a good enough reason.

> -static int setup_req (struct usb_ep *ep, struct usb_request *req, u16 len)
> +static int setup_req(struct usb_ep *ep, struct usb_request *req, u16 len)
>  {
>  	struct dev_data	*dev = ep->driver_data;
>  
> -	if (dev->setup_out_ready) {
> -		DBG (dev, "ep0 request busy!\n");
> +	if (dev->setup_out_ready || dev->ep0_req_queued) {
> +		DBG(dev, "ep0 request busy!\n");
>  		return -EBUSY;
>  	}
> -	if (len > sizeof (dev->rbuf))
> -		req->buf = kmalloc(len, GFP_ATOMIC);
> -	if (req->buf == NULL) {
> +	if (len > sizeof(dev->rbuf)) {
> +		dev->ep0_req_buf = kmalloc(len, GFP_ATOMIC);
> +		if (!dev->ep0_req_buf) {
> +			req->buf = dev->rbuf;
> +		}

This "if" statement looks wrong.  It doesn't do anything, since
req->buf gets overwritten in the next line.  Also, shouldn't you
return -ENOMEM somewhere here?

> +		req->buf = dev->ep0_req_buf;
> +	} else {
>  		req->buf = dev->rbuf;
> -		return -ENOMEM;
>  	}
>  	req->complete = ep0_complete;
>  	req->length = len;

> @@ -1482,7 +1532,11 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  		}
>  	}
>  
> -	spin_lock (&dev->lock);
> +	spin_lock(&dev->lock);
> +	if (dev->ep0_req_queued) {
> +		spin_unlock(&dev->lock);
> +		return -EBUSY;

I don't think -EBUSY is the right code.  We don't want to halt ep0; we
just want to avoid submitting any requests so that the gadget will
send NAKs back to the host until the user program has consumed the
pending OUT data.

Also, ep0_req_queued is the wrong thing to test because we want to
continue sending NAKs even after dev->req has completed.

Alan Stern
