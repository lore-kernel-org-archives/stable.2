Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231231;
	b=oJ96A1z1NF337RUgOLjlCUjrIzyvw52ivk1fN0smdLWrJJ781U+8GQTGpJDXo1w7Fqes
	 p/WbQ6kEhhhDLdZZ/45xg6Tl1La73tAIklCyo6GzktEd2vJNEbYq735Pe3dOY4klD579W
	 W6EBGyDHtC52eDtf7Hxq/6uMeebcC4+fInXtLLrPa3R/3UnmBXrn1uU6Gm0mDvjXaRf6a
	 5vU7WAJE1AfYUTlLcGiRQF4jf177c35kQsBG5NDwFZ8EO6qAjqjPLfV0O+2Q4srsVFlOT
	 cuLbDLoCwxkjfRN4mfEhOGaQ98cRnNAaEnML7eiSQxT7nwVWneoqbnVTeEipSN2jJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231231;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YL5rpkfCDQ8QQKZzZ633xupiu2xJws+/N2esSmkZh3k=;
	b=zVTHwD98vzUe2ML/1xEAy+MLNJNU8XpRnwFE/d+cWYzNkHxKuO5iZQ8IY6uk6ufpqBwT
	 XsOjAXzovUGYTY08fBmIBJcBOCnucrPLAFSi7nAWO75hyB82TiyesjPZjoMZdtMtjmtOu
	 QS/iUeW5ZMGv9SwgwXTxgf9UcqFs+CEj85wbe3mX5FAqCU1kig4lKpcdAeJRxKJLEIFE4
	 oYhJzGAPOxLIEBvKHSOYdE0aVgMPOYJhOuCwA/94na5vd2bkPaEMU9KUqgdBKd8ldmozN
	 MrcjVWFZP2ztx87O7LSbKodK76SY75883hcx8jTrpvqSE7LPDmZAkHNGWzNKhR3qb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0NWalIii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498EE606A31D;
	Mon, 14 Dec 2026 06:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0NWalIii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE981F00936;
	Mon, 14 Dec 2026 06:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797231231;
	bh=YL5rpkfCDQ8QQKZzZ633xupiu2xJws+/N2esSmkZh3k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=0NWalIiiL/sWBLS9JuD0hUMBVlUIHReZD85M/gC4+tN4RaoXPCfneLccYzZz6ZS4c
	 TrKybJB0epuiUqxBruz4+fy2+b0p2RDJEmeAl6wUFXDNzBCcAukBNlouplFHQ2efJn
	 cQfF+BirhHWX1C/rgWYN4fsZXN73f4YI6xoz1TSI=
Date: Mon, 14 Dec 2026 07:32:06 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: T Saha <tsaha231003@gmail.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] USB: quirks: add USB_QUIRK_DISCONNECT_SUSPEND for
 YSPRINGTECH mouse
Message-ID: <2026121449-decorated-spring-1760@gregkh>
References: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
 <20261214054837.25070-1-tsaha231003@gmail.com>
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
In-Reply-To: <20261214054837.25070-1-tsaha231003@gmail.com>

On Mon, Dec 14, 2026 at 11:18:37AM +0530, T Saha wrote:
> The YSPRINGTECH USB OPTICAL MOUSE (10c4:0005) causes the AMD 400-series
> PTXH xHCI controller (1022:43d5) to abort S3 suspend with -EBUSY (-16)
> when ACPI wakeup is enabled on the controller.
> 
> Adding USB_QUIRK_DISCONNECT_SUSPEND resolves the suspend failure and
> allows the device to re-enumerate cleanly on resume.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: T Saha <tsaha231003@gmail.com>
> ---
>  drivers/usb/core/quirks.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
> index 90a791268..d6cca6e72 100644
> --- a/drivers/usb/core/quirks.c
> +++ b/drivers/usb/core/quirks.c
> @@ -501,6 +501,9 @@ static const struct usb_device_id usb_quirk_list[] = {
>  	/* Sony Xperia XZ1 Compact (lilac) smartphone in fastboot mode */
>  	{ USB_DEVICE(0x0fce, 0x0dde), .driver_info = USB_QUIRK_NO_LPM },
>  
> +	/* YSPRINGTECH USB OPTICAL MOUSE */
> +	{ USB_DEVICE(0x10c4, 0x0005), .driver_info = USB_QUIRK_DISCONNECT_SUSPEND },
> +
>  	/* Action Semiconductor flash disk */
>  	{ USB_DEVICE(0x10d6, 0x2200), .driver_info =
>  			USB_QUIRK_STRING_FETCH_255 },
> -- 
> 2.53.0
> 
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
