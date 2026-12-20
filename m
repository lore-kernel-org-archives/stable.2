Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797754358;
	b=P1JCECJ92bfDQ6gd1g3z02eVBQe8mD8bH1HCqD1ltyF74vNibjsrrciTvEgTV/V7UeHY
	 Y595XIJcsX4RtM00LROkqCyLpL+tiK6+sAsANecRqKZmAW5XhWgPN+ZzO+yhyvl5MlUw5
	 +4pNApDH95CgOpV7YNNwcedADWTjSJIuvXs0L/SlqaKuQwBbuE+gVGSpQkiwvSnQmWZ/3
	 M0wmAPqAVgF9Z7VsBPbeHJ57MBkfJZ0YjiyG1KkZsnlmfq6MfvfUiCXAUqZXwagmt4YfQ
	 0f7VzxK1l4xHMmpJL84qqNDwB5hQ4uniws5EUhFJnDjOI5pdQrbA0vgQPLpasnOCRyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
	b=ikITezTRXwAGFjPOt0rhyVyPR3ZU01KLXIHmee/ekIf8K9RRnGd6WTkpqVeQkTgh4lD3
	 7zupUvn47I4KCLnRt03GIX6r2AWRabZDXNQ3xDSS73pOBmhs/A5yzc7dxtEkb3BejqzLR
	 UAQU7d4VUQJmdPUqv7kQJzzJzD1uP3++S9H8bxy/TVxlmPBsmqQMyZdjlIg04zqk1YJuP
	 Pxq/e+6pwKJ0cxPOL0hqGqrZTtEx/lVOURyze9E0snWcD+LIu5F149FBTtD+Q8N0T3t+L
	 AeQ4WkGPg/IWYavIJOkd20kfBz/SRloOaQyPD88ANzxNRpyM+nKkRm0l/RIws/LWdpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mm9aPPiW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27D8606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mm9aPPiW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so24130985e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 00:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797754356; cv=none;
        d=google.com; s=arc-20260327;
        b=EdJqIdnlu95zOceX6y9EWNsaNyVP8CE+7EHqou/GoEXvJ/VA3HpHyz4Ors1vM+DiZY
         KY9SZLX8tJ3mQF/Yy+l6Ts2wNysRrt9tdFbdzlHUnXXYpfcm/t9guvM+fDMczMGMfJ0c
         uvtd4M5lP4ufwk7lFeKm7k0mO27BshPP+6EPMpK69mQT186rUqYwlKzjlYbajauzcRkd
         kNpF3HmrkIM+6/F6GA92t+iWiM2MeBP0BpFR09LGl5U8bgWEAlzg7GfH0LXeMBtiO8C1
         JcS9zui5l9C/RGUn7nqM922jWQb69BALu/rB2rTPfesG1sEzxJGci0ZBzKEZYVJXKCPB
         R9WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
        fh=xuuTTZDT0Qdzos8RvB9oyA10+sjew3v259h8phOfk2E=;
        b=Icwu5h1WhPI08XtBhAbd7ZiRTqrYbPU39Empfq+aUyjdMB85Z0aqHr0lF5Jsy4+LDU
         RbxQnvGrHmqs+bYfkpJyLQ5qWmyQezTq8O1VTLW0EXnpYMZjFXdc3UM0/CchLrk0A4ew
         jgPcBBJPZ5kSRkTCVY8rR4dAH6imf3W6MDrBE//y6wwjjb8yULskHcIq7sbItQlK06JY
         ygPUz/RYkD8jvn4t165WSrOAY13Z2ChA1JqM/ZJO4kXpISuaPbVia+nVG5RZoOfU7gwc
         GYyWjrwLNdD7eV3deF3E6F+Kl0ghIXGdwYE0yT+q1AebG9/CVDJztlrBvlNslsfbtSCK
         xTcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754356; x=1798359156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
        b=Mm9aPPiWAjT41RfKXjd8KRq5f4CrY66AVHSUWhIc3Q9zedcsWPlm9HHngYAA9feSkh
         RIpd+ZDTiXajahaIHn7lT9PvPS9DqY1jfS275XZ4opa1va5bBeNluD5F171+cHPP/zuF
         44/MQOl+QroIQR1n4o7DNH4HO/aNpRC559EB8sEwD9YZmM//nWMQcLDBKkZmrJ8a7ams
         2KVztd954O8vLqVmdJarSYb3Ihn33IpJXwsxfwoE23tB+OjBn48AwCNWe2uFx65NBJID
         UJ7SPxbqOnhte1ojtAeVkLu44SmrDCms0T3x/rHM8a6cqjGPF1WDJLPwt/kEeqfBvyU7
         Rjzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754356; x=1798359156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
        b=XNSNkMDDxgYaPohqAd4L2OYVvTkTCqkZXF27uU1WsWiqqZQtXqf/F4RJ7K8MZK7Swo
         0IIhIXpFOPaRVpCxsVu2hApTkmQDQNek2VxUoI/eNv6aHYPM06RGTPKPMXSZfn8efSGs
         jtAiyH8xek6hf0ewNuFeJcr17KeArRW2jBM9SkzcopxJlpEHmONkmH4IqhE/VATHxrdx
         p/YrqmGpqf6vIkD9xB195vLjzT+OpyLkphNpcXx+wL3Rp9wB/nSUB3CUh6ZSNAq4xNF0
         jPgftYDRRL21nUevcueY9WGyyEF3IENCpYJzno81W/LfCUsxCqp3UdHaL61/CEthYWCP
         9Krw==
X-Forwarded-Encrypted: i=1; AL+hErHxXsz1Jppz9rA/CdKLuyzBLqg2id0pW+MzrhnPuuf1CtrCE2dwYqdg7pUCtyrM7roaFjlSobk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwn1etzYOLj2DZGmmizy4nrKK0I5B0eQHPuV73srOtHWr043O9
	OLyXcbi/2r32volPiNAjLW0rP4LQKF69BWqayMxoDI/U0CxZ17qmpekP/zdrVe/IISdMqgMFJul
	/uG54XuACXamMr3l4+M2Xr8PVHzVRPsFUkaEzhfg=
X-Gm-Gg: AZFdTZeiuFGd/4Q9F5MIAZ7uPxIVqFo/Dpn0JbNnB18Z5lxb0KYTEVBOtijbf+0UCLU
	S7HwpzqFFq2twhlrxmMl5yhj2uKL46wa0OmC+QUz5Yt7G25EN2ot+ZZLPJK3X77W0iah1hxUvJy
	WNVqu/zxmvTzpTA0NVUbCM3LTsOItsBLRt4got1Y10KgMe3UkuQGUoo+33F4K/AMvxwW8FOsBls
	/J/ufpvh+tP9LcouR24z9oBUPEpcT+HNBC2vdxYPuZKtyjF4pX9kX8ym8L9CRW5blRwu3HU2iZi
	zuNjl2qmeRrl9ef3fvDRR1tzmMoru5z12dbe3+pt3yJkdNK1SiDvSLhkK44uzWS1Ds2W8efyR/5
	3opuBQuh/Cdt1DcbRhOwnKkkYj0kb6BII02mvZZCUMcF5DmUD32YjcXOZ9JY=
X-Received: by 2002:a05:600c:3b2a:b0:4bc:8888:bef1 with SMTP id
 5b1f17b1804b1-4bdb253d3c2mr66112075e9.17.1797754355712; Sun, 20 Dec 2026
 00:12:35 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d040bea9-711d-4638-9d64-50516709b41b@grimberg.me>
 <20260912053921.49151-1-kumar.shivam43666@gmail.com> <CA+ysrS+a_fsst35-V0YDD00LWT9NaHkO0A9Zrko9EQ8NEwzRBQ@mail.gmail.com>
 <CA+ysrS+xp10hJeCKy70BirjEDengQvZw_o6X6fSUAh5kVGYCeA@mail.gmail.com>
In-Reply-To: <CA+ysrS+xp10hJeCKy70BirjEDengQvZw_o6X6fSUAh5kVGYCeA@mail.gmail.com>
From: Shivam Kumar <kumar.shivam43666@gmail.com>
Date: Sun, 20 Dec 2026 03:12:24 -0500
X-Gm-Features: Aa3M54pR44ZxvBuTsH8pXHVjKBGiRLayJDY4xmjiQBVPjbGv4Or-YIr-nl8ukwg
Message-ID: <CA+ysrSKnQfmRU3Ls_U3Pzzwq6c3rnoua__Zav0uuERR7=Cj84g@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet-tcp: fix a hang on queue teardown with data digest
To: linux-nvme@lists.infradead.org, Sagi Grimberg <sagi@grimberg.me>, 
	Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Greg KH <greg@kroah.com>, security@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 28, 2026 at 11:30=E2=80=AFAM Shivam Kumar
<kumar.shivam43666@gmail.com> wrote:
>
> On Mon, Sep 21, 2026 at 1:06=E2=80=AFPM Shivam Kumar
> <kumar.shivam43666@gmail.com> wrote:
> >
> > On Sat, Sep 12, 2026 at 1:39=E2=80=AFAM Shivam Kumar
> > <kumar.shivam43666@gmail.com> wrote:
> > >
> > > A command that has received all its data but whose data digest is sti=
ll
> > > outstanding is stalled in NVMET_TCP_RECV_DDGST, where
> > > nvmet_tcp_need_data_in() is false. nvmet_tcp_uninit_data_in_cmds()
> > > therefore skips it during teardown, leaking its submission queue
> > > reference, and nvmet_sq_destroy() then blocks forever waiting on it.
> > >
> > > Release such a command in nvmet_tcp_uninit_data_in_cmds(), and reset
> > > rcv_state after that call.
> > >
> > > Fixes: 872d26a391da ("nvmet-tcp: add NVMe over TCP target driver")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Shivam Kumar <kumar.shivam43666@gmail.com>
> > > ---
> > >  drivers/nvme/target/tcp.c | 10 ++++++++--
> > >  1 file changed, 8 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> > > index e59810175262..3bf344b184e8 100644
> > > --- a/drivers/nvme/target/tcp.c
> > > +++ b/drivers/nvme/target/tcp.c
> > > @@ -1608,6 +1608,11 @@ static void nvmet_tcp_uninit_data_in_cmds(stru=
ct nvmet_tcp_queue *queue)
> > >                         nvmet_req_uninit(&cmd->req);
> > >         }
> > >
> > > +       if (queue->rcv_state =3D=3D NVMET_TCP_RECV_DDGST && queue->cm=
d &&
> > > +           !nvmet_tcp_need_data_in(queue->cmd) &&
> > > +           !(queue->cmd->flags & NVMET_TCP_F_INIT_FAILED))
> > > +               nvmet_req_uninit(&queue->cmd->req);
> > > +
> > >         if (!queue->nr_cmds && nvmet_tcp_need_data_in(&queue->connect=
)) {
> > >                 /* failed in connect */
> > >                 nvmet_req_uninit(&queue->connect.req);
> > > @@ -1636,11 +1641,12 @@ static void nvmet_tcp_release_queue_work(stru=
ct work_struct *w)
> > >         nvmet_tcp_restore_socket_callbacks(queue);
> > >         cancel_delayed_work_sync(&queue->tls_handshake_tmo_work);
> > >         cancel_work_sync(&queue->io_work);
> > > -       /* stop accepting incoming data */
> > > -       queue->rcv_state =3D NVMET_TCP_RECV_ERR;
> > >
> > >         nvmet_sq_put_tls_key(&queue->nvme_sq);
> > >         nvmet_tcp_uninit_data_in_cmds(queue);
> > > +       /* stop accepting incoming data */
> > > +       queue->rcv_state =3D NVMET_TCP_RECV_ERR;
> > > +
> > >         nvmet_sq_destroy(&queue->nvme_sq);
> > >         nvmet_cq_put(&queue->nvme_cq);
> > >         cancel_work_sync(&queue->io_work);
> > > --
> > > 2.53.0
> > >
> > Gentle ping on this one.
> Gentle ping.

Ping on this one.

Worth noting it's more than a hostile-host case now, with
e7996e849940 ("nvme-tcp: stop sending after a truncated PDU") the
initiator itself drops the connection when a digest can't be sent,
which leaves the data delivered and the digest never sent. Chris
listed this hang as unfixed in that series' cover letter.

Happy to send a v3 rebased on nvme-7.5 if that's easier.

Thanks,
Shivam
