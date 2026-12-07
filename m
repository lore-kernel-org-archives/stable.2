Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668460;
	b=Ks/ainLyZjOO3FGt6W+nwtCCytYRXTzjFjHWtDl4q1B73Ik0lVtIBLUaJ1biaojcUYFm
	 N0bBbDzWYnXjeL6urueWh37SCgNgTHgLwT/CJTvomYvSAqE20lLGnhHLU0P9hlayuOioP
	 QGUltly+nMKcStPVy/xpFDJUC7FUf1AakTTKS4l5v5pF5WdYfobeT5Td2CNz78YscRoum
	 UQ7907sytQOn1n/oi/nNDSdfBwEMLqJLZgr1+JHvRcaC7OyjE8KRCNzAdh6feZs9UZUES
	 ZAS02qlGvYKXQsCK/YXaI/wp/thO9D9TAAat3w3xOoxQJU/ZrDYSjzgw6YnRZU8Q0gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qS/cQ0/acHTePlZLDBerXn3BwCsAxAPoyL/KUfUhyco=;
	b=V9hG6eHXfVPyTwecXdVNmml4Rje0PNysleXodoAgCYEo5Ajaw57+qK9kl4sg/p3qKR6e
	 SVkiy7+wdmxK1qxQwg75h9/4jgQCYXm+Tg0PmGREdF0KDbBZ9YCOO3FcKniYkTXH9Wgrm
	 CrMbIkeaDqkGa7pWzi2A6SuQUBXU7bGd1pAhoIkaYVkcoGi5VZb9iJIy00cVU/KqBaJok
	 i0C7g9EwcKYu8PgaogpreA3Ww7j7/mtAMRfixooDQ3Wr5QbdX1PdMwBpk795Lh8S8zHDY
	 0havBKZff4yXneZhu1pAf0oA0/7a4tWq24FlizAEsZTLMEmJ4Q6kfeiHMTPnPKmtIGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jN895XKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438F2606A682
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438F2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jN895XKc
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c37939f91fso125563e87.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:34:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668455; cv=none;
        d=google.com; s=arc-20260327;
        b=cR4eVefVuBc8azexOsiQ9U1c8uRVa6Buq+AzRsyI+BkFkeR7u0yNwgKF9U6qeN/1Af
         fnQCLvBlE9yJD3WxlLTObHmpuQoRLhnW4BcJAh2GzSjiTUnGa8I5wkOzalAMkF+I79D+
         q6i/qWXGZC1kAtAtVm2uyP70X1+AgteGIAglyRPpsxl3kGgHSAK8snLB6fZ5DYH/qV0f
         Rw3TyhS+3uJsT82dkVK/n8ZmzGGQtb3vT+fOQXuWw2nECg1UXjTx934dZiUEkpmI5c5N
         k6wbsGczRrEg7RSp9NIJ9HRN4ffKZi1P3fLkxz+jI88e86uKOitwUaTjwJ2lt0U+esuf
         Yslw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qS/cQ0/acHTePlZLDBerXn3BwCsAxAPoyL/KUfUhyco=;
        fh=K4MqzUww1rBM17DcyKgwCyQ13TPAFqgMYrRCiftRp+M=;
        b=B60cnQIkOwAg05TYvy8KkMPiVvK0tSn3i08f/oR91r6wWAnYRxHQBdLVXGEGiL8HWw
         C/hCPf31rlcgk1KnhSD2cIdSb/bDlXE3QI1y1yFo+wwYXaRTbsYOlCvXiY3QhMg6pd4S
         6fRF8jN6xtRTUCE/iNtg6pHMjwDJbID99U4bToJkIyjJTvRcTz1hs5SF/m+7GBh740of
         pNwTkgUdwfHQMZeZjaD4PMrfhTvmVQKvQHz4sMu0of7y4RWKtTwJBHxHh3qIq7I/dy5t
         HrZ87qnB1qhASsOaQ3xrkN8XAOyj33fdlHMLcCV8CtToTx3FvkGHDeLFhIZ6D9jqFRUw
         KckA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668455; x=1797273255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qS/cQ0/acHTePlZLDBerXn3BwCsAxAPoyL/KUfUhyco=;
        b=jN895XKcIdRGgjCHyFOvGtPiY8R4zRTIQNK0fwAlhwh5F8kzLF7AfzVahMB3Nr1Nfr
         07GVu401j6lMPOqFvwIg2ZC6YkjL/L97XwsNT0y3SUkAO5tb16Z8CU98kqNdbCL0DL1b
         Vavw3nIGhin9MObjkbMWXAqzF0pUgfbWCO89+5wBThMqLTlbCALsJZiVJybqAHGxsBPn
         0kCAPV4XyV+G0iVDc66CKHMG1FAvhY4RiZeBk/uYZMlfkJtdkvcegQ2mhBjzbyih9jqT
         Lo/HoBz5ah1F3dvaXvNwI35NgnLhGjW7Rcdj2mNgz7R78YHkEJZdRBPPIMwz0b7T2cHC
         ubGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668455; x=1797273255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qS/cQ0/acHTePlZLDBerXn3BwCsAxAPoyL/KUfUhyco=;
        b=c/ssH2dOed3gQjfmoVQwB2qg7kFHIGo1p5IF+2lbWtshVE5Ln8bUTb2guOCLuLRSdJ
         0UMYAgSQULARL+4WToD7DM+jo+DDUwIdVtSX3PQumTcnMO45C5pTHALu6N9Z4VY2cW3R
         s2Bvaw6mGr9iE0g2pxlEZ7H3NPsdNU8IgOt1+u6D9wtwYmRxCYLXJtQmexspGgbI8mZ8
         VqjoYJdjmA5XxFT/NAppxoQfBn+Irk/kffwsovMe3XrkjUPwYUh3DUuFO8cvDMsnKqXX
         GmYZei/2m14JTavQ5EnRM3sr37rNiTm+pFUuk765lMK7gqyBwk7EUhdL+dMNY5Rm2J1U
         IAxw==
X-Forwarded-Encrypted: i=1; AL+hErFpixR4heOByDVvT4dP8BfE32gFqf735Kq7m6pv4pfPrLDbWRVbcuE0utTL3ZvlMPWSHmVWlew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMj25fh7wybdk+oRq/VSljRtHneFir2A8HbsJsYfBrVZMVNctT
	QKFKPj17aQ3/tPBSP1BPrg/OdPqKssHq75pQzExkKQ4Z4/pt8nSFSKX0ZR4ACsVcIzsoivBZKoB
	+dr5UsxOa/oKj7kXq4c0gopnmo/BwlrU=
X-Gm-Gg: AZFdTZcHqzApDEVdEeRAx/J1aD/feLzp9OJjQRh3PIhYx5ermnyOpAeyNTu7bz6wThu
	Er6EonbEBVNuu2cnum+wE5vCqw1KnxlmOMxezwVgbGZKYCHSFC4a7Rn/R9kqGfrIHieJ/ADQ5Ek
	NBZ6WivmPjDvoOWBygkZRSyGavcEMqggY/RK5f2/9MyqgE1BmZ15u5Fh4d9CPq0Y9Xe3b6CrZQo
	+SF5R/xLGUqC6FyUJFH2caqFWzW+OT5Wqs2w1KUhlCkiq7jergjFlB8zLqZjaYMhbwI/zDjOM37
	NkR2sk2s274LLsSx7Cngg2rSti6tFzuXNHc/m/vmGDsRcAOqXW+UO0W5LOzEgpq9ijgC1rO338S
	OkJqG4lZrrygoSd5cCTRJYUp4F5Kz4fVntJ3RsUlyo2z0DjJe+XOf4gX9Ya9kSDd9IASP/DpuuP
	eBx60slBmd13dOMx40C+57raRdmA==
X-Received: by 2002:a05:6512:3a8b:b0:5be:41da:5c68 with SMTP id
 2adb3069b0e04-5c3a901578dmr60644e87.39.1796668455227; Mon, 07 Dec 2026
 10:34:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org> <20261201110842.1825797-12-chao@kernel.org>
 <CACOAw_w2SJMeKaf6B+=7OEYjfzPpF2rBiyX0HZwN726j5mFbyA@mail.gmail.com> <50959303-c31a-4bd8-abb1-a0fb153571c0@kernel.org>
In-Reply-To: <50959303-c31a-4bd8-abb1-a0fb153571c0@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Mon, 7 Dec 2026 10:34:03 -0800
X-Gm-Features: Aa3M54qUXoT5bPE4dokKe8HfYHs91kFrFWoDY0y0eXJvcPfSIL6bzC0-4n4fgWI
Message-ID: <CACOAw_zirE75Fvq7xW8Yt_7LB6-s2kRMhv5hxpR5xM64K2TCVQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:45=E2=80=AFPM Chao Yu <chao@kernel.org> wrote:
>
> On 12/4/26 02:08, Daeho Jeong wrote:
> > On Tue, Dec 1, 2026 at 3:09=E2=80=AFAM Chao Yu via Linux-f2fs-devel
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
> >>     while the folio may hold uncommitted data and have lost its atomic=
 flag
> >>     after it was written back to the COW inode, and it frees committed
> >>     blocks beyond the new size:
> >>
> >>     write 10000 bytes of 0x41, fsync       committed data
> >>     ioctl(F2FS_IOC_START_ATOMIC_WRITE)
> >>     pwrite(904 bytes of 0x55, 4096)        uncommitted data
> >>     sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >>     ftruncate(5000)
> >>     sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >>     ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >>
> >>     After the abort, the original file has 904 bytes of aborted 0x55, =
and
> >>     one 4KB block of zeroes, w/ 4KB or 16KB blocks.
> >>
> >> 2. In atomic replace mode, i_size only covers the new data, so even
> >>     truncating to the current i_size frees committed data:
> >>
> >>     write 512KB, fsync                     committed blocks 0..127
> >>     ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size =3D 0
> >>     pwrite(0, 100000)                      written to COW inode
> >>     ftruncate(100000)                      frees committed blocks 25..=
127
> >>     ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >>
> >>     After the abort, 103 of 128 blocks of the original file are zeroes=
,
> >>     w/ 4KB blocks.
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
> >> Cc: Daeho Jeong <daehojeong@google.com>
> >> Signed-off-by: Chao Yu <chao@kernel.org>
> >> ---
> >>   fs/f2fs/file.c | 15 ++++++++++++++-
> >>   1 file changed, 14 insertions(+), 1 deletion(-)
> >>
> >
> > Hi Chao,
> >
> > Shrinking is rejected w/ this patch, but extending has the same problem=
 as
> > 1.: f2fs_setattr() calls f2fs_zero_post_eof_page() w/ writeback, so
> > fill_zero() dirties the EOF block via the original inode w/o the atomic
> > flag, and do_zero_post_eof_page() writes it back. If the folio holds
> > uncommitted data and has lost its atomic flag, the data is written to t=
he
> > original inode:
> >
> >    write 10000 bytes of 0x41, fsync       committed data
> >    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
> >    pwrite(904 bytes of 0x55, 8192)        uncommitted data
> >    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >    ftruncate(20000)
> >    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >
> > After the abort, the original file has 904 bytes of aborted 0x55 at 819=
2,
> > and still has them after a remount. This is on dev-test w/ this series
> > applied, w/ 4KB blocks, and it is the same w/o the series. W/o the
> > sync_file_range() or the ftruncate(), the data is intact.
> >
> > So how about rejecting any size change of an atomic file here, as in [1=
]?
> > SQLite doesn't seem to need to extend it via truncate either, as it ext=
ends
> > the database file by writing the last page.
> >
> > [1] https://patchwork.kernel.org/project/f2fs/patch/tencent_13F84AEDEBC=
C170BE121ADA2D44EA69CEA07@qq.com/
>
> Hi Daeho,
>
> Actually, I kept extend truncation intentionally, as I investigated that =
SQLITE w/
> atomic write will do this during commit phase, I don't want to break this=
 to cause
> any regression.
>
> And previously, I noticed the post eof issue, and fixed in another 'post =
eof' patchset,
> which was in my tree below, I have not yet had time to send them to maili=
ng list, sorry.
>
> Please take a look.
>
> https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/commit/?h=
=3Dbugfix/common&id=3D2ecf6804d6b58b01402260c140115a6a357ca6f5

Hi Chao,

OK, keeping it makes sense then.

So this patch looks good to me.

Reviewed-by: Daeho Jeong <daehojeong@google.com>

Thanks,

>
> Thanks,
>
> >
> > Thanks,
> >
> >
> >> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> >> index 5ad772a41f9b..fcf326e3d19b 100644
> >> --- a/fs/f2fs/file.c
> >> +++ b/fs/f2fs/file.c
> >> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
> >>                                  F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_S=
EC(sbi))))
> >>                                  return -EINVAL;
> >>                  }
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
> >>          }
> >>
> >>          if (is_quota_modification(idmap, inode, attr)) {
> >> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
> >>                  }
> >>                  truncate_setsize(inode, attr->ia_size);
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
> >>                          err =3D f2fs_truncate(inode);
> >>                  /*
> >>                   * do not trim all blocks after i_size if target size=
 is
> >> --
> >> 2.49.0
> >>
> >>
> >>
> >> _______________________________________________
> >> Linux-f2fs-devel mailing list
> >> Linux-f2fs-devel@lists.sourceforge.net
> >> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
>
