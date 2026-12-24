Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135873;
	b=0+4+DyhTt0wqvYu5z23Zx1glel55lnLyx/ULfg0XNklPIAu3TzW6FUXpsErPxbADWt2J
	 e+CkEQYUTmnLXBSenLijaOePbFhOn2Iw78KSfBOk+eGUX32GAdSZdIAin+G9oZ22CO+Mg
	 mfVRWiyIU2mtKAA7DbIRVHYnQTarE8XFwua+55JBPjgN1EzurTP0tJxTp7vgvrLFD/AN+
	 yuUWCNcpWHC0V6kTKj9lbxRe+91Lrupyear6ZEu+S3xRqSVtGX/Xx3cYL5eYrNp3sYD6O
	 O9ChVheN0WunrvZMOXiVGRAlV+J7XSIRd/3cRYr8Y3fp9cOJ71guOXLqpMpJJt5j9xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
	b=JoJ4LUqHza0pbOU2jNJzcnqZjHnL64nPsCknS51eUx2hljK2+YfSa7KboBE5XVY91ZBb
	 /wjppJoBnXzhZcDzHM2TSC8jaPbJ31Yxch7xsLRanLmQMaqdmboZoWqXRGc9PeA+efngR
	 zmAsj1OH67soKRrBtLBYLrYBRWom046m689kxvcSElizuVSbA9i9PyOoiIV6hM9fRni8m
	 UUMoh8k0xOAPB4gdm0OZdXe30qPd/ge3lpAtaVE8o4SUgHRp5WKSZGlNfYXQ9NqcXpB/c
	 r+ztvj+4I8HCWdny55iMHJZt+E1oo/TOWneDednkxx00WKSPPjgH543YkW85pgx0O7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4870606A322
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4870606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b92f9a2d8dso12798337b3.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135872; cv=none;
        d=google.com; s=arc-20260327;
        b=CXzN8fAyQVkEYsB7mM/mrautk8CSwxVADh9iKxB50Y6xvEqufMo0+deHIkcANtaHxn
         zPy3MqSKdwSVZ5ODF38uJ9mYWykqJ6EXTuQvEn8JirIEpiadD+PgqdyCPFGom6EFbHrA
         NqhupUA++UtB2ekX5l1tJuRUiPJ1X5abKr1AkkfSiflSlNn+pb/KIfJLx2U/uJ565uWx
         2qq89LB9cRve76ISSOXqAPqX3t62F1NSmhAW2dAYKvh4XHvmu7qhTcQog9Zcb7GK4Rop
         MSR9DgVpXIQvfY+unBldB8o6mVf8TyQBoS6yIBLZ38dcvVdxm47yHy9lRmw5HevkXmY7
         sYcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        fh=HM/tHllqhJKugrE+vXTTAKt1BvLqNRyvjlrpmaottVU=;
        b=E8R784gv98J7aX8AW5SguNDY2THlnWewk0l45T/EvvufHN9bpsWYGIPn4Ual5Wcfc+
         CnlFmpSOuWgQ3PEAugwI4Tnb/isn42iplxuYs9lWiNTQdJw1zHCCOuGr4XbwC2hh3aGQ
         oeEYAkKN3csQlrQK1pAyQjq2Kyc2NYt0l3MRy+qQhcHwNJoyS5UEBvSANIs+dqSdw/8x
         4APu34Lrc6bGn2MGNDSL4F77G7YZ6PsiA6nMhi0ISLgdzqKI9lf4XsU1E9Euf+oq65Ut
         XLUd+JwpAragSXfYfwK0FjvAUYKIOgfVxaVYQiCcp/qX0DMtXTqwHNgI+Q8qV1rzB1lp
         E1yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135872; x=1798740672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=iL7nv848tueVXtia8tjMAJmSYGP4hgAN/HwTVUa95Q663L4Ber/ph6fecsneuxiM3Z
         OtXWEEUOMTFcOwMkpU7sN350in98CuQQb0nv66TgKbKfTTneTPac1bCIzIc1Tz5uIOAh
         m3Qys/vaBXBIc6UQUVbNBMStbQ0eV+FexANd2/bl6B/bjecin8nkH5gYLyPxvFtNe8bA
         rY4gosiqxXDaUIMqu/aYu2QzEAZuVYd6mkI3lrGIP1qK3AHZqHhWmJJ7DEk6gTpr3whK
         PQYwo2HYjL5grb/9zd71/qNRw7f9YvSl9vzGM+okuN+wOC+zhWNO9evzIFS1aTEWSohU
         nA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135872; x=1798740672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=apspUENL/ysuGuZFrapcgnxZXc+IjEExfQuGkqRRi3lpOTjxmBJxEsnnGTEtPSlRaY
         pw50LYVM+YXtB13x1tw6hIxk7koqe+UgBlZr5jgbGR2v5c5EFfY8Ykh8cSaTCdBWGsWu
         HRwqAFcf5572owjGsYvVE+cK6DhWeybLeHVCQFZRUbbJ4b0remERH3rPYPno9EXdNoz8
         HNnUC9yDX6J1LJIb7YA3HGq4iBKZwbTXjZZ0wrOmY8fKuJJSWblakkQPyXVf33k8Urkl
         zbU8yGddKok55Lqk66iOyjxAd6Y7gDeVm3YPelhYTZmeOGbMS6hNZmwc92loMry7JOwq
         y+5w==
X-Forwarded-Encrypted: i=1; AL+hErHPVlRhx2QuUQEqo7yrd8h9UzAKldOYnv91re6XFH7MK5qEKQSXd4HR+0Mh3GkB9jh4wdufmzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5pdvwjEZXTqQklPdUbpI8kwGbQjz70ZH7/6J+ol3ROl5gbCDs
	Pj1pZzY/vleIzxtcwLJ+OjE2/iZi+IH4RgdIB9WhUQkzcmRtwurV6X8KavGeRFtUY8YBZgiuj4b
	stjgMSg3bxiTo+wQ7eZgv3QwcvF/CTXY=
X-Gm-Gg: AZFdTZe7Xjl8+v3tRyeKDne8K53CsrGMREN0uY+fhkkixHJ8hPidOIfmHvkdYNYK8oz
	bXyamMKrP1A3dSqIA7zWvLoSBptmJPaxGnoY+1VgvKq1gsTQxaOo+sPEb2QimAfb07R3ZwUA6J2
	Hz/Sy9JrHPU0E6fJqYnxq2WUxuAK6S6KkICq6DQP/KE8qaB5iO2CToAIrINXMQ2tCc5tClDCW9w
	pvp8Pjt/dhc1g8cU+DbblUQOwaXJhG2XzqrvmTEvENNEM/her70fBRuWijI7UXFWT14CuQY7U59
	TlUVMzhIG2m5RyKHJpvuZTGCIuOlq4lG+iV2Deq/yaQBKg29V0Fgv52GDtsJ5BFyy56tegNMHao
	9M6/tPnsU5Q5kpCmgzbn9mB0RouMku7elPu6LpU2jnw9ZFVoR1mmn/eRl3uB17LjU0vUSVIKnjm
	sMq796eeOq4Qi7DT0=
X-Received: by 2002:a05:690c:3349:b0:8b9:cc9:eb1f with SMTP id
 00721157ae682-8b911a7829dmr37110537b3.28.1798135871788; Thu, 24 Dec 2026
 10:11:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190050.2063989-2-bestswngs@gmail.com> <20261224053439.95347-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261224053439.95347-1-mjambigi@linux.ibm.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 10:10:35 -0800
X-Gm-Features: Aa3M54p22imoVNrOfbQUwTkMzv2Zev3m3ym1PmusVRAE_-onK00YXBYJ2lbnR9w
Message-ID: <CANgPUi3y2Y2wGyhdNnYu0rSTF7z1KL6t3T-jvLmgeVBotgV0YQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, 
	Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
	Wen Gu <guwen@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:34=E2=80=AFPM Mahanta Jambigi <mjambigi@linux.ibm=
.com> wrote:
>
> On Wed, Dec 23, 2026 at 11:00:51 -0800, Weiming Shi wrote:
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df321..499a2473b79b 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
> > +             smc_cdc_msg_recv_action(smc, cdc);
> >       bh_unlock_sock(&smc->sk);
> >       sock_put(&smc->sk); /* no free sk in softirq-context */
> >  }
>
> This closes the reported rmb_desc UAF, but the failover_validation path
> still bypasses the new guard. smc_cdc_rx_handler() calls
> smc_cdc_msg_validate() directly for those messages, and that function can
> queue abort_work without checking conn->freed.
>
> In the close path, smc_conn_free() holds lock_sock() and calls
> cancel_work_sync(&conn->abort_work). If smc_cdc_msg_validate() queues the
> work before the cancel, the work can be cancelled without running, leakin=
g
> the sock_hold() taken in smc_cdc_msg_validate(). If it is already running=
,
> smc_conn_abort_work() blocks on lock_sock() and cancel_work_sync() waits
> for it, which deadlocks.
>
> Can you cover this path too, or clarify that it is out of scope?

It's out of scope here, since checking conn->freed there still wouldn't
avoid the abort_work deadlock. I'll clarify the scope in v3.

>
> > Reported-by: Xiang Mei <xmei5@asu.edu>
>
> Please add a Closes: or Link: tag with the report URL here.

Sorry, there is no public URL.

Thanks,
Weiming Shi
