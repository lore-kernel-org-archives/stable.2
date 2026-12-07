Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667847;
	b=hRqVgIOphBTVxwxHGaSECzC0/Y62kQXoRFpyvpmP0PJ8/MMgHQgm2qMxNClo/NBMScWa
	 h2QUjSbrJXAR1rhD2DOPnTLXXLzoLm2ccvPVVWYn6CaBq5gKr2UAmeaYx/4rzxTZDlj3A
	 jTjJ47DMEL73fkwH3uZPn/OQpfmeX2c6MZOm+fEPRoNaZ4WmP8+sy5zNQaxaQpI7RlWDI
	 9FN4hivc/5vrTyyI+nTowMzHzs+g19YuhJGSBuXCzc+5XgaKRokSta2BVFEeQwoGjSW/n
	 RXCUfSRyK+qcrks8jLhEljH7ZXb47rSTR+YhObhMP1BVzowApkY+UYro3p39dt+CceA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
	b=YZ7nhMe+G6UR7BQhHNzWR+UvgRxYFW3uex6KRNv5Owpc3YRPoyGx+dwtYUyXIwf6tl0M
	 jjl0m08mJPZVtV5SG7eRDVwW527Up+s2eDoILnXddCLfLfVw2RSp8OzTuw21IbfZpwqST
	 sWXkL6OohjOolWBzmc21NP7jUb7Q2A7UoHOhVHAgA77dd8eJXmR65LdmKMUUJR6PToGph
	 tb/VQYnynFb0N8sIWPy8ayhDuzJIaMc3upjBjb1KI84yUOefJroFR7Q9Bi0PY8shhJZVS
	 NSIEZlKhoa7yP7PIpk0sFxhParxGnVCqRI/nyJ1FIsylxYsp7rn0RLCEl2zRkS7Gyjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQcNsqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E8A606A686
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E8A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQcNsqZ
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso911862241.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:24:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667846; cv=none;
        d=google.com; s=arc-20260327;
        b=qOCurFqPo0QzMoygEezcMIjs6OIia8NtO/ldMTfuh6qdlY2v83sArHonobG51PWNP5
         d1A1bsGKfORnzv3nXP5LeCQyHbDXIxwpqwuPpRW/sIVHuOldTZevl/nJEjFO7uwD0NbL
         G0JaTKeq1yo1hNY5qhyU3ENfkA/e2m/16hBrHeq+UslO7LwH51/zczSRH9cDXLexxv9o
         blCRMYEsf8RHZY3WvLDx24K6RC2YAtSzmN4eFxD2MbMj8yI3FgkAvBEltJTI+/jgV/F/
         OUxSpHCKLUrOaIMppXE78EZExb3qWDH0Pvco1H5a3+4T9FkKiMx2XWpYC+1VXHJ+QzOV
         xAAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        fh=6v1IFL6fcABcc/e0dBVD+ndzsd0R3ukTIrME5qIzZLg=;
        b=oUbvTfFIHmbnI7zcxSZV7XLReWkugdWfk6W+8bBuJNs+cOdSVfKxqXHt8icFyq0akH
         mgrpDG+5Dt54PXS761qFbFiMK2safmWIbkD4NlQbviUiHzSUv3fQWbPH7tSo5NTcGhF3
         EoixFjFkxmovswP6pu56sC/nIqrg1oBvJKWgMugW42WHzU9qR9Qy929cj4qviME/3xhh
         0rn/5H2AC7VUAiIiufciAE7WtyNRqUNBElPTkHQhbQ/UQFxtLOJ7IMje15Rvh/oKYWpc
         KiybtNUtTyqLe5fjAu6hdnWW1knM32gtmWCgDy5EWu7EsZT7qh39TnGBv0GYz/FEVkTh
         8tgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667846; x=1797272646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        b=lHQcNsqZSP1YRg8Zgk2mQogqT6V/1gLtZZjuST/o07iUM8CNKUHjoVtDojpAWZC9ib
         cb4FC1hxAs0xtuHzZFBbmI4fjd4+PQ6O6CxlwXRBMl2pPGQM64xi4WOSPJW2ij37bQRz
         RBWpWzobIrf24omzLzLq6eGS5NdlDAkZq/oWKjZCmzJ3TGEauOR2fZY7D/Ahx3ajxvPd
         BtoiArWLuaLCx9F6sAWMu45PhUmhOS9WfPqgyorogL1YZoIdT55rF6Zrgd5/6d9PtRu7
         ROi63cn0mcCMjDFvWUpNDsfgA/PJIiW7ecPQuQI9uPbdS4UjITYC1pcorB28KzNAEvH8
         vbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667846; x=1797272646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        b=Lpi9q/tNCnQ8B7n+A6vauqGmmCPIHWSMsP3S1iDebtjd0IXHcAuH1LnXdOVPWGiBmL
         UnUfaDKGxvL4nRmQs954qvTmO4Zq21sHn8uqWwhP2x2Sm+7QOBaG6OhtkniLoE0U+NFP
         F8jNI249JBqL3MmYiEBE58be3Monib68fagsoCAngQNbOyQv3RD1YxDGx9o9Bvl5Ie4R
         dN3IQ5kNUpu6H2jv8El/DyLBp4l4iikuRbUDVTGyawgKcthHV4mGy1SLixTbuagnm9NU
         kImZpreDUgPWNbuIdzdwp8nNQBLkdbwuKAVLRI0ZU6XX9JMcjC1SiBt2xgfdZ/NYlGOO
         gw9A==
X-Forwarded-Encrypted: i=1; AL+hErEycyGQYFekVRFNcy0fAxCORqlXErnaT/HeMMzZLqls16SbxOqiBMB9ogoVB90cFDzq+bzZHVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIkVX6Zawlrcpat5oqOhWOn+dunmjJhox+PuxcPu8QwIcZsjfd
	FA7BLZ1ZNNNmXhJYhijsdm3r6i9cQcjbQbgNhwDxxawJ9ollE26C9dP3a7iVbl794jv1Gr4MVd0
	FAKEEPFBqPNyofRUnvCvem1nb9HBkVfw=
X-Gm-Gg: AZFdTZfrAEdQbHGlcOc7uQfjhBqOicGPBiD08kW3kh1AOX5pdpKl3UIZnv63/5B3xBN
	8WSgPGcjI5Z8EZesddz5JiacG+gWp73wK6hcNlBQ3Y+q7O73ffmrM41IZ1qj2j3uPOPEqUbutva
	9Aq8rvQ2T5CWgRN4/L4D5+E4AK9ApJi/lQmApSv42o4r1hqFC/YJf+MEh0U9c4lPepz/qfxvk7b
	IMHptLCVd7OR7MoigNsFrVFhfESuGLpUbFacPjDKbppZDdr9Capm1CWTJJf0J+GVaTJB/ntZw1l
	4oce+rLhyij1ABdP1yNchkxvhTCwrjHsr2k3BjdBHf9H25UhG6KLHoeJae4Zp966wv0JZ5nSMlM
	BIFYGgS16hcx8T/OJNKyQnTIPartxy1wp490LfURE8oIuvgZrhW9WSiM7ZZk4/tT38yiAnyElto
	R+QQyYn5pOM9g0V7B1oPyTZVnSxBUsZALeR46TrzdvpXsmcziyrbXaF9ycLagDTpkVB1sJueuk2
	SbkZnY+n5kla1kaMn2VDlJ8z/znQ5A=
X-Received: by 2002:a05:6102:94c:b0:7d6:5e38:3418 with SMTP id
 ada2fe7eead31-7daec570ea4mr11633168137.1.1796667845971; Mon, 07 Dec 2026
 10:24:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
 <2026120446-unmanaged-divinely-cd16@gregkh> <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
In-Reply-To: <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 11:23:54 -0700
X-Gm-Features: Aa3M54owDnKuOcGHz97bGij56Be024OMpqmIeUAO24z_jpTpo5jCXs8uvoW4z_M
Message-ID: <CADvTj4ocX0HKCQP8BRHGw37s7xCQsiVYF2SLBCrPG8F7tQK=MA@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Raul E Rangel <rrangel@chromium.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:12=E2=80=AFPM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> On Fri, Dec 4, 2026 at 3:07=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > <snip>
> >
> > Wait, why are you sending multiple patches for 8250 that are NOT in a
> > series?  What order are you expecting me to apply these in?
>
> I posted them separately because the two series that build on them
> need different fixes. These independent patches actually do not
> depend on each other and can be applied in any order.
>
> The series that depend on them however do require their listed
> dependencies to be applied first.
>
> >
> > Here's how they look in my mbox:
> >
> >    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: loc=
k RX DMA timeout flushing
> >    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release=
 the transmit PM reference on shutdown
> >    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calcula=
te TX length before preparing DMA flow control
> >   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account=
 for partial receive DMA delivery to TTY
> >   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check D=
MA channel configuration errors
> >   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent=
 DMA callbacks from restarting a closing port
> >   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear R=
X trigger callbacks when removing a port
> >   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: pres=
erve BUSY-safe fractional divisor programming
> >
> > What's the odds that's the correct order?  (hint, not likely....)
>
> The order in your mbox works. I checked the posted patches against
> tty-next, and any order gives the same result. It's the two later
> series that need some of these fixes first: DMA cancellation [0] uses
> six of them, and H616/A523 [1] uses the DW divisor and RX trigger
> callback fixes.
>
> [0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v=
14-0-b691fec8097d@gmail.com/
> [1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9=
fb4f79635@gmail.com/
>
> > Please send these as patch series.  Think about the reciever of your
> > patches please.
>
> I didn't think the individual patches needed an ordering note, since
> none of the eight conflicts with or depends on another.
>
> In general when I'm sending patches where there are dependencies
> or ordering requirements those will appear in the b4 metadata as
> prerequisites and/or in a cover letter or patch notes.
>
> I didn't put the 8 patches in a series because I didn't want to imply
> that they depended on each other or imply that they needed to be
> reviewed/applied together or in a specific order.

Let me know if you still want me to combine these into a series even
though they should apply just fine in any order individually.

>
> The two series that do depend on the independent patches
> explicitly list their requirements.
>
> >
> > greg k-h
