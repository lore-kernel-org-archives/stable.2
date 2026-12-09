Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829975;
	b=PNtnYZQCVX5j04uWd4VNXMeUcfbGl14vVCxN5IO3B3+UDxSQPxb4y+DeN94+2WRFJYlp
	 fHNNVZo4SZJRDDQzgtKGeLF+pdUMZkucwP8q6pBzqfAyT3JnEwKsvp+ydeOtPsidbN/HU
	 TNazEiHBevZy85Ayil2uWF6gSDJiRRcC17wwdBh43arzwJtYz4E3SO/hZltrlqYy0yBlx
	 Urco81Ori+Y8JZQALPA9ErXb2LIpIPXRVSAYb5WbQAs4xkWX8aT/Ckbh+cgbjel8F7ldb
	 +pcoP90Rl4PDQC0A8EVIN3GAkHwtC8tYdAXMyn8/wK5A1aVBL1JlzjfXv5sHZ9gLgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NSFGefCV3Dkb4COQ7SRzdGzjdOcYxALMM3yCcfLa0ms=;
	b=oQVaBqww7hIR9et8t6PqRZHEPkyR3P1E2bPoueI+wmHEFQ2i7fNZebpwyLXuO1EDrcQ0
	 MDY0EMq9dFArRejS4x56v3t06dGqWFsCswN19S8MJgXGKIpszMSRaewcbc3MD1t1jo9W1
	 1ijJAqMQQvwO+GeQx0u1I5sRYBL/Y0Oz1qf0eAJ7fisjiiKG7cCmPFXGJDaPGAUDrmj05
	 sz40C4Ys8KSau4g8a5xTLf3mnr+yzcDEAefgEHevBTjPcFDpCMHqkt89ddv+VBke9ZCKz
	 k1O1vudvTI1okkG8N8Kr6Lbng6yDhf8x2Wx8uW9Qnxoe1oI6ANcvpgJD/aw1GpEqcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aRh4j+pp;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72FD606A6A3
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 15:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72FD606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aRh4j+pp
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5572d0ab22so134252166b.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 07:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796829972; x=1797434772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NSFGefCV3Dkb4COQ7SRzdGzjdOcYxALMM3yCcfLa0ms=;
        b=aRh4j+ppMK4YkBJ6qrYMBtNjI85ajdF4wKpkH4MmyJjb8TXZf2sv/S/atHYVvaJMCG
         88TnmWJOWXzrLwhSyOQCHvD3dhrMnUMNlqsuatahmaErflW6XONN2IObCDyT22sOPo9c
         EMJ4RrjvgCmGzZJqK2yyfLNTNLlH9I8tSkwAk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829972; x=1797434772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSFGefCV3Dkb4COQ7SRzdGzjdOcYxALMM3yCcfLa0ms=;
        b=s2+M/mEDK/++wX0pJk53vCp+5Q6kS9qfw/jfbJxlK3FEFZV+5PyaJbR19ygLwRI466
         QSiOoGEJdFhFBMQ80hmZZcpU18wpBBsniX2mYSf3BhMuiDkRVdShR3mxTieSIed3bWNc
         bbblyLqSFJd0KZZZbsvurpoEGiduwYoBjOw592LdOXtTpiZHxoH06A8LO1e7lD92oXZd
         U2d5ZwwADBjK1DDXZEIwO7AaaQogJn7sO/WBggJAe5t2mhbDz82Jwzf1mbXE/8peIB3v
         BHvPbh+CayjfN3kWDKMd28JXAd2LdcWL8uqd+VeOhfccXs0uon28dXGCFzk8d3SgMTHB
         cJPw==
X-Forwarded-Encrypted: i=1; AL+hErGJ32Z4GOWTiUMPOEQggTyNKEkRvr/nPWxh4wdvRMlhdauJbhkRs3Z1WdumUwT/t88VNhjA0RY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhcb/Fh4LaT1ILLisgPmds006h7cwvAQBqjgEBJ6W9knmfsZxx
	umUAHaFtDDbWHuL6UmqT4xwCGm1fOIgh9Q7OxYXHnsn1lq+pBlqzIZCjy+g0NQeeqt0oN5YEpml
	KggDL2A==
X-Gm-Gg: AZFdTZcYFTMEiQzFH/rnoEqWz/5UZ0olQ9LZ5IcDM7IPSwEvYa317KVNnl9yTMj/qNh
	l5jN/PaLigsdZBX2uXNSLgYdeH2KmNtfM0iS4pgt/HBfJKrgjrcg3UL0fQUxa2AUJC4xj+/Z6kJ
	Esqd1PuYMRPF6k0GHH/kPvcy2eGxLuco+aEOUpj2Akwlc994Qe9XOdeJJ16YBFU/4P2F33E1PoU
	qz6JcWah2Vsy704RgSdReUh44L9mLA/N2gLY4AfZMpnctJyOp19aoQRW+Qmm/vfTWFbb0pGrCRz
	+9k1oIED4drHCjFBaDNdxaBwQBw2NYzxEPs0QsXsH7yrF/Syc7MPWYNET545d0bZrQTMyCDU6jk
	aq2ivbUj2r8dfJTowsqwVnZbDXQ+BL4NjwQlHzLWgJbsHoE/88whlp4SQY9vxBp/j54pFHtLbeQ
	HrslCEB9p+Q+/DSuzcdvfKW3YzHGh/Kqp6BgbnR8kLI3+47nOZe59lmOytTDwjUGf2mECAzcrH9
	/eSu6Mdr528CPPW4ozD49BwzthuDePyWc4xHwHgR4t2qZ1am/tPmk1iHFX5b5abtBXJdZPHCNp6
	BP7k2pEjnhPtVx7VTNcidQGI/88K0nS/aC8nZrqEGSvuJ5siWdgXJ3QY5jiJ8oP4J4/YpoTjZA2
	nki48I2+r7g==
X-Received: by 2002:a17:906:c10d:b0:c55:8c17:378a with SMTP id a640c23a62f3a-c559598e5bemr240419966b.2.1796829972260;
        Wed, 09 Dec 2026 07:26:12 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc9061sm88471966b.18.2026.12.09.07.26.10
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:26:11 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so13182a12.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 07:26:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGu4nMGbAzCFwPSRR7GYlUg+Tiupwyg5wDxV15ZxD5Vhjvvwf6ydA2OZXzfpZCdLQsyFVRjZk4=@vger.kernel.org
X-Received: by 2002:a05:6402:a545:10b0:6bc:c257:ea5d with SMTP id
 4fb4d7f45d1cf-6beed171622mr46205a12.26.1796829969728; Wed, 09 Dec 2026
 07:26:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3@eucas1p1.samsung.com>
 <20261208051046.18219-1-yigejiang86@gmail.com> <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
In-Reply-To: <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
From: Tomasz Figa <tfiga@chromium.org>
Date: Thu, 10 Dec 2026 00:25:52 +0900
X-Gmail-Original-Message-ID: <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQN9-ccjtB40Bqtbnt3fWaJu8TJ1DCrcaNUZpg7iTaYVCvMIyIo6xgkKM
Message-ID: <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
Subject: Re: [PATCH] media: videobuf2-core: fix dma-buf leak on
 __prepare_dmabuf() failure
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org, 
	Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:39=E2=80=AFPM Marek Szyprowski
<m.szyprowski@samsung.com> wrote:
>
> On 08.12.2026 06:10, Yige Jiang wrote:
> > __prepare_dmabuf() takes a reference on the dma-buf of each plane with
> > dma_buf_get() and keeps it in the local planes[] array until the plane
> > is attached and stored in vb->planes[].
> >
> > Commit 95af7c00f35b ("media: videobuf2-core: release all planes first i=
n
> > __prepare_dmabuf()") made a failure of attach_dmabuf or map_dmabuf jump
> > to err_put_vb2_buf, which only releases the planes already stored in
> > vb->planes[]. The references still held in planes[] (for the plane whos=
e
> > attach failed and the planes after it, or for the planes after the one
> > whose map failed) are never dropped, so those dma-bufs, and the memory
> > behind them, can no longer be freed.
> >
> > attach_dmabuf can fail for arguments under userspace control, so a
> > process with access to a video device can repeat this at will.
> >
> > Clear the local pointer once a plane's reference has been handed over t=
o
> > vb->planes[] (including the dbuf_duplicated case, where only the
> > attachment is shared), and go through err_put_planes on these failures,
> > so that the remaining references are dropped before the acquired planes
> > are released.
> >
> > This was found by an LLM-assisted static analysis tool under
> > development. A reproducer using the vim2m test driver under QEMU, with
> > no kernel change, confirmed that each failed VIDIOC_QBUF left a dma-buf
> > alive after all file descriptors were closed, and that none is left wit=
h
> > this patch.
> >
> > Fixes: 95af7c00f35b ("media: videobuf2-core: release all planes first i=
n __prepare_dmabuf()")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>
> Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>
>

Isn't this the same as the "media: videobuf2: Fix dma_buf reference
leak on __prepare_dmabuf() error path" that is supposed to be already
queued for fixes (together with my other fix)?

>
> > ---
> >
> > Notes:
> >     How this was made: the bug was found by an LLM-assisted static anal=
ysis
> >     tool under development; the patch and changelog were drafted with a=
n AI
> >     coding assistant, and I have reviewed and tested them.
> >
> >     A reproducer is available and will be sent to the maintainers
> >     privately, per Documentation/process/security-bugs.rst; it is not
> >     posted here.
> >
> >     Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, vim2m, 256 failin=
g
> >     VIDIOC_QBUF calls from an unprivileged process):
> >       without this patch: 256 dma-bufs still alive after every fd is
> >         closed, VmallocUsed +153616 kB
> >       with this patch: no dma-buf left, VmallocUsed +16 kB
> >       control run (same buffers exported and freed, no failing QBUF): n=
o
> >         dma-buf left on either kernel
> >     W=3D1 build of videobuf2-core.c: no new warnings.
> >
> >  drivers/media/common/videobuf2/videobuf2-core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/=
media/common/videobuf2/videobuf2-core.c
> > index 66d5cf1e1aea..40a23b70f090 100644
> > --- a/drivers/media/common/videobuf2/videobuf2-core.c
> > +++ b/drivers/media/common/videobuf2/videobuf2-core.c
> > @@ -1487,6 +1487,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb=
)
> >                                       vb->planes[plane].dbuf_duplicated=
 =3D true;
> >                                       vb->planes[plane].dbuf =3D vb->pl=
anes[i].dbuf;
> >                                       vb->planes[plane].mem_priv =3D vb=
->planes[i].mem_priv;
> > +                                     planes[plane].dbuf =3D NULL;
> >                                       break;
> >                               }
> >                       }
> > @@ -1503,11 +1504,12 @@ static int __prepare_dmabuf(struct vb2_buffer *=
vb)
> >                       if (IS_ERR(mem_priv)) {
> >                               dprintk(q, 1, "failed to attach dmabuf\n"=
);
> >                               ret =3D PTR_ERR(mem_priv);
> > -                             goto err_put_vb2_buf;
> > +                             goto err_put_planes;
> >                       }
> >
> >                       vb->planes[plane].dbuf =3D planes[plane].dbuf;
> >                       vb->planes[plane].mem_priv =3D mem_priv;
> > +                     planes[plane].dbuf =3D NULL;
> >
> >                       /*
> >                        * This pins the buffer(s) with dma_buf_map_attac=
hment()). It's done
> > @@ -1518,7 +1520,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb=
)
> >                       if (ret) {
> >                               dprintk(q, 1, "failed to map dmabuf for p=
lane %d\n",
> >                                       plane);
> > -                             goto err_put_vb2_buf;
> > +                             goto err_put_planes;
> >                       }
> >                       vb->planes[plane].dbuf_mapped =3D 1;
> >               }
> >
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>
> Best regards
> --
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
>
