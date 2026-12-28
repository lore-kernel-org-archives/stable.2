Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454635;
	b=JuLabMF/p5GRLBH6To/3p1XYZz6wL3YkcVG80m2VG7p8CDlZWm9XyguXLCwrrG0G1JBg
	 vyZGOl0AhRDrZr9WOIea1M3VA7EvLqDeqPOxDkVY5Wfjdvl+6Eb5SRTxMcZseZrVxMfpm
	 NuenAdXuBVXqFZk1fVpc1Bc8ogM4fklhKsePl0QBKg9l8nVCPXEGywSMZYLWPO/S7Zxx1
	 hXrNBp/a2VbliAKM+SnSDXGsSkDNy5DCqywkpwB+zl7LbgzOU0rzdjdnC18/bjmMwJU+5
	 0R0vuXPtUJprjfbCXvYhd3AchQqhDIkkRCn1bdppbnBVdxXS2bSY9WLt82KdzkKmavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454635;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0uowaPcNA+QX5CwxjMzdH/NVBIVTQ80g/hY3sjf5mI=;
	b=G99J7Mvkbh3AgNEeY9XanEEyAs8edZ/9f8yJY+88aobFnBn0JjQXzzpwuvgylsegRVb0
	 23Hk8qx2AxHR91Lvi2pGm4mLGvyWHvqB5JikuIrJYcYoo8WuQKLk4byMjKLiDmNOHNtqu
	 oc4V/zCFWekArDFIBoLo4kaR2ztNwEsvERcn148YI9/6PoqHQHDb98488tBBYF+gakWWo
	 mpPQ6veGJLxHtlNI9geRj/9M+6HQQs60aA4QABbMsfRCfy3fGJPfO5vWkOwDiCGiBcyHW
	 rsqhShhWkx15BqbUbB3KYU9c48atZtTC5u2/A1CbclGBmq7BA9b262Ma3+TJos/BlNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ8W7nBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82662606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ8W7nBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F39B1F000DE
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454635;
	bh=+0uowaPcNA+QX5CwxjMzdH/NVBIVTQ80g/hY3sjf5mI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OQ8W7nBzYxAktrE6RJR9yy3w1gvxgU+OLcwQBcYY1BzD9iYlabykdHnwfWOJHV3IV
	 hVPQVvzESK5j54emHhfgsAOvcjGmpQVEJyvJrsiKljQW3+bJvNk/ucElgHpm58iixx
	 tYZ3HYSsASehK7EmpaV/l6XJ9Y7CGUyWY4nwv3I63YHnipK8q5Ho+IHLGFFsc27cKd
	 oPARVcO91EaFGzlQVBOW9xSKRmiUpeG5nqZGae8LMDS6jpepyrDyhlDZ8ZPigHaLL+
	 rp5ljMEuo1vDXOR3Pt1mrmE43pHWLj79/sm4VHrzoOC3CoLvRKitX7Awt5ezGTDIKQ
	 HMwFYZX2N4enQ==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c530a7692bcso598769666b.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:43:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEQ5hYSaZrejQk1g9uR8ABitN37zMMoL6ThCldGQfxAB6gIzD+kGBihLoZx58rdqcaPpL+qs+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Df8C/43P2slgShefCMm1uRtWH+s4HaCT7Jd7Hc69gG/yVnZB
	HaCgnztaiEr6OTLBAADXy/rUB8Jb6g52DoUUMZYMFMhcAMInCGqRscNJJJ3a7/ZOCXHRluzw5xJ
	H4VEfyJKVr3I2t85zs2Yagx+E7BI7nCI=
X-Received: by 2002:a17:907:7296:b0:c59:890d:92d4 with SMTP id
 a640c23a62f3a-c59ea802023mr1130192066b.9.1798454633688; Mon, 28 Dec 2026
 02:43:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227145653.4382-1-linkinjeon@kernel.org> <20261227215021.265381-1-icb@fastmail.org>
In-Reply-To: <20261227215021.265381-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 19:43:41 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_iVKD4nrV=ky6=TAsE4YzL3quG8D3KjkwukO0Vxe=xaA@mail.gmail.com>
X-Gm-Features: Aa3M54rS4o1mZmKHOxRkUIUnKUrmz9MDBWkZquq542m9nQQVlSKpq6g5nCa2drU
Message-ID: <CAKYAXd_iVKD4nrV=ky6=TAsE4YzL3quG8D3KjkwukO0Vxe=xaA@mail.gmail.com>
Subject: Re: [PATCH v2] smb: smbdirect: size send queues for RDMA I/O without MRs
To: Ian Bridges <icb@fastmail.org>
Cc: Stefan Metzmacher <metze@samba.org>, OpenSec Intelligence <security@opensec.in>, 
	Namjae Jeon <linkinjeon@samba.org>, Paulo Alcantara <pc@manguebit.org>, Tom Talpey <tom@talpey.com>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 6:50=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> On Sun, 27 Dec 2026 23:56:53 +0900, Namjae Jeon wrote:
> > credit can cover more pages than fit in one WR. If ib_post_send() fails
> > after posting some WRs, the error path can free buffers still in use.
>
> This error path is still there with the patch.
> smbdirect_connection_rdma_xmit() passes NULL for bad_send_wr. On any
> error it unmaps and frees all contexts of the chain and returns the
> credits, and ksmbd then frees the data buffer. When ib_post_send() fails
> on a later WR, the device can still use that memory for the WRs it has
> already accepted. A full send queue was one way to get there, and any
> other error in the middle of a chain still leads there.
You're right. This is a pre-existing issue, and I think it should be
fixed in a separate patch.

>
> smbdirect_connection_send_batch_flush() has the same problem. It frees
> all messages of the batch when only a later WR of the chain failed.
Agreed. Would you be willing to send a patch covering both paths?
I'd appreciate it.

>
> > +static u32 smbdirect_rdma_rw_map_wrs(struct smbdirect_socket *sc,
> > +                                  const struct ib_qp_cap *cap)
>
> This function repeats rules of the RDMA core. The SGE limits are those
> that ib_create_qp_kernel() sets in max_write_sge and max_read_sge, and
> the division is the one in rdma_rw_init_map_wrs(). The result is large
> enough today. If the core changes, the send queue can become too small
> again and nothing here points to that code.
Oaky.

>
> > +     /* rdma_rw_init_qp() adds core_send_wr during QP creation. */
> > +     qp_attr.cap.max_send_wr =3D max_send_wr - core_send_wr;
>
> This also relies on the core adding exactly core_send_wr again. If it
> ever adds less, the QP is created with too few WRs and without an error.
>
> Should the function get a comment that names the core code it has to
> match, and should qp_attr.cap.max_send_wr be checked against max_send_wr
> after rdma_create_qp()?
Yes to both.

>
> >       qp_attr.cap =3D qp_cap;
> > +     /* rdma_rw_init_qp() adds core_send_wr during QP creation. */
> > +     qp_attr.cap.max_send_wr =3D max_send_wr - core_send_wr;
>
> qp_attr is now filled only once, so qp_cap is a second copy of
> qp_attr.cap. The two can have different values in max_send_wr, and the
> local max_send_wr is a third one.
>
> Could qp_attr.cap be filled directly at the top and qp_cap be dropped?
> Then this place only has to add what the core does not reserve.
Done.

>
> >       if (qp_cap.max_rdma_ctxs &&
> > -         (max_send_wr >=3D sc->ib.dev->attrs.max_cqe ||
> > -          max_send_wr >=3D sc->ib.dev->attrs.max_qp_wr)) {
> > +         (max_send_wr > sc->ib.dev->attrs.max_cqe ||
> > +          max_send_wr > sc->ib.dev->attrs.max_qp_wr)) {
>
> With this change the check of qp_cap.max_send_wr right above is
> redundant. max_send_wr is never smaller than qp_cap.max_send_wr, and
> without RDMA contexts the two are equal. The test of max_rdma_ctxs is
> not needed any more for the same reason.
>
> Could the first check and the max_rdma_ctxs test be dropped?
Yes, I dropped both.
>
> > +     if (!cap->max_rdma_ctxs)
> > +             return 0;
>
> Is this return needed? When max_rdma_ctxs is 0, the multiplication at
> the end of the function already gives 0. The division before it is safe
> too, because max_sge is never 0.
I dropped the early return.

Thanks for the review!
>
> Ian
