Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524993;
	b=wrTZ3C0yYuRRpPxDfbNCgk1WF2t+87yclPXowrUOCjU7Kg3ktob6352ANXb1QmrcqVvu
	 tbvwlXQA0lcI4sAkS92e4JjNnzy9PMYa4g59QJnMTr/Fs61y77k9lGF5SEk1bLecsKlty
	 qQwjx3OccZ4UNKu6Ukgl2vTwSNhgGNFmhFi7l/7AjAShDVo1ovmkcYVYMW2DJNH/0x1M5
	 AQZNnB+ng4eTC8CZ72yxQayClZXhkfwh6n+5e9m6Pv/hUJdMjJdL0FWbIId/8px2NQH+9
	 d0LimugojXmFncC4vspi0kca9Dm1dCwX0CHSLwVnFsy8Ez0Jk7oHPJbmmMlveFw+mxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524993;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZIIG0HiuOLXuBsOQz6Ypc23kGCCDa2mJE7BJf2lQ8F4=;
	b=Bzz/sZaMhXnRzcJGOgzGf5yZ2JilW9BGMWYiiyyqogBkJF/Hocrag+xAw2HTBtEKPEw3
	 4QO2UuXkbwauy7INtIjjAXdHbYX+6IhidXau1KZJIgA0nuFQmhGy6+fp7b13ZSoeQz2eG
	 tAvaS6xqiKSVCniYaWcFRGlfMoFoHy2tA/0Z+lmcNlbsV+pqhZvfEzdbnYPyiTKqg0qIX
	 flT0HhLSkycKr+ZdIxMdbIW6/zKj1k21j23mKzBiSVGoBfGoYShHp8HiApI+lTOnah+A/
	 OERXrW9uOQHKfuiBB2WFhVUVKdJC7MjKeSJuEGS8fwMgcCcxAU5xY06ABu4zwjaSA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WRMZPbxr;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166E3606A329;
	Thu, 17 Dec 2026 16:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166E3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WRMZPbxr
Received: from killaraus.ideasonboard.com (2001-14ba-7086-3000--a06.rev.dnainternet.fi [IPv6:2001:14ba:7086:3000::a06])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id CBA7F269;
	Thu, 17 Dec 2026 17:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797524820;
	bh=/1sZog65XaWdcf9ze1BeIHCtCSLj26ddEWOHWj9ypRk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WRMZPbxrvMe5K00ze24ynqrLt4yKBGYjg3ugkfxtCxpuLAKqZn0jkCmIWKsFTPLJ4
	 /+h8TzgQrTajOPFttgRBc+0Eb1Mh2qQNkrP5bPR06LTNsSGM4JEtucF+z8mgYDYgNI
	 t9qq+uXH0yyk0ICZFyM9iGMJxWigYCZTQBZfHEOU=
Date: Thu, 17 Dec 2026 18:29:48 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in
 uvc_ctrl_add_event()
Message-ID: <20261217162948.GD3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217153434.3949054-1-xyangxi5@gmail.com>

On Thu, Dec 17, 2026 at 11:34:34PM +0800, Yangxi Xiang wrote:
> uvc_ctrl_add_event() calls uvc_pm_get() and uvc_pm_put() while holding
> handle->chain->ctrl_mutex. Both acquire dev->status_lock, establishing
> the lock order ctrl_mutex -> status_lock.
> 
> However, uvc_status_start() and uvc_status_stop() wait on
> dev->async_ctrl.work (and uvc_status_stop() can call
> uvc_ctrl_status_event() directly) while holding dev->status_lock, and
> uvc_ctrl_status_event_work() acquires chain->ctrl_mutex. Subscribing to
> a control event with V4L2_EVENT_SUB_FL_SEND_INITIAL while async control
> status events are arriving triggers a circular locking dependency and
> can deadlock:
> 
>   WARNING: possible circular locking dependency detected
>   repro_20_sub/165 is trying to acquire lock:
>   ((work_completion)(&dev->async_ctrl.work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560
>   but task is already holding lock:
>   (&dev->status_lock){+.+.}-{4:4}, at: uvc_status_put+0x1a/0x60 [uvcvideo]
>   Chain exists of:
>     (work_completion)(&dev->async_ctrl.work) --> &chain->ctrl_mutex --> &dev->status_lock
>    -> #2 (&dev->status_lock){+.+.}-{4:4}:
>           uvc_status_get+0x1c/0x60 [uvcvideo]
>           uvc_pm_get+0x2b/0x50 [uvcvideo]
>           uvc_ctrl_add_event+0x120/0x1d0 [uvcvideo]
>    -> #1 (&chain->ctrl_mutex){+.+.}-{4:4}:
>           uvc_ctrl_status_event+0x3e/0x120 [uvcvideo]
>           uvc_ctrl_status_event_work+0x19/0x70 [uvcvideo]
>    -> #0 ((work_completion)(&dev->async_ctrl.work)){+.+.}-{0:0}:
>           cancel_work_sync+0x69/0x80
>           uvc_status_stop+0x39/0xb0 [uvcvideo]
>           uvc_status_put+0x44/0x60 [uvcvideo]
> 
> Call uvc_pm_get() before locking chain->ctrl_mutex and uvc_pm_put()
> after unlocking it when V4L2_EVENT_SUB_FL_SEND_INITIAL is set, matching
> uvc_v4l2_unlocked_ioctl().

How have you tested this (on real hardware) ?

> Fixes: a03e32e60141 ("media: uvcvideo: Turn on the camera if V4L2_EVENT_SUB_FL_SEND_INITIAL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  drivers/media/usb/uvc/uvc_ctrl.c | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_ctrl.c b/drivers/media/usb/uvc/uvc_ctrl.c
> index d2f722b..e4173ea 100644
> --- a/drivers/media/usb/uvc/uvc_ctrl.c
> +++ b/drivers/media/usb/uvc/uvc_ctrl.c
> @@ -2298,11 +2298,20 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
>  	struct uvc_fh *handle = container_of(sev->fh, struct uvc_fh, vfh);
>  	struct uvc_control_mapping *mapping;
>  	struct uvc_control *ctrl;
> +	bool send_initial = sev->flags & V4L2_EVENT_SUB_FL_SEND_INITIAL;
>  	int ret;
>  
> +	if (send_initial) {
> +		ret = uvc_pm_get(handle->chain->dev);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret = mutex_lock_interruptible(&handle->chain->ctrl_mutex);
> -	if (ret < 0)
> -		return -ERESTARTSYS;
> +	if (ret < 0) {
> +		ret = -ERESTARTSYS;
> +		goto err_pm;
> +	}
>  
>  	if (__uvc_query_v4l2_class(handle->chain, sev->id, 0) >= 0) {
>  		ret = 0;
> @@ -2315,15 +2324,11 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
>  		goto done;
>  	}
>  
> -	if (sev->flags & V4L2_EVENT_SUB_FL_SEND_INITIAL) {
> +	if (send_initial) {
>  		struct v4l2_event ev;
>  		u32 changes = V4L2_EVENT_CTRL_CH_FLAGS;
>  		s32 val = 0;
>  
> -		ret = uvc_pm_get(handle->chain->dev);
> -		if (ret)
> -			goto done;
> -
>  		if (uvc_ctrl_mapping_is_compound(mapping) ||
>  		    __uvc_ctrl_get(handle->chain, ctrl, mapping, &val) == 0)
>  			changes |= V4L2_EVENT_CTRL_CH_VALUE;
> @@ -2331,8 +2336,6 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
>  		uvc_ctrl_fill_event(handle->chain, &ev, ctrl, mapping, val,
>  				    changes);
>  
> -		uvc_pm_put(handle->chain->dev);
> -
>  		/*
>  		 * Mark the queue as active, allowing this initial event to be
>  		 * accepted.
> @@ -2345,6 +2348,9 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
>  
>  done:
>  	mutex_unlock(&handle->chain->ctrl_mutex);
> +err_pm:
> +	if (send_initial)
> +		uvc_pm_put(handle->chain->dev);
>  	return ret;
>  }
>  

-- 
Regards,

Laurent Pinchart
