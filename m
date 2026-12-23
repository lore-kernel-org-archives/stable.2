Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057489;
	b=v5rzHf7+kfolmjOnPqpwQGYRlrDcu+PUutqV6oABn2rsqlRq2rQQlgxXNcYlXiyNotY6
	 GkQ4MAcv5A3sCp6UahjK8ouqoL6kAMXY5S+TSDZC1Syg3t7kGyBCGa3vSZWLfncM5p6R1
	 WNXpnTxfg//u3fHaBHQaw58xEFdEKrrJvgEWEdqNVLxIU+Z0V2Op2/NOWfee740Td9Whm
	 pxTXaIabmJmqpIeNJ5alfvIaKtziBpcLkWwyzyJZJe0xPALd87G6wTj12Vzlm3z8+RzuK
	 v3ISqXvTdAQ1CzZNrGwP11exRaVXQ2XJbkVSz3WSVeLndmzbmPpN8t0yJF315T9rYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
	b=Y+X/M2PiV0wndfCFqOII7jWJwFjS3SXAxVo3Lic1KaxuD1jd1lG+C4SaGn2xW0nKa+Cd
	 fr4k3NeJj1dUxqFyAffTrdUipW3nsSlREXkZhfi9Cl+FBGXhA6EJxIm7jhMQQ5XnXteMO
	 rz728JVnja+vjJOtPORQdGlkEoS8gCf1j6emvY1JdsklcR65godCQ/+Bd0U0SpfHNLIDo
	 55wzezNZBZCYqMSSX7wacHQEJhoUNs1bKA4PvLULVIwJPFtzBXgvoLhoF6+zNFoPrX3Ti
	 vcgu3u81C8xlH9JFgGI9g0QfjPx+d9BGO2Fce2GvjrfH5BF8kmOCC/Lzpb3HUmpFJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=obVUQGPG;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF77606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF77606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=obVUQGPG
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92483006dbdso20226326d6.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798057488; x=1798662288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
        b=obVUQGPGg3o62chlPB2a+jpu3wlffC1soEvP11foxAU2Ranhp1kooS1J17eSpezz4L
         Yq2rBSvIeBT+SDnEL1MDDqc1WML4UBksvKDt4VGJ/1sT8DuV27QI9GigsU5VR844uY51
         RAuPUQqkwXjIIQF0qeql/VXrnnTAHBlz1IrDK4nRMVJUM1o6hGmfmfWWqbqytc+tOOut
         CgaPl+G5jGG4AVZj+PSWmVvdliiaFIwhS0p7cYKREm0pe5eJQi62kkP0ldswG/F87A1W
         k+QArPzdxXOSlsxuq49nC8QASENP3hWDa5QxURMtcv3DkYc8uLeWMTdemzmtOzmT+iKE
         S9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057488; x=1798662288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
        b=KegKdDT0pwdxyn09IyL3tFP35ZMFUmmSV9JewXed7qij/JgR7p737lSl09/BoE8L4K
         UqjViyRtLffr2pbp6IcCDd/ElyuKPSMp49YGQ9h1eIO0CaFCxCS3RmR217+V3hrySF1s
         yJ+E/EmNgnPO4QkS1e8BJktoPhXByXCb8SPwsAghP6H74ejqJbHbMKWSEL0dODat7KAI
         nZxWK5tNJ6WPS9wuQDon0otHKR38Y9Nu5y6+Hx0HymcfEH8SsZT5aa22vaeqUq/+r1b6
         vn3OlihVLsUa/GoIgHS5kgDwNoFuung6LSqie9wQQ5f7Tr1HWPIdoqgHOS/kpo2jtwTw
         fhig==
X-Forwarded-Encrypted: i=1; AL+hErHieUmwBrImRC6O2K6hlPVcgUBjy8lxhOkwN2cboMpx06bkxxRyxRfy2XY44s8K100X+pPx6aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQRjHY3jZw5F5zLt1XrSKtwcNPrVVyBV2yr8skJ/c5m8ZHN14O
	WUJolQYRoVTdrfFagCF/WbnElRtbYlay3uhaT7h7CVOpz15Hjjh3mNDP6cYKXlExjQ==
X-Gm-Gg: AZFdTZcZsEHsDRw1halbNlsZvsvWNLQ+QPZMXgI2NwuI6ZHFTDnL8hdloTBwLdRp7Eb
	qgNht1TU4WTePrmMCrBY8UREI8k0i3VOHA6DbD6u4xaljniFJ6N5THHSJfydVfKzVG7ZIRmechv
	ZlD4knIcjHI7gQRZi9N/97+z93SGnTQuLDwjEAPGp7jITlSJ/AEfrnrukZfjEfDagoZUxU/WGOC
	7IBtEe1tNbvjxXjYrOGKvyLZ3wVMGAdlPxccquNFLd2Ql4tZ8lDkSGB3CVkeEvu7PXO+/WDmbMG
	VdYxzLVY0bYb2x/1vp5cV2kPa/rGetMSsRvHsscR+OyTdliVlMaDJtYtbd5wW16MG6H5PQT9Wc5
	8D2CXCTmPcp68IiPMPyNrYmWyeA41mVyqq3DSqsjzC/ZQ3L27OB9k1B0JHubjGKsAMUqlWKI7ll
	0czsQHD0y9j5tnqysueDuYX5P1dXU4F2vfmCNRDWevSmgqj6Wo3I43RFtchzaNMQEEO5BHIJhBO
	6Sm0JCIdv1vCo8wQ1EZFnwaqn7s/hJlB/DRyq/Nr9Db0xSLCc+1iLtuFVGjyGoNPtvBgnff9Fau
	TafoC0xLkjENofMDxHaOIN5/cJP9UuitlagU7p3/bvz0cjpWLS25wzdAgz7hWYEoDdS6SCpgvoC
	d7hLP/tOI4V+5/pXlrQ==
X-Received: by 2002:a05:6214:c4c:b0:924:487e:d783 with SMTP id 6a1803df08f44-9249fc5ac32mr127314706d6.3.1798057488363;
        Wed, 23 Dec 2026 12:24:48 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef37f30sm113912316d6.33.2026.12.23.12.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:24:47 -0800 (PST)
Date: Wed, 23 Dec 2026 15:24:45 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 5/6] usb: gadget: gadgetfs: prevent ep0 event counter
 underflow
Message-ID: <a080914e-b26c-4c54-838c-6398d0f4ebc7@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:19PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> ep0_read() snapshots dev->ev_next, drops dev->lock while copy_to_user()
> runs directly from dev->event[], and subtracts the snapshot afterwards.
> A concurrent disconnect, connect, setup, or another reader can reset,
> deduplicate, or consume the queue in that window.  This races on
> dev->event[], can drop newly arrived GADGETFS_SETUP events, and wraps
> dev->ev_next if the queue shrinks below the snapshot.
> 
> Dequeue the events into a local buffer and update dev->ev_next before
> dropping dev->lock for copy_to_user().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

This patch seems to be fine.  Probably because it addresses such a 
limited and well defined problem.

>  drivers/usb/gadget/legacy/inode.c | 27 +++++++++++----------------
>  1 file changed, 11 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index 11a15040e..e0657b395 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1278,6 +1278,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  scan:
>  	/* return queued events right away */
>  	if (dev->ev_next != 0) {
> +		struct usb_gadgetfs_event	events[N_EVENT];
>  		unsigned		i, n;
>  
>  		n = len / sizeof (struct usb_gadgetfs_event);
> @@ -1292,25 +1293,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  				break;
>  			}
>  		}
> -		spin_unlock_irq (&dev->lock);
> -		len = n * sizeof (struct usb_gadgetfs_event);
> -		if (copy_to_user (buf, &dev->event, len))
> +		len = n * sizeof(struct usb_gadgetfs_event);
> +		memcpy(events, &dev->event, len);
> +		if (dev->ev_next > n) {
> +			memmove(&dev->event[0], &dev->event[n],
> +				sizeof(struct usb_gadgetfs_event)
> +					* (dev->ev_next - n));
> +		}
> +		dev->ev_next -= n;
> +		spin_unlock_irq(&dev->lock);
> +		if (copy_to_user(buf, events, len))
>  			retval = -EFAULT;
>  		else
>  			retval = len;

I guess it really doesn't matter that the events get consumed even when 
copy_to_user() fails.  Not much we can do about that, and it shouldn't 
happen in the first place.

Alan Stern

> -		if (len > 0) {
> -			/* NOTE this doesn't guard against broken drivers;
> -			 * concurrent ep0 readers may lose events.
> -			 */
> -			spin_lock_irq (&dev->lock);
> -			if (dev->ev_next > n) {
> -				memmove(&dev->event[0], &dev->event[n],
> -					sizeof (struct usb_gadgetfs_event)
> -						* (dev->ev_next - n));
> -			}
> -			dev->ev_next -= n;
> -			spin_unlock_irq (&dev->lock);
> -		}
>  		return retval;
>  	}
>  	if (fd->f_flags & O_NONBLOCK) {
> 
> -- 
> Git-155)
