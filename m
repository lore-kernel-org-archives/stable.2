Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882251;
	b=eYM1a//CUE2frqS2QMZdWlIgjSjOm3m4uxHviN76rJlmtjo8LZ8Ffux04GgS+qjciuHV
	 BxIvWIhiSvMEjBS7Iv9Vyv7Xve8T1FJVbZSctcQp21TTX8B3XRFVuRZ07mwiFGPqsWeTb
	 1v/jvNBmIuT0kXKaDjIE35RHgJxTTQSFyCuVS1kMYgNFWDDAxKZfrGoOS8CVSg8aQAs91
	 lJXmNB0eIe4N1MRa0rJSz/zZMBhWumj4ACcUzrYgHZmRTJeITgd7zFQp/GC3jwRRz03hQ
	 yERLL0r4hz/LGeJpCDMl7xrEN2NQD2XdTrpXJBGGMMXeE2TUQ8aKwZYrZX+kKx0rY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
	b=i3//dIPrtWeVXiLAI0Gry3+5DyRMjexzPvPafxySaNxjht2Hxg5JKL4FrVtAvzmTr7Og
	 AeE03Ohr4EYcBCL33OV8ZBy46AQ0fDam/6+PorwfqG4ZcYD85GbQtF4I6QakyWwBQmwSc
	 CzZRdjrffvnWuFQ3QI4/zVl4ekudw+1EifeIfz7j3vidnxTexEbipkBWV+qufltl7S6Em
	 ObIJW7XTh/rY2pb+ZOfDI1XSU2XX0qhMs9s6zMHkj1+Nqnzd9LFvrWmZHP7MCsz9ty/s+
	 DtuZFjENM2nQJnm/+JBGzz3lZZDHWVw6vgcImrKmyyEVq8ys2vp1VyB8Jiwb6/gwUBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=agqgSiCy;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF60B606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF60B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=agqgSiCy
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56075a8ef5cso755881cf.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797882250; x=1798487050; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
        b=agqgSiCy7QfiY3mrC0GIL9yNycAD/2lwefguHqXh///8S8HQLD9o6D6+xLNTNL5ack
         oMr4CFoLkUVmq2u7KCMyPT/Tfxu7zZGC7XzamFcGaat7nMAV82j5ahxZORyOmCuGiNRq
         xMgJYLGVwntjUkExhNGClFZn+3QCMco0xF7zjp6Xq0HncJ36G2RXDA/DgQ/lkS2s5urP
         XfGiA6mGIh9P6l7G4HWh+e/eeXJMb+8Rh2lYyDO4HynMl+lK40aHka3TLoCSbCWGK+g5
         oD13hCFBkGb5vFvUsZ9b5wVarfFT/mYGWg0vwJ3KdgMtpDlfMf+upDsRfeSdotxTPn7r
         WhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882250; x=1798487050;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
        b=TRd1ngpqL8N9Zfg0kDPZiHGI56koTdv5UNwEPJKKeccGlYgKzgeKubAgxEFSH7Z7Ys
         To8MkzuN9Lv1m2wmV0s3YjSfL8TEAgh29XzY3/b6tXqajreU6nazt5lYIAojwvtzdwrm
         eDRWC7uflhVvB5+M/dJoiSnRSerXo7bsqLhmNpl5kO6JuKW3mJ6tlQ2EENi+hZI2Tbeq
         w3ylB6Vl6YbdkjvvubXXbCw/w2sRCkNHa9mHxUM3jJ+UtU5fML2a7xtDLrygZq+4JiaF
         tWt4Q8kYzr9cThoff81fiIatWJSNLvw5Sx81s5LyDDmQCRreeZwxfP5oJVGDCs+265B4
         WjCg==
X-Forwarded-Encrypted: i=1; AL+hErG9Lnz//ruYU3fNRaNuvyyjV3PvA8twYvSEkp7r4GZW66f5H3nFsF+IirHu+ptK5KRlgGHnARE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIppeBRfrTm6VDh9eAA460vzg6PsfCW7v4EH6KApOZu3Fmq/c9
	Q6+Z7Fo+vI4wjjn2e33rneEkZ6kLZsBFSNwDRjGOK1ELaZyVrFqXrgMiN7VcL13xiw==
X-Gm-Gg: AZFdTZd1uoWQrAF841XQo397sTDF8uSmS1doCagogY9xt+KBNi9sQjAELGE6WmFCzZf
	GzJBpwsIe9rLmQDvLkTKTBPlio+b9Pd92rscFW+kr7AybaDg4NtGyfx3ORm2O3kwRhj5UYBc/Ch
	cG6NK2hPyDsMGlmIS9L3luptRmbpBsCHVmHqd2t/Xe8sWhhgmS77nSSvtufwlEFr3VrYTmiWU2U
	sA+7hK0pVqNamttjYDU0zLsF3L6bH57V2gECr4JRdVnc7pe+7BYsWx+RvURq1uucybBlvmQ1dmE
	5OJMjJ/z3WZp6zcSXOGd3Cd0KOib956ubfe+NTVYV8hWVMAcA3xHEPnAZu+cWS6wvVSw6/m02bU
	xSvW6yfCjQ3Imc0VmMX0+3ourNZ8lVfV/qAkk+nYy4eQXnlymV+CrZeYjwRGxISvzvlrtu5OvoJ
	RZIsBx4CUDxaHs2VpG5PO1xyqHeV2revZNqyKlJ1+TZq5NO7IKj646WQBjxSOQ/R/rXDfk5bYr1
	O6Msvx4c4X9n9I5BtMX/Na38d3Iyjw1QypLMM0tWwawzzXhK6Hpe59Hk0peSvrCbd/xVWiPcA6j
	980ehkbTUe+J7YwRWuNC7zY2qSZ6gsj60md0Agh0rCFBnmRnC5HYBJcgOb5ezC0RG/q+XK4cFHr
	kQxLA12OOJ2+ovI9miw==
X-Received: by 2002:ac8:5f13:0:b0:560:4203:6aba with SMTP id d75a77b69052e-5606c4942c9mr138984381cf.51.1797882249502;
        Mon, 21 Dec 2026 11:44:09 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm50865401cf.15.2026.12.21.11.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:44:08 -0800 (PST)
Date: Mon, 21 Dec 2026 14:44:06 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <b30768cc-5623-49a1-8a42-28df5f3a9b0d@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
 <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>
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
In-Reply-To: <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>

On Mon, Dec 21, 2026 at 02:19:41PM -0500, Alan Stern wrote:
> On Sat, Dec 12, 2026 at 11:41:16PM +0900, Jing Lin via B4 Relay wrote:

> > @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
> >  
> >  		len = min_t(size_t, len, dev->setup_wLength);
> >  		if (dev->setup_in) {
> > -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> > -			if (retval == 0) {
> > -				dev->state = STATE_DEV_CONNECTED;
> > -				++dev->udc_usage;
> > -				spin_unlock_irq (&dev->lock);
> > -				if (copy_from_user (dev->req->buf, buf, len))
> > -					retval = -EFAULT;
> > +			unsigned int	generation = dev->setup_generation;
> > +			void		*kbuf = NULL;
> > +
> > +			if (len > 0) {
> > +				spin_unlock_irq(&dev->lock);
> > +				kbuf = memdup_user(buf, len);
> >  				spin_lock_irq(&dev->lock);
> > -				--dev->udc_usage;
> 
> You should keep the increment and decrement of dev->udc_usage around 
> this memdup_user() call, just like the code does for the copy_to_user() 
> call in ep0_read().

Forget this comment; I made a mistake.  dev->udc_usage matters only for 
unlocked calls to a UDC function, not for copying to/from userspace.

> Also, I don't really see any benefit to clearing dev->setup_abort here.  
> That flag means a new setup packet has arrived since the user program 
> read the one it's responding to, and this fact remains true even after 
> the -EIDRM code is returned.  (Of course, the same reasoning applies to 
> the code at the start of this function, and the two places should behave 
> the same way.)  In the end, the only difference it makes is whether we 
> return -EIDRM or -ESRCH if the user tries writing to ep0 again before 
> reading the next setup packet, so it's not a big deal.

I see that patch 3/6 uses setup_abort in a more substantial way, so 
never mind this comment also.

Alan Stern
