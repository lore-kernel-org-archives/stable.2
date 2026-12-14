Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257509;
	b=kFxQ4+xDFdYT/QHjdoWnYxXfTspvI14Gty6KhgoxBPDJxqlZ2NunHE0KSPNg9Y9daP4p
	 9C+PO1CQiifRD12yO901gmUTjkoo+/sN2hPYRKiC6s1IhaEOINPcTvJLFNczsuTNwjctr
	 ORfVGpVzp0EpVWYmLVxMpxHv9ZlILShHUwPesUKG48ePO9x4YDtI/h60Tmw7N9c1D5nKu
	 5KYS+x4cLFosnUGH3qSYe0Pt44SHmACCmITIHDWBRqfLce7/Kh34fw8tcmxt2F90cwkIu
	 b2AXmMjRKlFYT7dbQPeD8HDxDa1rPK2BAKtO3zR/vby/Lk6z/tMHau58MnnoP9+3swA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257509;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/7kKETL79+jewpZHPn/dXAXM4FVSRTTmUM5ZooU3gaE=;
	b=thj+NFnSQygvr/8V3USqu6dkDbyG0kmZOgVyCPwfdaR6WrXLjgm966btFIcW2hXEbu/E
	 ne/CC7L18c0DoRpj4WY0I8XnjY8G7tP9wpfHjS1JsNBsWctBTvm/pgxBW0WD7aEHjKs23
	 VctiA1evJbr/Jxa4SgpmP/1s/akiVres/UNI1cs37tiV6R24ZJi2OhmBLnOGxNfTmLzaw
	 KWPYcM66147IhyOfbS1m6W/ORu2cenSChMN7XpfCX6UI87mDi2qoOYlk62ZRyD2FQ34xS
	 yyWP3uF1cY+GAGtLMk6wxsfjth+PezLy4DPv/SNK3EQtXGFGjY7/8ZaAgoXQpacJcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PbGpGmLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9DA606A327;
	Mon, 14 Dec 2026 14:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PbGpGmLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711081F01563;
	Mon, 14 Dec 2026 14:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257509;
	bh=/7kKETL79+jewpZHPn/dXAXM4FVSRTTmUM5ZooU3gaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PbGpGmLxQdg1e6lvRUb3LGHzGZDXqGC4pQkSq42bVOk4YaV+zUwMzkyXPLQ4DXzk8
	 9YcEV5fZqTK7+tYtpWosZr5W9fvJXLDVk+BC0/DCrVsXHAG0gWGz8xa6eqzyk8+MVO
	 ObC66kyayxmCQsNkfJ1xgFZajqaEoKa1o4Y/A3m4=
Date: Mon, 14 Dec 2026 15:08:39 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before
 using them
Message-ID: <2026121437-giddy-blinked-79c9@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261213105451.241517-1-vineet789thakran@gmail.com>

On Sun, Dec 13, 2026 at 10:54:51AM +0000, Vineet Thakran wrote:
> The temp, button, port0 and port1 sysfs attributes read a byte from the
> device with a vendor control request into an 8-byte kmalloc() buffer and
> print buffer[1]. The result of the request is only checked with
> "if (retval)", which is also true on success, and only to emit a debug
> message, so buffer[1] is used even if the request failed or the device
> sent a reply shorter than two bytes. The value printed to user space is
> then uninitialized heap memory.
> 
> Add a helper that does the request and returns buffer[1] only if the
> reply contains it, and an error otherwise, and use it in the four show
> functions so that they return the error. This also makes them return
> -ENOMEM instead of an empty attribute when the buffer cannot be
> allocated.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device
>     emulating 04b4:0002. With zero-length replies, temp/button/port0/port1
>     print heap garbage before this patch and return -EIO with it. With
>     8-byte replies, the values read are the same before and after.
> 
>  drivers/usb/misc/cytherm.c | 101 +++++++++++++++----------------------
>  1 file changed, 41 insertions(+), 60 deletions(-)
> 
> diff --git a/drivers/usb/misc/cytherm.c b/drivers/usb/misc/cytherm.c
> index b183df9826bc..9b093519a637 100644
> --- a/drivers/usb/misc/cytherm.c
> +++ b/drivers/usb/misc/cytherm.c
> @@ -59,6 +59,31 @@ static int vendor_command(struct usb_device *dev, unsigned char request,
>  			       USB_CTRL_GET_TIMEOUT);
>  }
>  
> +/*
> + * Read one byte from the device. The device returns it in the second byte of
> + * the reply, so a reply shorter than two bytes does not contain it.
> + */
> +static int cytherm_read_byte(struct usb_cytherm *cytherm, unsigned char request,
> +			     unsigned char value)
> +{
> +	unsigned char *buffer;
> +	int retval;
> +
> +	buffer = kmalloc(8, GFP_KERNEL);

This can be made a lot simpler if you let vendor_comand() call
usb_control_msg_recv(), right?

thanks,

greg k-h
