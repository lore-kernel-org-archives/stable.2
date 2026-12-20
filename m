Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751530;
	b=sz60jNHKZp6ycGyvoth7h7BLFRncf8Loe5YbsQD7i2tQEX5TiUbuYQHO3GVDm1IoM3sw
	 qBd6JFf6fNKssFDRc3pStgK8UObBOulpgvp7WPk2x+xaD/sh1lUT4L+udUMC6Sv9qIEqb
	 YET4eimLBs0O5JHZ7/pUaraRAk0cW3rN9Oiz512X7Plg3jTQ7rDKt3lt1vB/zbNpyzBkg
	 qGMIjLW99ZsaUIbi6FimRvh3PPbRxmBNros9SJO2IwF5qcWNXyFbYsCIDZGxbenhoKmtV
	 430wssbM51Z7/EtosQ6pEIZriUz2Nb96KGHP/OmH4SmkDJwQpxicpubfqdPmPKAgnUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
	b=4wCtT1WjgezSTH1pIYz9dtV4UOQe2g8x81J95lETEJDWuUezstQZV/Kc3Ja3/tSMSOiT
	 NQndSexK16ocTDiQJqpzb5bqQgV2lGXzc5R6hjHKEzSfzwU0dzhDpCbo1jlmBbTiKtKkv
	 X8PssyNdQ6S3Qrue9dzN81UI3oI4eDb/nKAabHmEbSSsGFbczeWL8V8vc37ctRw0i3doB
	 e7DXMdjo6r6lhmYaiNZqghvIvcK8QFLV5d7/Gl1ZSjuS67rIKFelZfHRq4wEGl7/0irBF
	 r3eVM5df+3c4tzYoRyvw7bPF1cZFvN6TiHp/C45PAHCengDLtpLI28+rccoj2MkGDlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F9F606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7994457b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751529; cv=none;
        d=google.com; s=arc-20260327;
        b=PCjfGXQxW6gsBluRxXSRkEMl1Lgm+fx2bGjYcaKq2fy160+HkvAtdJH6i/aOhP4Pct
         JTtiZlq4LxdYk02Wl2/e3kcxYpI4LOK5g1+pQisGce56lgkaf8sZ/i8A9jIGLbnwtyPs
         W2/Gzy0RZwvALxenkq+tfyQ2uAViZB0YfJduABF33ahX8z3AGKfUa1lFUSYzsbcqt4UC
         e4+LH01GHc/4BXVR2St/O2z9iH2be1hnz9t8mMii+GAWYQ5KmrWokJVS7K678ZV8qTUd
         xo+N3ROzpb5BoWNqrZdvNMQFNT3AyssElfmdxLKmBtCSbWI8QHmFefOQzEBPBSR/fvlA
         t0zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        fh=Tp1ilWG5Eor/2DFb7zg6r885BtCDvE9ovzne7UPF0uk=;
        b=PJw6UUdMRkBNmVzP+202xNcpTEjwGifnEpzNvJCvlc+yQlNBkFD6Zju+8UewmvCR1I
         aSGizZWngkxxtdj718CcniV0V8MAsL5jGzw966o7Am8P/CLOzwCqnYT2pGlMDIN9csWr
         0QpB2947RUge6DBz1iVb9As2LpJjUiqPwQ7eoLF2taTgafEaeQWlsYD0VlegdPzt6i5V
         liPrs813en7JhQD3pYtVrYzfP5AOYHfR+fp2KkLyFYMBm5x28lsN6pzQ/t0FIzQAz1PF
         VxlKYE0tsw5mA75ufMWPctVz9MsL/skEG4mAHTyEuthw/+1Ps1b61pSpVCBwCmpFfU1B
         RGRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751529; x=1798356329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=eSTqkycvMIDmmueXn+OtIaMRz8Lpqp6XcK+uwFLrK0/JDzcniBp8egmLLaVQN9OrBs
         UjQuN5lZPdFEO5/UXaW61vL5DV4zqMXHjYaTTozA+XOBYChBhMb3VpYb6ge+Gk5XGmBO
         XYdpUYo3z8PGWJAXvbx7mWwpHuzHOLvZGRVMCPoyRkN16stpRtfYruYq6wf+RYuh1EBj
         omiJTVqTYoud1udkadfX9GyT+mES0ayy2UKYtZwUjAIM9Rf6K5tjqbX2sU8HrarY+xX4
         muC61RP7PPSuTsCkM7t3ljf001wuSccFqvjAa/qbKO4hliVLq1XuozqoZn+N4k9E5ZME
         gRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751529; x=1798356329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=bKWJynRiJE1QPk3PeblvBEj+9f5l61CVNmOmyzGz9KskcXF0N2pIya2GdSM+84Z3/W
         F3g/sEDz6WfPnA05l1z7ZCITtN0XNLpwM1ZVEw5LHHfSrlh5djtT26fpm7F+HEp/dkIJ
         ar3HCZ+kzSH/uMs5ihO33YJiyy142mbsTqFaCKbHAtIhm6O+0NzbPAHp5VkpoyFZUIfd
         wR4MJ+na3haqcnjg8uxR7GH2LJe7cFidUXN9L10R/KWafm7g1JPnyUqm9Nj/ZvMfrikW
         X2kiXKsMS98EBCcgOKuVmP4lsRBvlFsN2bBLpAZPNp6e7KnLuKn4GgBjJRfgslV5K9KK
         zFrw==
X-Forwarded-Encrypted: i=1; AL+hErFeuo3BvYvY+le1d4YULbqCMHME8NUaALUiT5bGIGBGYNUzhXnqJ+dj+g8Z90wlHyz5wzZli3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXW0bQk/fKXkDrBHFETqaY2KLmMwfn0pjtN1K9t9KiA7QyvfZX
	NKVmKcczQcIlX7kXxUhzdSR3RAq1/+zP1a2Cfiv6E5WuWjbtQ9JhXAuuBbRQVNa+uv3kz37aHV6
	eN5rI4JtCjQan6JrHIjAHWfXncK+RIgM=
X-Gm-Gg: AZFdTZf0TbOgOMY//HIBIwVKDkVwo2c6n+kMu5DmApMQgMkutYrmK0yiHpg+EuyZLru
	7FmmxTlkjRzyt1LzKqyN0h6e2fAYAfXGblcFOpJjULMdiaRyJ34MylyokV4OtVgLv2FZc36rRT3
	dza6/u2ugNvy39vloM5p43toudqaN5hgo6fEnlw/dmOFzImTQ1qH5gcwned6SqZX21mh4XJ945q
	z/zoADL7qnwRW/q1+oczQAFFLIiSnhhYWjwzeBlVC7LqFdWInyX+8T4WTRXPCV/gzvbFdn+62iK
	NKHj9V8TXYu2F8SwtcNtmsugWJnwfkYfBXJ6e+rcFrbDqn1GQYObKP5bxzFi1nO9bH+g0VS/EQa
	2fpwao/UuzYhT3WvDMVZXciBMbN9Xemz0t/xXIFk0oFtZUN66CGDhjvbv5BkQUqIm6lqeL5lzH9
	qA0x/P
X-Received: by 2002:a05:690c:38a:b0:8b4:f787:a127 with SMTP id
 00721157ae682-8b8e34022b4mr12491477b3.69.1797751529207; Sat, 19 Dec 2026
 23:25:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
 <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
In-Reply-To: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:15 +0800
X-Gm-Features: Aa3M54rOKk-qOQGvzDQiDaQ5KsVxjj-FqkAsufEQzboQooobRfi4R0AqjCJRZR8
Message-ID: <CAAwbnpecFrxY=o_kNURJ-nJnVoRLm8zQqGuOz4cTR7n0KuPcTw@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wro=
te:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
