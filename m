Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326229;
	b=HgOpQwlfB8qG5oAqLegb0r33sGiPMZapO6kq5wsEiDaKHYMz2E1HnhSdEZVdeOM2sAQn
	 qDk+7Jmg/xrTy1M036E9X/1OkmbJoQWV0KU+vtc2Y45LA5dH7PwX6MZnh17FViAubVh6s
	 x/f/r+gKSu0VQw1zyU+UJMQM5hPdxFrktApBS4hQLhG4rYT2DMunGKsknFuQgjrskfy+d
	 Pj21hHl92hJ/r8SVY80Z3dhueXlIkO0WctDSuQI1djjT1zL4k/90ABRTefxo1yXkR7umO
	 EjYpmi+ZQLruxiHA7ZuZwj+eDpJiTgvY/Bg8v1dwHeEAedtYPrdyOuGUSOZtYAyGTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326229;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h9aIBuCP15DWbAfuFfeQ9ACOo2k3e8LW1PP2ar5ao64=;
	b=WwnwwhpVSBbKAtc1cOA3FrJd/jk+RQHW6NEwOeX7AArOWT21CL1xVW88nr4+dLUfQ35j
	 0Gw5A6v0KNMVisEvJKC53Q/J4TUjiux8y5yh/EV2gtjCXM4qZxOS/SoJt1TlUUDxrywFP
	 h85p/dxVSVR3IRVSWnHZ/1wr5bgST2u4ZbNdsd9AwKqca43zEeSSRR5HPqGnz/Y7OGGF9
	 CM3QwOsg2vuFG8vxdPSq0La6ySo7COpExswoKI8jaU/mGLAt8WCFDhVdegQiuRn6rPlSA
	 OEn4lilD6fUKSCs9lZr9BkQym/C2N+UgeuCkLQ/Q52IVPW7t9tHKLlvK4Q8geAXr6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc0XwQTe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5841606A322;
	Tue, 15 Dec 2026 09:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc0XwQTe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34191F00936;
	Tue, 15 Dec 2026 09:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326229;
	bh=h9aIBuCP15DWbAfuFfeQ9ACOo2k3e8LW1PP2ar5ao64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bc0XwQTeDrFLhLnc6TbgrRAfBY386EHsBqzrCpBdKLvFTKye9noK0dd3Hohw8N+Kc
	 QorrulC1n8zUt2c8gWwcrevlBHPhoFoYTxcZXaAsf791w3x2bj/ukoEm6MNf9EDBKG
	 LDeoa3YAU0DleQqOYMw62jT6SPY6m8ttTDtF+lsbmNY4OEgE+SMZQlm92tDfA5N3D4
	 rFIFrJt06xxXMKieGNvMja7KsGExsl/CDhnxpzqJ7GbaOyd2do3rsZOMuxuKDCmyCW
	 IW/G6JIjSrN0EIAH3t+jiNjxQEc3Px4ypkMx3ZHXiLMMlg3zXCgQenu+Aye3p1gT9B
	 nOHRs8BAV5Jnw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xdOeh-0000000C7oq-1zH9;
	Tue, 15 Dec 2026 10:17:07 +0100
Date: Tue, 15 Dec 2026 10:17:07 +0100
From: Johan Hovold <johan@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH] USB: serial: ti_usb_3410_5052: fix read urb resubmission
 at open
Message-ID: <ayEFk0OAXKOP8Mgo@hovoldconsulting.com>
References: <20261130150117.7301-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261130150117.7301-1-25031212351@stu.xidian.edu.cn>

On Mon, Nov 30, 2026 at 11:01:17PM +0800, YuanZhe Liu wrote:
> A port that has been throttled keeps TI_READ_URB_STOPPED across close as
> the read urb state is never reset.
> 
> During the next open(), ti_set_termios() is called before the port has
> been started and would therefore restart the read urb, which is then
> submitted a second time at the end of open():
> 
> 	URB 00000000b0fe02b4 submitted while active
> 	WARNING: CPU: 0 PID: 1840 at drivers/usb/core/urb.c:379 usb_submit_urb+0x14c5/0x1790
> 	ti_usb_3410_5052_2 ttyUSB0: ti_open - submit read urb failed, -16
> 
> The failed submit also leaves the read urb running after open() returns
> and, as the port is never marked initialized, close() will not kill it.
> 
> Fix this by resetting the read urb state before termios is applied so
> that the read urb is only submitted once, after the port has been
> started.

This looks correct, but again, you need to mention how this issue was
found and fixed, and whether the patch has been tested at all.

If you using an LLM to generate patches, this needs to be mentioned too.

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org	# 2.6.12
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> ---
>  drivers/usb/serial/ti_usb_3410_5052.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/usb/serial/ti_usb_3410_5052.c b/drivers/usb/serial/ti_usb_3410_5052.c
> index b3f00e315815..c71f1feac588 100644
> --- a/drivers/usb/serial/ti_usb_3410_5052.c
> +++ b/drivers/usb/serial/ti_usb_3410_5052.c
> @@ -653,6 +653,12 @@ static int ti_open(struct tty_struct *tty, struct usb_serial_port *port)
>  	if (mutex_lock_interruptible(&tdev->td_open_close_lock))
>  		return -ERESTARTSYS;
>  
> +	/*
> +	 * The read urb is only submitted after the port has been started;
> +	 * make sure termios processing below does not restart it.

s/./if the port was closed when throttled./

> +	 */
> +	tport->tp_read_urb_state = TI_READ_URB_RUNNING;
> +
>  	tport->tp_msr = 0;
>  	tport->tp_shadow_mcr |= (TI_MCR_RTS | TI_MCR_DTR);

Johan
