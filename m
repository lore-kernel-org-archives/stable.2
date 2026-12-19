Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687484;
	b=v8b+Lkwq52lXS9Nt9/0010GLs3UMayQGyg4CS3AB54tuVGNcwfdrDJnzTHJ/OxEnOHGc
	 9+s/a98CAikANQt6sqhIQWmvgWBVnxdfROKJEvx7zYtxYPtkasQD7niaHMqeuAU3pAa/q
	 rRNCFPYNVD8PZwDbhnaWPLyNunQCx/W7y9BpkLMek55KeykLStp7hZa4v5YdIyq6WUeOG
	 XtT7KkOcZB917HZV4RGVmGKL42ScdDk81gQA5xFjOtKS12CFtk+QiXobc3ydux3o8ncEL
	 Ky36N6EnUHqIuXaboXT+k2zRBqua8e0UWWjegvmdhsPJw+B+2gZjO8v7jsgUntnuBUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
	b=1xJKcHw4zWzFgf1LqotCvh/OVE9BwCTkjBKUB5TkQIVmRyueFDCfrbWFkbNZrnXQzAT+
	 4WSzVMuUelsN9F452B8KZe7ziJPJbeIn2ejaczRk9Ybpxz0YqJZqUy3GCdJLRjBexsgIK
	 OTiR/4OEUBZZ5poUtWK9Gd0a5+VSN7ln7YaKyopx2CFECBKJuVsJiYQXOx0binObiLdXB
	 KUJV0+Txm9zmDoT7YJPpI6A5iRhtyRiIQWoZrcR+gs1qFJVq1jOWfSZRbzlkO9fsgSJ7B
	 IM6nYpsBElCMmb1ux0mTVRfWOzO/UdnCiBtJJ/iCWZ9wHf2IF0/Y1rryRpik0u00k9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k1Xyx4st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC80606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k1Xyx4st
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso923293137.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:38:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687483; cv=none;
        d=google.com; s=arc-20260327;
        b=BUhrUA854Spw09ytmeb2U9YH3vdCgWx4X2WSRvlswG4zevvCrWyJqR+6D8H8hkraJL
         70dCNUaC/DD4eYNMwe/qicRcd9lqARo4yPTdZf7dqqrQcn6TMYZqvCzR5e6Mi92PtrU9
         hIGzdyyJbSRdZkDk9B0ZcdSgTiWVthHj8Ud7gPdSdc4P98MC6vOjG1gk8p2vbacBEwfo
         fND/js4z3ToywqQYkOsplOmyGvbSS7y1qsxpKGO8j6CwQcFwQwpgElG+0KmH+C07fpG8
         /UJj9ido3qbjgNOTTXohRYQrK/9jAuOmyh1jgUzrECm+fq/G67gg4Zic2ioPsBDElYot
         8jNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        fh=kATAH8VihIuj7pvWdFd4QXVRTegqH2LDEEFAQf2ejAY=;
        b=EtwRGP0G2igePW+PavslBELOD56UABXbkHEhJ6QqLtV2zn0SrIRNwrVJUB1IdVTZ/i
         4aOSamyvBUDbAcJPul9I5nncM1JkCTBLOtvp0nxIeLTKpLCCuZmkznFcuTS6z8iVd+hs
         U5hHXJxQOA9JKL6Cl0lzkBDfvhsGgZToWtP26/G9xI//45RZaQNjW8idVFitXKuhJ7EO
         1EDtCIlufc1Ko/BSJAKJLYNZJ0F2rtdHDH/H78Usks0hH2qDMLtW47Q4iJtIwaglznQZ
         SOnHgmE98bbxgxIdlWjy4ibpW8eLEOC5zKnCI9sWFNccLyqApOJ7z1I514EtmbPMlW7v
         w+aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797687483; x=1798292283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        b=k1Xyx4stmoRSGFf/bTzFi9fuvbDGMQwSCv8JAHt1JeNd03qh6fHC4MUhVVHyjozIDt
         4MbGxeAq798XAEz3TbZVG653zia3LMVozKNq410Tc/Dim6QSVzeGDlsN1WDmfM8oEJNX
         VFf77jL60xRm7/1yaqhyH5xMIbeHMjJynddDs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687483; x=1798292283;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        b=SvLjJ864QV0fIwOZnwbItGiK3tM2+VoVopTiJiaDOnwOz35LlBxUuP2l/r49tWuqQw
         vlM0XHIxiy0w5ld4ffi1HN7c73f6TBQX0HlLIaA2rP/ubah5KbGwLb0LvyrmiFCeHDCT
         fgE34PieqsxHDSRPhMArscWIj419dzwydcJZG2HravfU4o8duW1GZsYFsXQxjOTACc6+
         qoggK2KRbcGLVsHfDkEH2cZ60jLqgTqmco2nWtFKR+jK8woemYE+Kod/NlwVTM/AAFXC
         oqf/dCZFTnkVFhYUqXXQA7Vo3np0XprlBeNVmQjgnkdJ0eNIlX0OPqc9BN44BAIboh9U
         xPUw==
X-Forwarded-Encrypted: i=1; AL+hErHzpv64xClsxz6nt34Au/F/+Yw9DHyMVf4FpiudGv33GVa/zCdjsgbRNTM9z8xsiFUPqQHX2Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq96gv/zp2Zpd5NxWRN6nmIrM28XqzYZmUnoRGmEJkDrCpZ3ix
	1OCHDyMunjnvJZswAR/rQF1c61a40O1SAC0vEGGaSLumhcpC5WjSRpN3njKAiP6+Wc8/Pk+OWVL
	EWmrI60z50qL+rCiFy2MURaOMJrhaqoCihEX7lFj7
X-Gm-Gg: AZFdTZekUYG1eo+LzKK9fhdrJ4+VohTU9ni7QOUmiQKNxlaJhA8rOyO7LkQtGRAk7NJ
	3NPJNT125USw2rv4RAv6LwC8+qldqr4nJL3AWEWmrVegVcI8GVxPzkDTs8XtM5NZ/2ZKAaeUfxJ
	8BZNHT/eiCCYJIdsi5EY9nDMF/qrhnhVz+4QiTv0hV8XSHIGJWhWfqh0Ks3wV++6NDIhprZY9TT
	fliW5GyZ4AapesdZuZjqN8kYo0onSloKiU5q6zzWQkzg8LUWYyG9fQArTTobEQqoziZ4QTvGg3a
	hGFBBqh783+w1rGs4MFUhq2n+rLXTMX/BSbyoGTdrK3SW8yFtkb9JZ24F8B09oNQ3cNlSDsLC5s
	nuT7/qBfwt3aGC+nN4re5ba0VyjPRmpcc6VsdcQgKcvJ4c8U5BMoZ0jdGc7r29f5MnLRcCwfEjf
	iDlEMUoDCYuAXkFwY=
X-Received: by 2002:a05:6102:3ca6:b0:7db:2e75:9da2 with SMTP id
 ada2fe7eead31-7dd908eac94mr396995137.26.1797687482709; Sat, 19 Dec 2026
 05:38:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218110615.3324913-1-shivakumarmar@chromium.org> <2026121817-scooter-unworn-7e06@gregkh>
In-Reply-To: <2026121817-scooter-unworn-7e06@gregkh>
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Date: Sat, 19 Dec 2026 19:07:50 +0530
X-Gm-Features: Aa3M54oIWvn13zGTsLZ709-kePY1y39kgMPMjsKer38Uz960piQiLg9HxTXG4cA
Message-ID: <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

> This change doesn't actually do anything, are you sure you tested it?

Sorry for the noise -- v1 accidentally exported only a follow-up formatting
commit. The full diff is in v2, and I build/boot-tested it on a ChromeOS
6.6 device.

Best regards,
Shiva

On Fri, Dec 18, 2026 at 5:02=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Fri, Dec 18, 2026 at 11:06:15AM +0000, Shiva kumar Martalu Gachanti wr=
ote:
> > USB sysfs attribute callbacks that acquire the device lock via
> > usb_lock_device_interruptible() or device_lock_interruptible()
> > currently return -EINTR when interrupted.
> >
> > When a userspace process (such as usbguard-daemon) is blocked waiting
> > for the device lock while another thread (such as hub_event()) holds
> > it, entering suspend freezes userspace and interrupts
> > mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
> > restarting the syscall after resume, causing userspace to fail with
> > EINTR instead of transparently retrying on thaw.
> >
> > Return -ERESTARTSYS so interrupted sysfs reads and writes can be
> > restarted automatically on resume (or converted to -EINTR on syscall
> > exit if an un-restarted user signal is pending).
> >
> > Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
> > Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_rea=
d()")
> > Cc: stable@vger.kernel.org
> >
> > Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org=
>
>
> Again no blank line please.
>
> > ---
> >  drivers/usb/core/sysfs.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
> > index cf4ef7fccbe18..9afea42726fe0 100644
> > --- a/drivers/usb/core/sysfs.c
> > +++ b/drivers/usb/core/sysfs.c
> > @@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,      =
                       \
> >       udev =3D to_usb_device(dev);                                     =
 \
> >       rc =3D usb_lock_device_interruptible(udev);                      =
 \
> >       if (rc < 0)                                                     \
> > -             return -ERESTARTSYS;                                     =
       \
> > +             return -ERESTARTSYS;                                    \
> >       actconfig =3D udev->actconfig;                                   =
 \
> >       if (actconfig)                                                  \
> >               rc =3D sysfs_emit(buf, format_string,                    =
 \
> > @@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,    =
                       \
> >       udev =3D to_usb_device(dev);                                     =
 \
> >       retval =3D usb_lock_device_interruptible(udev);                  =
 \
> >       if (retval < 0)                                                 \
> > -             return -ERESTARTSYS;                                     =
       \
> > +             return -ERESTARTSYS;                                    \
>
> This change doesn't actually do anything, are you sure you tested it?
>
> thanks,
>
> greg k-h
