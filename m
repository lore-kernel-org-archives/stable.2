Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798654905;
	b=31Wfj4Db239ud0kKXyo5lb9IgKI4i+OMUkfHZSACLC3vBfhvduHAZbVu2NeIDEMr3ear
	 zNp7Rgm5yO3If29CV8doIW0o99HOC97gn/vP1dqhodLD/gH/PzbocswwK7s9tRmNOpEjT
	 3ZlktPpbJaa85h+dv+APj9ZLich6hUYfhonnX3o5HKyiPTAVaASGJ0mr9MYF7YIA2aw05
	 EbtvdOw+1gUiCVtspmxRN464xMoRrTyUHJ7tJLDGX9xksVCulatiaR9x4Y3pNNr3ee3SD
	 CaB2TYSLPOaj3tsmI8AxcBJEItLWm8dhx8/CFALsolYGqZEY6F29dS8m8Z4YVitQ63w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
	b=TtqJ3GQGADkJ9E7bseG4GYhfxoT/3Co6+fZqIpTyIP9lsd30bMXTR4lIkyTvPqQFAxPW
	 S13RaZsn0NPV9iCfUQ4kYHQzsy/aqsW4aPPH+iimziZ7vOd2ZeS+1Ifnd7pI5lLgEpvc9
	 jo2yBZEYLHpCwcI0hB1Ht/NGG75InDHH41ijnnJzrEnr9mVRy0Rhc8uMizLMFBn+ipbuC
	 GnUwyQWaWWVlIa61G5srPUJrdjwgXJ1S5BZM706Ld7zjR5t/7NhL2Gkfp3PniUUGNEost
	 UnljFkAgZP4j3aA29D8mjktVkzZh1rtX5rujhDyfRyy2DNoIj7VuyQNvZMvMd1NENEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHYtFpn4;
	arc=fail smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7380606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7380606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHYtFpn4
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5607be82928so120053901cf.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654904; cv=none;
        d=google.com; s=arc-20260327;
        b=V/3M3M+76EWEnTisnaHPF5U5uWcru1v6iKmDMU87O7lNqRjfwfvaeQyPj9l/ZuTo2z
         PYC4e+jFATKYpRtozMyrE7PXWUJXzmsXb9GjDdBFo9RqCJ3C2kBeqcXyn4ZrQDBy/f5O
         huWLni5jVmTYiYq13i/nxXQKOR1QGTUva2fof79SvQ+w6Kg7330yX/lBZfqAxhxt07dV
         5d0apmVjPhYGR7mSfokjsgMTSgVzyT2um8rWs7C4dsre4nc8ARLsB8dUuPD/9eVPhGjQ
         z4eBWEXhCU2e/EkCUyUVS3dumjFIhMbXkCvV8IfOyoU1/bHOmz4iKX4yA8Xyp7Evoytp
         ld0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        fh=1R+pcLPpWz+hqv5PTpE2X7cq6Ia9MxooCYKOam9dmRM=;
        b=l8SITDHRcvOmSOssc8omRbkAUpCZXYpxxS9cFt0taKfySO29hSQxizx+i8/k55yMCy
         CIIFJ3HIhSzdzGWZY4FlcE9Ik/ctAtANUwi3mhs8K98n2j5dX4BaiWgYh27AyqLLuckq
         o8OXgv4lXGWCpWqpR38Ix7FYFqsna9Se8J0veKCxmmLuEj1eqj6s+3wNv7AbPRRgQqz1
         +rLBu4SKMZ8vsFkwtuMIUQqVW6G+zYgnxAUV6m5A5N4zQVrbul8o7ve2zIoNbhNwg9ur
         ldcUcArLLGcRRWUQcCpvNfus5tUaIX64t7fJ30eYVYBVpqZMUTd03iiKc2/kDSfKgmMS
         Jk/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654904; x=1799259704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=PHYtFpn4k5Fj7p7OP3OlRKvBcQpMo56zPmQgGwTwc8yJlh9xHe3wZuN2ud9kyAgOXi
         g1wHKaWopuguZvyrMKlgsB5TDHBiVAvsoaDxpIzPE1ciCiFGEloS2FzLJL9aMhJfReGg
         wMIef0zuYHn93DYbVjG9zjg523vAZuo9H/nza+vRl5T/KrL7hgmfCaJu4t1esu9IGTnU
         RJluOD0EkWCY3Ujaf16gvs+1DVJ5VNkyNrRUww9JAaLOEYrk+czKMlgCYCzL06l9Qicx
         CkNMM4l8hbLnb//1wM94Am6hBCpt2WdehlZIWo7EXbe+1CLj39cnIfiSukJbeEYjJBz+
         weRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654904; x=1799259704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=uxiRt6YPhPvXELO8kFICpOddJiJSczniOoVwXs3/u6n4wPy/DhkTEWXtiPd39gIHTp
         jrn4buqXd/IAkp2qxZhKAaGwzdyk7C9D5hGG6Z2MUckhUajJpUmN7NdzuEf6K+IvjhQh
         SIC4W3mlNhpcpinPJ0hN/BgdyR7yviwSPzXiNqYgXjXJq8vdqRsop4sNaU+VRiTrqdz4
         piD3boiF8iKxF6f0xi44az7KKNeMEBtdXCS5Dmdblfe0QgszdSgX/ZpiEkzLgs1Ohm19
         fXy8PHhdifBd68YkRUaWk9BbPPnnqPAaIEdVKTzxgG+q7/9HZ1p0cv9b5r7NRyk5eSBP
         FlGQ==
X-Forwarded-Encrypted: i=1; AL+hErEvOGmnkrGp5lwM9/0XJHyd9RuOCif79Tlf1cBl5YiLtzqPh9CQMsPhrjftaWfnqJKiHDd2YoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgyOx091f/KzxMbe19/aWbtG8w6J86NN+Hosy8cMxDk2Og0T87
	UriY8ECNcRBpqKCY63wRn24urV0JmA8tZ3c0E/7GbkpInB7me1+zNHEhl+vqyHJQRgzuEWiakvz
	DT5MkC0S1SmXCj9p/ooi8p5RG1xAEu3I=
X-Gm-Gg: AZFdTZcou2cWYQrt/C2Vr/Jd5j1bylKAyj+PPxEfFALpWwCyMfrEDpU+Fn0vnBfUZRg
	PGaFBl0Kn2EFtZ4UAKReGzKYk+6e3Bknwlq7FG1GQSfv2qh10fchD44hrk/UKH+7ZibqOGzUrnP
	HKnRkv66OMS0/QPXYWfsGEoR9BD8flLPBbr0tw2SzzUQQfKiGUhljbvBxMG2lgfqXfvfL0FzQZG
	tAB07cfzId/m5KsVNLb21/MmLwPJlU6+RUxLoQq26t8WoYboo66R/SA45/fQqVzALGaIHGUnOs0
	xMTdd8SqiWLP3kt1Ht8UUjarJjbOhI1AQu7MtNekffKr2gtKqTeiZPhLlmOi7rpDQsuHuxt65+b
	1CY6/minfBulzVB8j1sw8nhA2XBQ6Aqbu6RgIHLslrQJLxM0Z4iTbEDSDah30
X-Received: by 2002:a05:622a:8708:b0:560:8988:e9c8 with SMTP id
 d75a77b69052e-5608f4c3d25mr434306041cf.22.1798654903875; Wed, 30 Dec 2026
 10:21:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230082915.47911-1-gargarnav2007@gmail.com> <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
In-Reply-To: <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Wed, 30 Dec 2026 23:51:31 +0530
X-Gm-Features: Aa3M54rBInxzrEpsmFJVA86gK9Bpn1SurH7BVxq8kaHBlcSxKBtVfy3j0C2uWMY
Message-ID: <CADNP_krchnXiQfCLa9mqALgMPFROz5rrE+7XD-ahOqSpkafO+w@mail.gmail.com>
Subject: Re: [PATCH net] vsock: drop the transport of a failed connect() in listen()
To: Michal Luczaj <mhal@rbox.co>
Cc: sgarzare@osdev.it, bobbyeshleman@meta.com, decui@microsoft.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, stable@vger.kernel.org, 
	netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-hyperv@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yeah, that's nicer. I went through it and I think you're right. Once a
connection is established the socket never goes back to SS_UNCONNECTED, so
there's nothing for release() to clean up here.

I tried your version on mainline with my reproducer (fake G2H transport,
not real Hyper-V). It crashes without it and is clean with it, KASAN and
lockdep are quiet, and vsock_test over loopback passes.

I'll send a v2 with that and add your Suggested-by, if that's ok.

Thanks,
Arnav

On Wed, Dec 30, 2026 at 10:06=E2=80=AFPM Michal Luczaj <mhal@rbox.co> wrote=
:
>
> On 12/30/26 09:29, Arnav Garg wrote:
> > If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on=
 to
> > its transport. listen() is fine with that, so you can end up with a
> > listener that has vsk->transport and vsk->trans set.
> >
> > The virtio receive path doesn't expect that. It skips the transport che=
ck
> > for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as =
a
> > struct virtio_vsock_sock as long as it isn't NULL. If the failed connec=
t()
> > went over virtio too, no harm done. But on a Hyper-V guest vsk->trans i=
s a
> > struct hvsock, so a loopback connection to the listener takes tx_lock o=
n
> > top of hvsock::vm_srv_id. That starts with the local port, so the lock
> > looks taken and the CPU gets stuck. Any local user can hang the guest.
> > ...
>
> I'm not sure we need a full reset on listen(). Could the whole fix be
> simplified to
>
> @@ -1986,6 +1986,12 @@ static int vsock_listen(struct socket *sock, int
> backlog)
>
>         vsk =3D vsock_sk(sk);
>
> +       /*
> +        * If a transport is inherited from a failed connect(), drop it.
> +        * No point invoking transport->release() for unconnected sockets=
.
> +        */
> +       vsock_deassign_transport(vsk);
> +
>         if (!vsock_addr_bound(&vsk->local_addr)) {
>                 err =3D -EINVAL;
>                 goto out;
>
> ?
>
> thanks,
> Michal
>
