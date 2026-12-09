Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843001;
	b=lPU702olrlLOyFYHiGwx9zCVU7/HP5XGYmzlXizq4Y1A3s6prgYTwF9X2nhG6comF7aX
	 7JP746+xupErIEEYMgwNJ6M2TWwH2LQUK5z8gZ5mUj+BSX2eb4jlmMPqT+q4Ws1UkueTF
	 r+j5yC8bfJfLkGfgzg0i/hmDkA9zjEaYKgwP+WX31AhpGdZYR/BhsfyPhOHhoodsUQiZq
	 eOlFtGxcgQSyQwAm6jKzbkOkHaOegjS6wxr2sgHaCGF8GE8RmLAxzkE/hTsTRrCmLhenq
	 uBj1drFg/cEymmj99emIVU8ptax2BEqSKqJGAGxYMdC+xwXMD3+Mpo0hHca4iX9oF9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=GMd6IgnuIeEx9BT9OEkhWKpbM9AikfZVk97cnEEmRiXocUctpqBWT5S3X3gFJ3BgIzf6
	 /66o/6kSi6zLOZZ5nLdyLICK8UC/vrplbiV1d/M9RBgJwqpjW+1BUy+Q814pQVmuDzTzd
	 H5wCHFZrH8Fx4CMRfDG2p91i6IdPLUseL8SSRjHu5Th4P0Ox+Fr6lnjQKnHdYdGtIPU5u
	 xJ90aLZdZi9S0eKvlWlM8xIBt3L9zlVzGLBWwYpZqNOP6Jl5JvCsmb/vg0GMC+9v1qJp9
	 Bp5pAFXI+RwaaR3bUMFQdVSSgXgrS0cT5Pb9spJwLRb/rOsfnmx/nSwF5wvATq0eZKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A29606A689
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A29606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so181410966b.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=TNTONHzMESFEdxk2yJ4KBVRlEcil3aWyk4yGEksEHaVM+ngJTnZlhptTaN99K9BAVq
         d7a/eB/SAe+1NvPRz+6AInxx7R0zWk1M9rFjFHLr/Mkmc01M6txUVpOfLpr1Xqxg3m73
         nQ3ZQj8pGMsP/4Exk2TsALxZzHgeejSISsleMq7/HrI0D1NxS+vshJxV53oHLFj8Vcp8
         IRHCLbA/ns8YyFb2Bsa6KFKo3ZAfxmwN1QcDOBRtfXjfWcThYmQtKUsLh9ndZe8tBPkP
         k6f7gJGzYVL0P6DaxHxLyfxEBA0m5LbGRt4tjYfYelgBuzkokbi76el8yKsr+eJ2n4gZ
         65Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=VwFhHxM/FfmgL8SRNjmVctARpXr+MPzb9fo9vw5UHkU=;
        b=LrAIlU9dTtaUzzGE+ZKOjiPa3QNCKpnUyCL2uMSY8vLztsjwzpvZSu6E/OiXmbcCm1
         hqCVvoCmyCrPpES799gBSDZWwByL/hWBEWvvQPe6iPL6Eb+8KrndFInxV+SGTzCWkNxU
         4AWoghum9mDFsTGl0+iPnoXeqTR1JOtEmC86xjwKPPAmYUwI3ki33uDnK7YHpAfbWTB3
         nWmAvxZW8D55B6ZpGthzGyAT697XHrGDabvT1EGtx9wcp6et/Z9ppzx0nztOT5J6rniI
         njNjKnW7pVoTxvWLgzirWEg+yYfzwkpG+H+sNepwiJsSYfS0rSmc8X5AYG7DFusoUjyB
         gO9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=jnucY1Z4alEQH4tKT5YNlL6Mbbqm2Qc3MvCBLKmHrYOZeSN1XJgK+9hNfwwVcazyra
         bQDbjxb2/MHe490S1m8gknI+4kyqXugl+BNbM/NoE+2vRBhyuCbszIjm4haAgF6+faqy
         8Jpodg554cfSuSPqndpJQYhbb/4x5+JLFwT62IDDsIsq2+Ufnq0FKojyXRuehVF6iek9
         GwbA/ySd5kvOyxXN8AGrm6DI4eZGf/RUWN4s9Q9VquYCwcMvmy7dW0EzcIB/ClyDjkEZ
         T43sIJV2/mtm+vQHRaFoOC/uj2SNIow40PPW2jlxg50Nwdoiq9mMCZXnq/cZXkKsiiRn
         taiw==
X-Forwarded-Encrypted: i=1; AL+hErGzHVUASUvftNPA2MzQ75Ln2Hv2hGC5DKNV5hO2S5MNi+hSbSg9hujcB/8dAyy2LTabZHaaJME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqqnaJriz5C6z0lP2CC+VOCDstrsxBnCp+b56ko4SHuEOV9nBc
	Tlz57bEuvJwpAuSsmLHtkUklnWS+vVsG9ZA3rw7wBNB+swG9ndfPeGrJtNpXnzoJcLxtrzaDarg
	Li/wVNZmN/yPCpQe+Xm1urByK/wYo5BX4RZxodtOh
X-Gm-Gg: AZFdTZf+S0eoPzWilO3ym3qRmpaL0/Oz3vp+xT7nLuTX0BZ64rXl88jjsJdwmxtDpSt
	msoGZ3GQIUiBd9apoA/YxZP5I9iYCpUMHvzoHEN5snwXO5Nk7LIrA49xmttOXAHU0JEuNJRzYsU
	53DeyAmLKAgVi5tkJxOPJ1S49GO59vxvt7eCQrHc6ATaRCHfPzO/RDpKtzRnWewK17ZgqdMD1+Z
	ndpRABJ6CktNyhzM1hp19ryYx2RTdfWjbx28v/A+PCHBrT5imE65P3BaR8ZIv9eHTr9ILYX5aMg
	x/q3+ghy/58+p65J6ruxMPz9Vs8PNqnOlZYUAqrvK4IkTiGJqYfwhepRSq37oqL8yiNyDj0wZFN
	DFLYyqjFMkzVdl16BAesN6gvJ34dmtFV12bdK3Q7zIehFRqMdzjALcFT6h/0bmL0zAj+B8XlUzG
	ihWFqTvq6+TDY3Jz/kghnGkWnLarXLRAEooy9gm3acO9umcAZSMCF5ux4PpDcmRfZBKV4QerQuz
	maP2tD7WCoGqNXlhWqKWCQh15E7xlg86A==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
