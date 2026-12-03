Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321349;
	b=p3ICXzErFuRxmfFFVm4coGhzzD0lhXy5dL5w+9jgQ5Cbv8UU9uTBH+kRFIQZOvslmhPY
	 cnAAc1TGpthLIpynco4N4Ca2rITHlxLTH4c0cmfDbXZbVHAFBxhBYycnHBU7JrCOzPova
	 3rFzQuzJXwHFrcBLcvbD889J9ad+Gmh0FkVjnkUGlkh8wQ94mpqppiSbKXTDCrwlrxy0o
	 HufOKf4+hgAn3rs8aPGqWLB5/jr2rbtyiTU2VIDkgC4CoV+0P0Qb7diWKwIMisesWJgbE
	 gaazgkSSxjd+bJ28Hs4MXgVFkq/Z14Pz+pSQuNM4XQME2Bv7gIZI93x88h7wmrQLbyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
	b=5NGrQuII2K9sz6kuoUUCmP3aYYiaV73NYP5LpOAGjufkRXlb0XCMmR80S2UfCedzlUy8
	 1IObyxpsPJ+qTQfeOLJQfw7n2NxZX8Ufjx06xp2bb9W3ns4NikDX6Aw7kvIjqtlXrIwly
	 QHaQmjvf94hkKvogWZpS7a9cU1HF2y5FWABhyALA2lfwHLEESVPmxC1dpAy5t+IHC8EBj
	 iEOpkPn7ImCjdMcZIpYG3ccIbe8+w4qNhNUuHsA/EeO2YPIYw8FNycJqpr8MBgr6eK7Nr
	 e0TGLxpqjoS1zzRglfjLPoweAPN9Q5DJr6uWo7UqEOUwu5QUY44wRncKOIwrWyecy2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCqIc4s7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC035606A334
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 18:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC035606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCqIc4s7
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so70127b3a.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:09:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321347; cv=none;
        d=google.com; s=arc-20260327;
        b=FAeGUdkruWUgGKhIEGJ+SGvjyPqDl1Hklf9ZgQNwjRsDREkV4cVb1nIGfbYMLuSI0S
         vP0jAjMxT3o4JmOf4yzWDg9WoW8cogvN428njmd0JZp5Fly4XbrrBKcgND5Snlhz9M0O
         c82B4XYuEtM0UbwkWcryCKiMNQN2V6BR/M59EQT+YS+HwiZdSRBqAwzgRZ6R16npnjqS
         43pPqKPxQq10xoyoNl95V32wFDhaAL9NWURvku4RA/pGTDIIWUdCMb6PoTA3IfwvgQEZ
         b5gdEvSKL/EP7oAY6I5aY0odGKdE6S23wNxSKyXOmgzV7Mp4gN2KXQ5yWkuey4e32VMk
         e5xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
        fh=DAdXzvlou+bU0VFljj/9nrBlMCnjEf5Wm0exOpsQvOY=;
        b=LRtHCvXGdFbtlTSlZFfT/WkGLJxKztPXHaKJsEEs/EsGZSNrBml0f1C6GOu/oNBIv5
         DDO5LMVzrzyxlfcEzI5ZodUGAgeVLNBztYoM7fgBLXJJOxzFbc384VHfEbRR7nhiUaX8
         Xs+ZyqctBw46lvc8Yp3wv7k3XI7KhuOChz6yZSFIKLndLffixyBV+5ts8QWxcWetY4R5
         yrVm7LltvU2sNdZIN7W/GhI7AMsb1rC6NnXRXF4tsS1FINAgNER8yhnqbSzIAIDLeWNy
         wakTUasDBFCXzX+sF7oDPig+RIPeiGygCZSXRiVDSa3eFhREx1DDQjj2+YjmtTaQLEBY
         K62Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321347; x=1796926147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
        b=bCqIc4s7hXsKhL0kEZtfZHYShciG5obNRyWy+WpuLBdtNqNtQZS35ZHU+HZ3dTvxhS
         2Jw0L77QisnckvpUJSkelJCpZaHe/PqxoFjxhjCpFYi7AzE/jJIHtprE5iVrSgtRnR7z
         vIUOVznbO8eLMXr2idMwufbh0WiyLclzsRTvhjOYEgU1F/jh6fVQMsJZDeCtzKsd81/t
         MZVj9cnTiMc14zjidx+0pWE/tA0wy10jGFhzJ7UtYqoshR4fzjQt0r6M1eb3aC3XnVgG
         CRCF5Zyt/RzXDc6myEp3miizviIXLUgBak70Uw6V5LyqZ5+xElpKCOJZVKYGy7bRCOfO
         DAnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321347; x=1796926147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
        b=ZaaMA8QHxlD62zMxlmFiDW7VBDi41Ti/7bWuD0c/YTX7bVksQLkzxW18VnLR/Vkfl5
         IjnvoVxuo/WnjO/xVpJicnuaT3jtHd5cSAmWlPryVjf7OSoTE7FJR4vN6aEdT2MPAgim
         Fqfrhrn41BlUeAdcMlFCJ2q8EImYPjkVx7OrDUyECvBWg4g6jDSSC3e+YUTaLv0K8zrI
         +KMMkQEGsBW40bvbc5lHgi40MSon24aA08q4NuQAs5WPPFkZ2abUKeip0yd5WzMNEuGp
         ehFxciUGyN28Hau9n7OLCQy1GubucbWePSuFvJEV4vBuKGyi9HoRcgEPFv8K2UP2PPjd
         ctEg==
X-Forwarded-Encrypted: i=1; AL+hErFrKIOndRKqNgbO8++xEfDsmhlp0kbNnIBy2Z6kGnpiQDiv97y5ISm7Xj/29CPR8l9EyOb1IZ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A84g3kTmEvAEoQYH9gJvvbrrV4GX617gENA1H1NwXGO2UQXWN
	7kfp090MPVMGJn92AAMATBScZjadB4YjIltpVrtTw/ivukNxf5Y1iBF9ryNksb/zmAG1O9SFOPk
	5sRQHKLNg+WjTUB96WvWkc6/nYFoSwqA=
X-Gm-Gg: AZFdTZeQqajV+PbtHvkPRqtGfgMGP3KXehahoM1I84xvmB60fCTf/X/3efow6PXE4MB
	RuIM1c+p+DDmTtEskOyopI+N9B77PQYVi+xHbj1TZdfQ22cMwikhVRIeWcGWHjDgjFrrl78+9vT
	5beXhWwhaE7dJicck2nrMpC02XVCjr+VDxXkS8PVLGFYmLE7gV10Jg0Vg32Hr6bNAJTRl3GuSa+
	G2pxzUioKquVYGCDjA0Ge+NRdCTUs7dJlU61nGmgrVhlQMYXqO+a35emSeIldb/YEDKLb8zLsUR
	l2znSIS6+hi7UMnvN6qjgtAw+K5EZ3U62L2x52o/CMqiwmPeT+10rddO3AZqJQA8q913CsBvof3
	P5/Vai0qaLg+866CafkAq75AeGtnbZu2XQGIkX9Law2T5ZmumXrCs9aVd4cuHHSn+TzTx1QOnJe
	jebpU0RBlRjxIGF/V8t3TgxIM=
X-Received: by 2002:a05:6a20:2448:b0:3dd:a197:ede6 with SMTP id
 adf61e73a8af0-4014dd64312mr54106597637.53.1796321346858; Thu, 03 Dec 2026
 10:09:06 -0800 (PST)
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
In-Reply-To: <20261201110842.1825797-12-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:08:50 -0800
X-Gm-Features: Aa3M54rxGWXPnAQdtLcGgUxhV3At95NnN3h0mAMZd1Hfd1FUvNxEJ_5erKBSQMU
Message-ID: <CACOAw_w2SJMeKaf6B+=7OEYjfzPpF2rBiyX0HZwN726j5mFbyA@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:09=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> In f2fs_setattr(), truncating an atomic file to a smaller or the same siz=
e
> calls f2fs_truncate() on the original inode, which can't be rolled back b=
y
> aborting the atomic write:
>
> 1. It zeroes and dirties the partial last block via the original inode,
>    while the folio may hold uncommitted data and have lost its atomic fla=
g
>    after it was written back to the COW inode, and it frees committed
>    blocks beyond the new size:
>
>    write 10000 bytes of 0x41, fsync       committed data
>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>    pwrite(904 bytes of 0x55, 4096)        uncommitted data
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ftruncate(5000)
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    After the abort, the original file has 904 bytes of aborted 0x55, and
>    one 4KB block of zeroes, w/ 4KB or 16KB blocks.
>
> 2. In atomic replace mode, i_size only covers the new data, so even
>    truncating to the current i_size frees committed data:
>
>    write 512KB, fsync                     committed blocks 0..127
>    ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size =3D 0
>    pwrite(0, 100000)                      written to COW inode
>    ftruncate(100000)                      frees committed blocks 25..127
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    After the abort, 103 of 128 blocks of the original file are zeroes,
>    w/ 4KB blocks.
>
> SQLite, the major user of atomic write, never shrinks the database file
> in an atomic write, it only shrinks it after commit. So let's return
> -EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2fs:
> disallow mmap write and data-modifying fallocate on atomic files") does
> for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
> f2fs_truncate() when truncating it to its current size. Extending an
> atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in 1.,
> and the original data is intact in both cases.
>
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Cc: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/file.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>

Hi Chao,

Shrinking is rejected w/ this patch, but extending has the same problem as
1.: f2fs_setattr() calls f2fs_zero_post_eof_page() w/ writeback, so
fill_zero() dirties the EOF block via the original inode w/o the atomic
flag, and do_zero_post_eof_page() writes it back. If the folio holds
uncommitted data and has lost its atomic flag, the data is written to the
original inode:

  write 10000 bytes of 0x41, fsync       committed data
  ioctl(F2FS_IOC_START_ATOMIC_WRITE)
  pwrite(904 bytes of 0x55, 8192)        uncommitted data
  sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
  ftruncate(20000)
  ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)

After the abort, the original file has 904 bytes of aborted 0x55 at 8192,
and still has them after a remount. This is on dev-test w/ this series
applied, w/ 4KB blocks, and it is the same w/o the series. W/o the
sync_file_range() or the ftruncate(), the data is intact.

So how about rejecting any size change of an atomic file here, as in [1]?
SQLite doesn't seem to need to extend it via truncate either, as it extends
the database file by writing the last page.

[1] https://patchwork.kernel.org/project/f2fs/patch/tencent_13F84AEDEBCC170=
BE121ADA2D44EA69CEA07@qq.com/

Thanks,


> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 5ad772a41f9b..fcf326e3d19b 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>                                 F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SEC(s=
bi))))
>                                 return -EINVAL;
>                 }
> +
> +               /*
> +                * Shrinking an atomic file would change the original ino=
de,
> +                * which can't be rolled back by abort, as for fallocate(=
).
> +                */
> +               if (f2fs_is_atomic_file(inode) &&
> +                   attr->ia_size < i_size_read(inode))
> +                       return -EOPNOTSUPP;
>         }
>
>         if (is_quota_modification(idmap, inode, attr)) {
> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>                 }
>                 truncate_setsize(inode, attr->ia_size);
>
> -               if (attr->ia_size <=3D old_size)
> +               /*
> +                * Nothing to truncate for an atomic file w/ the same siz=
e, and
> +                * f2fs_truncate() would change the original inode.
> +                */
> +               if (attr->ia_size < old_size ||
> +                   (attr->ia_size =3D=3D old_size && !f2fs_is_atomic_fil=
e(inode)))
>                         err =3D f2fs_truncate(inode);
>                 /*
>                  * do not trim all blocks after i_size if target size is
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
