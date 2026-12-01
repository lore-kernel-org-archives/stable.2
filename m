Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090969;
	b=rRc6YeRvlxJjfLRwGhKpZmP528qDi5G1ArlEycwZ8vOoSUOpV6F7wypPzdQZpuVNX2GB
	 /d/3DUIK9hdWWObk4LWx7GetFWlFeFfJd17nCkrdU2YxtKxY4I3rTKI7wTLeelg0Gte4G
	 p6dc949RuVZR7KGd4uBcQu9tYp9ATqKDnwSHdPMNQ7YujGfw7/A7a925l/5KGm3AvmCQn
	 KhJlHZaiI7bWT2kFqN5xGDq6YjLadmxMQ46JhnpsbhfoASkgTFO/9RmYiDJIoxyiSLQ8/
	 QCp81YPypGccN9VPk6pKeV+mCm4PYoYcJVCH/IsHRJN77tChfPIympatZ1dVlPqV9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2MC91TrlFuFxWlGjZSXvg7InCFYfMAeLf97IUa+u95o=;
	b=ZSI5TdPwBVTz0ZxsfzuE90eWCwsl0QPZqE8xX/BYdTr7HUCKEpLwECP8SKAqZs9GAdeq
	 mVqlW0+ANfIOFWYIgDsFU1WsUxDHv4ixLU2d2HKzhhKEYHZf1hPnFcC7vxvlP4OAQpSai
	 +mmHND0oHqZvHjqK1sStpPMQCrgPGOKa1y3SIEOqWS/vS1dG9fI+2E/sDeL9OI55W7Sr2
	 +gOG9ZPui0C1QGSmcsg5greiULPSILcl4mrC1VUkm2VpwoqNKphxA7RTgnWGC2SaFBjJK
	 n1M13t4Snw44bVaaz4bYapWAnhJLTqvaKc5H8z6Nkhcabx+hRD3BxYtHgREO7puyvRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UzFn/ne1";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40DC606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzFn/ne1
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6ddef424972so8980129eaf.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090968; x=1796695768; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MC91TrlFuFxWlGjZSXvg7InCFYfMAeLf97IUa+u95o=;
        b=UzFn/ne1btKjtqtp6mCdsr+jjB8ca53lIC5NOOPHyBjse+AvR/OuBiFaA+5Hmbt5px
         zodEHfz3wLrjwpG6i7xLK0Uwxwib4z+whN5XjmHxS3fE4Ppuf3udv13k2WVny0KetnE2
         fyuSwhYHm6a/WxCrS3+mFhX+N1Xu5s7/Oitq8DcuIzQMuWM+ZTOTl544EslQdjZxvQVy
         zPCDibdnhwr4ANAQLwfAmQoc+wqRACkJEOiMCXjlT2EKaFXrSeOPiY8gWwEYTIHfhw4X
         UZMBNlqqGq8BXMyTNc+RB4+dLa+Je6/UeHLyLDHAM5dI/P87Djn4aRv1+2D/L4yNA9BM
         RCQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090968; x=1796695768;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2MC91TrlFuFxWlGjZSXvg7InCFYfMAeLf97IUa+u95o=;
        b=Lwr/pegDOhvQi/1bCLBE8LzG07piMi3AfmRUOS74nmr3o3jl5949rJHIgjVzhupIlq
         NWZVsDu6SYRAcHRG0O5wMqw0PqWYCNpcyOdCEIei+RhbReuIZbDcBoHgW0gSa16gE3mk
         pxBndkjcHcpE/8NGgCg9XzJQxzGAwmtBdRXswUN6Nzw8x4evUvvwRorlCMH3/P/xaeD6
         qiI37kcqbS5iIF1HMxIHYvVDfR5dugTQL8VDeLNGETlnfFhYT+rejVbonEEjhpABi5Lc
         PQj5aU15aaUeGNyZncXara9glt3pV/h0XehKpLlVzdMX1p3c8nLg1jGEL9dK4/bypJGD
         9RJw==
X-Forwarded-Encrypted: i=1; AL+hErFkWcbcXna8gcYZW24NNfepntL+AblDmM+VNQp56T2vBeIRx9vvjwxgeL0s6gkf0aVKPGUO9dQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lDR17QJDOhGtWrWy7lPDiMTyTbmpgdYAk9juKRKTBe/PNV5Gq
	zOxs7sjXRgRL0uMvmn1fXKPYUHN17JNh6sc2ehQ8SZc2TpCIS6s5RHu5
X-Gm-Gg: AZFdTZfWGkJucUA3GFjT90qY5pzcSMEaqPH0OBWMPav9goYRype2U8/bzZeYZuVVq1h
	fhCb8ViaxnsLV71a64q6Ic9S0SeAq2yb9Sqn2N1CDwF9F9Bf8jdHvN+j3WERJcoqS5tdFWULQmp
	7zFJyfHcqibYTIMcEAOmgadQeBSm1ir/3yVna1MiFgJUbmXwz3uGWec/uKQyY+Op2ILz2bFT2GX
	AKI0Nkv3nj/IN1SUlcj/V4aQa3te0ogpNDPK6f1M2+C+5fGuuhkNm0vyXJ68/MgYLY8fLhA84AH
	LZB+oGq4Cm10ZrOsd9qR+RaxWzAC5nHxwLkWRtu/G+IqQzYBotsDBiFqPhAK7FbYjdzXHjMW+f0
	a1AjQ+vADD8WjTjnD4hhsBXUIBFQ4VD/EokhvV8wVxwcfANR18f34SOJTdoUqz8lC3DAEmp/Rrj
	spvlWL9sTku9s7p0nRFUNrmVwokjqGQNeuFwiunxOCGMprUCOVNnIq0fDsl5cDSb0x0yr3r2Yx5
	C5/rnizIvIscvVKZwlQMjhaxbRbVrhPt5WlzQ4P9aE6oHubwp70Lz1Ugud48mC0Z3NwNvaRGKq3
	iBfdh9TJxhZk7IPfz4wRZqiNeSU1XP3XRs/0VJtIzQqXfCOg6kmbI0l5hKfT8ztfhBET0P0ovHn
	a8qGDC0rEknLxHiNppNObahpaOGDskade9w==
X-Received: by 2002:a05:6820:f034:b0:71b:3fec:38a6 with SMTP id 006d021491bc7-71b3fec4b36mr28496716eaf.12.1796090967736;
        Mon, 30 Nov 2026 18:09:27 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm32363768fac.17.2026.11.30.18.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:27 -0800 (PST)
Date: Mon, 30 Nov 2026 20:09:21 -0600
From: Ming Lei <tom.leiming@gmail.com>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/5] ublk: fail READ/WRITE if the result from the server
 is invalid
Message-ID: <aw4sUdNVBKwz5sWT@fedora-laptop>
References: <20261130023937.606428-1-tom.leiming@gmail.com>
 <20261130023937.606428-2-tom.leiming@gmail.com>
 <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>

On Mon, Nov 30, 2026 at 10:00:42AM -0800, Caleb Sander Mateos wrote:
> On Sun, Nov 29, 2026 at 6:39 PM Ming Lei <tom.leiming@gmail.com> wrote:
> >
> > __ublk_complete_rq() passes io->res from the server straight to
> > blk_update_request(). If it isn't a multiple of the logical block size,
> > the data moves by io->res bytes but the start sector by io->res >> 9,
> > so the requeued rest is read or written at the wrong place.
> >
> > Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
> > logical block size or is larger than the request, as is already done
> > for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
> > can't be requeued forever once a short WRITE is completed by io->res
> > again.
> >
> > The byte count of a READ's data that is copied only in part from the
> > server's buffer has the same problem. Fail the READ if that count isn't
> > a multiple of the logical block size.
> >
> > Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > ---
> >  drivers/block/ublk_drv.c | 16 +++++++++++++---
> >  1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > index 0699f22714fd..db1b049b7ac0 100644
> > --- a/drivers/block/ublk_drv.c
> > +++ b/drivers/block/ublk_drv.c
> > @@ -1577,8 +1577,16 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
> >         blk_status_t res = BLK_STS_OK;
> >         bool requeue;
> >
> > -       /* failed read IO if nothing is read */
> > -       if (!io->res && req_op(req) == REQ_OP_READ)
> > +       /*
> > +        * The result of READ and WRITE is the number of bytes done. A short
> > +        * one has to be whole logical blocks, so that a requeued rest starts
> > +        * at the right sector. Fail anything else: more than the request, not
> > +        * aligned, or nothing done.
> > +        */
> > +       if ((req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE) &&
> 
> Are these the only I/O types that need to be checked? Looks like
> partial ZONE_APPEND operations are failed in blk_update_request(), but

Patch 4 fails res < blk_rq_bytes(req) for ZONE_APPEND.

> do we still need to validate that io->res <= blk_rq_bytes(req)? How
> about for DISCARD, WRITE_ZEROES, and DRV_IN (for the zone report)? And
> what about requests without data (FLUSH, zone management, etc.)?

Yes, for correctness. Only READ and WRITE pass io->res to blk_update_request(). Every
other op goes to exit: and ublk_end_request(req, res), where only the sign of io->res
matters, so an oversized or unaligned value can't misplace anything.

> 
> > +           io->res >= 0 && unlikely(io->res != blk_rq_bytes(req)) &&
> 
> Move the unlikely() branch first?

Agree, will do.

Thanks,
Ming
