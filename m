Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960844;
	b=e5572XZesuX+ldVqAFb2AFU2rH/cAXEOu/QYoGndmxeZtB5U72PA/8/phqdEZU3iy/TB
	 JIL62tDNYuGXiF7HFzmApMzX62aSeKe1yCo8ZdgVxsi39askW1bys6rtp0XLgcPZa+Y9A
	 MeB5mXK/bkr2AHVEAghiuoRrCwF4d3Sz0TDabgm17rUkIWvxUXHfKmKnWFs9WRhPevfL0
	 VPmra6i+ohFJs7pqPMU7Haf0WrNi/XAnHehi3g5vdsINC7pibjWom36BX/K46vrx9otKC
	 WOBPCVvJmPw7gM2si4Wrx93eMDaIWW5zQgr7jsmwrfrAMM++hBTwIsdxuPbvQEiMMlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
	b=INJYjcskpTjcZ18qrZdhNrDprb6zBo/RjCD72Z89tm4FaMU2NCO88ft3TlWaDaw9fgWh
	 tNUkqdW56JWRtF6eqZ73NVYY3YLWnRaablGgyiPfQYJxFCCX9ttZ8V7m/9Wtbg8zI8xbd
	 YTnsgrLSSIWBFHqakH70X2vL4kbdOI989dq68tmCe7Ys2TVHvUXGy3SCKHm6fs5Lja0/D
	 DyGgeAZsbb9k/vr6MG9c5jo89h1Lt8WIXWY+2f50HILPI1YxsbXabW8nfF7SXZrSIrmWD
	 wPkybibPZWhuAQ2csdvC7/chIqYC/JUeD7IfDp2JVgZenzUbGW0njdGdu4a19QI2kYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dwyJJUhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1EC606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dwyJJUhM
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8479f46ecd8so293691a34.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960842; cv=none;
        d=google.com; s=arc-20260327;
        b=Iv4NPrqmOJHtDa4r3ulBoiUphE0E2pehvPfhaML4/rQqS/X62qlGbQ0VBOG/ynjCNr
         awA1t2ZRXffUHCencrA2fUHDd3mgHsjpHc2C0X7/iQtN8HZ1XCL2TWqbrgfi3v6BVu7e
         n4hZegeP77ZA6SsthnYe3yVltkMQEftvUN6UvLy7KcUXH0a5tkfB+iC9b/PLqO0fvcvq
         AXX7S3SkOPQ5HBwPN7i41Wc+uwNXwYC6op+Ka80vsDiZWJ4/4nzRtA07vbNfrEBlVPFW
         QoRg9N6srHpjO2cOQ8GSkguydFAnNowW5prvA5KzDibds1JHFXkAmzccYFY5rwrK5shS
         eETw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        fh=T6z8JXYaymDn5WkGBJZ2rud+gmnbWCL3SyQA3U8Skdw=;
        b=Gte1Ur2Ap3CRHp3gaD+YSvoSaMFBnYJc3c1OmNpUT2bJdV4p+b+t4HC9zvSd8Yg2Ry
         uYsuc9a9RqV5nIMYCPhZGw7t3WR+M5p9f8oHC9C4HQoIOgC25b91NS3x73mYfChlfMa9
         qOZ/1xP21nUTtX+BMgu37MHpS19syQd3Opw2FpZrx42uwIndjepK6sYA04hPaqwzJFO+
         nWfTRtY0ANHa6WrwsS9fMAWtU7ksojDes+Ve4Y33dwBoO31nH4ZpGf9VvbJ02rHJF3PP
         pgCeo1zQw7IWbEDGQ0a2adTxkPbIZdyXaH8XhtRzDbJAdj7NcqhmG+Narc720vV4HsJb
         aUNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796960842; x=1797565642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=dwyJJUhM7JDrQ49EJ1z1tYlni+xAQEX9B0Zq0U8SmRqj10ZC+efHoMfVX+LvooT2Jo
         /YQZCXz0U+KvKnf/C3fv5hccXZmdvMoJqTgkEUPTNlkNm9KGKTPGFYxGeLg6+g4GlsFb
         eD2mwCkdFKDgLSaAmKrpgBRvJwSFR35SQXlFp1nm3Tj945APbOYUOYrhWYxavH0Ho1BD
         xFXd5plXac3+fR74GaHIg3MQYhTRM4evnG3cdxbsypcXc/9c+SnIXvWys12gBUHGQtPw
         2BUEv0YWkZLr5iskbnVjjesM8HgkzfhHJMIcX6ZMEKaCqxgcEfva2I1t47dBqdaLHx9X
         XutA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960842; x=1797565642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=pHzPQT6mB30up2P4jpExNRRZMl5kaEu8H1av/Zbf0csA/npPAPJMnDYVQFvQvs9XX0
         tEd4JKUkiTQ12Vdzayi7AGpJ7duX1qB0lbNPTQrrUwErYWDRuUAcV73aQo9kAf70GFoG
         B96vSOqvvOfu4qIHVZtTGA5T+6PsKvJ1zjysG1iiRqd6GCiUYbjdNWBY5dqoCc5DsYp9
         caaJCmqK7w+Hvss+YyKmUuixub9HtfTernNylJzN4aZI2xz4Bif3MdvRBWN+cf1m8Jet
         F8BSH3qvBHcqCijsZaMo23zEz4uiPtCE6lPp+u2fCSCizcQuBJ8VR0KlO0X3QugTgJig
         6KMw==
X-Forwarded-Encrypted: i=1; AL+hErErEK76a+WfljcGao/00UiIYXVAnpoAl5tWEE0zRuYzEDymy5ztUzYNC24Y80VLyKjVAgozPAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vfeKkNM/rW28ptB6Vg8Fn2cNtzcfRTDXJRmq4/UpRAvTfy2Jt
	yKwm8X8yYOmblCcHfB1f8+xh/OXDA/Pp6JW3etNWFHgiXuGrvXXt1Xngzlccs6y/csBTvYHZedl
	B++lEzzUW5TlHzOaxfvOdA87xx3mnvC5RzJzkXXst7w==
X-Gm-Gg: AZFdTZewChE3IRkFmr7wJZgHSi4t6BGCS6nogSIth9KtM4J1rUmgrdX+RmzujkXIHI3
	nBHv8yajVqurfOR13/vxrLkqoRo7Ea9GwaLBiCFnzT2zgvSXDUCtBjlDwrIv2iZ0x8Ork9cWvTL
	OYfgZ0cBn8YPZV8L+NnYaGAs8D/DC2jeKhQGvG5SHtqCM1zLqAE1OczR8t1/oWCdE9nzMYCBCs5
	nA4xMxC14knTcuy+cdFaRtxfN0kiTOujNMvYZerpnu0nAb7wrRF0BmJ60Le0BuEtW4fuJ6GVkbz
	Z8+qTTJpneHVPGrTmDMP0+ucqF8bNG9oKWPFj+fqP6k78OmqgR/rrFdYSkI/DSz1jYnQ+ZjIVZc
	OZp5Owp8wH5TQRaewRgRQPRvHKT0SMSltATsNg+h/
X-Received: by 2002:a05:6830:4494:b0:862:b109:249d with SMTP id
 46e09a7af769-8645bfb6bd7mr1840939a34.31.1796960842500; Thu, 10 Dec 2026
 19:47:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
In-Reply-To: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 11:46:54 +0800
X-Gm-Features: Aa3M54oShJK7GkFt3390MS2Er52VUkgPdCWp7mZ9vUMyTiS-asgC-JEMC959QNg
Message-ID: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: atish.patra@linux.dev, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yicong,

On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picoheart.=
com> wrote:
>
> On 2026/12/10 13:50, Yunhui Cui wrote:
> > After unbinding the riscv-pmu-sbi driver and attempting to bind it agai=
n
> > through sysfs, a subsequent perf_event_open() dereferences NULL in
> > pmu_sbi_ctr_get_width().
> >
> > The built-in driver initializes a single PMU at boot and has no remove
> > callback. Unbinding therefore leaves the original PMU registered.
> > Rebinding fails with -EEXIST, and the probe failure path frees and clea=
rs
> > the global pmu_ctr_list still used by the original PMU.
> >
> > CPU PMU drivers generally do not need manual binding or unbinding. Set
> > suppress_bind_attrs to disable these sysfs interfaces.
> >
> > Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU=
 extension")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> >  drivers/perf/riscv_pmu_sbi.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > --- a/drivers/perf/riscv_pmu_sbi.c
> > +++ b/drivers/perf/riscv_pmu_sbi.c
> > @@ -1587,6 +1587,7 @@
> >       .probe          =3D pmu_sbi_device_probe,
> >       .driver         =3D {
> >               .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> > +             .suppress_bind_attrs =3D true,
>
> reason for not fixing the legacy driver as well? the
> issue also exists there.

In my opinion, the legacy driver may be cleaned up separately later.

Thanks,
Yunhui

>
> thanks.
