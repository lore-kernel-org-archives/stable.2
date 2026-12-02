Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170158;
	b=QQ0HuLYl71NXbaQ9e6zN5CAECvhP3VECSC1So8HjSxLTai+D398UKUTYUt6qTRcArMA2
	 KvfqcfGZfCzDKAiz7EiytQ28gF4o9MlXi4DbriyengqP+u4MCQ6CNdY5tgM/9AFbQUcgK
	 eV3p+VHbdU/kntBzDmnaaocI3Wx4YVhZYHhPpWQDXFyFffpek55m/WLzZe2XyOIhvGBfo
	 IbbrLL6U0eU3z9GqThlz2uovrvNV+OdaWr4+ZmPARVpOgZBHJgO0b8RfRjA8Fl4ynp9/d
	 lqMAbF3UYhH+ftbfUOyok2TI43onG1uG2uGYGqQxOerxOxb4EtysS9DsydBrH0U0wlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=jLtRG+a48pQro2InDD/ZnwI9Zm6SK3xfzVwk8tCbSgSYRFUmpVysJUutFVbbaBvXxNnA
	 7y0lc4ecWF58e548sSXz08s/Tf+uoEnjChmtH7ULFDJhbgrxAWSSVwPybNm3j6GcvKx92
	 4HTFOQ2S006Q0+Ve+0wkuBDtCsuU4BA20tzZhJkcSZ7UXmE/kmSkGfmlWg4OXjGdOyPvU
	 ndo/MBPsdGLUQ93D1F/rHKQ68rAe5NvpqMmaSujO8z3G+7FBlQ5AQrVqdZjjmPCTCMJFv
	 sL0Zcso3X3GYCifH139O6GN0+I1Z7yY6Hi8+F3DRzF67aUVQr1df6Fjj1sGAdZGLyjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F19606A320
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F19606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso6041461a91.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=TqjruLburH/g89/TWyadJXGvCiIXtUb3pXWSkN4ry9linJ8NA5Y6dfu0de1JiF87ry
         lnddMmSkdyx4/HXduymLeZxW5o7kZuP9xU0m8zvV6YEYUVb0K/5UVt94iJeAF9VTZwQP
         KKoRlSt13BbIDJxWW6O3GuVRUn1NfAWqEiWg8w2chhthEnN1KV3ICJI7HkLIbSgtKuGB
         RTRMsQ9QgEh0vEy3hFZkFF+BHBRkEm0arPcYEa3Geo1b2Co2tgp913weyWJZwgFAbr1A
         zTh0yt3+IhjXzxC0Lz98XdfydYxvkvF1wklaQiv4rUkE8DIw2uDQL1i7oUcg6yeDYST5
         WvIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=OUDqba4y3ccrzER4JuheJgLcuWVRolSf+wnO1LLHB4I=;
        b=SaYaVQOwJSV/G3VSZB4XzajUhEPXCPtlyIkjhMhVUEPVWU4y73pU6U1RURgJtf+/YY
         7EOzWCwUM/CZF3s9JZiiZ5I+yXDdSBK5tXKIvOeFy7CYahiYP3cpP0zOph0Is30s0UqE
         uQY6ODrZxq7Oc4mgwc5FofDLsRzLcDd75sAvO/zPJ97Ksm1BTUl08b0BXWfOhHyVRw0i
         taAx6pbrxK1fY2w+0RuwhqN+TcmTXSEOQ674djPfZOhmSWx9BWT6LQQsyOWsikOkBUJR
         +HSPbn+B7Mktq9hldoFQPjnfEPYcqju4GOK4p6mpyR/M1j1q7fV+YHcWElCf45K7XXy8
         1tLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=APMG7U5ttnU1ETjmeXf5nQpYW4dhpbwXi1hqYuiR/Su1c7RqVr4cjxGUiTjvJJWSQ8
         UxlsDuHB3CwwWf0clAgHqnyx1gFgEfwCEFdbXxaieehuU9kRva+mWg9baVMLyvnr4x4q
         rCul4Z35jc9SScWtVHdAzRUjpqe4AoJDFhLet/4hNrWqYQqNQKGLXjd/gmhEpbEzJgyP
         mzCV+tofcgrlqnqIxXdTFmMVPec3mhlyqhvWBKH357CGDCp4jI0qOD90yokLVScD32Km
         WZLgOJRnP6KjBoFeVptZRm6PidfJoi8AKZFMBRKwXnpyN4MMFkurkoewYZcgZX66dEcU
         WEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=tW7kWWaq/dIpUVScdyONufPGZfNmBs5/qikYP9fcerq2XfAFJCjpdpFnLxrKZuvjfG
         jkdQOZVzB0w47sAoRrG6Lop/cWboH32oXf41QQcQrLSyJdfYW8G5q4DsrEJooLIvA31m
         FJc2w12qLfQKPFyxn3Un5GrLaqL0yvVzfFGB6p0FbGbVoube80Pk2TK/ExqvlgWIUQCz
         Ey6Cndo7qExxGuu38DJYMCdL59F0JuBAZnPh8HfmzWlkUY7ZdAKcKO+cEmWtS+nHqkQy
         v4SWhFf0apNM0u1pOIUwlrBUtsI3g+GnAX+ez5ejUCG7xFad/TYAgARWgssfv2FgaYc3
         IVZQ==
X-Forwarded-Encrypted: i=1; AL+hErHqR9eG4JWgPsWQ13NnxFfMN7hcsI+0hw3HsABWIcu1tur445/E+SulyVJiErukuQcS3pPV6Rg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wxDaAmLhV3LqXLNjOM+Fiyh1z9+e4x963wnzSmsnhy0U6VJ+b
	adpHY3U8I2c5+o3OMNFjfYC3edMg49PrGesv6xUlZH1AoFVfvCdbjXlRQkrnr5X7Whwdp+7ziK7
	9fOB9tx+aFwK2TD39KjaYP/oHRsGC0JXPBjQmrvV2
X-Gm-Gg: AZFdTZf5Tr8t4E1jfiZks20QX8x84Z5zs8wuIcKI0Wi/pc5gkzy3n171JRQgLQ4ecgV
	i/AyEFA00a6Tx3px97IkmqoSQZOaTtBwM8UC7nODVq1Q5VYmvkVWf8urIzki/OsT5Am2Ygpe751
	4+Blx4SgEFLCgCK8+aig4eVr131D1pc50b7s9hzFR2KfkjZHCO1nkmeELHJ0Dz4zQ5NTU6kjuc4
	B4fxysIwJK2UClFIpSWTgOu+YNnvIh7NJH/ouf/fYZjWg7Q/+uxiruU+jyux3lHOZUIKV+EdBkG
	jxotGY68VYyqKh8woDCc/F3qND4mNKm1YaTOWUvO+7r604QnHSpWW2ctTeCL9tLoM2tQdPWCoFr
	0lzhJ9OUrBb4oxjBkELDJDViAG1sixzjmTVmd+o+zw7zxZ2syrgmCLwBfOsa/oAYbSWEVhVR5Zo
	NSPxv590kEMvbA0A==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com
