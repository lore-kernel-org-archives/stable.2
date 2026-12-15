Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322315;
	b=xEOAx+N4K3lmRMXfwsIIRoKy8u00YLzBcMontikiBpn7aaZauD2twANK7peUw6uwgSVb
	 Q4etfYeQb571Js2wJniBQnnqVJYxRQkMjPob6/h0kugUmPeI+qxsPf59Lby5LDyXnuD8N
	 KTCcRiDpIHTTb4yoa3Le5+4XoOdx3ed8zwT0SrJj5Q54UCYnT/h+DBgdnS9ccKUbLPRNH
	 pe8qdVRC9dzxIXOa7AjLIHlkNn7mCUl7QO0suKw7GGZedQVQEB/MLsgGfU89HBqZwCy7X
	 1/fgsJjCXWoeQx089v0yfwzI/Wu2TgcXpwNBJ5ZKwW1OHcMNAtXZIhMnS8dYqXaXz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322315;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5oAtWIj+wLN4icFsONL6CKe+0mvvNu3Owvbs4gcIRek=;
	b=dbw7dJN8BHoQ4ujxaN4GTAS8624Case3AEvLrKEfAMFlBSXyzzWI1hX+mI9Y9w3zbpKx
	 fKoMYK7xedAlkTENG0XMMZdOz6YJ/tS6gj2/R2uM5ECWZnAwwDvCNxPSk3gyl4fg6gj5c
	 Ib65nNm8nk2OjBKpokCgw4M0K44fOdaLei5Q373lIHgJSZETds9XEbFeHHeT+hqbqQdNC
	 KVKpSnM47tosworAqCQIo08McK7fuIW8UDujH7tcBC3ctG60ZkrcE1uCdYE3VKLXGcGS/
	 o35MNCxDZvr78LpvNxEZHfH4CbOx0mayDvVGlp/etkakzP2DvpKR94W109yLm9+EPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m8mIO/oo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1050606A31D;
	Tue, 15 Dec 2026 08:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8mIO/oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A1C81F01564;
	Tue, 15 Dec 2026 08:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322315;
	bh=5oAtWIj+wLN4icFsONL6CKe+0mvvNu3Owvbs4gcIRek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m8mIO/ooYq7EHyAS1ETrgLaNwc7WMu5S3Xwk6Xxk1uAxlpJ2WkHijXyKwZFev6JzF
	 pVRR+we9WmWfbVlMDVBCfBIMS+Fboif6H6txqeNl++g8akuigrhkd21MIQBbUTBjtP
	 Pi9ech0RJwvvkLQHZ55vRnlzzV0FqEmCzwxn58Ew5oS+2Qvg7q5MF239U4LReYmMvM
	 TFANzCLckzCshEmPhalvMwQtdWJmOhvJxYOnMV8pUwB+5MZ/yKlpqxBadDcs3+OcrS
	 LW6xqu9Iwlcfs9IwCGXm/M8a3SqfR9opCrr61fdjQlpaWkrYjoUSRlG57CTAA43L8z
	 heWXriZMvTcIg==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xdNdY-0000000C4gD-3DoS;
	Tue, 15 Dec 2026 09:11:52 +0100
Date: Tue, 15 Dec 2026 09:11:52 +0100
From: Johan Hovold <johan@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Ji-Ze Hong <hpeter+linux_kernel@gmail.com>
Subject: Re: [PATCH v2] USB: serial: f81534: fix write urb reuse while still
 in flight
Message-ID: <ayD2SI0vkIah-kM4@hovoldconsulting.com>
References: <20261130103950.22937-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261130103950.22937-1-25031212351@stu.xidian.edu.cn>

[ +Cc: Ji-Ze ]

On Mon, Nov 30, 2026 at 06:39:50PM +0800, YuanZhe Liu wrote:
> The driver uses the device's TX_EMPTY notification as the only gate for
> reusing the single bulk-out urb.  That notification only tells that the
> device transmitter has drained; it does not guarantee that the host has
> retired the previous transfer, which is completed asynchronously.
> 
> When a TX_EMPTY block is received while the tty layer is submitting the
> next transfer, the block is parsed in the bulk-in completion handler and
> f81534_submit_writer() submits the same urb again:
> 
>   URB 00000000f03a9f3b submitted while active
>   WARNING: drivers/usb/core/urb.c:379 at usb_submit_urb
>   ...
>   f81534_submit_writer
>   f81534_process_read_urb
>   ...
>   f81534_submit_writer
>   f81534_write
> 
> usb_submit_urb() rejects the urb with -EBUSY and the transfer buffer is
> rewritten while the controller may still be using it.
> 
> Take the write urb from port->write_urbs_free under port->lock before
> consuming the notification, and leave the notification pending when the
> urb is still in flight.  The completion handler releases the urb and
> submits the pending transfer.

Given your other patches, I assume you have only hit this with an
emulated device and not with a real f81534 device?

Has the patch been tested at all?

These things need to mentioned in the commit message.

The patch looks correct based on a quick look, but for an issue that you
probably won't ever hit with a real device it really needs to have been
tested.

Keeping the rest as context for Ji-Ze if he wants to take a look.

> Fixes: 0c9bd6004d25 ("USB: serial: add Fintek F81532/534 driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> ---
> v2: Use the existing write_urbs_free bitmap instead of a driver-private
>     flag, and decide under port->lock whether to consume the TX_EMPTY
>     notification.
> ---
>  drivers/usb/serial/f81534.c | 40 +++++++++++++++++++++++++++++--------
>  1 file changed, 32 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/usb/serial/f81534.c b/drivers/usb/serial/f81534.c
> index 8fc60c4d6166..60ff4c9eff81 100644
> --- a/drivers/usb/serial/f81534.c
> +++ b/drivers/usb/serial/f81534.c
> @@ -506,16 +506,25 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
>  	/* Check is any data in write_fifo */
>  	spin_lock_irqsave(&port->lock, flags);
>  
> -	if (kfifo_is_empty(&port->write_fifo)) {
> -		spin_unlock_irqrestore(&port->lock, flags);
> -		return 0;
> -	}
> +	if (kfifo_is_empty(&port->write_fifo))
> +		goto unlock;
>  
> -	spin_unlock_irqrestore(&port->lock, flags);
> +	/*
> +	 * The TX_EMPTY notification only tells that the device drained its
> +	 * transmitter; the write urb may still be owned by the HCD.  Keep the
> +	 * notification pending in that case and let the completion handler
> +	 * submit the transfer.
> +	 */
> +	if (!test_and_clear_bit(0, &port->write_urbs_free))
> +		goto unlock;
>  
>  	/* Check H/W is TXEMPTY */
> -	if (!test_and_clear_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty))
> -		return 0;
> +	if (!test_and_clear_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty)) {
> +		set_bit(0, &port->write_urbs_free);
> +		goto unlock;
> +	}
> +
> +	spin_unlock_irqrestore(&port->lock, flags);
>  
>  	urb = port->write_urbs[0];
>  	f81534_prepare_write_buffer(port, port->bulk_out_buffers[0]);
> @@ -523,7 +532,11 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
>  
>  	result = usb_submit_urb(urb, mem_flags);
>  	if (result) {
> +		spin_lock_irqsave(&port->lock, flags);
> +		set_bit(0, &port->write_urbs_free);
>  		set_bit(F81534_TX_EMPTY_BIT, &port_priv->tx_empty);
> +		spin_unlock_irqrestore(&port->lock, flags);
> +
>  		dev_err(&port->dev, "%s: submit failed: %d\n", __func__,
>  				result);
>  		return result;
> @@ -531,6 +544,10 @@ static int f81534_submit_writer(struct usb_serial_port *port, gfp_t mem_flags)
>  
>  	usb_serial_port_softint(port);
>  	return 0;
> +
> +unlock:
> +	spin_unlock_irqrestore(&port->lock, flags);
> +	return 0;
>  }
>  
>  static u32 f81534_calc_baud_divisor(u32 baudrate, u32 clockrate)
> @@ -1270,6 +1287,11 @@ static void f81534_process_read_urb(struct urb *urb)
>  static void f81534_write_usb_callback(struct urb *urb)
>  {
>  	struct usb_serial_port *port = urb->context;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	set_bit(0, &port->write_urbs_free);
> +	spin_unlock_irqrestore(&port->lock, flags);
>  
>  	switch (urb->status) {
>  	case 0:
> @@ -1287,8 +1309,10 @@ static void f81534_write_usb_callback(struct urb *urb)
>  	default:
>  		dev_dbg(&port->dev, "%s - nonzero urb status: %d\n",
>  				__func__, urb->status);
> -		break;
> +		return;
>  	}
> +
> +	f81534_submit_writer(port, GFP_ATOMIC);
>  }
>  
>  static void f81534_lsr_worker(struct work_struct *work)

Johan
