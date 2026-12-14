Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229808;
	b=frY2XRe6EBZEUwOC34ZnlhCpTHDcGth0gEqDNhX3jUUlT8/9vHqHG45qe8db8jrLJ80Q
	 OpIZvw8TbaMcBmEe4nYtK83YQQdkBWQjU19L+Z/cB76CI2Xyx6LE4bWvpXIGYpD32kf21
	 aTGXtWgSKaiqN31Ce1GmjwCDUWUewONK1VTczdKJGni4StFpJhgK+pcVEkTW1hWb4cHr7
	 5oxBUOV3eAFoQPSJMbFYihubdcQYMH4PL40Rq03niN/7LEzw+cI8tAtnG5PpAor9Vj/VJ
	 NVEQu77XvdWZ9sLHJjvIUptD2qo8HxTxIbiEkI+U7gd5eB7esBFQhNw2SEIC94trPnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
	b=OTak0eAO+l0fFDuzgf7UqcFjqxHK8DiYOWuvogAQDJMyjgPTvvte9o4Ena9kmMsOEe4i
	 I2A5BdFcflFHVpq8F5vW+QZMYKboPNzypkPlAc9gP7SiQ/dZCxUbiPThlVbwpA1h2GbVU
	 uPVRAMCEryhH0WSSehwbeDFKdHEO/Wr3260fz1+FuI3OeAFwfrPkWUCxTsc4oF99g9i+l
	 K6qKtvELN7/HC1rAhXukfhndVKND6uNcHw8D9X0fKpxmQwehKI2JwtQIxi8qWr1Z91Jav
	 Z0Vx6FN76yMnX8sRBq8NwrAYouvx7xrpzSk+eC203ZBp6R42XgqBsjf6N3RqDA4BvXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjEmYlKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508E0606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjEmYlKR
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db0791748so2749304d50.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229807; cv=none;
        d=google.com; s=arc-20260327;
        b=D7J6fiZlXujYYB8Pq/vitmZ76yHb7HhgWS5p5PL/4rppG3IfmK+PFjkmJ+0cf577AY
         kEIRoxpWCquHUsY4YQjYNYsVu2CmRH04Vm4bY4Qd4hnFsQh5QNzrM+Z8fXFYpLHGF0T9
         hnhDt0zeoktdkrCMrvqJbAh7CzrkNMH0869pD7zq0lN8fy8F+koA+UVZCKw65BN5eMlC
         MvhjvGzobR2uuJ3ltw2j09OF+zQjDZyUx2JwlXqzvXYI1z3QtZQ9KoPNBsvigg17K5eS
         XHXR4XxSLuWAHpmO0KI5XOXxnNrsUMpftRExdkrnOy86xnySJFPQAO3tWsfDsRvvV1zS
         zCgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
        fh=on48jhDiF8zy33Nwby01eK2aYAHYwx6YG/XaooRbg1k=;
        b=hIGE8lkLCMmIlCB+HJquCA2fqqZb83TSKsk+tkalvwFRiXcceJp8c7Y1ONDKr3K9qT
         S3lQ0MaB2U9rvORTqS/1k0+PUq+Rhc2Cd4iZGFwBAqXjrdh5cQiTz/H3ALTHYKP/KThZ
         +rJpksRhtg5SoXxl0+8bpkIciYmoIxqkLtHIMoBjK0IyJGnvk0LMtSFGnpMDDerg0CkE
         nK0bC0xP8lIaaHFcWliKcaP6KbG9qGM0ZbKt8eMGscM28vn6bhlbX+ALpsWxn9lDWWS2
         XC8r9moxl9asYywFc5bk19yPuuuUKa9s4pQ/FkV02PowGPyZsTqaMsL7ZIZuKGyEOVd6
         xtwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229807; x=1797834607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
        b=mjEmYlKROyfQdlgXojeSMLu6I87BxgDLY00Ut5Hi/T/BmNHcLXHcZHSuxi1iOZqdxw
         QIjJFGSKdRWHQtwTLB9jas8r3vd1VgZqU3GoQbYeaxZSX7tOSEDOPt++zSCBQX0kYBB9
         Y5azSM7tHjxcl3XrIoU/SGWTS5UQ6id8y4m1xPjhCNhbBpFdi1xPEBvX/DkKzZ5ywwIE
         ypsI3jtVA4d4h4zI9FQaIYuK9JYycppdY4j8fjBRjUm8badeIIQzIFNnV3976erBwTCj
         O6G1Xo79J1KE/E1lF1I0FM5ByC2SXZgrukEvl4RtNrTGAr6XXNZzxZTKzeC1FFnnVcgE
         xGKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229807; x=1797834607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuXWuF2YTpGK2CC43ums4/G4pR9PpNCs4kg6GY1P7rQ=;
        b=esqhWnQ3MtVn8Ms1W3OT8fGV9lvG3EvWhyry00TSm0B8EiHAL713242RY55LNY2GqD
         IK4kxoGp5cOIS+g1VwSXigpsGRWhtw4wvg8bdrwrVqcLg42oTJ9N/O6z8Pxi9qaE5ARA
         iLcH99oNK8YecAKf3sRawpcujr5+2NzkgbycVjzBhd5adZxGKUNzfPsetRIs/YQYkHib
         bmz0sqCB8LHeSfhmNSv9RkrwsfmsZc7FN7Oipkm7bem6wNn4YpC8g6npp8dsWOVcm2+N
         XXu2HkT/5yEW+CgShaZavRHwv0VznH3s1JC7GcnTyVkaNLiDK4R7ZKI2mACqanwIW7dg
         7A4A==
X-Forwarded-Encrypted: i=1; AL+hErEm/grjdKM2V4NK4TWILEy2oaKp3KrFtawk9NRala9egIBDb4glRk4VSLW/dFtbz6oH6LuZihs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkwD5cvVySTc+bia9Pyj1wPYI06MEwrL9cz09KnRZz2nu/Nh4i
	3PQx8MEqv1et/9h2UN5+2WCLOm6MGoRFD5N15SnYAvhdgTZN4r7UFoL9Jj6VV8ImHdm2TZR5zJb
	sDIYXgEhyMhpja43/582X4w2ixDilMp8=
X-Gm-Gg: AZFdTZdiMC3Xj6vxEWM+Ci2wuhK2w2P1z/mTly0wA5OJi2yVTU7ukoPOh1DE3t6BiDG
	Sw2GLrceamYW7b54apIp5bPHrxQMohvBSvdJTw60IydAhZfYFaiSAB6oxADywgmosPsrfb2P5vA
	a0L6rRM7ropEgwuozyuDT9qSLqbrJfEWWP93XZDz4fyDkQ0FDLXnRrDVu+oEbA3VR6X5as3HjZD
	CUqWMYbsXZ1vpC0TIq9nxDqiHB9TW7Y10GM+lKRyIINSgVw+gzT97NQAzw2wBTIChGzpLtyPNXM
	44A03wGXAU/NyX2x6PDhTfpVItsOYMTEV7ie42kslm2rUNqXa1FrtoqUZphsMyYcsx8morBGxdS
	9PpAuRMU5yzCS+XkFV7ANexz3Z3hVgr13QwNNYvczVi5s8tBe7kxzsIv69hZfScbZiYpUqTvhnK
	qWDi3q5y7HGIPUst/4fbcS
X-Received: by 2002:a05:690e:b85:b0:671:506a:9fb5 with SMTP id
 956f58d0204a3-68067dc818cmr1996800d50.35.1797229807184; Sun, 13 Dec 2026
 22:30:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021935.1451944-1-james010kim@gmail.com> <ax98uorMFgvkPoE2@stanley.mountain>
In-Reply-To: <ax98uorMFgvkPoE2@stanley.mountain>
From: James Kim <james010kim@gmail.com>
Date: Mon, 14 Dec 2026 15:29:55 +0900
X-Gm-Features: Aa3M54osEm--vEO9TK4DJi85Z-nPFqGX2kcXN1MB4tCf-7BLuX6-OzsT1_DDd3w
Message-ID: <CAPdMtfcB7J3cgBMULE3ueYZdKaMK4U3EZQSKG9RUrt7mW-AJ=g@mail.gmail.com>
Subject: Re: [PATCH] rapidio: mport_cdev: fix use-after-free on failed RIO_MAP_INBOUND
To: Dan Carpenter <error27@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Matt Porter <mporter@kernel.crashing.org>, 
	Alexandre Bounine <alex.bou9@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:21=E2=80=AFPM Dan Carpenter <error27@gmail.com> w=
rote:
>
> On Mon, Dec 14, 2026 at 11:19:35AM +0900, James Kim wrote:
> > diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio=
/devices/rio_mport_cdev.c
> > index 40d2953a9a7f..ae5187b2ddf4 100644
> > --- a/drivers/rapidio/devices/rio_mport_cdev.c
> > +++ b/drivers/rapidio/devices/rio_mport_cdev.c
> > @@ -1230,6 +1230,10 @@ rio_mport_create_inbound_mapping(struct mport_de=
v *md, struct file *filp,
> >       return ret;
> >  }
> >
> > +/*
> > + * Returns 0 if a new mapping was created, 1 if an existing mapping wi=
th the
> > + * same RapidIO address and size is reused, or a negative error code.
> > + */
> >  static int
> >  rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
> >                             u64 raddr, u64 size,
> > @@ -1248,7 +1252,7 @@ rio_mport_get_inbound_mapping(struct mport_dev *m=
d, struct file *filp,
> >               if (raddr =3D=3D map->rio_addr && size =3D=3D map->size) =
{
> >                       /* allow exact match only */
> >                       *mapping =3D map;
> > -                     err =3D 0;
> > +                     err =3D 1;
> >                       break;
> >               } else if (raddr < (map->rio_addr + map->size - 1) &&
> >                          (raddr + size) > map->rio_addr) {
> > @@ -1282,7 +1286,7 @@ static int rio_mport_map_inbound(struct file *fil=
p, void __user *arg)
> >
> >       ret =3D rio_mport_get_inbound_mapping(md, filp, map.rio_addr,
> >                                           map.length, &mapping);
> > -     if (ret)
> > +     if (ret < 0)
> >               return ret;
>
> It would be better to introduce a variable here like:
>
>         if (ret < 0)
>                 return ret;
>
>         new_mapping =3D !ret;
>
> >
> >       map.handle =3D mapping->phys_addr;
> > @@ -1290,8 +1294,9 @@ static int rio_mport_map_inbound(struct file *fil=
p, void __user *arg)
> >
> >       if (unlikely(copy_to_user(arg, &map, sizeof(map)))) {
> >               /* Delete mapping if it was created by this request */
> > -             if (ret =3D=3D 0 && mapping->filp =3D=3D filp) {
> > +             if (ret =3D=3D 0) {
>
> Then this becomes:
>
>                 if (new_mapping) {

Thanks for the review.  I will add the variable in v2.

One thing I noticed while reworking this: v1 was wrong to drop the
mapping->filp =3D=3D filp test.  The new mapping is already on the list
before copy_to_user(), so a concurrent RIO_UNMAP_INBOUND on the same
file can drop the owner's reference first, and the error path would
then drop it a second time.  So I plan to keep that test:

                 if (new_mapping && mapping->filp =3D=3D filp) {

I will send v2.

Thanks,
James Kim
