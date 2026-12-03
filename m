Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321248;
	b=G/UJAtHihSME50MWA+TCA0qTGnYoANfDNzclQ/a31hZr8AVJQXrDA0XSiVUP4IrGNYHg
	 W67jrYohFFv6JGYOcSUhwEu0PW0GTdtkBPNDvyZUv+bSC+K8IJeW5B+uhYPtXndfOI8iD
	 9CC30WAiLY0+z98Ssni4dFFGGaY/oYAkdQB7FonJIn3xvvzas+yUyJz6E7hlwUwS3p8lE
	 urodFm4oKq1De47kXi+xF6kTlfagidF978pXpDaj5f6obgQvOnWOyqCiv7G+nGCiMeebl
	 VkHUR4ActsU8MsZopbC8GsFx6zS34mOpPObZo2KwDy+xmDINIiUaRSe8CHI3v266+6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
	b=DGtvHb+ZMFE45ihl3l5G781oLahAEvKTAe2ZaLn3L1Wh7Z/mL2ZcwFmKH65A+QdZeav2
	 ZvuVETFABn5sPjAb47t4hwJXla9tumCHxIvyZ+fPA2R7xa1w0hH+Q/qaCJ1Q1+qwkG6ol
	 X0BQmE/L88JutNjpGWGyw+6As+alE1130RmySNAQ4zcTauMwKplW3ufc3gBcEU/v6X56F
	 +1KgKqANAbp7JTty2RIdk3OVyXiZUYKWmiyMhOlxqC1TxhahIbm17BtJC54jKNnZ8H090
	 /aV8WYZp3p5B8E3QDMd9k946YZ77r/9hD7hfl6Wf8ZAkoIT6oDKGVgLlhFeOrEUvNhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofjUc+Mz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00B9606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 18:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofjUc+Mz
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso498891fa.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:07:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321246; cv=none;
        d=google.com; s=arc-20260327;
        b=Yo6liJ1hzjrxdAIIBSt347kqhvtbPS+aSqNhguXlMMdmmlz12Fw+yFS7gmaFC7xQFB
         pTpPw5EuVWjPvkXDH5piW+8MTze1mO7AcMHL6q0BqRYOY2EuXFcJYox+Sxgp7gw0hWF5
         6FBnq93Fgr31utkjzUdOrxgDvd8DS7+Om4t48GJ/2j+6j3XHoA6vao/FKolSDOBbCi9B
         hpwQeIxnu5rMoFeUn+2e2Y3QAD3tTz4amwJcfFQcPvTrk5n6txAVeNqF9DLsqTfblBAJ
         pSh91srKafPCPdoYOo5iEsVgjufr1qQ3t7cxAeZGo5dGYxzyit6vnplKFoel6WC2xv8P
         DvbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
        fh=x9Ze9E+84LpGY2mYF4FuogJE6t354PGrNXJuIYsLkHU=;
        b=NkSFr3HsTj5AxNdFOOZVyrsLdzIz8weIL7Sr6+xH1a+Tikj3MSVUWBGWHKbz6CNtfs
         NLFsmYDaLirh5FC7JC8B0mp4lkkeLCrvQE9KpKurcmDBrUZerCEF67APCfDQsb51q7bI
         e2XmFaVmCg9Hjno0xsjLIbPXbWlSew0TF0pzuuEN2rXfdcm3C/5UBUvGbMhZHCv3+hP/
         UmJ7ZNuG3WwK13xj5RqCEJUAxVt7ve1I+zvidjcZUMvp1LsUB+VX4SyBGojrD1+GI6WJ
         pE+7g1G+/tv6BHZHuQ1mFaT2StM1UbUZFbUgf9LFYqu67EL8qzm3le+q9m9CmJSa8LSn
         y2kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321246; x=1796926046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
        b=ofjUc+MzU5qtqPynnnO7csBslBaUq7FPYeX77wn2RdwJd6/IlHZL0UJNgBRhyxIA3c
         F7uQEuGPuiK71IJuBHQBbcKqV5GPXzh21TxLyQYeiWshbdZoHVxWeLr7qb3TjCqo9Nat
         4GHYF/8LiAS/3j5FS5AdhYFrjquw1qcLHVpCYcmQkXRDJQnUJlHqqHeDCjyn4GlKkfRF
         kXU6fCiqKKmgqmgh60F30tRojguWKtwhJiffSvZDhFzBb5Nn0GQyRVNERMueGA8tzPTu
         mUvPmow3q1KsQrWHxWxAVsypGp47BH2aUVXo4nkfSOWJGq7fR+E/kG+E4nQR2AV3aOED
         BmAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321246; x=1796926046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
        b=fXfLITwjL3vpCQBB99fMP85yoorec/Amobxxqs5g3ud3r7glpEW9osc+dlVxGsT8Hr
         M8UqHVH3yABRqVNBw86wo9Cs2TQFuHnGmlpbv3udEV9O+OUHmExwzbJIh0DlHMpZYXPO
         PsMY7z5GPxt/WseeT+D0UZMg1pokcaT9idOMZ4kQ2cmitoQhaQZdVCJc80MVg0Al4pNC
         OdC24OH4AMwmtXwhJ5RqmQZcWvUZiT5XbM8p2VSVsyz1UaV2CCq+zbGvQ/JaBhypKdZ2
         4Bd1zG9uJVVnWd2/lVdrYGGNJnpiyYrDjPLp1fNIgbFtuTMjLcESeObKEMyEqlAhr7bU
         LkIg==
X-Forwarded-Encrypted: i=1; AL+hErFzd2QbO1JUGP6t3Noaqs+PsxHBPRqcu8hrGH7FtFcG40/Exo6mZVngOOIqQTphiX5pm0pHKqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mgjenM2tKoWTE6B64d9oe7lpRd3gGwn1yXHriKs581uCHoaPs
	445B3BVfULkDViI+gDeys3W7mhNtKUjdh6JJ/G7hR1iSKMoVhOLEFXxuDLqFBV8Z53ZEZfG3vzh
	wdRy4bT79qLLX9PKsps7HkseAB8haEKY=
X-Gm-Gg: AZFdTZd8DdsWzw69zItgPexZWJYL3xqIIkjXN33TqN3s2QTOWBjSwfAOajpAV+uQQ3r
	1RTqGyJfBpz4ONmNGvl13LU2AetSLCBxi9HxwRnjFZ99RLDu5qOAJwvhNnCPEk5MY6aogT2eUgM
	qmyZm1zGF0FLaSVaF2qjuRCty4YvqvA461rd/qCnM5BeEc6mlYTKPD3BXVkwuBHqRjb2ZYwjgqF
	UsYqf8sw6b7784zBWmS+/Z1eDJzFRzxFpHxb1O1k+5VdgphO6xt1CyEhNA+bTLlA0N0Ewy5NIMW
	uif9EQ5tmHw6E/ZnfnrIj+oVykOnf7AFoRudIKs1xwAIMnSvy5qcpaNQVNjBMY4K5ndMltFBqL4
	CBIYlIYA4bQHDIAvgh6lffEO2V1bP/nw8v1B8vTWwGtFuQi0irR7S8FsvyJH8Uns7ePHhryIV/u
	Bhh1qChCoWSY/wZxh/7Ad4uvQ=
X-Received: by 2002:a2e:b8c3:0:b0:3ac:dc93:c82f with SMTP id
 38308e7fff4ca-3ae7f9d997emr138488541fa.11.1796321245971; Thu, 03 Dec 2026
 10:07:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org> <20261201110842.1825797-10-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-10-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:07:12 -0800
X-Gm-Features: Aa3M54rzVQC1854jKi7S9Y96mWW2oXyf9ClauU3oB2oDoNl55_yEz3YG-ev6-0g
Message-ID: <CACOAw_zPhEtLM7B2zdWK=5gEE--qZUjm_uT1bnx1zjQvjwB0ow@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 4/6] f2fs: atomic: fix to keep committed data
 of atomic file in f2fs_write_failed()
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:10=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> With F2FS_IOC_START_ATOMIC_REPLACE, i_size of the original inode is set
> to zero, and the old i_size is saved in fi->original_i_size. If a later
> write past i_size fails in f2fs_write_begin(), f2fs_write_failed() will
> truncate blocks of the original inode beyond i_size, i.e. committed data:
>
> f2fs_ioc_start_atomic_write(truncate=3Dtrue)
>  original_i_size =3D 512KB, i_size =3D 0
> pwrite(0, 100000)
>  i_size =3D 100000, blocks are reserved in COW inode
> pwrite(300000, 4096)
>  f2fs_write_begin
>   f2fs_filemap_get_folio                -ENOMEM
>   f2fs_write_failed(inode, 304096)
>    f2fs_truncate_blocks(inode, 100000)  frees committed blocks 25..127
> f2fs_ioc_abort_atomic_write
>  i_size =3D original_i_size (512KB)
>
> Then, aborting the atomic write, or a crash before commit, leaves holes
> in the original file, or loses the whole file if the failing write comes
> first, while fsck.f2fs reports nothing.
>
> Reproducer (4KB blocks):
>   write 512KB to a file, fsync
>   ioctl(fd, F2FS_IOC_START_ATOMIC_REPLACE)
>   pwrite(fd, buf, 100000, 0)
>   pwrite(fd, buf, 4096, 300000)  -> -ENOMEM w/ FAULT_PAGE_GET injected
>   ioctl(fd, F2FS_IOC_ABORT_ATOMIC_WRITE)
>
> Before: 103 of 128 blocks are zeroed, and freed on disk
> After:  original data is intact
>
> Fix it by never truncating an atomic file below original_i_size in
> f2fs_write_failed(), so that only blocks preallocated w/
> FALLOC_FL_KEEP_SIZE beyond it are freed, as for a regular file.
>
> Also round it up to the block size, otherwise truncate_partial_data_block=
()
> zeroes and dirties the partial block via the original inode, while the
> folio may hold uncommitted data and have lost its atomic flag after it
> was written back to the COW inode, then the uncommitted data would be
> written to the original inode.
>
> For non-replace atomic write, i_size never goes below original_i_size,
> so only the round up applies. Regular files are not affected.
>
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Cc: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/data.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index aecedd3a4298..5f6ad38c0de1 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -5168,6 +5168,17 @@ void f2fs_write_failed(struct inode *inode, loff_t=
 to)
>                 filemap_invalidate_lock(inode->i_mapping);
>
>                 truncate_pagecache(inode, i_size);
> +               /*
> +                * The original inode of an atomic file holds committed d=
ata
> +                * below original_i_size, don't truncate it, as i_size ca=
n be
> +                * smaller in atomic replace mode. Round it up as well, s=
o the
> +                * partial block, which may hold uncommitted data, won't =
be
> +                * dirtied via the original inode.
> +                */
> +               if (f2fs_is_atomic_file(inode))
> +                       i_size =3D round_up(max_t(loff_t, i_size,
> +                                       F2FS_I(inode)->original_i_size),
> +                                       F2FS_BLKSIZE(F2FS_I_SB(inode)));
>                 f2fs_truncate_blocks(inode, i_size, true);
>

Hi Chao,

The analysis looks right to me, and the change covers both cases.

One thought. ->write_begin() of an atomic write reserves blocks only in the
COW inode (prepare_atomic_write_begin() -> __reserve_data_block(cow_inode))=
,
and w/ 5/6 f2fs_preallocate_blocks() doesn't touch the original inode
either. So a failed atomic write leaves nothing for f2fs_truncate_blocks()
to free in the original inode. The only thing it can still do there is to
free the blocks preallocated w/ FALLOC_FL_KEEP_SIZE, and that is a change
to the original inode which abort can't roll back, like the ones 5/6 and
6/6 remove.

How about skipping f2fs_truncate_blocks() for an atomic file instead?

Then it needs neither original_i_size nor the round up, as
truncate_partial_data_block() is not called at all. It would be better
to put 5/6
before this one in that case.

Thanks,

>                 filemap_invalidate_unlock(inode->i_mapping);
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
