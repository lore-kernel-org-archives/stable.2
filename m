Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.58.222
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796727633;
	b=Tv+eQCKnCJ2HM6z5FtVNsnn++riijyE6u8bM0a207AXcbFZUpXabfIU9W+8E9HhEB7Ry
	 sxEsR5vkFnms4+zb1d8wo+Fszn9fldHaMUbcliNqNstzidGqQ1+n9GpQkUf5UCTu8YIhx
	 CHY9jO6Ytsy26asBzpT2y9vnizHauJg3eH49Dz3HB3X2LuT+8LAU/PwN8FjZvTkph+CDY
	 PsK/spkq8Nh/GFL+GQ5U15qCCzjdpimKDFP3kVVcwO7Xk0vDRsYGtGsl7dq4SNPYy5d6n
	 jCKBf/8XLbVLLQ6hOummJvjFIkYzmyhI5Flsmvm0MjjhdjVEu6x8N3moCOANi702ivA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727633;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
	b=V1gW+Kz858zOPTA2jXBTVlqLAyZ4QYx+p2NoRqPjG9Yzz7a3FIdBhdiuu8H/mEQYSNcd
	 UsMPktDPaVso+X02/4XJGMTuO8bNp0qWeY1oG9xvXAe+VNK09ZijeuXiDUlhBh1iKBNA0
	 /FvqIsPO7qWXDt2o3e+BiTn7AH/IYLVGzFfO11GGCArx3pS/OLgXaIFOA9Pu6LcqEFS7i
	 VBRLyxLpipsM1NG8GxvdA3ye7tdBR0JTi3ji7vMOC7eehctTrhapg1IXiQn1TunrOZqFn
	 LS03Tn0P0pNCocwSE2FbPkl5SE1X1q/he2upRrQDNrvARhSsSaqcpjLm/C2SeAbPBFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=DSlNirfW;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=EqpfECff;
	arc=fail smtp.remote-ip=116.50.58.222
Received: from cluster-m.mailcontrol.com (mail-02-m.mailcontrol.com [116.50.58.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1CA606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=DSlNirfW;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=EqpfECff
Received: (from mailcontrol@localhost)
	by rly14m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8B0N7j917159
	for stable@vger.kernel.org; Tue, 8 Dec 2026 11:00:23 GMT
Received: from rly14m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8B0GRe916355
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Tue, 08 Dec 2026 11:00:23 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly14m.srv.mailcontrol.com (MailControl) id 6B8B0Gvh916349
	for stable@vger.kernel.org; Tue, 8 Dec 2026 11:00:16 GMT
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by rly14m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8B0EkD916301
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Tue, 08 Dec 2026 11:00:16 +0000 (UTC)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso43559145ad.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 03:00:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727613; cv=none;
        d=google.com; s=arc-20260327;
        b=kcmYiemqiadt2SwUe9AVYmAoYv1kvhtr0fITWj9wgdt3dPOMYRjRmc7Mko+EA4WD2n
         K47d3MgcTrpcihO20Z8K30Hw4IRmmzKysfGTsTJGEsXopH0GiuhsptgLCiKe5U0hFiiE
         vUnCZ3VsOmOOXiwJZgKd9PhBRL8BkDuThJ7wAyETiyEkca2ongjKahY7n6QVYPUIjqYA
         d5lYRDRqgdzHEjzfD1MWwNhWQNDC1iUEGb42U4j5zDjpGqH72Ut132O4AICmhS0mKg0s
         a8TOC3uo3Xq2xRGJyniLI3HT+r6EbBbag804I2wgUqbzSQAWkkfmVYof0cZGp6s0zoJX
         HwlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        fh=8dSbbp/tfX6aIIkiHsjuD6uS3mYfWgRSjyfi8OcyvTA=;
        b=QNpUzQG2GYE25/divlkm80U6hGS0yPKerJNnQGKHErVXOQwbVr/CjF4L7OCLjB0yhM
         q/c6J/XvO39npX8yqTLYGOoI6IzFlZ8t5UkFAaDJ3NYQtvkRVTk6HyOTpBp2LFmJkLi8
         1SZWirzuOvUh1Bfuf2Z4BKEWmqbcv3EoQPHu4Aph7qQEZYYn6pY7HwakSbOC/Kpzh59A
         XQtQGbqO4koQ7iHxHvifgkBclRLhZpECvtHvDPvcO8qCI+Y2s0ZwwBcivW/SxFcc4wJj
         JUuXVftsrLy/LWsc10bqKkA/QeFaSZM1c3dckHn8n8L/7hv86C6NuoCtQCkkwt0eh1rX
         AaKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796727613; x=1797332413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        b=DSlNirfWLD+lq8kjEh9uZd6FV2pOd3MVkkbvFqU/27urUpYCiegaNYwuKS/97DiKnE
         xtc6wCUe98D+UC0xQnFdGnZbRlvvoDz/EMPK/G4X0/WpCi5feAnKeiUCfOaoA256VFfH
         qSFb+blbMwMu191kUkGqtlYcKt5HLbBPzf7joYEnlRAou4SH7VnufYnCRqOuGjix/vXe
         vE4eJ5NXbXy9de8z7vgU9Vow2B86nlCCpE/cIcLO1nN3h+ZoMhTSRoqJGADx6Jf7Xgqz
         3Srlfkwst2tse+26C0MW9Rn3Bxl3tMIKTw/FcjiLitUN+4nAtKQkN3K9Eah4gOLhYXEU
         S64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727613; x=1797332413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        b=ZFfNzToJN31E0p3Ne18LBdPqda5EQsxb3KqJuzbUKPCYINkmc+F5jc0ldGYNPr4X9J
         EfZxAp4EpSXy6v0MNbMvWVZdIMHRwUx7esYhXh4rFKPd+ziPXIa7UNX+aR2JCWnSS4H6
         c4S2FP9sBHSBLIFqDdfIg02joZMGWJIU/QMdsdbYLltJeW2IYfygwGA0VGtjOU4b4QRl
         wPeG62YmYDv0tzRJHQEjSAeIk/BkkCdaA9N7h/PUoJh8Gv34axBe53bMriDJikBVc/Rz
         AjptKdvrIOrlgaQCy9CSubwDhbQCKGt2SmR7kURXJDbdFEEQTEgbV324H3z1/dMR/Mf5
         0R6g==
X-Forwarded-Encrypted: i=1; AL+hErHfa2oR7wyqSQbEDE8ZKR+7n+cBXm3j2Kqf155WMy4SssNdvrZdsjl6DT+MoJh7tXNZjWSbE+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKME17AmGwqH8h+BrhewMpQDaXZYCc2GCLgtyyqHnnK5oCJ1HU
	GYMad6aAtMF1U9yOfvHJsNA3TgpsvU0h2t1pg8soL4t/g0l1iefbmBUjVmrYcQxsB9PKm+4yKwK
	GL9Fi57YmuvygaxbadMDmwT9+ZX6v0QE52OJ3/tSwnxDGtJc+upnqzkCTd85ChOSjJQAdOMADEO
	7O2RSt5DAVtyITRFzVcuKZVRxWtI85mEaHzTn+WOO+F3ZqcYLIT+qrh2wpW3daYShX+Jc=
X-Gm-Gg: AZFdTZf8YB3HWDRBIChn1wf9l5c5QGxyMNxLlr7woIJyI1/M6v9BvD79Qx0oiBs9kE0
	TUFGzPz9DnCyyyBLznfro4cNmeDavv+8ssTdaGyIDQAw2UXjFvmmH1tf/7rx0OOFFOuIFzrAIga
	t1fR1ZzWhgB9rBVh+fgBB3SL+PvLP7x4Q+8VtniBrpXfqNZHKkXoe2ycyNJsQ=
X-Received: by 2002:a17:903:4586:b0:2e8:422e:19c5 with SMTP id d9443c01a7336-2f1ba173430mr126349915ad.55.1796727613273;
        Tue, 08 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2e8:422e:19c5 with SMTP id
 d9443c01a7336-2f1ba173430mr126348705ad.55.1796727611656; Tue, 08 Dec 2026
 03:00:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
 <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de>
 <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com> <20261208102506.GA3525@lst.de>
In-Reply-To: <20261208102506.GA3525@lst.de>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Tue, 8 Dec 2026 19:59:59 +0900
X-Gm-Features: Aa3M54o6HO1Ina_a1ZYCYFtKZap6nBvNPqeLAVnhDMgrFEjQtWQXOXOSJb8vOZs
Message-ID: <CAHAfc0fPBTTb=ysRQn77CKWh2u84QtMz=h2rMJQ4KotQCj=hEQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
        mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjcyNzYyMzpGUEtleTEucHJpdjp+UuZQTtl20LpjeKemRQcA4kXmUDGkQoyD7nS9ApzfNrxfrt9Ia56jV/E6k9wifdVPmkGe1K00xx1kYeLNmgv7fUzizFSVDz3FqEyHLpD+wko/XxylaNYsKMtLiaIt9+vcpdqslGlQ+rR7SUCdiCTvobTaKNjZGP2Z4V4+yv6dynuehtZg2I25tZmwRY36gE02xQd23+kyR5JivI9klGNFPV9Gl8DAYtnE4fYPCPq4udSvuwTmb4WnkoFb/jgAVYnXsqL2jjGuu9MAkCA3QS9eRwUAhNYi91yPHZ2VAd6qvvdBvvoPw+p4BaDT3hTL93AohNQ9d/2R1IfVQSqRc952
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.200
X-Mailcontrol-Refers-To: 6B8B0GRe916355
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=; b=EqpfECffEgx2NP2mYdJdcMEyPJXkEPhxqaEXFHMmfWOBV/owcse/AuJQVuRZu29MSeRO0FsN+y5VudV2yvZFBmd5vVM4kqYdQKhF/tsaUg2Mm9PM6rLA98ncfDGOmnZqHwW/PebGlGRv53M/7j1xN3eYqrpGqVKJ92WlB8PD3OEYcU/SO9S5RJT5y3d6WwTmmTVLk1d4BAcn1lKGUBMqA7nSaIKp5jRK9yJOpfuO5vcGfnWhzVZVTMLCt0zOlKGS4NRSiMhWM1Al8SdMo1IrLCZyQ8eFnO7/SglJE4in5FZAJJf0d76b2bGouxqVsYDuDCpmcW00J4tQd6jmcTAEMw==

2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 19:25 Christoph Hellwig <hch@=
lst.de>:
>
> On Tue, Dec 08, 2026 at 07:09:42PM +0900, Kenta Akagi wrote:
> > 2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 18:16 Christoph Hellwig <=
hch@lst.de>:
> > ...
> > > Can we please calculate the NVMET_TCP_MAX_MDTS based off
> > > NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> > > the same value based on your commit message?
> > >
> >
> > Got it, so you mean something like this:
> > +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> > +{
> > + int page_shift =3D NVME_CAP_MPSMIN(ctrl->cap) + 12;
> > + return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
> > +}
> >
> > Or would something like this be preferable?
> > +#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
> > 12)  /* 4 MiB with CAP.MPSMIN =3D=3D 0 */
>
> Yes.

Thanks, understood that the latter is preferred. I'll update 1/2 and
this one and send v3.

>
> > I'll also add a comment.
>
> Thanks!
