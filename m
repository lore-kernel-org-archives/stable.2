Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632869;
	b=Jc/SQHDc4F+DOhYtSKW3imIvEzTmq7GvPP7bClts5YhEVbWlloT+C7ZjhWCIJs+2aBfu
	 aLeFZyqBJAPcP3CYAlexJjB96JwSNDWPFOA5ltZ3ldOUk5FyTngoU9BYpkp4opoCOxxPf
	 Q2b6S9pxgCQWgoe3V069l/wjF3dAPHhzyN2mbdQ9nMiZRvggwGr+VF3v/n4HI1yS/Esne
	 1mw1Yty8BmAaUlKItayJmSVvxrmfrXCCPF8aAI4X1sDS+ET8PfyJAyOKfPl/x6EUQEE5I
	 CYEcSkqMuSzmKDIrnk0z0FHMz/HsiG0rLN8zQqSfenI0z2mIe56ArFTqAtLhoyBDH9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
	b=G4PMp1FLy3f6g3jDYuXLqJpbEmE+D5xcTDUoV6FUDjYWi90jj2sr3VTV4ZkqAYc4aloU
	 iv8qfxcEStPTBON6RDJKbV/xxB/1fT4V3MBWbyyVYkr4nxRnUb/mZuKFDQOvuIx3GPeiz
	 VpcG8sIiBjXwHgJb8panlnBY44J9I6BwxbeCXcyay6b2A8bqjDkZUm36eqw/z2OubDC1S
	 TRPItun3KnkbDOW60LW+EU0+43AuFJA5tkD2ur3UmZevC2SxNBoToYM4nZHls+L5D0nkG
	 vhqQzxuBzbSXTnc3eKyBm7R8zklp2JmTlfxktJfkxWSGCjIHZ5vqKkZk3DMNR7iJtKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFWE7iDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A92606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFWE7iDd
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so1599056fac.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:27:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632867; cv=none;
        d=google.com; s=arc-20260327;
        b=a5jZMbEjaV5wEBt0F8mt14O3hlYf3oQmcDTrnghRf3jC3iP5qxQb8+oxnnMB8U0V5R
         cZN4VPT1Og7VTh9rkmipFPYPiH+pqZ9iGdfSG9Br9gIXp5kSI/B+dlNYTGZ5Q4i14IzQ
         g2wGnYTH/2mYFojr/9E+aU3TmsHmX5yTJiZIKnpg+crI1oGomzOQNu4Ce8+JfwKi2y7Y
         YxaqktKYV1yvmzIUroNlbb4CopitLoVhGe6oZtem3oQ0L+aXqj7RIfwvlIkEtyazCUh/
         NAjZrw0/XefbjZUID+Hm/dcuHJWAWtoYLARxuxaNBbBVE/w7hA3QkV1ha544wMASFoGy
         xNew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
        fh=NMpuRQULn1wY63wWPyFk1CZfcjyTsvkiyFHbRmiylEM=;
        b=cJ96ydSjJZikoQ1UVYFNm2LMCLJ+RINz59TiYVH9e7HtSoBhuaXAe/N/TwqTcefWi/
         HTjEi2Pmx/s56Y2P8j297FFDkLd41o9VvaN/9TSed2EnjU4BEzlzmW2hpLAW+CSuE5nd
         OI1FGmto0y1qBlKZrYH7HjW2eywUKV8fJrP0pFK6BoGgSP0hycEHs2aWnp4x8/HVPCqH
         dl0rplLHNxys8ff3L9+4WXH2sqELaLNoamcdYNNV7i6oZSeu+EhfovRYy1hSO7gvwwnm
         KnaWGZqBwAfA6lK6lESimfb/w2DEiPpgfTKNQ/peSDod0Z3L40d6zHqmLkdcTiaWnrI6
         CUgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632867; x=1798237667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
        b=UFWE7iDdZ0we509VCy9rSdl7PLIgG6CKqAH3nIC+qVnfp2fMSz45a+3BGLHRNQbMYc
         hFodpoNTcmtiJtRI5gWcu3b6kADLnWCOuCewTAIy5mmifh6ODSTjF1xcNmUmIKclpEhD
         VDtjQaTZ4zxwbTgmJJowMxWIG+YpgGhvYOn8b38COEOOoPe5P9+u+dB81y7X2OQBfYlY
         sCEtcOT0bnqhF0HmkjQR7Csb7asjFYyR/BjYc107jvuMqC4DWWIBgNKsv3LiWgUH+BTJ
         wpyFkM8UcQGZrTdJq69/v80W26lTBdPLOZJu42xV0N7JQY780rNlsAsn1t+pwcSg6l6F
         okhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632867; x=1798237667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CZUw8vX9CSlMEYgNzkcy9EDyCY3ptoBmWkIdHjGka50=;
        b=UAkdZkTEeDzbNduZ+8lzfpRyDwrOiSAfZJT2JXIGX9RdJDrxRr3YKXNJQRy3S5Dmxa
         YIeItYB+E3rGioeraLql5DZLS18CRNMEIZHW0K9Mlyr80ARsxMAwIM14hfkdaSiwwJMd
         ApbK3BJzGIBb2humce9eJEvVCPJ+1nNwd5iVHa6mgKEr//hE4xHVXdjcT3ib2trf3+mo
         0in/ja4fVb16F17eaxv2u4Mhkd8d+kGryiGH/WRhpew+eodB1vN6RG1yxIKU4zPRzo4F
         4BiZayrkfSZJsxJti/mqCruVKYw65aytX7higs36nGtl53VE7tXkV3b+VjSjbQlkEfgA
         34JA==
X-Forwarded-Encrypted: i=1; AL+hErEAr/2LJZFdlyERzuwbSSDw4ZaUDBr6Em6GiQJCO62fn9sxjyMUt4BNNWEr8ojGNj0pILXElFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJMaYRulVp5mlGl17/vN2OlJk2Tf/RjQnUvsy6DysJSSZXSrzQ
	VcToHlEzpRDBkR2dWuu2+GrFkKAK+584Pfe9+vMXr+E8g0WaKwLdpeh4Zb3sqgQVfRzK+SjrJ31
	oq3zBaQUwTkolaHlJOlZW68ncz2DhwEk=
X-Gm-Gg: AZFdTZdaF1xoKLfTpILGP2ypW28h1m2ld86ifpfQaV+GXL2WiCEDW64UyH9FaRaPqln
	B33WgEEzB9n+nqAk9+sSVFd1E5alVaiUOSUrg4kV1wYGjfBS7+pd54uZKjaUZA/9TwUIPNyqDB1
	LlZcpBkE27mYkCnbQwK05mzZEuvTcNQZz+s6xHj0zNOe53MzWIxO09AyCxfSQzXUCvfVpZrnkS1
	QjWZtgPnqYep8/e8rT+x368rNIGgS2ViRjxaSgXg+zto+Bx7664Ye2jVQMMK+pHMXpVJReHhp4q
	BMCi3xCPb0YlhsE7lXrlI3xXRhxLDNPE9Y+IB2Xz/ax120thd4VQ3HY3juImYkUCKMKVj0k/qOp
	3dbb4UlWukI6ApfULgWjTT3w54Ppo4O6IzteXm8QDNaW0UfwmaMFSlDEM26umz0fcKzwXeSiofJ
	0aXufeyMg7ttjC/tWFlgkvG78sKwhy9uHbay9SkNMizqxD6zYpAIb3Uhz/7gz8nROXrSUbGXmbc
	fE=
X-Received: by 2002:a05:6808:4f69:b0:580:426a:63e3 with SMTP id
 5614622812f47-585428f71efmr107118b6e.51.1797632867487; Fri, 18 Dec 2026
 14:27:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
In-Reply-To: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 14:27:35 -0800
X-Gm-Features: Aa3M54og_15OUlFeKvbRZO5YvlgNY-urV1T7CRXLJEFbzogBnXnIfGIO_RugEdQ
Message-ID: <CAGEkeHdc-qioqd1QKKQ4ny-j-GOPCsv-tru8oASgDwTBpN=3xA@mail.gmail.com>
Subject: Re: [PATCH] timekeeping: Validate the offset for auxiliary clocks as timespec64
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Avi Weiss <thnkslprpt@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:38=E2=80=AFAM Thomas Wei=C3=9Fschuh
<thomas.weissschuh@linutronix.de> wrote:
>
> The injected offset comes from userspace as 'struct timespec64'.
> ktime_t can not represent all values that 'struct timespec64' can,
> so timespec64_to_ktime() may produce bogus values for corner cases.
>
> Instead of validating the argument as ktime_t, do the full validation
> on the 'struct timespec64' directly and convert to ktime_t afterwards.
> Use the same logic as the non-auxiliary path.
>
> Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timek=
eeping_inject_offset()")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/lkml/20261209222638.86697-1-dennylin0707@gm=
ail.com/
> Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
> ---
> With this the commit c1b96ba87e3c ("timekeeping: Refresh auxiliary base b=
efore
> offset validation") could be dropped from tip/timers/urgent.
>
> Also supersedes https://lore.kernel.org/lkml/20261209222638.86697-1-denny=
lin0707@gmail.com/
> ---
>  kernel/time/timekeeping.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
>
> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index ad8bae9f1dfb..c41b0530c644 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -1775,21 +1775,22 @@ static int __timekeeping_inject_offset(struct tk_=
data *tkd, const struct timespe
>                 tk_xtime_add(tks, ts);
>                 tk_set_wall_to_mono(tks, timespec64_sub(tks->wall_to_mono=
tonic, *ts));
>         } else {
> -               struct tk_read_base *tkr_mono =3D &tks->tkr_mono;
> -               ktime_t now, offs;
> +               struct timespec64 aux_to_monotonic;
>
> -               tk_update_ktime_data(tks);
> -               /* Get the current time */
> -               now =3D ktime_add_ns(tkr_mono->base, timekeeping_get_ns(t=
kr_mono));
> -               /* Add the relative offset change */
> -               offs =3D ktime_add(tks->offs_aux, timespec64_to_ktime(*ts=
));
> +               /* Make sure the proposed value is valid */
> +               aux_to_monotonic =3D tks->monotonic_to_aux;
> +               aux_to_monotonic.tv_sec *=3D -1;
> +               tmp =3D timespec64_add(tk_xtime(tks), tks->monotonic_to_a=
ux);
> +               tmp =3D timespec64_add(tmp, *ts);
>
> -               /* Prevent that the resulting time becomes negative */
> -               if (ktime_add(now, offs) < 0) {
> +               if (timespec64_compare(&aux_to_monotonic, ts) > 0 ||
> +                   !timespec64_valid_settod(&tmp)) {
>                         timekeeping_restore_shadow(tkd);
>                         return -EINVAL;
>                 }
> -               tk_update_aux_offs(tks, offs);
> +
> +               /* Add the relative offset change */
> +               tk_update_aux_offs(tks, ktime_add(tks->offs_aux, timespec=
64_to_ktime(*ts)));
>         }
>
>         timekeeping_update_from_shadow(tkd, TK_UPDATE_ALL);
>
> ---
> base-commit: c1b96ba87e3caaa701d6dba254e58db7cc3c99be
> change-id: 20261218-timekeeping-aux-inject-offset-a12c2dd182bc
>
> Best regards,
> --
> Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
>
