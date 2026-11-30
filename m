Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021845;
	b=skFTEuLLBPExg7AXQcD5he/Y+dIg6Su7w26W/+JjHXZEiayVJuMq69BSb6O386LlP3kU
	 WM31r4BVHurdoidNTlohM1QTNU0O32E1aH0gUhmD1nboXv9TbimE3fvsBJgdHcn6kPkF7
	 VgnGwEdlnnniZERj0VomP0kIuVN1TGzJOwhdwN8fHSKe1xCalrXCz9cDHUHFzJw7i5DnC
	 jJMcWvKerCAm+Qph+7mgZozwijkbOu0OgtymGUbjXd9ZQVlGBBWc20sNpCv+pyLzah0yI
	 PMN7lnKFnJm7lm5S3Fm2FvX60LvaCwNcR+7713mVK5aWehJQqai5cbQLIKQVNvEXA2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
	b=SV/pX4oKrWF6apRX5QiFFLt9qQtdqNOT1yJxzkScWY//ptSdB8elqTkHSd9w52zpamzv
	 4FmfQBKfIMfDj9SqddecCnUjCLbi6w1B5K6LxPixjhyR/PPU0qhhccT2kRPqlO2UmQvus
	 +T6tIU3Y+YeBNeFWwzCHvhoEUK9A6Z3gvFxse88dJAyJ69pJJPJO2pJ1Swm/sw+72JwVj
	 e40SiRc1KVenx99l2tfEaIra8MoaMSNVMmdHrvVAGLIBy32E1f8vr2EyhGOiAB+1BggpU
	 E4qTrnXkwRvFNeHUXUaj1Yku+7ViuRj97uqmA6yqk56Ic3Bc2LXAmxyevMxa+g05Kuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orQlb8sQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F591606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F591606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orQlb8sQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so17359231eec.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021845; cv=none;
        d=google.com; s=arc-20260327;
        b=hW0JxUGNsPkJZZviosYnxPMPXdVA8uASk0huNPf7W7+XBd7rDih0UfrxzNFkDUc9B3
         iSu4DXz1mFuPB8O9iSJCPcMcva7ov1FyxYj3bEjt6fFOoRUfshqY9XFVsZRFJ1X5RUkr
         xwfBY4KwsZJmtCsWZY26pZZBNrvD/z6HPTUUfDYYWzDFKXpv8v6ldMIJGOPAiiwmqgmQ
         rGICfUjsKWHILrw6R/J9HYL6lCndeoHUxncOEu5CB/d6Qcm8loqsSzF0FZH6Q7WlSNya
         4FCcKRHC+OWJ5mQpwnInBIeiN90TmyFG9cal/9umTgnlatH+k/zNZPUgnu+Y8DfE4RcN
         EavQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        fh=dTySnuqSvS3Kg0tZI1cw789G5d79ZHlDSEbqs0ItFLE=;
        b=IVEHK/GFbRsq6soAoSzwf0oBEVbLHzGOx7rU/9/y580pmYr1GZJaAVvmn5nSc7KJEK
         jOM1RHDUveEn840/E7+4OAEvRdRX/J64+fJEWyQShFPn0h7+6rE2gfVbRt/ud1KZGsYV
         4vqotru1w3i8SLChV+8MVl1Qs3H7LF7tRas6A7m9vXEKNLv/so9OLGLr46N2B1EB13EQ
         8jU0GMWGUoAkGqVPAtu4rp8qD+3O36Q+KHedTIfGHz70YKyPe0yKh6Npta3qC0kFWuHV
         XXloRzXIRbo712At9IiHruV13P4EjVQrQXiYYOw1MrrOcttHkpeFlE04OqKXodGx+THC
         MUrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796021845; x=1796626645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        b=orQlb8sQxGSr9YrHKanB3jM6uaez5RS1uh+t2i+X1wNW7bIhyMxnVEeUvRbukkdDTp
         DiSjRVX4EhCydro+cB699sfjOQ1OiEMU02P5kQhK6Q3tgAnTmg4L5r0LmmPCUz9bcr6h
         d8p/frIe6Fu0+Um8RRDo9QVBycsqu19RgONzPxcHJSt4gpM3NI5/yfAiePk8b26MdaGz
         SrCcls2D31UTWMRtruns/oWCJSuMeQVPqzOlVmABeZpRQoVEcu42SxH8K99R5x27Jsoo
         wvDroaSEx7XdAFUW3wDaQdohQaQ4I6ZI0BxC3hm6w/y+9JmBDxG8YNC6dOXz1nfJFQzg
         xbuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021845; x=1796626645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        b=awFqi+27bF4KBhq4iTvOvBmNJJDscmLLUVuqlBfkWtXIEtGYF4QRi0Fu0xjpSnoxaA
         BUSJKAe3x2uMFLbOVVvMTv3k4AL3HfzT8nYRo68vVeGPyAawEWjdPeMb0hVmdw0ipvZC
         K9JanHpiNRth6lsApO7WWo16fAff91krYHxUxITLyP+jx3+ZyKIii1uO6rs/aAkopUYi
         UGmytlB14bgDwZldQYInqD+ueEvjwTrZd/dYpZPc3xaeDrLiWJJlcUbAhm0HMx2tCFeR
         ENTUDQrxp7CeQIoFS1diR8yC2w+nYlH9oTlxgmVoqjN/WRDbUxv/ZPpKoJ7412KCh/VV
         jkkA==
X-Gm-Message-State: APuU4Z/9OxEmDHbdMMqnegdR4FXVpuTZRF9iHpWZ28zkqNxIaBOLcU/Y
	zSAiia1/AJQ1pF7Itmg/61RM1qRIOdhyicbEomMaqZoJYg4fRSxeTFWxJFR46SCLutIXbu0/D1o
	ABkfcWts4Foc83AaiHZyXhW2dtA6N9U8=
X-Gm-Gg: AZFdTZcVC5tzUDnv4Wqm/mgaV2jIYgVBkazA0AU/CengjnzeHJusfJ3sg6oFd4DYH8N
	hlPRTUZV40x2HCK6h6Q7UwixxgTO50DX0H1z4V22uogOc4cBN0qb7SEX6qgqNKyDAJmd2R6+TKG
	X5utpy26wA4pljgIvYugOU7DWVPFKflEne5eUJrWzqpL6Xqag38oTNFzwRJ6ghAf8DlL9a48hc4
	0GvA3JRIprsl+sVGH26tolpTx5npiDnYoAbBN6CznRL8TvdSz28S6jVoWLLrMG+LcK8nkHjjBox
	icpzvsn3bfLP1g1J1Zx8H0wk6MkXq73OWGM/PWyb6mS0EeHYfZsioZXiF7Ew0lVcrz9cwo384lT
	z1jt/yEk+PyiGsmA82OCGl5J2PyDPEx9NRKhSwHvOCdnzCYRULNQ5V5vc52+bT5zSDP3vaKIEJT
	JQg87jn8n2hMpg22lOQDQI2X6k6lgCPq1rfRc3L0ZBMpDcDcPuLXwhZyGcOvTu/2qUfKEPPSZAN
	3kweFnwzBfxizhbzUu/1t/Mr1m4
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id
 a92af1059eb24-1b5568a32damr31125432c88.20.1796021844643; Sun, 29 Nov 2026
 22:57:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com>
 <2026113026-doctrine-freefall-1d53@gregkh>
In-Reply-To: <2026113026-doctrine-freefall-1d53@gregkh>
From: V SS KARTHIK <vsskartheek@gmail.com>
Date: Mon, 30 Nov 2026 12:27:12 +0530
X-Gm-Features: Aa3M54qcCnk_YNny6narrKb9NC68Qs2d9VwjT-gFtehwhX4wHJ9g-Xm4U3OYnR4
Message-ID: <CAGyO31vHaQWpg_LEg4u4u33RNnCz3DJxiMZy7WfykgoX1cuyDQ@mail.gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev, x86@kernel.org, 
	linux-efi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Sure, I'll start a git bisect now and will report back with the results.

Thanks,
Karthik


On Mon, Nov 30, 2026 at 11:57=E2=80=AFAM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 10:56:05AM +0530, V SS KARTHIK wrote:
> > Hi,
> >
> > Upgrading from Linux 7.3.5 (7.3.5-arch1-1) to 7.3.6 (7.3.6-arch1-1)
> > introduces a consistent +8.03s stall during early boot before
> > start_kernel() initializes printk. Downgrading to 7.3.5 immediately
> > resolves the delay.
>
> Can you run 'git bisect' to find the offending commit?
>
> thanks,
>
> greg k-h
