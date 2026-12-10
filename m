Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796873876;
	b=Tywx/jkhzei7U+SMzzpwYrjF91WdoA7G1dXB5jj9dDpI9XhKGQhYShmg1KtVqBfFqSc3
	 DoRRgX7/bwN7eh/65uoCTdI8Z5kjUEpAvO9emv1Pkw/GbfA64XFK30PVBwZNK+xHnalgr
	 S9bbn3JmvT7D5PpQU/IllRbCHY+8jdvWGR0NT7JUEg+vramTZY1MzOCPFl3rKGpE3wOrw
	 dyGFxKKS70BVs6yYcVn3wwgb4KZMmos/4kDAkVkvbldXN4ZoRC7jV0rM5j2uRaQPNcSUD
	 KQY80ycB6JPSjFv1yDAymOvF15BCXOp9VkgiJTIaTg5WHC+UT2tY6bofQ53c47mVOIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
	b=t6XimxFQWtPkHTJDbLRVnSsjp6fTD3onQp5h2SE0nUQpST/T2MMmlT93IdFHqbwZH6J5
	 McZGtLdG/5c10BNe+K7kylOxg2X1UaF1K/op7Fm2LDtd3F3LRkedaaX7Kz2Eao8UW6eUr
	 gRTfZoOtlekaiT22Etu73zi1b2V9knq/UmYLQvYmqpfB4CtYZG9S5wxusarU3MwZuYRrJ
	 257OYmoVBh/T9FoWYUIopiXX0C1VLQPu5qwgP2/3VaR+yl3WqPn0WjqWWPeAT1LOEPBWM
	 2+WWciUL8vl0qGK0XNVq84V0rPWUaIfbN2s5wJluqx2/UYoTtoYqwI9TGMQNhd/IeQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdELMt96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512BC606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 512BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdELMt96
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1413509e87.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:37:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796873874; cv=none;
        d=google.com; s=arc-20260327;
        b=m2fCi86vWEZMt/haMIeW94HJOmPdOC1nthxsllX6Phg88q9E38xAImsnG+KgTALgt+
         UueOjz5XbUU4ZNi9eJEQYLnxHlvl5GuO9xa/xOrZuVKAB5ZHm6byP8yi5iJZcHkjn/WM
         G7gLG4LWH3haHZm7A0AWJlJvpvGUc3hUscVTG023mnGtXRXpjlrLFVUMUkX6QeZaDDHC
         Q9fiuHckA4gyqMCYmCwYT+dKcO+4apXduG5L2bWbEYG6Kw1BPeQC5ItPKNF8GLCaUPWJ
         IOgNkxeN//5m4LXcdMt4+MhkKNQ1Hpl/6LM0dRR7eIfT1/IcAi5mk5k/vU/XjdRS79rX
         T8xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
        fh=x0jIauEDNTu8Am59ZzN3CeXvJzIiAO8xBJCVbD4iflY=;
        b=fC7PQ7Eg5kvyPGSVZRoxkb2lp6Fl/n9AH+dD7X+diXHveytQWBxtlUuSl2ljhjehZo
         YY8P/Z9/wOspmEN1RWx7CApEwRquuTih0iOiQMPbHPA3MIc3nHUWfS+9SmZZw4xqsLyk
         nXbR5uddkh9amjEwcy/ZwY10E/2x7YPcT+xHjm3mRudqMuVp0aOEXUNIeGHTgMSDyLiH
         /t82rwAZy3tlY5p8hv0qssMNJQuSM/5Kjlz/J/JaUHay2F6KtXRZd95muBPW/FpK7SnH
         Mjo6qBMq/ymSovpYZ0HNwDTkdH6LP9AuGlKplAq6v7GUIQltlDSYOz66ZB9JnJhJ4/aC
         JD+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873874; x=1797478674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
        b=hdELMt96Qk69mhxn/99i+4azSvmvbR0asOgj8UrpenvM+BeIKKTXqosKR4pBQIDx+w
         o08BMV3BBZavZVDKLqSVnkAUwLBUak3BDBPcO5BqQCa2uYA6yp95grCRftmNWyJTf0pl
         xj7SvqJFuUjlBCuU9TWjbhpPiv1Hgwg/pgOcFpdW/YA8aUam7V/nGYQCIF4kNbJZLddi
         pLeechgJAGSDZVmuv3B8b83v63PX9Rwd+9LOKc68gdJyD1OTHqkbzdBaw4hKPvoilYVY
         bAfOMmhUArNhykoA4sSELR/KjMVoyCW7wFyfmU4Ot97DSnK8Xa1z38YanMoqgwK8zvZT
         MoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873874; x=1797478674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
        b=MVPyonr79KOoUMyvLKS0i6kgGm+p62qeBBVvf4Lc0nfa9gHSJ3bimB7IdElitrgDRT
         mZkRxoy5DeE09PZkz97YvP+1anac0xpQDfkmZ26PjCuOE3aLdEEh3JBiWJdVFvCDnHFB
         lP/Ow6MImzUdHltkJ5b5UWbBgsBiY7lSFxdm9Yq2iL3VBDhXw6OWT5b78O31V4k+37v+
         4hAKgDppEK5BCV+950LKDipfez8+kjrQAdmN+bnfJAwhSnM8LA4wKI2yOUM2fkj6Di9w
         6Rh8iEcAWVWkSnAzwKt2SzUrm+en+7z2sv9GYudKO7JO20t8wg4dAcQ/JZCOGVx26tOO
         rHpg==
X-Forwarded-Encrypted: i=1; AL+hErG6w6kSLtiSp3TMOBaflTe6TdmlK4bcEmjAgJEMnaM4Fx0pzHC8mXtdgvL0cRufYHh+IIbSn60=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJyXl6YuXZdT/FNUiuxmSAIu0ijw/tC/ODCxM8jI6mmr1fHNvp
	0kggSls+5qDDtkHk4Ryf25ZgVroMOUzueK+hsl/NpNXQBxuunBwP9jYtrW5xWImehjazGOipSAI
	6GK2ItCdFv3qjY2+2+jaRqxqHfnH+2Z4=
X-Gm-Gg: AZFdTZfRb2V3FFK2GIW6Ga642AFRmeypvIM8UqLoNM6765qS/sPu49RQxbUIwAWaw6O
	2Qn88dkj2felGcCrsVtq3Vts59gYhHcx9dWdFAMnlHaZx5iA7F2DQfTq/Y7pFVnuIoW25eclhh+
	eSnEcnUfkD3nn+vhhawphvzurGreuTt/9amboL2av3MtyXOImGp3OQ9Ji3g9nmKFIRXgavdbtLf
	koDjnFEamWCsYLTU6mOHonHpdD/+MidRdrbAXjVLSSVgdxu0nLplubKqLJ6kCstvVhPLpZUkLm1
	5r3gMyarOcLhDz2fZHOdf7MIlU3R5JtkfksNPw5zUi9WC3pmWkRlRHE0czZvUcvEPE/G0k911hQ
	TncbM5cFS806c56L1aN+0z9swS2cDynPND54N/b1blcp/hNdsv/TTgGEpArqgxqGWlnhGAZoLfu
	MiM+HH1qJgImrGNKjdUpVacpAWVw==
X-Received: by 2002:a05:6512:3d91:b0:5c1:5e33:6994 with SMTP id
 2adb3069b0e04-5c3b4c26dd4mr1069995e87.12.1796873874194; Wed, 09 Dec 2026
 19:37:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208085814.1779213-7-chao@kernel.org> <20261208085814.1779213-12-chao@kernel.org>
 <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com> <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
In-Reply-To: <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Wed, 9 Dec 2026 19:37:41 -0800
X-Gm-Features: Aa3M54oP5m1REWsUm0_GSz4gRHVoyNkg8PMOk-cNgmD6vKNA2K-oSKy0F1NaY-Q
Message-ID: <CACOAw_wZbJX-Q=eY0DhnWckBTMXyi4Q7yaAGhPVE5E6WnqvVRg@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:46=E2=80=AFPM Chao Yu <chao@kernel.org> wrote:
>
> On 12/10/26 00:55, Daeho Jeong wrote:
> > On Tue, Dec 8, 2026 at 12:59=E2=80=AFAM Chao Yu via Linux-f2fs-devel
> > <linux-f2fs-devel@lists.sourceforge.net> wrote:
> >>
> >> From: Chao Yu <chao@kernel.org>
> >>
> >> In f2fs_setattr(), truncating an atomic file to a smaller or the same =
size
> >> calls f2fs_truncate() on the original inode, which can't be rolled bac=
k by
> >> aborting the atomic write:
> >>
> >> 1. It zeroes and dirties the partial last block via the original inode=
,
> >>    while the folio may hold uncommitted data and have lost its atomic =
flag
> >>    after it was written back to the COW inode, and it frees committed
> >>    blocks beyond the new size:
> >>
> >>    write 10000 bytes of 0x41, fsync       committed data
> >>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
> >>    pwrite(904 bytes of 0x55, 4096)        uncommitted data
> >>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >>    ftruncate(5000)
> >>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >>
> >>    After the abort, the original file has 904 bytes of aborted 0x55, a=
nd
> >>    one 4KB block of zeroes, w/ 4KB or 16KB blocks.
> >>
> >> 2. In atomic replace mode, i_size only covers the new data, so even
> >>    truncating to the current i_size frees committed data:
> >>
> >>    write 512KB, fsync                     committed blocks 0..127
> >>    ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size =3D 0
> >>    pwrite(0, 100000)                      written to COW inode
> >>    ftruncate(100000)                      frees committed blocks 25..1=
27
> >>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >>
> >>    After the abort, 103 of 128 blocks of the original file are zeroes,
> >>    w/ 4KB blocks.
> >>
> >> SQLite, the major user of atomic write, never shrinks the database fil=
e
> >> in an atomic write, it only shrinks it after commit. So let's return
> >> -EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2f=
s:
> >> disallow mmap write and data-modifying fallocate on atomic files") doe=
s
> >> for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
> >> f2fs_truncate() when truncating it to its current size. Extending an
> >> atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in =
1.,
> >> and the original data is intact in both cases.
> >>
> >> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> >> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> >> Cc: stable@vger.kernel.org
> >> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> >> Signed-off-by: Chao Yu <chao@kernel.org>
> >> ---
> >> v2:
> >> - add RVB tag of Daeho.
> >>  fs/f2fs/file.c | 15 ++++++++++++++-
> >>  1 file changed, 14 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> >> index 5ad772a41f9b..fcf326e3d19b 100644
> >> --- a/fs/f2fs/file.c
> >> +++ b/fs/f2fs/file.c
> >> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
> >>                                 F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SE=
C(sbi))))
> >>                                 return -EINVAL;
> >>                 }
> >> +
> >> +               /*
> >> +                * Shrinking an atomic file would change the original =
inode,
> >> +                * which can't be rolled back by abort, as for falloca=
te().
> >> +                */
> >> +               if (f2fs_is_atomic_file(inode) &&
> >> +                   attr->ia_size < i_size_read(inode))
> >> +                       return -EOPNOTSUPP;
> >>         }
> >>
> >>         if (is_quota_modification(idmap, inode, attr)) {
> >> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
> >>                 }
> >>                 truncate_setsize(inode, attr->ia_size);
> >>
> >> -               if (attr->ia_size <=3D old_size)
> >> +               /*
> >> +                * Nothing to truncate for an atomic file w/ the same =
size, and
> >> +                * f2fs_truncate() would change the original inode.
> >> +                */
> >> +               if (attr->ia_size < old_size ||
> >> +                   (attr->ia_size =3D=3D old_size && !f2fs_is_atomic_=
file(inode)))
> >>                         err =3D f2fs_truncate(inode);
> >>                 /*
> >>                  * do not trim all blocks after i_size if target size =
is
> >> --
> >> 2.49.0
> >>
> >>
> >
> > Hi Chao,
> >
> > dev-test has "f2fs: disallow size-changing truncation on atomic files"
> > (ab95d49c8188) now, which rejects any ATTR_SIZE on an atomic file in
> > f2fs_setattr():
> >
> > It comes before this check, so on dev-test neither hunk of this patch
> > can be reached, and extending is rejected as well.
> >
> > You mentioned that SQLite extends the file via truncate during the
> > commit phase. If so, ab95d49c8188 breaks it and should be replaced by
> > this patch. If not, this patch is not needed. Which one should we keep?
>
> Hi Daeho,
>
> Thanks for your reminder.
>
> I feel we'd better keep this one instead of ab95d49c8188 in dev-test, how
> do you think?
>
> Thanks,

As you confirmed SQLite uses the extension path, I agree with you.

Thanks,

>
> >
> > Thanks,
> >
> >>
> >> _______________________________________________
> >> Linux-f2fs-devel mailing list
> >> Linux-f2fs-devel@lists.sourceforge.net
> >> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
>
