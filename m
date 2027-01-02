Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798900500;
	b=am9VNVjvZhzrDiM1HTxCfscZ11XLAwdftaDle93n+kMsNOfzek5ovIYoh2vCaFTqEBDO
	 IPBjsHciYfBO2eRhxGsv3Vr1H8o7zGfsh+R76ATwMI2imEm8xVzW7bu8yyvjRT1WR4iU/
	 En5rFDuZga/kOgEf8kfrhIvBe0wyeQFKl9Mqpk6tqOIaTR2f9Yht+tVroCSBNLvX9pFnu
	 VPcJKspqAEuhkrVbkfdtuESNNrXC8EHSgUwHCKezLraBy2DrpCd9LUE7KFp3oieflEeja
	 cjZJrRf+/JczMoo5o6k9Zla8GTlSHVrj0UsgQdNVG8X2llj0zJxNNSezUWCeGGxER1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
	b=lhoGf6zSEYbTo2J4cvOkoO4R7xLbejEujHTp0QuXmHHEig+8uxkDl2SiDwOyVLIgvv/M
	 7L0ZoUp3lqIHUmeRC/iCY8/3u4vdKp7ETiTlWyp1b1vq788ekZUvVKr25tbhavnyomj7B
	 fAu2LUDfHnXoC+D1cvOzeU9TRM84Zb18UjHJEOleMoov7LQjOPwQGCrXLVFZDrFl59Hbm
	 UqLxPznW3D3LgeXn0MMid1iiv2CNym4lDO6h5a4QHl9rsrp7Xii1utwcy82K5dRbEt8Wm
	 eeic7clijSjmsZ8kdWTHOUAKNyOLyic+1BbeyuPrVCFEowkmJ9r7ENkirQ9wFurO/mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAdklkZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34F3606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAdklkZs
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b903d98bf6so91035647b3.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 06:34:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798900499; cv=none;
        d=google.com; s=arc-20260327;
        b=HXBt2Sv6hvflLsk9NsphdHuE7ePcGkRHKo1bsYZRI0loq3PWhnrQk2lkGXXnJx16Cn
         jCPogGp7nRk9OJCEOMT73zd1Wu+pvf/FH94mEdE3a37a0GvL6FKydRbzOrCWm9r2FXfa
         +qBUEWf8ZSPsqhiLeF2iIv+ahnX9yxwC27BJ9DNryor7gMdUbxcE4OSD6IEf1Yxt60tK
         z5Z2ULIGvhGj0Rjn6DgAOCpuni96hHDDJxYd2UvonsJX1mwI/4F4ctVXqhQspipncGfy
         0rhRvq33/qk23ZVpyhGLuMKIbqhcBM7MPeNOL+ST91NSg/2ras40RRifDJlr9SKKBmx9
         3GNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
        fh=TWfOUoHpW//kn/AfC3zndaciodolsBObxhpvV5j9CN4=;
        b=s6DtFCWOnfMIBicNGs0AcHYpJVd7lSWA6rSOIHFZxA+wjSSyvvGUBQRjMLDNZf42Ix
         KnoEIg7FPiGkdyWM4K9I6gbl3dH8mjp3W+Fa5UfBNmSMBmSrzG1sZAcHcptdy0W0NfGb
         VlU8xqLfphHpk6uSKV4MAa1YSrgJyCzoqvB7ahZB2hgXgWYgiu+TiUUISfI5Lww0tsi5
         9rGIoka2/TnbH8tvhWEm+9x2AFaRSVOjYmmSpmsfjJ2zy6wNCr9UjJU+9sjyGvxT5IbT
         Bj4oLC5B7SbImBr7AvPCO+8W651UgABTM/HGqYk5lSPfzvr1K8z3e3alnZhgNPvGudTD
         ZxPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900499; x=1799505299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
        b=aAdklkZs+O0PI1vqahBySMMT9msAm2EuM1WVgF/Ykv117GKXA4TFPOnt312LlzBUE4
         8qb9STBo0WK3wgcqxXnWSs38Q+S/2/iNHGvsqTyg5yHmpTvgV77odCAotcR7dGlAvJJk
         1x2EKwmo1fisAt7r8qbB+Xu5evypw+c242ZLAh9ToVD4jbOAetOCuvuHHfmXXMdpOBRc
         c0XApaQAbVr8/edTDeHs9VrTQJYPqD96NGJdX3RV+PEkV4Essf01DE9IMdiXtnFNj2i6
         zZgEYRqbXgXpcFhllBp8uSiXxeTH4bH6Z/HZY0MjGuzutfHXliRKJDvzxoeREkFJA5S4
         nw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900499; x=1799505299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JupDqxrS3bpRVlHpFdKbwsMQYeWuKtgVQ8CMSh1AhWE=;
        b=NlNo55frL4lN/xAkEez6jMXdlh9MZcPSG5KOQZ3291kF38aGrEhpiZ/R2u9U7vcGvm
         asOFcqnpft0os1gdoTZ91MVveoGJQF2Fds/g3jsGd8wO9nrbotqCEMaIsVo/YGkZi1NW
         Yc/fbpRNHs1NNUdld/rN1fyJpN8CB+fvp5HjwzD4gIxhb5YfB5zAn39hoVphuszMyvvX
         CtbZHUDip4VG8AR3ZzYgGKxtBtmLby5ODpj5XFXvO6QA4Y94ncvlHcumVX5WIW05ue8Z
         Cm3UGw6ZFjKRp0Z1K7EKbBboRO9BpJpnG82UBy9jhb9AclcAdqtSWF9UFEP3zoYKeF9c
         874w==
X-Forwarded-Encrypted: i=1; AL+hErEh6UnHQ//W9STpwalChoKOaDFr0oMyfrT5pf6uVbt7pdfQee87KXgw/ray9Cnoy9CxJDKLGmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx0quwlUCE6x+8AQzFYxHwnzSaiWOpPpsG4355kcEL2RXhVCJT
	q96MeXhL8s19IYqpoCay/YwLqtShiaQTEYRuRNLd857v1Eld6N+PUYe98+1in6LeZbGp11xG/bY
	4nzIfU1ArFu/ree5z89eahZizxE7vzrx22I1sPAw=
X-Gm-Gg: AZFdTZeDT2HzM3N2zVyFTUnaIOvig+tDedkHPjPRYrp3QafZo6Lf3vgQ3JMFGr6wHdo
	JC1QRSicvnG2F15enD5mu/wWLi6ddiOlKNRSjrQc1CxdneH6OdOhdP9fmyNGW5PTr52vTKHkZ0o
	76qRvYuaJG5WjsQiu5UWObQccD/SEFymc35b6B8qRCG5KtLaQRA+vD/F3Mc3yVvSKAIv8UCyqjX
	R4fQB63im+tpgVTTsy/VF+SrVGIxBsbPzLzrnqdU+EWoD9Qx4D6jLFjJvJXxhLiPFasJY5neYg+
	2Y8cxmTG+2vtLQSL1qTpSbDEgAk/0J6rMLySxkCFujkplnt0z/HjdDaAPFDEfQkOvbV+QT0kexX
	BgPhGB3BxA5xZy2GQbRUFJHdjKt7jmyFHlYmlGaoA2/vGZRoNGHHq93tko9kHUEAK3XF5Khhr3y
	I6sHHfO2NbB6Q5G/0=
X-Received: by 2002:a05:690c:e3cb:b0:8b9:3ac9:ca36 with SMTP id
 00721157ae682-8b93ac9cb62mr67021287b3.99.1798900498641; Sat, 02 Jan 2027
 06:34:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180854.2398402-4-bestswngs@gmail.com> <179809259157.179043.1785032580392231265@kernel.org>
 <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com> <willemb.aaf6b7aa12af@google.com>
In-Reply-To: <willemb.aaf6b7aa12af@google.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sat, 2 Jan 2027 22:34:22 +0800
X-Gm-Features: Aa3M54psnZPSHQpUNba3aBOb-TNdDSNymcNNIFW_ljX02mRCUUw56A8CxnTNKNQ
Message-ID: <CANgPUi02AL=d=EMODeMqaiAME_r4wzk3V8TbJTiGoS5aodb2Hg@mail.gmail.com>
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

Thanks for applying both patches.

I'll do that next time.

Best regards,
Weiming


On Thu, Dec 31, 2026 at 2:52=E2=80=AFAM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Weiming Shi wrote:
> > On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org>=
 wrote:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The fix covers GRE but leaves the UDP-tunnel sibling with th=
e
> > > same bug.
> > >
> > > --
> >
> > Hi,
> >
> > Yes, __skb_udp_tunnel_segment() has the same issue (fixing
> > nsh_gso_segment() alone would miss outer NSH). I sent a separate
> > fix for the UDP tunnel path here:
> >
> > https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.co=
m/
>
> Applied both.
>
> In the future please bundle such patches in a series (but indeed as
> separate patches). That helps establish that no such gaps remain.
>

On Thu, Dec 31, 2026 at 2:52=E2=80=AFAM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Weiming Shi wrote:
> > On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org>=
 wrote:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The fix covers GRE but leaves the UDP-tunnel sibling with th=
e
> > >   same bug.
> > >
> > > --
> >
> > Hi,
> >
> > Yes, __skb_udp_tunnel_segment() has the same issue (fixing
> > nsh_gso_segment() alone would miss outer NSH). I sent a separate
> > fix for the UDP tunnel path here:
> >
> > https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.co=
m/
>
> Applied both.
>
> In the future please bundle such patches in a series (but indeed as
> separate patches). That helps establish that no such gaps remain.
>
