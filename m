Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796244917;
	b=OEIqIzJoZLzhMOHcxq7aLC39NkuXNL3cl4ajGuwUwyFk4dYUDh+W0fwuguddJMqBIN0N
	 3Rtcx+cqi/IqcSm1H0EidBQeE6cacN40Tc+W6nqmoZ5Ux4JJv5TBOqy2YiA1tokqdkWJw
	 x1/rGhEh1uBUuYItQJCwwGMp+/yOkF1E4pLLF8m5h0yMwgNY4sEX9bNVeRLDQo/X4rH48
	 4egMIQ2cez+LByHmtD/YLraEL7+y2E6wNqYFI0fexM0Sy/C2Vq8OTpFbACGl7jU8K1Sai
	 097L7WBZYOUXppfnDi8TtE5DQs6skNaNRpB7gi0gCMJXm+sC1oP2moCUOc3Qem4A7iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244917;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
	b=Ia5841wghuM9kZb6NglNEpFxyu6oZ5nGw1F4yJdEIvfmc5OhX8dr7n0UnuTjGZBXyMnK
	 QpUaqK60zJxGiRKVTv9u8NZ7rs2i3/bkN42hM/m5oAYejE/9w6aHduB7RkR+2q0WitZWW
	 7AvR046HiSUfrCkyofmupBhzMngxcrkXmdsRuKNSHPcRN+szeZeWBrCZrTfJQji4K9q6g
	 6qTfJb2GlwZJrt864fCVxHxumr8qW4hD0/fwG/+GXnRDu+ZIv+73oTBy5bAP9oEqdB6Kw
	 m3MTf+ijrwC9rJlJHpIbLNIb1+dYm4jNGbBFJDsmyQqEQt3VbLdmsGl6pVrDVICcwlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="NF/ZRZqG";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HhPVhSQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED4C606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 20:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED4C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NF/ZRZqG;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HhPVhSQD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796244915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
	b=NF/ZRZqGqI2PKHPHJrsgNCeltv30diLQOu4D8c+RxYe5nVhIWyQiHEdZCVVpYIn8TA2NFo
	Fc730w5JeL3ira9z0HfrVoJlroTzRICdiOAJ/ISC/FnbivywH5QY3UHiT8E6uIP8eRg/oh
	K845LXw/ekDEzEBCv4pY3YR6FuPZGG8=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-385-mt3Z1e3fOQSzJG9mj3zVJw-1; Wed, 2 Dec 2026 20:55:11 +0000
X-MC-Unique: mt3Z1e3fOQSzJG9mj3zVJw-1
X-Mimecast-MFC-AGG-ID: mt3Z1e3fOQSzJG9mj3zVJw_1796244911
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4cc42ac12so173531457b3.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 12:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796244911; cv=none;
        d=google.com; s=arc-20260327;
        b=k3hiSB4lsnvHBY6DHAYXpN+YHysIwBlzzAgMBy9PoXi2ofJW5cNtKgBSJs86mvUKqt
         AYE362w5YqhFAS1MvpYtV6ruqFHZvdI8CjEMX6OJg512VIrdSBHaJOxoLzTNSHYIUqOF
         3xdGvBUKvu3O4yhRQuCIbLcwPQiklBLYJicelP2agrky3w5NZ1mKEcYbTs9dbkfdEMSP
         sAjF6rFG7R3veGfVpOuX2MBrTmSuVLzR85Y/ZMzK+gedJCB2WMr7DRqAyvo8/5bRZOPJ
         meA5FqUxZYLxrYnYt0OuEVnu/sruBCtYx5RwLV3xvehvTfyDtBwMyanxpIkvuxLCvmRf
         CwpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
        fh=H/Vtod8mSigO2PDJnfg4Z9fnQD4fCbzjepmavqSBASM=;
        b=Hr7uVhi4dwC+ydMSuNLTBtZpvS6tsQDeyL4HJI0F83dSr6OEJOMgvP/sjg4f3z18T2
         VOdhk07faWhFOI5ZBDLdGdui2bC+6fcvcZ0yldI1faEjZYOy/yaeiq5cuDSn2mIETEAz
         hzZSr9mCxl1Z2A8rMAGXxOck5K7lJpSV4TGfxr9isNZL/wncULPxbap0ANOXJsDABX6n
         I0UOkMO8UHmWrU4TsNGYMQfborAVdM/o66iXjF0mbEBOABj46k8NR17vjZAXtUmoNsVZ
         eGPtSL0zz8OYNEhnJ9PdNxbo6eB2Y9VDvvKeY+v+s5KfEJvwMNibCBlJZw3fIGPgildW
         CTew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796244911; x=1796849711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
        b=HhPVhSQD6K7L82Gbtq8D532OqvBAe65z7xSLK096RFlC0PKakkGLEzHMtOJn9cEeYe
         VM4PkE73/KkdM2wmY1U4HDyWmioq6BdKBHlSqsXhNXK+Q8Ozo9+IuFvg8QCeJxc7WjmN
         xxHSI88J7w8W8C7QzQ302wzZ37Vj714LRDhFuhYHtlNOqBVyWU+i1xUkp11DxTp7ahIx
         h/2BQJJ/151hbJHU9mqaq4HseEBXMu0OJ5dS3W9Js4W+/zo2DtXYqAz3rpa1sqJ7ao/B
         kUMsQ8EVNVQcmAyEUhPP2ar8QHKrf9tkYSZSw9StxabR/Aqicu9p841XgONJDAMEbW8E
         ghkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244911; x=1796849711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
        b=GZWP3SJ4kkhCwck3jcAK+PPPIX6GjzRp1qzqW223SG7Wt1b2dTcoufuMkgAsreIxCn
         k4aoiGepngsXI/T3EF/q4GkJrSfutDeesTvUYwHA6h1y0684mmoSRNHBPnRvtZUuj79h
         t81tbO3aRn88Qd4IopgxYBZcBM6a1/7FamL4CI0UnXwFXYuIgW2vwhJLAXhg67SA0SGv
         NHMWx0IV16PwoZtVnA0mX81BtZPC1uy5PEM4t/biINes/UIWaJA8OhRIpUJhI8ipkHya
         JQnQOMKLJvSMUWYs4ZVNdz/PJBQYgCTzKMEamckML1AEXlzQyFJjA7To81s478PyVB7D
         wwmQ==
X-Forwarded-Encrypted: i=1; AL+hErGjFTH7YLwYjKUHzl0FcomclIemPJ+tldcOYLlHDnWqJGLaavaC1jjcPn5Y+yV6jNKgxIwUUHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vIFjVdfaiiqMChPLIDpneVS/rSxQcgPBkhssjXnrBtgKF2bP8
	d5fZ5Rb1QYFZgShaxHmthwqA0LtJ5faDhcpKoxQROHKAoxpYrIFaFLMQzHnOB7h/TV0rQG8Z2Mh
	BREEZFuUteYK+WqpV0wAWAwvrwAW/Wy1asbRvlmoNoGbWbjxwmASvmOpOrHbZx6nYKFcwe5gNeI
	huRXgQZjmuMYvTHXIsqhY1COpis2FZf4X3
X-Gm-Gg: AZFdTZd7b0TTlDVVkI0rYQe8x8HmQM+qeFikTZlkBGiInPsOLG3CrTnUoc8PvtUqF/t
	Ggo1fspVmqq3dRn5NSnM1eetgS3ZECE5/zTs8EO1yzfJ10gPzu8oQU51rakfyxZS7kNnQu02FI8
	1Fsac1ZJ0ZmPnp3nRCepEFPJQ8n4sZlYMoBm3xoK6A+lqMNGDOvWOoaFWkxRbwDxn1u007AxDKv
	jCDqQUZxf+QvWb3LRm24iBi6mNCT6Dhf/mBYtrQxxsP8w==
X-Received: by 2002:a05:690c:c04:b0:8b4:c8c5:6b11 with SMTP id 00721157ae682-8b5204f087fmr237029187b3.36.1796244911021;
        Wed, 02 Dec 2026 12:55:11 -0800 (PST)
X-Received: by 2002:a05:690c:c04:b0:8b4:c8c5:6b11 with SMTP id
 00721157ae682-8b5204f087fmr237028957b3.36.1796244910513; Wed, 02 Dec 2026
 12:55:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202141814.668810-1-mark.syms@citrix.com> <20261202155751.690482-1-mark.syms@citrix.com>
In-Reply-To: <20261202155751.690482-1-mark.syms@citrix.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Wed, 2 Dec 2026 21:54:59 +0100
X-Gm-Features: Aa3M54oT2sJqynTUJ5rhxHsghKRfS7wyu4hTKlVytFUOOQxYTGY6E52F-B_ZuTc
Message-ID: <CAHc6FU5qtZa3vwWD8WtPo9Hs9cG6UV14ePCnc2oNKPWutbEihA@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: Revalidate the cached writeback mapping after a punch
To: Mark Syms <mark.syms@citrix.com>
Cc: gfs2@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Mark,

On Wed, 2 Dec 2026 at 16:58, Mark Syms <mark.syms@citrix.com> wrote:
> gfs2_writeback_range() keeps using the mapping cached in wpc->iomap
> for every folio it covers, but punch_hole() can free blocks inside
> that mapping while writeback is still walking the file.
>
> This happens on an ordinary buffered write. gfs2_file_buffered_write()
> runs with page faults disabled, so a source page that is not resident
> makes the write come up short, and gfs2_iomap_end() punches the
> unwritten blocks it had just allocated. The retry allocates new
> blocks, but writeback writes the retried folios to the freed ones
> through the stale mapping. The new blocks are never written and keep
> whatever they held before, exposing another file's data. On a
> cluster the freed blocks may already belong to another node.
>
> Found in XenServer, where suspend images on GFS2 picked up other
> guests' memory. A reproducer that writes 512 KiB extents from a buffer
> whose tail is repeatedly dropped with MADV_DONTNEED, with
> sync_file_range() running alongside, corrupted 11 blocks in 20 rounds
> before this change and none after.

good catch, thank you.

> Count deallocations per inode and reuse the cached mapping only while
> the count is unchanged. Never reuse a cached hole either: blocks can be
> allocated inside it without anything being deallocated.
>
> Cc: stable@vger.kernel.org
> Fixes: 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and writeback mode")
> Signed-off-by: Mark Syms <mark.syms@citrix.com>
> ---
> v2: Also refuse to reuse a cached IOMAP_HOLE, which allocations inside it do
>     not invalidate (sashiko); add Fixes.

I think we should track allocations and deallocations, and if only to
keep things more in line with other filesystems. That way, we won't
have to make exceptions for holes.

>  fs/gfs2/bmap.c   | 16 +++++++++++++---
>  fs/gfs2/incore.h |  1 +
>  fs/gfs2/super.c  |  1 +
>  3 files changed, 15 insertions(+), 3 deletions(-)
>
> diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
> index 35b0d8d41b98..9832dcd5132f 100644
> --- a/fs/gfs2/bmap.c
> +++ b/fs/gfs2/bmap.c
> @@ -1999,6 +1999,9 @@ static int punch_hole(struct gfs2_inode *ip, u64 offset, u64 length)
>         }
>
>  out:
> +       /* Writeback may hold a mapping to the blocks just freed. */
> +       smp_mb__before_atomic();
> +       atomic_inc(&ip->i_dealloc_seq);
>         if (gfs2_holder_initialized(&rd_gh))
>                 gfs2_glock_dq_uninit(&rd_gh);
>         if (current->journal_info) {
> @@ -2515,17 +2518,24 @@ int __gfs2_punch_hole(struct file *file, loff_t offset, loff_t length)
>  static ssize_t gfs2_writeback_range(struct iomap_writepage_ctx *wpc,
>                 struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
> -       if (WARN_ON_ONCE(gfs2_is_stuffed(GFS2_I(wpc->inode))))
> +       struct gfs2_inode *ip = GFS2_I(wpc->inode);
> +       u32 seq;
> +
> +       if (WARN_ON_ONCE(gfs2_is_stuffed(ip)))
>                 return -EIO;
>
> -       if (offset < wpc->iomap.offset ||
> -           offset >= wpc->iomap.offset + wpc->iomap.length) {
> +       seq = atomic_read_acquire(&ip->i_dealloc_seq);
> +       if (wpc->iomap.type != IOMAP_MAPPED ||
> +           offset < wpc->iomap.offset ||
> +           offset >= wpc->iomap.offset + wpc->iomap.length ||
> +           wpc->iomap.validity_cookie != seq) {

Can the cookie check go into a gfs2_iomap_valid(inode, iomap) function?

While not strictly necessary, can we then wire that function up to
.iomap_valid() as well?

>                 int ret;
>
>                 memset(&wpc->iomap, 0, sizeof(wpc->iomap));
>                 ret = gfs2_iomap_get(wpc->inode, offset, INT_MAX, &wpc->iomap);
>                 if (ret)
>                         return ret;
> +               wpc->iomap.validity_cookie = seq;

This can go in __gfs2_iomap_get().

>         }
>
>         return iomap_add_to_ioend(wpc, folio, offset, end_pos, len);
> diff --git a/fs/gfs2/incore.h b/fs/gfs2/incore.h
> index 1ff19f87d3bd..997c9de9b4de 100644
> --- a/fs/gfs2/incore.h
> +++ b/fs/gfs2/incore.h
> @@ -414,6 +414,7 @@ struct gfs2_inode {
>         struct gfs2_blkreserv i_res; /* rgrp multi-block reservation */
>         u64 i_goal;     /* goal block for allocations */
>         atomic_t i_sizehint;  /* hint of the write size */
> +       atomic_t i_dealloc_seq; /* bumped when blocks are deallocated */

There is no need for an atomic; see i_es_seq in ext4, for example.

>         struct rw_semaphore i_rw_mutex;
>         struct list_head i_ordered;
>         __be64 *i_hash_cache;
> diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
> index c7777b8565a2..f89e18317f5f 100644
> --- a/fs/gfs2/super.c
> +++ b/fs/gfs2/super.c
> @@ -1551,6 +1551,7 @@ static struct inode *gfs2_alloc_inode(struct super_block *sb)
>         RB_CLEAR_NODE(&ip->i_res.rs_node);
>         ip->i_diskflags = 0;
>         ip->i_rahead = 0;
> +       atomic_set(&ip->i_dealloc_seq, 0);
>         return &ip->i_inode;
>  }
>
> --
> 2.56.0
>

Again, thank you for this posting.

Andreas
