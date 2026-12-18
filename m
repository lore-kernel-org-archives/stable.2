Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593560;
	b=fZrAnLNeNaRyz2GMXyMd8msiNxujdBU5sS3lpIssfUC/Ltrn4SzO0CQRc/6ZgIA9vFSp
	 4hUmNO1pCDnb6TJN+Bvc3K1PQF+s5wZUnRFY1fuE5t2UQ7z1v/vq22tORpwezqrrPiKt6
	 Wn+RHyURgc7Nh0ypSS8fSJddCn6BhGpPlpXXIj7IlNKvOqzaH72LrsgWHtvyjsg7/ejWU
	 Sw3fCiNZLyznUSh0ODodlTFeU9mGwKBQ5TMCMiMtCPMmxaxZ+a0HHr5oTSDr4ZcRU2iV6
	 rsiVhApOBZXiFZkQSHxTvVGmn6oSiQULcm6LPbGBfdcVArEzyQxiUdfQXQ7vWe3fu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l8062pNEeGb+FWzxXOpU4TC7NHMgIVsc1AhkMUtslPg=;
	b=Ip8eEl9Zx+FHUJ/49mYP+lriCEWZRUUfTDNE5t5aoFGZmQOJpLkMHHyitGh69duey9di
	 PpvrLcRwqQ6s3TqQikO3hUxethTlmwYblSx0g4YzaLDgp4/N8PAD7GUSxTyvQ9pNnVdjI
	 lLlbDB1Tsd8FJN7+UCH+NdBDn/PAnPlxV0OaHA8BHjACEfzecIfnzwjaEANjpHQI86Rrk
	 iomHOqMbhtyNAi+MVdKvdeFlPLZCd2IJ+/B7bTjmSLOcW3BLZwxyDl+vN5MGtb9SJoqNq
	 jhP8TtOCNRaFjTknXitE6zupmhTzDOO/8Ng/5y1K3nqRcDPjUQrep4wL61yAaGLrcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kCeNwjHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F61606A33C;
	Fri, 18 Dec 2026 11:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kCeNwjHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E68B1F000DE;
	Fri, 18 Dec 2026 11:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797593560;
	bh=l8062pNEeGb+FWzxXOpU4TC7NHMgIVsc1AhkMUtslPg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kCeNwjHbNohgIAO8LFKN4UKsDxWsvWffWiXGT87akVDlMG28bDEu28jGtu3uLpwgu
	 j6k/18wc0nmxexIt6x929OWNZ4FI/cS7F8ggv053sK24i6LPhhrV5vFL9tCMIiHXj1
	 ojaD1a52uJMFZ5E94PYkME5/QISJYfk3TO/6BGi8=
Date: Fri, 18 Dec 2026 12:32:09 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
Message-ID: <2026121817-scooter-unworn-7e06@gregkh>
References: <20261218110615.3324913-1-shivakumarmar@chromium.org>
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
In-Reply-To: <20261218110615.3324913-1-shivakumarmar@chromium.org>

On Fri, Dec 18, 2026 at 11:06:15AM +0000, Shiva kumar Martalu Gachanti wrote:
> USB sysfs attribute callbacks that acquire the device lock via
> usb_lock_device_interruptible() or device_lock_interruptible()
> currently return -EINTR when interrupted.
> 
> When a userspace process (such as usbguard-daemon) is blocked waiting
> for the device lock while another thread (such as hub_event()) holds
> it, entering suspend freezes userspace and interrupts
> mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
> restarting the syscall after resume, causing userspace to fail with
> EINTR instead of transparently retrying on thaw.
> 
> Return -ERESTARTSYS so interrupted sysfs reads and writes can be
> restarted automatically on resume (or converted to -EINTR on syscall
> exit if an un-restarted user signal is pending).
> 
> Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
> Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Again no blank line please.

> ---
>  drivers/usb/core/sysfs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
> index cf4ef7fccbe18..9afea42726fe0 100644
> --- a/drivers/usb/core/sysfs.c
> +++ b/drivers/usb/core/sysfs.c
> @@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,				\
>  	udev = to_usb_device(dev);					\
>  	rc = usb_lock_device_interruptible(udev);			\
>  	if (rc < 0)							\
> -		return -ERESTARTSYS;						\
> +		return -ERESTARTSYS;					\
>  	actconfig = udev->actconfig;					\
>  	if (actconfig)							\
>  		rc = sysfs_emit(buf, format_string,			\
> @@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,				\
>  	udev = to_usb_device(dev);					\
>  	retval = usb_lock_device_interruptible(udev);			\
>  	if (retval < 0)							\
> -		return -ERESTARTSYS;						\
> +		return -ERESTARTSYS;					\

This change doesn't actually do anything, are you sure you tested it?

thanks,

greg k-h
