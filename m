Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297435;
	b=1r5ivr1tcW5Quv1ibL7z1TSkCfX9blH0YvvC22rvcz/HGnQHoWNcr8Fj0TgJToiADlf5
	 sz3wxknQPYDNQx7mUZtiD0MDVQtV+2z3uJ+WBIwUqu2/FoFYa+4E67wIRW4a9EaUndHec
	 rshVsgUfiWFwKfr513X7QPLAwkvuHWCtoYJBVMgYza7tkixqlk2+uUaOHcOG0Gc/e8Yfr
	 2hmNNc4CpG64ITZ05+ToDW4NwQYC9h9QtH2NsoUEcnkofwme7jej4c71VcXwmj3mNAFOj
	 iJP7zygFvkN/pFjtPSx0VqzdGJPhRE9MR6sJJl65OocM/Yv5WO6yJ0UcgDf8FW4L51w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
	b=EkZbS8Aha3H+9MeRUozGxTbrQxeRWBIno/ufCgBmAoFL3pogxc5Fl7A95zay+YLG/Zy8
	 leX03zv/q9i/uiA/qab+AnX7uagWxlWRop6cUE2pI8OBgr36npKGdhmEq7EhAxnxR9Dg7
	 jFwfMFKrPy9u/aX9tHZEIAop5A/K4EJKP6o5SiYLgkMpZ5fgvlWTvyiZKEvYVOobHk41e
	 Mt8I3MN/1M+yqKJFw4gfXLAYHWoROXRfTMfctB/s7rx4yLGGnoWGVDWAV4XhKV2H7C00d
	 0kRCwGTfOu0dwNU1oZPExdunjbXKR3GyquTR5RqkIG0321dho+grxBrM0ge6ds/2rYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=b3q0G6gn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA25606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA25606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=b3q0G6gn
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so130528a12.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297433; cv=none;
        d=google.com; s=arc-20260327;
        b=W4VlVnY+ivk+edy3AFWo3GRDX4UMylMYQeaZFZq+GencL4EmNHZum4vZme+bB36ZXN
         PYLwd4Ocs/d6SBkgdIRbpFmCwUmWxLJwVJma8sRrIsY+RwLgsTM2LQx2ofSfaXfQFq+H
         tX45tY2RmAB94i1NXkMaELOMukqD4S4IEmJv/hb3v0uon/KO22lcOZsGRakUMi6KkptX
         i8FWR2cIzFEmP7dqmg59sw2F+6n+AIlO7S34ZB9Au/hYQ1YFZWdyubi1w0sujqwRfQjI
         LRjhZmUM39YUy7mupKkpob1AoTMm1X/pC5E99U+hrosSwF6xIWgbItNdeEnOHu6QEskw
         nimA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        fh=cckvv1UiGdTVEApxVe5eGrCPb6kim6HH/2d+2Nsweqk=;
        b=YUuAB512jZguPtRyT1ZNHPaZAc6ZG2Nqwge2idwhXaMOELGloWI7ygkgMA6EELrcdb
         GEdG/Wg+kRE+jPHk6oetRZknPMAogcWpq27SHuENNIBb8/23hVXHCqyBKzn9oqEQhjuG
         vceV4eO0XAgi2O2CFp8sAy7dR/ogcKthUfhciC0jC26bwwKuD9klGW0UPJOx2uAa8HVu
         69aTDG+x18KyR1l+eHWVV7Fe/L1Ld+VOAz9Mp5QPCywbFwPBI++5lptyi0cxRw11k2Sn
         bmou5SOUtAzM7R3mJ9I8j1+KwkgBpsE0m1sjX3H1JxTE+UV2z16lcDldW+KHzZvJdQFG
         tdrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797297433; x=1797902233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        b=b3q0G6gnfxGBKdDLS4ky5INGm3eRgjqYjXRzxVxys9R9hv/pIhno5sYWxz5Ej3ZBTF
         nSrU41ctg93QXRIc9Jme11NqfAjvXc3BIDoSs0pmPCAKhEOXVNZpA5R1fW2RS9nmcErQ
         DpnUqhaHjFLobeBZBw0+PPD0/iW9FnXG0sjRRRY3dx0wudGasxmj0rCH9eYnha7mLrMZ
         ISHdLrzhLE2aGnXtfFOd+1zGGCZ3NMzkL2KgIhNeoSG+6iRW4ljpAMKRA16vNxsbwYZ1
         hcUxtVaiOLmxQiGFbzubGh7GnbSqvJ3kqBx8pk1nKcOv1OCz7padKV4HHKGXjR8je19y
         c7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297433; x=1797902233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vwVPJldzNWIQ9it+CIq5KAGN3PNLGiXUb/KPynBePo=;
        b=Yw9pALR+iNN3AA4r32ECfdvKFwwwJPj2Cet9SDMflG3w9jofvcUkMz3ouC0WKpEJuY
         wVDxpB6GohdoYdhZGIh0IvU7se16b9UWwLD/Od2jcPKlKbx1gg1UNRq/HfpNPPPz/Pf+
         OTo1DvlDqaMcTakUzrgkkvjzryS4soMIJNY0m6niLEtqHf8+DImd6hzoGfB50c7nyapi
         3wfUVnc1qWX8A3zAfNyJfqhgd9+8W0Ruz7CL5FB1UGmeG+l5bLJfiG1p3TCRN+DE4OUH
         5uJM39lx8yNS9I72ok9P0+W36TXVQrAqguMWUZn67LDa1k9//6R4BOo0yX0Y4x3zgEcK
         NWPg==
X-Forwarded-Encrypted: i=1; AL+hErEw8CS9UVfjzLxelY8pBszat/mGxu4g9UNgSP7So4OxrUhvOkgDuQJO/txkaPr/mkQnpMjX8cQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2PoNig11EduBlC3PedgN5xYUGBrc2zKCMQwm/0q3Rp9r1Pv8P
	qDj8XTwgSzBU2Y+CBegOoJNSA97cBWgIxEbatPgswcl0CQbXgsFPlk+BheO3IyKdfBQs+ncTngM
	hPCumAevDVTL1hu9hby+KiR1uiZOdWtfuebG7NoadAQ==
X-Gm-Gg: AZFdTZf+gK5jxOh7CReHfdIcaV72zhON9zKtHgQSntu87afpl27Z0Y5bC17A5OQPRvl
	YsmX6gywDI3KeJkWuTKuTNJQrAQdcVRPEuc+khQWBPLKypwWP4U9gbACTjFysyIbJw1Uyk1hBqU
	/bKNPQuE02s7O+oxHdgpwp0ne7lBNhX6xNprMYG7El6N9ZZYoywNCCd1vYWmqFAAbHQo9ycvkrU
	jGdWJxal9cVUQ5nOlwd51Xa5ODdI4R8jD+CGEYjYichQSxHoz4g3AY9IzMMK/I7dsgoy9YmCGjp
	FeiMWGAFSFXNILcG7GpLL90z8YduvMuRe6pAOvDoNqT1HGcAEdUVVirsuiuBmcT6JSOxRcaT6OF
	cVH6ZeTGUBIJuQRdanQj6pwLuF7AO/zsIA/5SP5oCK+MetDX383Uo3zyoAKFxHbBez4m1relkxY
	EOt3MJfk4R0MP/ueXQc21ZXBaHbpQ=
X-Received: by 2002:a05:6402:1f0a:b0:6b7:a357:3761 with SMTP id
 4fb4d7f45d1cf-6c3c6c5c329mr4491910a12.31.1797297432733; Mon, 14 Dec 2026
 17:17:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118003641.1069010-2-kj2864@nyu.edu> <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
In-Reply-To: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 15 Dec 2026 02:17:01 +0100
X-Gm-Features: Aa3M54q6lwIPKDse-Kfq32t3IpYeQggC5VINSGbBK1FB-ZyOsser-MHQo2UcrcU
Message-ID: <CAOJNxR+ZEFcR0Gv6tdy6b1WiMc5LZKbirnmhK1rh0e=26jG7vw@mail.gmail.com>
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: Jerry Jiang <kj2864@nyu.edu>
Cc: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jerry,

Sorry I missed this one. I will work on it today.

Thanks
- Xiubo

On Mon, 14 Dec 2026 at 20:30, Jerry Jiang <kj2864@nyu.edu> wrote:
>
> Hi libceph maintainers,
>
> I wanted to ask if anyone has taken a look at the issue? Please let me
> know if any issues arise from my patch and what I need to fix.
> I also want to apologize to Xiubo, I accidentally left you off in the
> email, my apologies.
>
> Sincerely
> Ka Ho
>
>
> On Tue, Nov 17, 2026 at 7:37=E2=80=AFPM Kaho Jiang <kj2864@nyu.edu> wrote=
:
> >
> > ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
> > small for the incoming middle length. The receive path copies that
> > many bytes into the buffer, causing a slab out-of-bounds write.
> >
> > BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./in=
clude/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/io=
v_iter.h:332 lib/iov_iter.c:197)
> > Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
> > CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539=
eecdf4 #1 PREEMPT(full)
> > Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1=
996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > Workqueue: ceph-msgr ceph_con_workfn
> > Call Trace:
> >  <TASK>
> >  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> >  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
> >  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
> >  __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
> >  _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./inclu=
de/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
> >  simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521=
)
> >  __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
> >  skb_copy_datagram_iter (net/core/datagram.c:535)
> >  tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
> >  tcp_recvmsg (net/ipv4/tcp.c:2955)
> >  inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
> >  sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (d=
iscriminator 1))
> >  ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
> >  read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messe=
nger_v1.c:964)
> >  ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v=
1.c:1245 net/ceph/messenger_v1.c:1417)
> >  ceph_con_workfn (net/ceph/messenger.c:1576)
> >  process_one_work (kernel/workqueue.c:3495)
> >  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
> >  kthread (kernel/kthread.c:436)
> >  ret_from_fork (arch/x86/kernel/process.c:158)
> >  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> >  </TASK>
> > Kernel Offset: disabled
> >
> > Release the existing buffer if its capacity is smaller than the
> > incoming middle length, then allocate a new buffer through the
> > existing allocation path.
> >
> > Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
> > Cc: stable@vger.kernel.org
> > Reported-by: co+a9f1a2fc804a2921@bugs.sh
> > Assisted-by: LLM
> > Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> > ---
> >  net/ceph/messenger.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> > index 212e7797f9e4..ccb650708663 100644
> > --- a/net/ceph/messenger.c
> > +++ b/net/ceph/messenger.c
> > @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection=
 *con,
> >         }
> >         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
> >
> > +       if (con->in_msg->middle && middle_len > con->in_msg->middle->al=
loc_len) {
> > +               ceph_buffer_put(con->in_msg->middle);
> > +               con->in_msg->middle =3D NULL;
> > +       }
> >         if (middle_len && !con->in_msg->middle) {
> >                 ret =3D ceph_alloc_middle(con, con->in_msg);
> >                 if (ret < 0) {
> > --
> > 2.43.0
> >
