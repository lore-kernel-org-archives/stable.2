Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739193;
	b=opffKUGj5Vq7eAoOu0gSvMAphjVQWroFi/ti6jk9Dl4IjG0TcJNtyORwBxuSXm1EIKyf
	 4gMei+BS2Xxf310HQZAcUrfe4tWK51tBJ5Yfu8Li4Sp8MIBHOjGXwy11UUgz1KFFwJmzt
	 JeZOOeIOH+YdziGWP8/szhMQkbztuYXS/mxRyV2a67TWH4dS2Nx6Pe4qOTknb8q6sZR8h
	 SnMOk6511XRxHDs/LWR49C4nqGB4jHLvQI/ht1KEdKwLK6+VuiVKZ95rR6vuSlTjm4MYI
	 NsaOtlr3UH6YuenpMLBZhuY8nvLeFhWGcqp5hKPyyG8yGemCoY8ipSWtN9DYypumqlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
	b=olhV1u5sUI1ek2cqEx77bFOH5zlWTiyLFQ69Tl8iPdb6WrggT+gUKJCQ8u1dmYniFVDi
	 Lsl0w20zdELSUa9qPD9xgsrTv6W6IxOQTXgGkOZs/kZQ5X3kkRg/sB7NRfXA7wUk0r14A
	 d5D/H5w6ufJI3Mg65HRw8GJfiXHNikbcJo10UyZ864GZ1ZnyarTHhH3wRZblAwGJISe6F
	 kC051xoHQhU1URfL2OlT9lcaO6OnxkxkAPjoaNfrdntzxdvNo/H3W+kjMPbrzgI4S//o0
	 WnIdDb7M5pC0Xw5PlvKp55zwYImZevgPy9VK2Ao47drpt39wxTSOZZuuDpefHK/pKVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl3XhwEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E05E606A686
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E05E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl3XhwEf
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso2987962d50.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739192; cv=none;
        d=google.com; s=arc-20260327;
        b=d9Tmn3gIsnh5bJrnLMNlwhTnuphMgJzpmIpSiN9/AKYoGRvIv1lwU7pl7BH54s9ZEO
         fcsQeVjY837BswuG7bGDa1KvJVJNWY0EJMTjyX/zQ4bif8GXmk311/49VEQcoQM2/Kfv
         pMJxqnQQIUS0bh248hdIAR3pVj0PT0+mbrCBp68ZotE2DQ83r83pPsZC1daT9XErhc/a
         slYs3QHkZDYrdfFDsCDEqaguePuTmB4XwIuUftDEyBrQZLq0E0RQS/+SAkBY+5+3ncKx
         v6ZlOWQ6vxipDYH6r6ILAoB4G7IGJdVgR8Pv66IYCK3B1VsIRHXBnUmtBHq7o3f56tbz
         JOoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
        fh=8It3qdxHvuX3xE5U2aKN5lp7AQIGBLzr1dMGUeusb9k=;
        b=H3vihQG3fgWT/qpnVa99G7BuDoQZr1yItpTmW2L6Ufch7BMX6jxh4nSd/4v7x8Gbrt
         600NdzuSS4N5dBEWCaWZqAOpKQNT1dll4qb7XmWgRI1mtCt4K25zTXuzIeOzo16xvrMc
         hWGlI9DHClux47AQnzgJqnYB/tI8+V71i3WnGjGBypUH7hbwCHI1ZgmY1cFw+vEfofLB
         swSMdveo3sVvAz2Jb9oyrme390MeSb7xk2sXRCEykd9KKh+B2SZyMQE3nN8g1pLHj+E6
         /6JS6z/4HsBuoNBqLbgkklrcSQ6FpxKGTKPgkbpYuUxxtD58t6S8EaVOmOOqQWsGAh6p
         UYaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739192; x=1799343992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
        b=jl3XhwEf3SD313cEZq/bGWy3yX/C6mSiB6jcQbRMlqkl2Pb67roDXEuJaGVxYrgzgz
         NS2AIjN8WpCU5G5uqqbrBvAkF318mkH6m9JSGC1U33NuW1vQPtYV+ab3zFakBPVOrCE/
         lBf0Yu/xBXNFYKJRLZpgkd42dTpgN62h93piT92m7GWm4/gH1bitVOppKJdAnmAcESu3
         +UpUXUik6euYxIhGKNFyOj7aOR2BxvGFT+yY5w8xhA8TKoR4OjF57GGIdsFhOdznVKwk
         v96PrfwqV3UGixlnK65uwU9JmTL1K7Z8plbF5+cloTTa3gCRqCFGKL03RYQUWUZilzJF
         FNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739192; x=1799343992;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
        b=0pkT58TN5fRX6BUBTkEIh4cffLi9WRaT1j0j8ab2HMEdcsPfvHOr1SUgHUJ9iikD+/
         ENiqWnV2CuEfD+9sYIMAfZRQls/84yr4vpEF1flqu6rkEy7WKH1/xhcn9lf+AE2rlpr7
         6YbeQQjmShyfrbFEVZALD/TTq9YqJkA+Qj5uarDPcWYPoKCt3586rLt4TlhSgD6QO5Qt
         4+etUuoTLq1xjl8EHm4HDKIvtPVQ/7rqq3RtfLy/+gcNFbtZ2fHsddGp87CzFShXiM5e
         E+XMne94p7FE1cNXFuouBz/ryWCcSAxCyv/jC0gtslC3SdetBgP0Kh8U79wbxDvmTj7u
         2axA==
X-Forwarded-Encrypted: i=1; AL+hErFrY8jlWzbwNeGxMjh3ebWpn4x13LcfmVtrk/k9gme/P7uuqrwF8pKo2K4xuhgMt/i8a7sRrjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs0kB9rG0MxoSTRm/iXmejMoazzRjYTtQPyFPK0xiLwK47uhR3
	LLM0ShOMqekKV3k5HRflOwaJollVLulzLNPnG9vgwPSyd+6ocwy5yQf4qXBfelQ0hU2STozd7VN
	arp2mFa+SqA3vPEjo6Wqd1QpJ1tx5DZc=
X-Gm-Gg: AZFdTZed0PDwMy21RNIYmN2vPbmgF824HoULcMdUKTo+GK6CZ2s1G3oiHQxBze6JnG1
	vCCbslDtz+8f9jAB7JOy4BQ63L+Tct7vGtgEFLoRU10MdwCUlFTZU25n4jpvHJZVaW5IPF3Jnxi
	9QUnTosYHD9howf1y1QVxqWzzDDMqrBDZxsYjhnlwRHguJHJTPlRcub8J4ASIiZvKszpmz/K1dq
	gK+fl4eTGVKgmpnf4yRQjiRaHYwrJKiBbDlR8DdfBafpL7AowJO8N7YqJ7p64+zGfBXI+DfEHeZ
	RQvQI8J+22u+MlayUARgECxuD350btxZ+rDnyJ201P7FDvLsuw5A7GSdkCD3Py5r5+ymXo9EVbR
	8EQbc8BYSgGFV3LshdKp62qGoA0XT3sJY9nUmF4kfKvJOAchj6jNbeas=
X-Received: by 2002:a05:690e:408d:b0:682:3a5:c301 with SMTP id
 956f58d0204a3-6820eb5db18mr7516383d50.86.1798739192093; Thu, 31 Dec 2026
 09:46:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com> <e7da0c26-9ec7-4e8f-aecd-27b08766059e@linux.dev>
In-Reply-To: <e7da0c26-9ec7-4e8f-aecd-27b08766059e@linux.dev>
From: "R. A. Yin" <ryingp@gmail.com>
Date: Thu, 31 Dec 2026 09:46:20 -0800
X-Gm-Features: Aa3M54rObQHn51si5kfjp1qWFBKtXC3qgDkuBREz86UfJV_G6A4iC5Jv7EK4H-g
Message-ID: <CAJZZNz2e=b=BzGUS=XFs5+2ZNJfM0K_CNZRiXzMN86zLfd=tsA@mail.gmail.com>
Subject: Re: [PATCH net v2] ppp: pptp: fix out-of-bounds read on short
 payload_len in pptp_rcv_core()
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Hui Peng <benquike@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-ppp@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:48=E2=80=AFPM Qingfang Deng <qingfang.deng@linux.=
dev> wrote:
>
> Hi,
>
> On 2026/12/31 10:31, R. A. Yin wrote:
> > From: Hui Peng <benquike@gmail.com>
> >
> > payload_len is the payload size that the sender wrote in the packet.
> > pptp_rcv_core() pulls headersize + payload_len bytes into the linear
> > data, and then looks at the payload without checking that it is long
> > enough:
> >
> >   - If the sequence number is old, it reads payload[0] to payload[4], t=
o
> >     let LCP echo packets through.
> >   - If the packet is accepted, it reads payload[0] and payload[1], and
> >     removes them if they are the PPP address and control fields.
> >
> > If payload_len is smaller than that, the bytes were never pulled.  The
> > code then reads whatever is in the buffer after the linear data.
> >
> > The second case can also panic.  If the stale bytes look like the addre=
ss
> > and control fields, the code calls skb_pull(skb, 2).  The skb->len < 3
> > check before it does not help: skb->len also counts data in fragments,
> > while skb_pull() can only remove linear data and otherwise hits the BUG=
()
> > in __skb_pull().  This can be triggered from another machine:
> >
> >    kernel BUG at ./include/linux/skbuff.h:2840!
> >    RIP: 0010:skb_pull+0x32/0x40
> >    Call Trace:
> >     pptp_rcv_core
> >     __sk_receive_skb
> >     gre_rcv
> >     ip_protocol_deliver_rcu
> >
> > Do the first test only if payload_len is at least 5, and the second onl=
y
> > if it is at least 2.  The bytes are then known to be linear, both for
> > reading and for skb_pull().  A shorter payload cannot contain what the
> > tests look for.  Do not drop it, because a single byte can be a valid
> > frame with a compressed protocol field.
> >
> > Check payload_len and not skb->len, because only payload_len bytes of t=
he
> > payload are known to be linear.
> >
> > The panic was found by an AI code review (Claude), which also prepared
> > this version of the patch.  It was triggered on an unmodified v7.4
> > kernel, in User Mode Linux with a tap device and between QEMU machines
> > (e1000, e1000e, virtio-net and pcnet32; not on real hardware).  With th=
e
> > patch the reproducers no longer have any effect (checked with the tap
> > device, e1000 and e1000e), and 24 test packets (IP and LCP, with and
> > without ack, compressed protocol field, fragments, old sequence numbers=
)
> > are delivered to PPP exactly as before.  pptp.c is the same in v7.4 and=
 in
> > current mainline (f69035c81d74).  The selftests were not run; none of
> > them covers PPTP.
> >
> > Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Pro=
tocol)")
> > Cc: stable@vger.kernel.org
> > Assisted-by: LLM
> > Signed-off-by: Hui Peng <benquike@gmail.com>
> > [R. A. Yin: keep one-byte payloads, rewrite the changelog, test]
> > Signed-off-by: R. A. Yin <ryingp@gmail.com>
> > ---
> > v2:
> >    - do not drop one-byte payloads, a compressed protocol field alone i=
s a
> >      valid frame (Sashiko review of v1)
>
> This may be a pre-existing issue, not caused by your patch: Is PFC
> (Protocol Field Compression) or ACFC (Address-and-Control Field
> Compression) on PPTP tested on architectures with strict memory
> alignment requirements?
>
> Enabling either PFC or ACFC misaligns the outer IPv4 header on
> transmission. If MPPE is not enabled, it also misaligns the inner IPv4
> header on reception. Will it cause performance regressions or kernel
> panics on those architectures?
>
> Please rerun your tests on QEMU MIPS32r2, with
> /sys/kernel/debug/mips/unaligned_action set to 2.
>
> Best regards,
>
> Qingfang
>

Hi Qingfang,

Thanks for looking. Yes, you are right, and it is a pre-existing issue. I
had not tested PFC and ACFC with alignment in mind.

I tested v7.4 with and without this patch on QEMU Malta (24Kf, MIPS32r2,
big endian). For each case, 10 UDP packets go out through ppp0 without
MPPE and are fed back in through a tap device. These are the unaligned
accesses per packet, from unaligned_instructions in debugfs:

  PFC  ACFC   send   receive
   0    0       0       0
   1    0      24      26
   0    1      15      17
   1    1      24      26

The numbers are the same with and without the patch. With
unaligned_action set to 2, the register dumps are mostly from
ip_send_check() on send, and from ip_rcv_core(), ip_rcv_finish_core() and
udp_rcv() on receive. None are from pptp_rcv() or pptp_rcv_core().

There is no panic: MIPS emulates the accesses, and all packets arrive. So
on MIPS it costs performance. I did not measure how much, and I did not
test other architectures.

I also reran the tests for this patch on MIPS with unaligned_action set
to 2. The reproducer panics the unpatched kernel and has no effect on the
patched one, and the 24 test packets are delivered the same by both.

This patch only adds length checks in front of byte reads, so I would
keep it as it is and fix the alignment separately. Would you like to do
that, or should I?

The tests and this reply were prepared with the help of an AI (Claude).

Thanks,
R. A. Yin
