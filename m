Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116835;
	b=xSVZAeZ5xEX5471OZ1ww68hUPWocWggw41LJOQkr20+wr0GQK9hg50JvUv7FA+aJLUAX
	 T7Bk6dArj+Tn/cqcm+YQhwwZYn42iVYRMlxg28n8dZxXu4ciCMNfbBrS8WT27ERPePbi2
	 m0TKx0P1RbkhmpeFsgeOtKzteuHBPkUO2VgYGQMRG78VqriXeCUCgJTprQBoqNEm5AX9Y
	 WSpviBfwZhywtm3Dv7L47V2jisTZbn/vZyZMVQAm4UaXAQ6BzdIQ8WopChczI/7lTd2M5
	 3wU+QOq09yQQanDbChWY3Y/iOd7S9M6V1iiiy7eADfogHpqruSKY7DzTrsr/oMqBgOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116835;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
	b=GkR5zouWidub9LKinG+u74VZXvMNwPForIC87+5x12iPYHapMTka2hIQceltEjUd4gEy
	 u/yIVwh1gPe9eKb4SDcu7sM5N7UQd+wBdbAMV9d1sYMA5PLaoy4gK4p4NDFNHw4/RJroB
	 5QylH+os92W9ll9zHc8yTN4GT8zw4PbGZPXiwON2i2XpyjudSQO9WND/JP0FttIRcUJrX
	 bWnm51vSOLiZWEzoeE1JhV8oYeYeYT/hcM4GEJ0cEEcPL/a4rNtzcpomh+4kyR8BrkHl6
	 wlpxyPN7AaU/dDURx3vN6MfoCJ6usymPkdGQxK0/Su98Ftd7Ii7GgALGwOjcxH0eicg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IQ2TGCDK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q1DuavnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F43C606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F43C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IQ2TGCDK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q1DuavnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796116834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
	b=IQ2TGCDKJGVnmP/1kmncgz6YI3OJNKPpPlngd1MGIit4nJ6wxUPyOsTBHwEWCwWr7SmYv9
	oTVUVBtf/+4VfsRfNJx1Q1Xx2/9u51i19ZdQf1zZjTL8qysZMSQF6w/kleuG2ugFbq6HzD
	9T399S9Ec4QkX/yHe7L6d+WT4YSByso=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-374-kz2nzOweMkyyBYc-XeNIkQ-1; Tue, 1 Dec 2026 09:20:32 +0000
X-MC-Unique: kz2nzOweMkyyBYc-XeNIkQ-1
X-Mimecast-MFC-AGG-ID: kz2nzOweMkyyBYc-XeNIkQ_1796116831
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3adf2609b2eso6069231fa.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:20:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116831; cv=none;
        d=google.com; s=arc-20260327;
        b=CQixHng030PejC4YGsFUZ35O+/XiFOT9DUXx9WcqpeVG8Vu7W5G/sydwheKFXGtUyL
         BZmRjubYniPpQ7CIqd93FtpAWCkiHanyRmKyn4ZCMBtMt5M/PUxU0a1+mc5AUCZ7ipXX
         hiXLz/dGksmYsDbH76J0h5nkbH0woaJC+L8F41iR3F64q0chvKla+DfPPH7cYE8N09B1
         EhKb/rIlYrFMeJ+bO0qVLXFuVtTTBUOwHj76X3dQHlGcIiL52gKq8O3AAqEyRJDqBWae
         H1RfIyAq9kNgu9qia5jZlFkqKs5prE6K8qNMCShyxlVzkR7a5QSqAzrRfPk+oGOdI94S
         t7mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        fh=/97+vaKUxnwyima16lAlgA/3eq/ss6Zvwz+PDDxSnIY=;
        b=UKK/qx2SUj++HSjzVsVvYG/i2bWQWJrAdU+xyhXHWp5pA6s0NHB7szeleUp17PQ9Pr
         MqUw7dCjMAI8L32gdcReXC5tu70FqUFGd5POAwpCS2SddmBcYfzZDyTd4vxyLipDfXCx
         gDOjJTD7uTszqKxwjpnrYKgriea7O8RushdoUMTb+bqTQ3GejXtCm28p48S5uJhlp3hT
         mLV1kLCnW0i+aoaSBeS92fLaJLcaSZKk3xXAb4mcgjxYYc1KwbIOLe1y07gmQthLrR+q
         A/kKOzUhyNa7R6QEjx7c1kUOtIuXrnb6ozQWiimMDbYJapdE3JRJBqys2vBEkoiTbbon
         lAUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796116831; x=1796721631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        b=q1DuavnX2GqtuSrcTttCeKG+y5Hw1U2vzf7V1UTS7w0n6jSclcMh4jjmwlvEEeuYj+
         k52GL5sstW4lSOCIG8LfQdBOrT1M9LLeu1smC3AAtI47TJXEMgOUP4FYsiucdlCCHZe5
         fLctdUpctmiezsKcRcSaO+KYyTOm4HrOQCYTFo9izAP0FkHXyL4YyjsmGjtyXORnpomI
         Ukkq2q5WFt9ZtY51D5Edo8HXkg06lkYEGadozG7gl8+NJVnIRttsPV4PqLsFrJr5+H4X
         oq9+ETSSBt1lkpYLG9Tp5j2ZA/28ESpYl9Mu++36KCH9fd31T5tqTZ/aD7HELcYwNfEk
         TBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116831; x=1796721631;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        b=mM2o/wwQzLQ6zr8fSTaZrMj4WTXdqYyD/794wYenCADGimv9wKwD1or/QPKFSCHJzJ
         rU8350PHtivVT5Nd0dkAbkZABduaL2aX692taG7rjF/ANMbkegPdOClDAABrXJ8jvMyw
         MZR5E6DGCISgt/uY/fEenMGSe5rfZz0qfgq/lgiW3QORnkJxsfErel4sRvoZH0kAEgfS
         2y8E18nLU6eHi3mmHAmqXEn/yCNHPWMOPYssiUSLSht3kb4Si966zkdo0zW1Zbtx4qKH
         wD99nf7zcozHMBk1TninNZxP1fVR1jQ9fyc9yaZukjGoyaA3Dc8tmDbNx0sHok+qgucl
         umUw==
X-Forwarded-Encrypted: i=1; AL+hErEAZxR28vBxS1MfA8t3vAozqDRtrW8a3GJjt8MF57/tNCd5OBM4m2nAamRoiu16M08RbPGO8vg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8k+KwUnbDpjLU0CHvKMieF7qPYhG6Cnlf4stT17WwMeGtOf53
	mYZ85bHp+5cBQg2RLjh00Utui4+qlHG0U+yrTqswDEoknqiBppyIZjiwJVDQCcXlo4RYY51zBt6
	D3ttw6LrJ1WmjXa551PCNnXvjyf+xKgj4r+nNxDS2y+qgyvIZEL1R1SdTTYdyO/lA2+kQJBQifE
	5SMFDtHTuml8CCWRGKvBIhFEnmC7PT6zt6
X-Gm-Gg: AZFdTZeik11AAhYXrnEX5pGl4OHGxs6qM2954dA3ZOgZ7uqhHJFRBPtesPVlbibirhg
	XzR6Qpi60FZ1OrO0INggEXIjan+ZEdVThAMB3Qbm/o56wZawBKa0+8pgigScoi75YuDwKVivUnS
	+sewjOKc+fk2SBQw+Ez7g4oXb5GdjMkJ3KWwkRCJ5neEwDZ60SY3d9PpXg
X-Received: by 2002:a05:651c:a110:20b0:3ae:1073:570 with SMTP id 38308e7fff4ca-3ae7f7cdcf9mr78694381fa.0.1796116830738;
        Tue, 01 Dec 2026 01:20:30 -0800 (PST)
X-Received: by 2002:a05:651c:a110:20b0:3ae:1073:570 with SMTP id
 38308e7fff4ca-3ae7f7cdcf9mr78694201fa.0.1796116830307; Tue, 01 Dec 2026
 01:20:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261015113738.435986-1-juhee.kang@redhat.com>
 <a626dba9-6aa2-4cf9-883d-8c6f94770d6c@oss.nxp.com> <CANBgpCxKYVExEgpS-8PqWqHvXV1nkF+1CzekQKnHGsTJCq7WKA@mail.gmail.com>
In-Reply-To: <CANBgpCxKYVExEgpS-8PqWqHvXV1nkF+1CzekQKnHGsTJCq7WKA@mail.gmail.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Tue, 1 Dec 2026 10:20:18 +0100
X-Gm-Features: Aa3M54rh7QVbbNwyPhvnnZAR8gDPHmX3gYTsK0Su87a706M2wK5hPsVdH473_Jc
Message-ID: <CALE0LRtFNdL=4rvRUU7sMFJQw-9bSUtBH_T2yZdGwTY2p7MDFQ@mail.gmail.com>
Subject: Re: [PATCH v2] clocksource/drivers/nxp-stm: Register sched_clock once
To: Juhee Kang <juhee.kang@redhat.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	NXP S32 Linux Team <s32@nxp.com>, Dustin Black <dblack@redhat.com>, stable@vger.kernel.org, 
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Nov 11, 2026 at 3:20=E2=80=AFPM Juhee Kang <juhee.kang@redhat.com> =
wrote:
>
> Hi Daniel,
>
> Just following up on this v2. Ghennadi reviewed and tested the patch.
> Could you take a look when you have a chance and let me know
> if anything else is needed?
>

I tested this patch on an S32G board and confirmed that it
successfully resolves the timestamp jump issue.

Tested-by: Enric Balletbo i Serra <eballetbo@kernel.org>

Best regards,
  Enric

> Thanks.
>
> On Thu, Oct 15, 2026 at 8:40=E2=80=AFPM Ghennadi Procopciuc
> <ghennadi.procopciuc@oss.nxp.com> wrote:
> >
> > On 10/15/2026 2:37 PM, Juhee Kang wrote:
> > > [You don't often get email from juhee.kang@redhat.com. Learn why this=
 is important at https://aka.ms/LearnAboutSenderIdentification ]
> > >
> > > Each probe updates stm_sched_clock before calling sched_clock_registe=
r()
> > > again. The call then subtracts the counter value saved during the
> > > previous registration from the new STM's counter. If the new counter =
is
> > > smaller, the subtraction wraps and the timestamp jumps forward.
> > > (e.g. from 0.4 to 32.9 seconds below)
> > >
> > >   [    0.403653] sched_clock: 32 bits at 132MHz, resolution 7ns, wrap=
s every 16243448316ns
> > >   [    0.404056] clocksource: timer@40120000: mask: 0xffffffff max_cy=
cles: 0xffffffff, max_idle_ns: 14456668980 ns
> > >   [   32.890509] sched_clock: 32 bits at 132MHz, resolution 7ns, wrap=
s every 16243448316ns
> > >   [   32.890882] clocksource: timer@40124000: mask: 0xffffffff max_cy=
cles: 0xffffffff, max_idle_ns: 14456668980 ns
> > >
> > > To fix this, register sched_clock once at the end of the first
> > > successful probe. Clocksource and per-CPU clockevent registration
> > > remain unchanged.
> > >
> > > Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System T=
imer Module for the s32gx platforms")
> > > Reported-by: Dustin Black <dblack@redhat.com>
> > > Signed-off-by: Juhee Kang <juhee.kang@redhat.com>
> > > Reviewed-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> > > ---
> > > Changes in v2:
> > >   - add the comment
> > > ---
> > >  drivers/clocksource/timer-nxp-stm.c | 13 +++++++++----
> > >  1 file changed, 9 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksourc=
e/timer-nxp-stm.c
> > > index 6fe098a4a33f..23b2d44e4b78 100644
> > > --- a/drivers/clocksource/timer-nxp-stm.c
> > > +++ b/drivers/clocksource/timer-nxp-stm.c
> > > @@ -211,10 +211,6 @@ static int nxp_stm_clocksource_init(struct devic=
e *dev, struct stm_timer *stm_ti
> > >         if (ret)
> > >                 return ret;
> > >
> > > -       stm_sched_clock =3D stm_timer;
> > > -
> > > -       sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer-=
>rate);
> > > -
> > >         dev_dbg(dev, "Registered clocksource %s\n", name);
> > >
> > >         return 0;
> > > @@ -473,6 +469,15 @@ static int nxp_stm_timer_probe(struct platform_d=
evice *pdev)
> > >                         return ret;
> > >         }
> > >
> > > +       /*
> > > +        * STM counters run independently at the same rate. Use the f=
irst
> > > +        * probed instance for sched_clock to avoid timestamp jumps.
> > > +        */
> > > +       if (!stm_sched_clock) {
> > > +               stm_sched_clock =3D stm_timer;
> > > +               sched_clock_register(nxp_stm_read_sched_clock, 32, st=
m_timer->rate);
> > > +       }
> > > +
> > >         return 0;
> > >  }
> > >
> > > --
> > > 2.55.0
> >
> > Thank you for addressing this issue!
> >
> > Tested-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> >
> > --
> > Regards,
> > Ghennadi
> >
>
>
