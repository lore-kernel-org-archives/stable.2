Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257474;
	b=Z/TUVbK/4rU27c1QqHxONkh+akLdWZqcWr/Iy3uuOX4jPhLJXmVl/IUY0QJ5iGvKXNIe
	 uVAUf9rJDnszVcIUlRlHz6rFYzgk+yEvLmB8vWLzXsMeWeRh0ZRsaNlUNewAH2VpZ4BH3
	 NBduoUNwvOu20Bbgi17mpaaBINF5V/3S0DDVr1venGMRW3AXe9a7cemDf9LFYSb0nYVAG
	 S9k8lYufzaDwmpmVW+wqSoy2DLqPVNCVEBEcE7Wv0zEGxhsAOuNNw29+Pgw6wLKYdACRQ
	 D4M5CkybwScPsLyQNOOggk0ahBbWe8YCknXVR6EkPXNTrdUheSBblWExnBQg992BHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257474;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BP25QBBh6gxk4FQ1srmrfWt8B7Mq3wlBK8v3GYRAGC8=;
	b=NGTOC2CUpQ5EKYn5gqz6e04r+FDWY3a7SU8tSpFFBD5MI94HseZk9jzxT03smpV4Lth4
	 eVe+Qy05/W2fk4KB3tnwaTNA7RXfzjMgeG6IrvUuUd73BX5crDDXGBCmttREj+1nKoGOE
	 sOpY5Cc2gNdZAm1m7fLl79ijsx6+b7Y/7KuGFh+Vf2Ekq6ARByVKiOj9ELPBzHhA5MvgJ
	 O61G2XpJlXxBexGsjLTumIJQGgDgRPoGfpIeWhL21557c/36YCE5cPQyZ0BNnISD8i1os
	 hb26DzyRO/9lSUhWqE0RKPjqDMyK4s4fLMvOHo6lHtRQMPLyPCwE5MfLCTCbBPpyWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="UscP+s/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADEC606A32E;
	Mon, 14 Dec 2026 14:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UscP+s/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7C31F00936;
	Mon, 14 Dec 2026 14:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257474;
	bh=BP25QBBh6gxk4FQ1srmrfWt8B7Mq3wlBK8v3GYRAGC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UscP+s/xRLRG5PXmL11ja3yCm5vsyS93FgTqHeerAPyomLRAYqtemmhcU1b/yjZfy
	 KxQFKTAEgEEO2CqTGxRbJGCzb4t9Sfz8XxIjR7sPgjlnjg9uzOoGy34t3/X1P6+0QT
	 +zoMf0oh/92ts3sYfp3pTFaxOzpH48tlPzid2qbE=
Date: Mon, 14 Dec 2026 14:42:10 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org, hansg@kernel.org,
	sakari.ailus@linux.intel.com, antti.laakso@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] usb: misc: usbio: check the control reply length
 against the received data
Message-ID: <2026121458-preorder-mockup-3e45@gregkh>
References: <20261213121629.415179-1-vineet789thakran@gmail.com>
 <20261213121629.415179-3-vineet789thakran@gmail.com>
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
In-Reply-To: <20261213121629.415179-3-vineet789thakran@gmail.com>

On Sun, Dec 13, 2026 at 12:16:29PM +0000, Vineet Thakran wrote:
> usbio_ctrl_msg() checks that a control IN reply contains at least the
> packet header and that the payload length the device reports in the
> header fits in the caller's buffer, but not that the device actually
> sent that much payload. A device that reports a longer payload than it
> sent makes usbio_ctrl_msg() copy the stale contents of ctrlbuf, which
> still holds the request that was just sent, to the caller as if it were
> reply data.
> 
> usbio_bulk_msg() already rejects such a reply. Do the same for control
> transfers.
> 
> Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device that
>     answers PROTVER with a header claiming one byte of payload but sends
>     only the header: probe succeeds before this patch and fails with
>     -EPROTO with it. A device that sends the payload still probes.
> 
>  drivers/usb/misc/usbio.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
> index ca3ec1473253a..383bb2f7e2266 100644
> --- a/drivers/usb/misc/usbio.c
> +++ b/drivers/usb/misc/usbio.c
> @@ -202,6 +202,10 @@ static int usbio_ctrl_msg(struct usbio_device *usbio, u8 type, u8 cmd,
>  	if (ibuf_len < cpkt->len)
>  		return -ENOSPC;
>  
> +	/* The device must not claim more payload than it actually sent. */

devices do not "claim" anything.


> +	if (cpkt->len > ret - sizeof(*cpkt))
> +		return -EPROTO;

Are you sure this is correct?  Many people keep trying to "fix" this
function, and yet it keeps breaking real devices.  Please run it on a
real device and prove that things still work properly before touching
this driver anymore.

See the archives for why this is.

thanks,

greg k-h
