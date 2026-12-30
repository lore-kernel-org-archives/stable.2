Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666594;
	b=5pLU0/b35qWFZRewuw93yh6DLWBZ4+47zu60ksedAltsTXx6LPvJ6O3T9rUkIbp+q9vJ
	 ivbYSak/0RHppp29f01PwN03aQGCV3iOeDgZVWzQcgtZLYup4P6iGnfkjsV0ZLqYbyHgL
	 FgHhluEp3g1yw+gECtbp2f6xzEdAj3Aa4kNBBvMM+OdxNyeKJGmEbCpW7g+XPVNKHsvsX
	 N8NXiCuvFGU8/MP7fNT1qReGIe+SFX96Wwys7DbSo1nHFVG0AfdMNaPDc+pak5YXnlwx9
	 2AoVw3ug/PxTswiJ1Rj/AkAuHJNgCACy0ZBthwHrPp4yzZc6LjkPj2Udt2R18lpXvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666594;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=Z/x4wObw/LPI1W2dfTYlN1PpOf8wEk9l9xOm4HwswbWAOEgzeJaejNbA74ywYpgo4MfL
	 ZdgSR1N9wZyKnC/M4vi1gcQasAyCAYR7xwCzb6qenonOUI8dkUlgRRrh03FZvSt88H6xo
	 qEaePRn4ECC4TuTRyQlzZvMEUFdv61MX8GgVckaFdxcB76nOlB+0i5T/QcgFG9pr8VTVB
	 WfoiVyInTV8DpWPYmCPPLjNlF/gfB0+39vUDDsZAfaByUxN+2IIFiXrUGToHtm+/PDEM4
	 XRIW3cPeZeZdbHKWjge3TrZZ/GA3UBRqIZI0f1QxYs/NxAg2xNiMIYTBm39Lz196/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SYRwE6Cp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q4qpPSHi;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130EE606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SYRwE6Cp;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q4qpPSHi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798666593;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=SYRwE6CplluHp6XzsuA6UJhwc42Z6nsGswImjQ0CuWwikkQ4tKTnNnYpsBN5iBM6wKHY1p
	CGv4/Ccux0sGIePTRa6TMJEcNWdlAvnaA2fThWNe1Pj0Uwk1jnGi4cIgrqTOMVi3y6vNdM
	FyJef5ZMl/PvZwPG4fPIzyh15JNE6QU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-8iAQZhjhPqqu4Pe9cvhpwQ-1; Wed, 30 Dec 2026 21:36:30 +0000
X-MC-Unique: 8iAQZhjhPqqu4Pe9cvhpwQ-1
X-Mimecast-MFC-AGG-ID: 8iAQZhjhPqqu4Pe9cvhpwQ_1798666589
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba01393800so46203945e9.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798666589; x=1799271389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=q4qpPSHigbh9wxUeP3X4KHjIxkaiTuEmx85VM+xr+bzf1WRx9zhT3D0k0juFrnCgJp
         8/Rvu3qdF4sXVCoa4H9CdjwchPaWKqcwUcrliD8G4N1K+2Q0bf7tpDvc30IY2beGL/aF
         RCk1itPvCXGls29ew9Bb368KHEmtLOABXbsTt2xFmH4zDOCcH7ZPqmwXUfr40hLWV8yM
         3zOskzAxUGqOy78waSR6n+NWdTvh8qRbcKqf8hVLqNgbBOoCqkywgeJKs6dBsnFIs08i
         Rn5BtXd7QdCnA+qRa4/ELCGJlka0fugVeXe+1GeKYjf3SgpPV+ClX/Goelv8rqphhXev
         Ynjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666589; x=1799271389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=MGAx56ifFYD7K2sLGGAUH0dUSTrlNksnNO5hhtotfE14/aA5ZH09uikkVMFxIos0qN
         hZkP5UsVAaDeLr0QIxqagA2Vmu4QL9AEtblroxn7kaNVZr3lY4jH4TwGiiHnP2vFB7R/
         v8d8NoA2oOjpMa34BtHJq5dNuG2TPg1nglB2UQzup3Azvlp1mro8eGLENwp7oo53Jhhn
         ekMoKU7p0/76djWFokyRUQ2pvWMpw+Zu+5ESfv5xCgc6Zwhw1KGMOLgI28WGshoocD9a
         kH4iuNLlSVFgGhKDBhlS/tF4GiNdVxlZPqADtsKVN8iNzIfofz0JRyw0zhAMnGoZGvo1
         A8sA==
X-Forwarded-Encrypted: i=1; AL+hErHIrR0hFTCTuu8z5J6Z7txnNyeAyfAAJ7FyS9j5g5qRr2o1ZKHeiU8TklF/qh/sMLXl21ahwqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0/l8q+4mPM4wXcaqR92N5ZA+8fEpKc0BSSJ1TnsG9GpTCCSWP
	KmODm6z9ydomHWYTim7ShXnXBCtkVRmC+zksVjsPnyMwPMrhl5lP0qcl2WmrTmqGWJ5BuahLLwR
	4RWiuHQXTnfCdbKnL2HnaGDqii3cefTIIYgcg0BBA6R2cUoeL/jgqS3+P8Q==
X-Gm-Gg: AZFdTZe4H4CMrx3g7DUxjAUXEKoh1zABS/1M1EhT9tiE2m3+gC/j2p6IrI1sXfp4RyD
	poMqR6WWkW77y8nXypgfM/xcnOTgMKV20gRIkN/fxhLnb+0XgMnrJHAPSp07dfnpxyO/a3wuwVB
	LI8wDqfa2IHf8lQ9/BmF35ScdEIFDPou3MNbJhWuWddA5Tck02Ii7dBfp7aS/yFRGtx8hDW8BBf
	XZQeu0+AU2eo+2ERyCem454Qb0ezVLw/v08HSKDW37r0g/mbT9y4jEfBPvdiE6Ot24D5bcO0rE1
	pjHiY5qslvY1mgsQJ7IyLgIeA59412MGgB7kpBqa1I5cvdyowLW19JbHjSEgTMtvimIM0MCp7tn
	DMARgk1DF6c40oORatQ13v5GARD5CxI3i3UYHMMie0tc9nxWh9OOq
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429515e9.6.1798666589454;
        Wed, 30 Dec 2026 13:36:29 -0800 (PST)
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429385e9.6.1798666588933;
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm957541075e9.13.2026.12.30.13.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Date: Wed, 30 Dec 2026 16:36:22 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230163419-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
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
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks for pointing this out, Linus.  Ugh. Somehow I dropped part of
that commit.  Question is what to do. I feel it's trivial enough to just
fix it up and re-apply, so this is what I did.

Pull v2 sent.


-- 
MST
