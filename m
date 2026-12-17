Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519988;
	b=rvOCOrf+IXdRnSKLe8z3eOrowdo4bTSIgxKCpIZ6V3cXycCppGQLFar0nYKt15KezXIC
	 5iug/OttIJNSswhzhH75X5bW1YDmumeutPw8znNUVJXmpLTcBMq1cnurdA9jPjxSP/IRb
	 1bJaeXZLr03b/o299/PO4nbCvK8squf+IPfn0+YUlCfYDpqd5aCcfZcuVkqVg90+RYcYy
	 ezYIPp3giMP0PyHxrONVNDqJ+q0cokPfyqPUKv78wZQz8YFxqTIE3P/Pp56ofYVh2Twj4
	 +wntbZyr3FiuYWALM15nwy+Ht3coalwvfRhrc17JFs9GX0iJvzAgA6d+SInQKgTwORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519988;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fcu4pSVru0D3/TmkZEFwJiwK5pyiDXUnQJCJe3uOsmw=;
	b=xr9Jwzf4teYbvLZQLcmgocw0xEgqarVsEcstO5VnUSoRg08s0AP8nkXbWupXOyPuSOdd
	 toHO1Q7bY9RDUkOiN6ZVyCza6dggUeXvTgOGqkhajSBEKWGhr5STxnlDsD/d9hUZH0U9Y
	 ekIhmJvBpaJc+ntjVNyPN844Ra9mahFEPCwmEV/b5aG9CjTP6yoVvL5nhwEGnRaiR3TE5
	 ikn1rHPfR83vG6A5vnDAix73MzuyqCgfdQjlWxqFu2CHoyeQrA5Uhhw0kOMpJ645/jzti
	 0+UNT93z6/M5gJtgjuOjLrZEXCXQ5GknPTZXcDJnynGKNWDEeyHqdotX+PVPogkh9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=naX7sioi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DF8606A332;
	Thu, 17 Dec 2026 15:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=naX7sioi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0981F01565;
	Thu, 17 Dec 2026 15:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797519988;
	bh=Fcu4pSVru0D3/TmkZEFwJiwK5pyiDXUnQJCJe3uOsmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=naX7sioicw1CdMk5ueYiIZ5WMlbnik10MzvSotDuON+Fxjx/ULVi7csNe5OVddPeT
	 lVwQT+myatHaSIbSt5mgTSDaARB48MR6zrRyI7B7IKHkbRv9gyWSNNLWKH8JAvxbWB
	 9zD0gqqrmPLATciyngAyzMsh2HG6nWsBpFQScwuw=
Date: Thu, 17 Dec 2026 15:49:24 +0100
From: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: "nkapron@google.com" <nkapron@google.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Dan Scally <dan.scally@ideasonboard.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Message-ID: <2026121724-brought-edginess-0104@gregkh>
References: <20261215010028.65069-1-tkdkei@outlook.jp>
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
In-Reply-To: <20261215010028.65069-1-tkdkei@outlook.jp>

On Tue, Dec 15, 2026 at 01:00:32AM +0000, Keisuke Tsukuda wrote:
> UVCIOC_SEND_RESPONSE uses ioctl type 'U'. When a 32-bit task calls it on
> a 64-bit kernel, v4l2_compat_ioctl32() forwards the command to the
> driver's compat_ioctl32 callback. The UVC gadget has no such callback,
> so the ioctl fails with -ENOTTY and userspace cannot answer control
> requests.
> 
> Add a compat callback for UVCIOC_SEND_RESPONSE. struct uvc_request_data
> contains a 32-bit length and a 60-byte array, so it has the same
> 64-byte layout in both ABIs. The ioctl command value is therefore
> unchanged, and the compat pointer can be passed to video_ioctl2().
> 
> On a Raspberry Pi Compute Module 4 (dwc2) with an arm64 kernel, a
> 32-bit uvc-gadget process answered a Linux host's GET_CUR request. A
> 32-bit call with an invalid pointer returned -ENOTTY before the change
> and -EFAULT afterward.
> 
> Fixes: cdda479f15cd ("USB gadget: video class function driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>
> ---
>  drivers/usb/gadget/function/uvc_v4l2.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/drivers/usb/gadget/function/uvc_v4l2.c b/drivers/usb/gadget/function/uvc_v4l2.c
> index cad86c356f21..2623e7c91b90 100644
> --- a/drivers/usb/gadget/function/uvc_v4l2.c
> +++ b/drivers/usb/gadget/function/uvc_v4l2.c
> @@ -6,6 +6,7 @@
>   *	    Laurent Pinchart (laurent.pinchart@ideasonboard.com)
>   */
>  
> +#include <linux/compat.h>
>  #include <linux/device.h>
>  #include <linux/errno.h>
>  #include <linux/kernel.h>
> @@ -741,11 +742,25 @@
>  }
>  #endif
>  
> +#ifdef CONFIG_COMPAT
> +static long uvc_v4l2_compat_ioctl32(struct file *file, unsigned int cmd,
> +				    unsigned long arg)
> +{
> +	if (cmd != UVCIOC_SEND_RESPONSE)
> +		return -ENOIOCTLCMD;

I don't understand why you are only handling one of the cmd options
here.  Either handle them all or none please, don't let userspace be
confused as to what is happening.

And as this has never worked before, why add it now?  What 32bit-only
userspace code needs this?

thanks,

greg k-h
