Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798889589;
	b=Ed7R93uI5i0ag/Bns0+fhvuPKrE9EOUzChnuOK1NZjoNRK756hTYRAENtzWhgQu3MtfE
	 VyNfy0JQqPS+QJU+645J+K95OIEmbFkGLMZjJrEskOi2HcV5uQ3dX0xG62kM7KCM1pv4w
	 T5oOqHhNRzCfsjXVGpvwl81sg72ioUs3QB6Lyb1WkYXSFvKD4owmgBuYYnGPwAOFsbSKB
	 QWFusG/ishz+jvdYmEL4+EJ22COzLa7KG1ri0zNeoftzG63VZri2OhLLO6cg521mR2P9p
	 II3M1/jUe2RSMJf5D046aTPgXpgjJNaqJ6HHa1uclYhGCkIj8sEq/xTmolk3dfKYqXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889589;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
	b=pInTxOOUFuRsNp5ZnFOuRKGahzVNMLpZh8rbydbqYrutfceGm0M4/gct60w4kHj4tRj+
	 6K4/SL/BZMXMmIAve4JQ74qhw9aNiMdMMVAaD/hhEKXJcMg6vsSjNyiUF94dziCCKpfMe
	 FYmZzV5N/NViZgiXJ7u1z0uPw5WfwgOfCEcZvhf6mZnXJG/hKA34gst5EGkS/QPHI8Eoj
	 AJK5HlUaS7NtB0hr+Gw7Xb2CgctmRuXUs2unOSyntITTehQqD0+UBSqJHrxEjXHqEMbXT
	 ZoKX10gDGf2HXNyX5bDt6dXh77f89nybFFUKeL7+121RM95uQR7rpFWJrULYbvoFQjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=StcVEMRN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TonmESXm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D9C606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D9C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=StcVEMRN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TonmESXm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798889587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
	b=StcVEMRN22xBLjcaeyPLUYWFdPslm7vkz0yPpLEBJe6xjVWCGiMu530XZJHBohgv5uOuwd
	0+tykBB2iSlwv6UkEpowWJoIgsul3hSr9i1GId9/hKN8fLIj2MJ0W98q7YSCiTMPFy89rF
	ve+lmx3kXRKX839NSn9DE2/KGUaCCqw=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-IjvW-LXcNfiryxYqZdiZKA-1; Sat, 2 Jan 2027 11:33:06 +0000
X-MC-Unique: IjvW-LXcNfiryxYqZdiZKA-1
X-Mimecast-MFC-AGG-ID: IjvW-LXcNfiryxYqZdiZKA_1798889584
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c5fbfdf41aso1726508e87.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 03:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798889584; cv=none;
        d=google.com; s=arc-20260327;
        b=Hid0qBlmB7dEEaDUwII6EZDC2ZVAouVT1nU5je4Q4e8tRlGz/RKXBcbGoN9xw8xXC1
         jPSTSv8xnBFMi10q2sonWnukQ6ZGCWA9xMGJhAdadvPPxMuW6cXTgvkJdFRTFtgy1pPP
         z3b6zeXv9rSdRZcUVFgcmsBtG7KX7GPIuvsM0hFUgsmOv0vyXBP7igkxIBu///a2LYCx
         wga1a8l8cTorhFV6RSWtSqvz8xDr4k5W5U+6HvO0W7eXfUEZx0GTHDq2gAWMYDqJFNo9
         wP95bDaWvwNMuoEg4rVaGiN4lPh9EALAC18jCocLfv3ipM8Tpap+NzdnlMj4inKipLE7
         GuhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        fh=zLzj3kpTY76y3MopX4AKzbykGoMu/220IvyGie1Egk8=;
        b=FPiTaOrNghNk1xAc3i4QxtIiFGGRfQumxBFaE+WO9Y+N0AlLpUkfXyr1e1RqyJClT3
         li535Cwku6rPvdastW+hAWfSakQCyKLPn5+W7mJpCiIhTCX5ud9iwmL3N3/VvZ6GSUPn
         /tqbICi2zYvfCMrzU1CPEd0rsoHk8tVcoVbighHV5NiC3tbTuW4TMR5Fon273eptpGx7
         IlYlmMKHIUqhHy/i+ZHSRAckSefDKPAqbLzPU7h6oEhqQ/bORn/8j9kWXLjzMpKJ43Uo
         a/lHieCdnVA6xR0c0oNYcIqBMh0mb2v1+vWoDyCmiVr4rkrsQ/9fDJC680Giv7TyYNBU
         y+xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798889584; x=1799494384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        b=TonmESXmtENncvRzvGyZ7OsMG2R56EWEjYVB/Cj8XC9JuYkw2Ubx99myy/iopuyGxL
         V+9XF26xN2DGbQns0L4K7fI4eYDADVK6v0bDmqSONBEvlD8hCkiRTnF9hBKEGIXaTKi0
         RbigDnHhXe3wTwjqrE5PcX5T8bQus5SsioVSAJo09jDsydUINSb/+mU4RTOSGTLdic02
         I+/pcYN0vWx9xguREB6BU0dW4poENGOy4QOQnig2eQmXPb6eqz/wIODhVtXXeB+yNKZ6
         N+abtwzfCoXYWg085JUqqib6QRm2trIdjcCDw67N43dUVNrHxXj6lnb8Go2eES59Fs0f
         h0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889584; x=1799494384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        b=E3OzdBXx1rcQ8FbtxsC/10O9KG0H+wYxXBW8CZbjoDpnOj1yHkBT0nI38X5MrcOdpk
         5drvBuRanKKAc0UAzHe2v+rPG48kKAQBpb+mJC6a36tXrnXV/nYPfSVQQX385cv03Y/S
         SmQtfOFO6gbwz0sHOgPCEGsQabv0EewOA2HwetCfGH4Q5PCRZRP+QiMPGP/ryjMYX33N
         tpi7nz4OJwko9JY5tYEN9Ixa0LhmD8R095Eb5Sg3pciez2d/HpdEpQKlDqP1juWI1HMi
         wtJtOWyRB9KH3bGfC7re7CPy2YgGiB9JNiKYsm8/XtRM3FMRpr5J/W26n1F+V7bdh41V
         u0hQ==
X-Forwarded-Encrypted: i=1; AL+hErEtPI0rcRTTsTBXw1iWYKVUEYn3ErfX0eJmMO0+8CDwW1qBRG57rZ1Ft8MYPQaBq/qdX8AmsBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZc18AGz632TuUZ+Ac+A1YSr066hpnfOhTPsv6TwNaknYfEiSR
	Nt/UCj+tLJq1kccp9gWlkJVai+ui4XOe5LTRc8HRPg0kzGuhJpwl3p/ccrxQq6bDUcaY5NVN+FU
	QD0yUqBJ8BXmlcRlrzN6+wQufdu4WfMn+5yErrQNaFiQLkEIEeBDoAdjIa0E+atCflQG9YsLUmy
	iPkZxWekPEx9oixk0N0Uih9YCMCH0kbnD5
X-Gm-Gg: AZFdTZd8bwzObm2k1JpatHF8Bvjs74INRtdpqAvEARKx27PU3IxnVGxdUieakIs/Yq7
	QwRBeqJBw2ivAt/21aPKjWhQHGL53u1Ia38d4CdKkbFNvvS9BITAdnXD/LzyA523U0ADFIISPC+
	N0baIPtk8FSNPW/ZE5Tq1m3oKt8ZOT4IgqrCC5Ml5l6ZUA4zriGAMVD6MAXug7+wovbqmtdga5D
	Q1X3YuotQdz8fhU8M2Jd9JWd1RCXlNry8Vnbmc5cvUeMQ0aVCuOzA73wG+IhtIHstmEr0t7oqVW
	UOfnCkRySpwz2WUj
X-Received: by 2002:a05:6512:684:b0:5c7:801d:8ff0 with SMTP id 2adb3069b0e04-5c7801d90dfmr883056e87.1.1798889584385;
        Sat, 02 Jan 2027 03:33:04 -0800 (PST)
X-Received: by 2002:a05:6512:684:b0:5c7:801d:8ff0 with SMTP id
 2adb3069b0e04-5c7801d90dfmr883050e87.1.1798889583990; Sat, 02 Jan 2027
 03:33:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230142205.647388-1-xyangxi5@gmail.com>
In-Reply-To: <20261230142205.647388-1-xyangxi5@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 12:32:52 +0100
X-Gm-Features: Aa3M54r2jC01vKR2EjV2pDF7IgkJVIeO74RjPK3lkRSrh65o4pf2nNU9M3q9V5o
Message-ID: <CAHc6FU7s81NLpQLjGdPX-evkyjkithQxzHo4Sc9FG4gvKccxjg@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix invalid private_data access in glockfd
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 15:22, Yangxi Xiang <xyangxi5@gmail.com> wrote:
> gfs2_glockfd_next_file() matches any open file on the GFS2 superblock,
> including O_PATH files, FIFOs, and device nodes. For those files,
> file->private_data is NULL or does not point to a struct gfs2_file,
> which can cause an oops in gfs2_glockfd_seq_show_flock():
>
>   BUG: KASAN: null-ptr-deref in gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
>   Read of size 8 at addr 0000000000000098 by task repro/73
>   Call Trace:
>    <TASK>
>    dump_stack_lvl+0x66/0xa0
>    kasan_report+0xe4/0x120
>    gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
>    seq_read_iter+0x29d/0x790
>    seq_read+0x20a/0x280
>    full_proxy_read+0x9e/0xd0
>    vfs_read+0x141/0x570
>    ksys_read+0xd2/0x170
>    do_syscall_64+0x10b/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>
> Check file->f_op before accessing file->private_data in
> gfs2_glockfd_seq_show_flock().
>
> Fixes: 56535dc695f8 ("gfs2: Add flocks to glockfd debugfs file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  fs/gfs2/glock.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> index d22a088..eb44110 100644
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -2584,10 +2584,17 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
>  static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
>                                         struct gfs2_glockfd_iter *i)
>  {
> -       struct gfs2_file *fp = i->file->private_data;
> -       struct gfs2_holder *fl_gh = &fp->f_fl_gh;
> +       struct gfs2_file *fp;
> +       struct gfs2_holder *fl_gh;
>         struct lm_lockname gl_name = { .ln_type = LM_TYPE_RESERVED };
>
> +       if (i->file->f_op != &gfs2_file_fops &&
> +           i->file->f_op != &gfs2_dir_fops)
> +               return;
> +
> +       fp = i->file->private_data;
> +       fl_gh = &fp->f_fl_gh;
> +
>         if (!READ_ONCE(fl_gh->gh_gl))
>                 return;
>
> --
> 2.34.1
>

Applied, thanks.

Andreas
