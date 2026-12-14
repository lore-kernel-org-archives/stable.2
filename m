Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266688;
	b=ZmSu46e4A0uHLiZZgTaF+aIYi0oXFV/e0IZUtctggUz9q6dakqTFS7QDsKfW1xiuAUCo
	 Me4t3g7Zy8k7Y2Y1Ihdf9bDYN65lsoquH6WCaGojVJxPSbmfbwzjPDrmFGcT9HcAJNl91
	 08gnS3hWjrSxSqwfWyDJZhjCUSJWd4crV6vFjUkgCMTtGd/x0CtKrz3V2KbI9oJur/D40
	 kUUGBupsu61uk6SufWO6QZYpQJD1Xjy2WazYr9B6MB+YPSDv5oId7qWsUFmJ3ljpk2DSQ
	 KmiYcMBMiv1DumC8HrtPJ3jmuzKdDn6rTPqXfFZpX5MD7bRrXZ+9ftd5srOAAN447xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266688;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hyxF+d6An0+wPwFu5KovP1z1D22Fw30ibI3utVBvsj4=;
	b=m6WUWI3UD6Qp267IY3W8KRRXdFPywg3rgfEHwZOJrpGWN+OEtKcub+2cT6hL3ymv97B3
	 BwH489aepXGRzifjp8j/rPY0DBdMDxYhA98O6vID/6XbJ4P+ROQrjsCGehZ6Nv/p/5r+Q
	 kTCV1sMWdMMAZroUALS9QLY5dk5W6fbq4nRN3C/pXgzZ8MYkUCEhptPLPdiY9VZs2capI
	 XeylxVJQ7bvwFh3CbFfPd3Pg1Q6k3IOhzu7/iJ0S2XazDlkCmwXX3vQKe07FoqXRMckOV
	 UkdbWjvFWxciUFnX0FdNvSaLumYjzQ5bZXHcSRLANtJcnk4YQjBaRqHJk1/2RoorWAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvxS6aEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CBF606A689;
	Mon, 14 Dec 2026 16:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvxS6aEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A59C1F0156A;
	Mon, 14 Dec 2026 16:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266688;
	bh=hyxF+d6An0+wPwFu5KovP1z1D22Fw30ibI3utVBvsj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZvxS6aEKdhCaVjuJvC79rF2xVyf+qG8ZNcVMN43tiyOpnlQWcZfMToX2bwyZojyj4
	 QibsNjT6Bmbz9CQZBuguuDYic4oJ1zoIvHRdplnY13sqLwW9Zhb2kmZXTqHdUmXpKU
	 COnomjQLrhcFlGRMoMuiDb0ynf5vg2hlHpgJhKg/1X3lzLCrRDYggpgdP0BGsd+cAy
	 SgLJxYtQdfVTSbZ+DxzpZBqJ6dODIkLeQjRRG0Q9UdJLGTjzgZUpjcIX+Dxhnxqh5r
	 6jPxOgSAtMGBruROX4qQkhAPZKQTK+pejm0MYx8UfuOkSOIvV6OObeb0Kd3yEpRyz+
	 plQocgIYd8rDg==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd9AM-0000000Brwt-1YGB;
	Mon, 14 Dec 2026 17:44:46 +0100
Date: Mon, 14 Dec 2026 17:44:46 +0100
From: Johan Hovold <johan@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH] USB: serial: opticon: fix use-after-free in write
 completion
Message-ID: <ayAc_qbm38Oz25fW@hovoldconsulting.com>
References: <20261130114616.31927-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261130114616.31927-1-25031212351@stu.xidian.edu.cn>

On Mon, Nov 30, 2026 at 07:46:16PM +0800, YuanZhe Liu wrote:
> The write URBs are anchored in a per-port anchor that is embedded in
> the driver's private data, but the anchor is never drained when the
> port is removed.
> 
> The close callback does kill the anchored URBs, but it runs before the
> line discipline is released: tty_release() calls ->close() before
> tty_ldisc_release(), and some line disciplines (e.g. ppp) call
> tty->ops->write() directly from their transmit path.  A write
> submitted after the close callback has drained the anchor will
> therefore remain in flight until the port is removed, where the
> deferred giveback of the URB accesses the already freed private data:
> 
>     BUG: KASAN: slab-use-after-free in usb_anchor_suspend_wakeups
>     Write of size 4 at addr ...
>     ...
>     usb_anchor_suspend_wakeups
>     __usb_hcd_giveback_urb
>     ...
>     Freed by task 11:
>     ...
>     usb_serial_device_remove
>     ...
>     kfree
> 
> Fix this by killing any anchored URBs in port_remove() before freeing
> the private data, as is already done by the garmin_gps driver.

We must not start new I/O after the port has been shut down so this is
not the right fix.

This has been worked around in serial core by rejecting writes() after
shutdown, but we should try to address this in the tty layer rather than
each and every driver:

	https://lore.kernel.org/lkml/20261214163841.2828495-1-johan@kernel.org/

Johan
