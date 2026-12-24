Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127030;
	b=Azzd2OURtvuToXoUrfCVxNrkpe5r/Vh25u0jJfFIIbzvRv5F5LPOSd/0Ww7+EcJV+0Uk
	 sN9BONxqmTn+iE8YyTVWKJVG+vbmHQWHT+Y/rVeTZK419gZfIgqecDU5zWNPem3Bg+rvS
	 /TqtKu6Am47PTzInwRs0XN3x4p9zglD7Fc9xf34fELWQm2OpV6rWNYq2gN5dFVzNPac0U
	 RD+0ice4UAgzYTyV+HHiwtjmxrA9h1CSLZ09UEQaC2aA0ORASh4TV54ZlWHrmGnn5HqM3
	 R/ukhW5RUnhxDG+JZm4rNtuPfhkzbMuq4iloEuTBHJ4wPQ3333t3rUKH8T4ftDLXDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
	b=d22IZKADCfQKah2Jtv9mfWLyhmj+yBNTFbHGKOJbnwNBqHT11gDyx6qomQPAvU0UKnPD
	 YYJFIiIpDLoB4CmH0Cnk0suk4po0rcwho1sb1d5uKW4QGCla/NtXvEDuCI3YSXniBPCb+
	 6d3N93nce6tfdZtGrM1yY39864muY/IngPT5EnmZ8R+hCWNAYTrx9BjFxFmbfWUNjagn4
	 r2sUBw0vV9fy9r3ArOaQsFis93BEB8/0s2BspeDJizTfwt750jfGXN9IY7WU13DLyFD5Q
	 9j4MtWFNf4vscyNwDdKfEk2wyKcJdfVpbznY9Nln57W8XZuiNhbyHHfH55yW42R4Jjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=u99VQZoV;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF081606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF081606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=u99VQZoV
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5608e3fb9f5so34556331cf.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798127029; x=1798731829; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
        b=u99VQZoVGxNlyV60MZQ8Tzvw9bJVSO7I01E64ZU4gzEDyRXfNgQg6LKz7yF/23gwfw
         fkmPJfyg5+UuejRaMrcejqRbQIRhp4WPoxpha6K0U8dDUZihb+RdS9J53Z/I2+m8g98U
         SXr7b/LXTaaeVo+cocvbt40zYBEFvkIlt2v6Xyx8HJzuFaHTETcRNcaCfNB0lKlsnFHR
         rF46zKrWwPNXYO++6U0gG1MBlmDJk677+iEQxkTQhhcstma+L9klsXDK/k2qf/iYV6J5
         mYncozItu+UY2m14qTRWP+QPsfvcH5qZ9ZHPrSqJoYjePSzYGl1KmUoU34xOsXM0PxpV
         OoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127029; x=1798731829;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
        b=E8Asp/f5FQoYgnYOAhFb0rnB9Rf1vILaDfSVNe7q5/zyehAL4pgJ31t/hEkzlUbOjF
         TANbeIWrpl64QtVg6OXP25/Oz9RFXK7SQSfJOB+LjBb4EeoQOjSfbRmyyGt3ZoyFBy2O
         +2B3RXFLxXJR5jDC80XxNPb1fiqcR8QVFYIMoO+xgdGxmACj1BXuIJI1yjwQl7Do3eyZ
         fyPX2Nfe6IV0owYyGOpiN04EofhlxvWWrIH5WQR8uE0dfivnjibCZTAHkghH447kvO5f
         XH5c0TTiN0opsTY8Uj7Qu0NXF3LwBZ5r/Uve9wzaUlUiWSouiMiWHOiDIlo6XFV0l3Cy
         XUrg==
X-Forwarded-Encrypted: i=1; AL+hErGsGdEFvAVe6rVTERES/FjzfzjnlGzDbXdlVnQy9SbjjxQMM6RJ6dW+qAeiIBWOTaOK25VJzzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI8/Z+cpnf+lfMW4PCOqKn2sxMk/c9bORonLu+CizbIOeCKhRd
	sq3xfdDH8z0w6DKGQfr/OBombFG+D5IUjzVfyuqmvN02/qW8yziRbm0ti0RY3JfkGg==
X-Gm-Gg: AZFdTZdkme1yMv5r+JjDrSXTBhKQOpbfouraxS+QV5zBdCbJKlfeAJDSuLlYXFJnFHY
	QaoSMPdlrh7dc7/aIT7I/SAiTihIG8aHqh5htoHK6EvNkalf7Fxq1i+vYCbCmQ3cpt8b696dAQA
	6Xskm5BQ+7sKWaAjrGtCTG+cQSNxsyR6QNtIJOA7fblIeJSOMhnhApiYhnnQhC8yVtWCu7vHpJ/
	Ywl1gX/2IJOPijTa5khQJWygXugRmKBB9Qqth1Vm+3c42c9WOnMiycgj1Mf/cl4S5LOCQsB3fpa
	SlJD5+ZLzI23jQLf2bz2Vh6z0vI3qX6BatQlmaqTzjahrnOmUkThfenyWU3JXL1fqpkgiFfvGUF
	vaXiOpo0/m81DjcRqXM96Fi5g3O0svNgpIUlaBJXII40zkOo2FOXnifFO2iHbPFrf3SaaKTeDO+
	rXagd7eEdOtm/twZutfU1pjWDPFuGuqxsHbUXj+NSb3x+95PXBdsK3AylPBUi+N1spgsO4KoObo
	2c7n7GieJS4NiCuelRMG0Jbl7XjzH6TgVXZyM4+EWq/FIiTp7kSmUbq6IDgQL/fIgWXloh2L7rd
	hevcyQxl8cNC/EoryzU79jkvKyiXG3IST5hvyXUtGy/kP7bcoOk=
X-Received: by 2002:a05:622a:448:b0:560:8046:a9ee with SMTP id d75a77b69052e-5608f45b640mr162418941cf.32.1798127028632;
        Thu, 24 Dec 2026 07:43:48 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm143909341cf.0.2026.12.24.07.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:43:48 -0800 (PST)
Date: Thu, 24 Dec 2026 10:43:45 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
Message-ID: <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:20PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> gadgetfs_setup() receives the setup packet as const, but clamps an
> oversized control-IN request by casting away the constness and writing
> the truncated length back into the caller's wLength field.
> 
> The setup() callback has no business modifying the setup packet, and
> ctrl->wLength is only used afterwards when initializing event->u.setup.
> Store the clamped w_length into event->u.setup.wLength directly instead.
> 
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

This patch needs no comment.

Now that I've gone through the entire series, one thing sticks out: 
Patch 2/6 (always allocate a separate buffer for control-IN data) is (or 
maybe I should say, could be) rendered unnecessary by the later patch 
5/6.  Consider dropping it.

Please feel free to respond with your own thoughts about my comments if 
you disagree with any of them.  And go ahead with resubmitting the next 
version of the patches when you're ready.

Alan Stern

>  drivers/usb/gadget/legacy/inode.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index e0657b395..54de44388 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1664,10 +1664,6 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
>  
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
> -			/* Cast away the const, we are going to overwrite on purpose. */
> -			__le16 *temp = (__le16 *)&ctrl->wLength;
> -
> -			*temp = cpu_to_le16(RBUF_SIZE);
>  			w_length = RBUF_SIZE;
>  		} else {
>  			return value;
> @@ -1823,6 +1819,8 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
>  			/* state changes when reader collects event */
>  			event = next_event (dev, GADGETFS_SETUP);
>  			event->u.setup = *ctrl;
> +			/* Report the length we can actually handle */
> +			event->u.setup.wLength = cpu_to_le16(w_length);
>  			ep0_readable (dev);
>  			/*
>  			 * Return USB_GADGET_DELAYED_STATUS as a workaround to
> 
> -- 
> Git-155)
> 
> 
