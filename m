Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063621;
	b=SkZMGZOCCGHywFcFUbiSSEulMP8r5t2x2YQPnxUpJXXTrN7SiUgZOUtDEqtwWIskKn+j
	 E5KqAEhGM/dADyRiKOGPMdD9uHSmX47mwihCh/Vt6sR7W0qUJ/qFskEA/MCvHT9zu5gse
	 NaJuRjF0CxjZVEmVRlpjHEVnGdDf3TmqJpcfJVOS9gU/ZrFTrf4cDvFTubMgu0EYn3dHH
	 kCcpK2Bo1yAgqpIWpYb0gakUpDN+jbEyWxgKMSfABVPUz+MEVqfjmHULVPShHFeCsDk+o
	 oWW96LHc/ty/116t9jOOouN7zqIpaTgDyuu8TgIlYfP8gpTjjFVNzkUaCwyjyTIQwVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
	b=GvMR4mWewauSgYdketyQE2arja6XkG3kBXJdwLG63SfkAH/WHCBSORWRyO831bU28e9F
	 TsaG4zz620XeQC1toyoUtzmtGVJxEixCsg4T6aMEDqL47zn+RU3sxk7S7UXboSj9Ld4vo
	 QTmf/T4KwlmUbuWpWosG7hSiSpBrETuOB2mACbDIqU/5EtCDwD4jAlaeghLjJBuhQyzYl
	 h19z7qeq2oqVsJX7lWKIua7R0Q0thCzdjcxi/no19nX/X10VjtGJ//Hs9bD/vGt4JfRrQ
	 38lSBmwM+iYKupKl/FqRZTYPC4ZYFiMon8rO9JTLpGKc+6wQeWMY5BKdr6ozt7WUNhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=QZXJIi3H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86656606A33C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86656606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=QZXJIi3H
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ccca948203aso7311982a12.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796063620; cv=none;
        d=google.com; s=arc-20260327;
        b=kXVo6Bipzop7p+u8I70TdSbdQIIh8bv+hEu3t7zRgACTuvha32peo8AJ0Cq3/gO+pl
         DDB5AXa7XZXxMreyj60CA0yA/QE0yT9f0jdqTRWrZATH023/rs3u6Ro8f+SUbOKU6/oX
         5bjNkiICOvg9r5iAX4KvhUQAG38AAHb684WwoLpaw/FmG67nUeFWkS2qAzUyD3P04Xnb
         FnW5XXdTn2prJ6wniL4ymTIaBjfQ4MFRczSaZhD2119TwwQSEyfE0myMCot2MpM5NVgz
         i/oAf3Mp2dalGMB8KjC+i5zDengCsKWgUvy/cA5Q+KZv9JdXXzEc4i09KK8rz+lvuRPg
         CU4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
        fh=d8LC2GO6FZ36WoahfA5qy9V7mUTdBhRRD3v9boSH3O8=;
        b=PAFWeqPVT9IkljDjCbq3gpI7nlkYErxwrJ0qZn/dcdqHir4R4M2i1Eur+PeDLYzQiS
         lkf0bo02HMuOsGxeLPUdYkWcpWHcvrV/MVNmeZZZ1Dri43+4O9R6GgQbOsxErMpMxsLK
         LU5inNddf6wBYqJXxnXW1BjrLdIMUO/2ZHNoSzlQBN96i+h4wsrmSGeruQRAP+hoWF+o
         6QSSrgxAaKZIezGW9xEV7kMVon301QfET6MHmpAJOG0h72XaUuosR4m4TcL2QrWgYn3s
         3d5WFRutZEwJEO8OYjLmzormDjEEvSbWbloiNk/p4FxGnWPUXZhG/1B8Vd46138c1ERd
         UR8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796063620; x=1796668420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
        b=QZXJIi3HTuD3SLqQ9BJb9d2qKb6M3CO2bJMzn7Qe4W/tQ9YjQkFSrumlxXKeuGlEyL
         OFVkKFRA0klKzkwxa82I99FxLHTBfS6g3FXvg3xQSDE+DgtYrrbczY8401JbbXMYiwn5
         xz9+iqkAONOhOhgdmwnDnsMqAtgeIdrbcnqom/tRVkzIzousXHsAjOvDT0A5YB3d/bX4
         ULXCezFLpJWyYCfCkqrUWrx3Ey2ZuftTZ8ucD+b87SVfAV5GBKA4vFh/sJmBoV4zu68C
         oMKGhJXcW+4v/NbAmv2nIY5QEzBXAh0NcAfvEzSz7Jk4SbND7LOYCH7XXytAJh8xkqbH
         ZvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063620; x=1796668420;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
        b=WJWzzZOI/kFNIbKPz9f5wAv+UpCHqXUZ7Y2DN89kUM2XNbqNSTPqOwY0M1uR5FSZSo
         K+qvKkLYPr5FfbpyIlBNabN3bop8KnKwKQA3s9oEyPPoN276kI5aZe1wgamAGR5U0QK8
         7GY6AFMab3ntesEfOrN7E/CPbHwlB2EScAqWGBHpewa1OuWYPR+wnzGhNyd7yWi1Mt0g
         jo9ft38AzyHywJcQneVAlsCZVu0YOcXAxwVx7rg/S4mvuH2o6JezISpmKfDjtP+EMqwE
         DCc08516+9qhJBTeq7tIT1DE66opKfzuW76ybkA8n1KCXnHVxfYe6Chc427Rg8utOCoI
         ZirQ==
X-Forwarded-Encrypted: i=1; AL+hErG5fAhnMkQV076kb0eAP81jzTcS5FSc3EFdQoDrwY6+KYalCLWL6DahVIFIknDq888RUEZFFnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d+9P0WMSFnSNalgoKYV0hcf16VCfv3mZGCRyoLelJUexILTTQ
	n7SS2EObcqyG5vvff14Uia4LBOKmDKb4HHjcg0ngyIXr7GhFgGM0q3MC2v50XMncvhma3vukoQ/
	FtF4fPsAKtywkNFPYU4JUlc747OsfxouA666RJoCa
X-Gm-Gg: AZFdTZd9ZMWOgviUqb3i3U1FOEiGC+6/OHK2w+hylTBClL15jSVh1tfGXfEyVbxwYOF
	iv1+MMPSkKe4LdzmV18VOUOlMhfbFbGx0nVuSA0M5wMwgRwmo1vddkNljRhsmeQB/LRL0ZwrKSu
	iuOdRWj/aX81Eu7MoaOCX2LFX3KfKMZbhmOlMYETO9S3LKl0CXk340jwHPlO5KiNlet+GZjWYyT
	e5+s/wJTh0e2LvGM3EDmIu/5oZVzVVWfTyfpK4jY3uijGsc50d9RrPf0soXGvXikvKXDVOrROWw
	pdn0LEwvXIp2HOVwl+6a9HbTXZYKAmDDoJTWT1SUdypBTQYToI7cWIwKddY9d+9LcZqkNyiKunh
	pJge0nxMRA1do/o2eCfY3iVTGs3tQdxv9rc4XjG1r7IoRG+7wIM9nm0GSp4K/TF+B7rnaK1SULW
	7tv55ptpxxwz3xQQ==
X-Received: by 2002:a17:90b:164a:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b500a34654mr18285314a91.41.1796063619738; Mon, 30 Nov 2026
 10:33:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130002530.444258-1-xmei5@asu.edu> <okppdncjnhkdbi5ot3k2zyc3wp4stsfihdg4chmeati5ps6vlw@jz42qcowipwa>
In-Reply-To: <okppdncjnhkdbi5ot3k2zyc3wp4stsfihdg4chmeati5ps6vlw@jz42qcowipwa>
From: Xiang Mei <xmei5@asu.edu>
Date: Mon, 30 Nov 2026 11:33:28 -0700
X-Gm-Features: Aa3M54ofP2T5c4Ppp-Hfor00m6uNmiYInw_Nx80hzg_Sc2x9G4aybWUBot8fCeA
Message-ID: <CAPpSM+QoOuAPWADMjkc-gd931JGZKAr6T=k2jxrXbCSTJQ43aA@mail.gmail.com>
Subject: Re: [PATCH] udf: clear s_partitions when freeing the partition maps
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org, co+1911453fabc95dcf@bugs.sh, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you so much.

Xiang

On Mon, Nov 30, 2026 at 6:59=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Sun 29-11-26 17:25:30, Xiang Mei wrote:
> > udf_sb_free_partitions() frees and NULLs sbi->s_partmaps but leaves
> > sbi->s_partitions at its old count. udf_fill_super() retries
> > udf_load_vrs() at several block sizes without resetting the partition
> > state, so a crafted image can allocate the maps in one pass and fail,
> > then in a later pass make udf_load_sequence() free them before parsing
> > a reserve sequence that carries no Logical Volume Descriptor. The mount
> > then continues with s_partmaps =3D=3D NULL and a non-zero s_partitions,=
 the
> > "No partition found (2)" check passes, and the next statement
> > dereferences the NULL array (udf_load_partdesc() walks the same pair):
> >
> >   Oops: general protection fault, probably for non-canonical address ..=
.
> >   KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057=
]
> >   RIP: 0010:udf_fill_super (fs/udf/super.c:2383)
> >   Call Trace:
> >    get_tree_bdev_flags (fs/super.c:1821)
> >    vfs_get_tree (fs/super.c:1881)
> >    fc_mount (fs/namespace.c:1282)
> >    path_mount (fs/namespace.c:3910 fs/namespace.c:3986 fs/namespace.c:4=
337)
> >    __x64_sys_mount (fs/namespace.c:4350 fs/namespace.c:4563 ...)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Reset s_partitions together with s_partmaps so the array and its count
> > are always released as a pair.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: bff943af6fe3 ("udf: Fix memory leak when mounting")
> > Reported-by: co+1911453fabc95dcf@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
>
> Thanks. Added to my tree.
>
>                                                                 Honza
>
> > ---
> >  fs/udf/super.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/fs/udf/super.c b/fs/udf/super.c
> > index a81a8509524a..670b665880d6 100644
> > --- a/fs/udf/super.c
> > +++ b/fs/udf/super.c
> > @@ -380,6 +380,7 @@ static void udf_sb_free_partitions(struct super_blo=
ck *sb)
> >               udf_free_partition(&sbi->s_partmaps[i]);
> >       kfree(sbi->s_partmaps);
> >       sbi->s_partmaps =3D NULL;
> > +     sbi->s_partitions =3D 0;
> >  }
> >
> >  static int udf_show_options(struct seq_file *seq, struct dentry *root)
> > --
> > 2.43.0
> >
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
