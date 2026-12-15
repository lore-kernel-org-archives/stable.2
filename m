Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325047;
	b=KGMN+HuGezpza7vF2SyIVlrKGFX4nRALmGPn1CrbL7OCRcN+bre32KPjDNHmDqTuHM2D
	 Emi9KhgT+A+gMP/Q+hTOt70efpX1u0rHJIH4pl4eMC/0dV7HTCYlhGoXH4wAQ0m/py4EM
	 wkgTzRiGmfxekldbewPBJVxNpAt+G1ZsgPkmdBs2YmNERhu3brANi3j/I3mJQnJPwDBXP
	 Xat44hvJKOzKwIPYVYHL5F+OVB1QqR+XMiMCOc9CJDaOCv1/9qq/3wrFHL1CCQxW+zhwJ
	 bTFUVeq/rBJ/VbNa+8TMpqL+4v8hEYQNS8YiZjC3wK22PRcN7e5yPKJ97OP7jFQ6N8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
	b=DLxc2v/LSQzprYLLE4zpnHNNbMFyOvAjQO6SHKUZU7VeB8PbDUQ3HCSDgOglwA2G7WRg
	 Rsu8EQ4HBJ70FO8vazVf4vXCBELFHCUt5hiOP8uFKb2NHpZNYnsc/Eb4/V5StysvLGh+N
	 aBE9jgMwt+QlUYgvy6FLvredhBb/SIj8S54XoS2XisQViiErUQFksWh8xFjV3L8v2PCAy
	 QytBgWBx/Hg7LN8npxiSZaQshzcsh6zYNCWVKpbnnY/NioYY/hm5gEXSX9+pBsNScPWhF
	 19YYzR204phkXmf2WKjW1vNMCH/TPGFDAffUjbMWu9JmFKpR3+wTDYx8nP44aV/d9SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035A3606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5588e01920so155820966b.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797325040; cv=none;
        d=google.com; s=arc-20260327;
        b=FLhADMNJvLTLWgMvca175ft9GMH+fWbaKJE6KeYVff4dkNGg6hKdJBwD5asMyoA1su
         whMAYPN+nH8NmfsbOpCjZccZp/OAmceAyjQeOl4j4TodY9CKbYeC1tLIKfX0cF9FUmGw
         koS3FUvC+NeYxi4cJeCGLAG4zgwdWtA7HR9AP752uDLCZbOuWPbLun3NonnlNF/V6tu/
         ypxvmXhACQ882/0o048yZncKJoZyHEcTcZbypNq80TMzV0EZcyJ3FHkMJNtoH+QEjIEd
         u+mKuZjNGkCaMhJHdZSkfJI+cxG3910vzumKazVbngPAiyVNnWWRyM7RsirTJDa35eUK
         fPEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        fh=ZHtT/UmSNzc1hcAgApKgme6qP+xrSAGfJsNtP0bkAaQ=;
        b=BFm18BcOskuj2UAwmANwG8txGcc4kC0IeD+JbQABH/mppjFonGx///NEmhYftIC8k+
         dAME+ZIHSCdBgKm87rNwWI4yrO8M3sRfJhksuc6UXDPedhlmc94I95WUw8L6TAxNzbeD
         vMld5Ie1TmLx5dZYAbfdDqqAJLYmDZ+Em4DaCunKvHeCdIuZRlMgylZAq/Tn5gLTFJxn
         wijMskEwwkNnwisrpZGuJdCAuX++yqBQ5M3nizYDU5pj2lknvw9nSWDjh+kHrY+bi2d3
         UauurSzQyx0vALjdqnoNsIh6cxtkpljTMXZkJcUbk4lZnRZWoVXFtczhXuRgIHcY04AR
         yYSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797325040; x=1797929840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        b=OkYAkWrhWfgI3E0WnpkMojN6uFIeulfKi9CvZdLJLCfeP6b/l8VMehgbXFVaU5eDG2
         DLU0uq5Mu/ixiPo0jVrLPMgfnQ4QYXz506+1VR3X7PyR3sqRe0r+bu0PB6fwR2HhE8UJ
         fA3CWYjoDM9C3Do7W9gMvmRoMwFOImUOStARlVxo4/qOwYwyHhCC8EWWu0UbGY4NhAo4
         8y2UepcRRXF523D397kclKFu9O/bR8mTcSbTAXGw+ZfAWqlR2t1B/jYz1NiBGrK3/zk+
         n4FGd25NoTkz597AIjoGJun6CMyWQ5RA/BEeNl2IZyg6T8WRbDsthr4dd9f2Yr/e2vfw
         N7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325040; x=1797929840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        b=Oy5haxOL0XpP2MfmbofLISIdenJxGFnZSkdbQC3reylwE8T1S1FahtnOyr7pBufQ3M
         4hqJ+2cH2ayWnaRCufIUdWMgghKyRy83c7Frhvvzys5BPoamyUytvIrcmbS3sGPL/pxJ
         lzznrEgPkBTAheLlRyQhheHtsX2XkEUra6A8KjKAgEBUjrJ/JDdF/VWqpSUZ9srYmLk1
         yeiNbNpJ1rqVOhfmhwCbHtf9dXnJ/ENxhjJg6G3UizPkmTrR7OhhH//z/lmG9f+S2OQn
         pIrKh8UmhsUj4RsPF6yCzYRaaqM8idDICUj5ceIOwFu4ASRd2Ax8o8XtOvjlTYSeASSJ
         i0JQ==
X-Forwarded-Encrypted: i=1; AL+hErG6ipx8hLHuG8CUCOaWDqJopt3My2iMO762vUi+WS7XNCYcho7qSUu7NofRGfDKaeB73PFA+Ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9792yIHxSaxb6DWBfujLLeFZA33hxyVovFk2IoTOIRvKFD/Hef
	2WcasEn+MlH2kbfp6HXcqeQi0rTIUNt/Ddg0N5NpFGNO1mtYDm67EYnXnC1HeTGgA19NDlgVys5
	elbvRrvV8GnHPGh8k5u/Hys++6MaoCBLH0LF+Z8tYQA==
X-Gm-Gg: AZFdTZepG8UapfToNRAsnjLqApD6YDOG6pcP3pnY0X60sYXfw2daZgfujvA+AjY+RPR
	f9iL5LVn4HQxyPCCitUQ094YH5P5Q/VunLiiQkYtSo9+iRGtlb1j/I9wl+SXgWCNyymT5k/f6Gm
	XFCCAmEOaL7DiGgbymdQsCSrZMurzYBynKzMp8qMGucqDNQbpi2P2/0fezDlJl3Y9klGIhZ95dr
	BqAabmwQx/bQN1/plP38dEHMJ8q/J4uXPyabyqR5g7XOl8AdB/7h6KUqoiCvckpWgdlMloDVXJL
	XWkKMvybwXBLp1qERjpUhYeAYNSOf2KLDTakS3fZJEnWR+GVdphYxMQFg2t7zd9LLUbU9MFh0C/
	L7MYDzNPIVdwxI3iy69g/GDqN6RjrkagOuhmkbvy7Xg3Osz8fmr9qWWc+BmPHVas7xYRB9uqoj/
	O8wSQv0Raksg3Tsmw=
X-Received: by 2002:a17:907:1303:b0:c56:2d8b:e701 with SMTP id
 a640c23a62f3a-c564b36c697mr80814566b.9.1797325040348; Tue, 15 Dec 2026
 00:57:20 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net> <ayBEa72RIKTqoOkb@ashevche-desk.local>
In-Reply-To: <ayBEa72RIKTqoOkb@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 12:57:11 +0400
X-Gm-Features: Aa3M54pSRsm7zzKQmen97xQj9L1hMr-PqSs_2VKBof7YyLs5fxRBQgn51xAtilg
Message-ID: <CAKTNdwFtBM5h9kO0SR4qmAeeS1g9_+VWAuMsrKT6vAPOt5tEWQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines
 after their handlers
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:33=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Dec 14, 2026 at 07:09:31PM +0400, Alexey Charkov wrote:
> > The expanders only interrupt when an input changes, so a level-triggere=
d
> > line still active after its handler raises no new interrupt, and sits
> > unnoticed until another input changes. A FUSB302 behind a TCA6416 that
> > handles its interrupt in the IRQ thread stops getting interrupts within
> > seconds of a burst of USB PD messages.
> >
> > Rescan the inputs from the handler while a handled level-triggered line
> > stays enabled, as a level-sensitive interrupt controller would raise it
> > again. Stop once the expander's own interrupt is disabled, as
> > disable_irq() waits for the handler, and rescan on resume instead.
>
> > +             scoped_guard(mutex, &chip->i2c_lock)
> > +                     ret =3D pca953x_irq_pending(chip, pending);
> > +             if (!ret)
> > +                     break;
>
> This tempts to get some issues in the future as it's fragile against movi=
ng the
> piece inside the scoped_guard(). The better approach is to have a wrapper=
 that
> issues guard()() and calls pca953x_irq_pending.

Sure, can do that - thanks for the pointer!

> ...
>
> > +                     /* Unbinding frees the descriptor under RCU */
> > +                     guard(rcu)();
>
> Oh, this looks like a hack.

I had to take Sashiko's word on this, as RCU is black magic to me.
Having to do this in a driver, though, _might_ be pointing at some gap
in the core. I'm happy to dig deeper into this, but that will probably
take a while, as I've never dealt with RCU before.

> > +                     d =3D irq_get_irq_data(nested_irq);
> > +                     if (d && !irqd_irq_disabled(d))
> > +                             rescan =3D true;
> >               }
>
> ...
>
> So, do I understand correctly that the same issue is basically for any I=
=C2=B2C
> expander that emulates level triggered interrupts?

Yes, I think so. The expander only reacts to input changes, so it
doesn't natively keep its interrupt output asserted for a
level-triggered input, as a "proper" level sensitive interrupt
controller would. Add on top the sleeping I2C bus, which forces
threaded interrupt handlers for the expander itself, and the level
emulation then can no longer enjoy the benefits of a hard interrupt
context which would have kept a lot of things out of the way. Thus the
rescan inside the handler itself, and early drop-out on a consumer
disable_irq() call to avoid it spinning while the handler rechecks
inputs it had just been told to disable.

Best regards,
Alexey
