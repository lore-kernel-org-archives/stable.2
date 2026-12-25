Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161981;
	b=eCcBsXenFcn7Jp+AHf+C69W63Z1U1o6wOMb5WXcXVC29JEMxSuaXOE6JHCskdamkX5YM
	 2iM1XusgFt4Jt2Y/+LFuJ0581jLyKbCF0blDkYIOTyER2HQtdbS/0bD3viH9pz/B/tic0
	 0LTzYbgTci19vgK12maaiUtHIhsjDHA144ojX5gtTYFGsop/4GHRWxVv9L9bcYBEuTtfP
	 nm7IagNamkbCH0/P5cK1B3rlUKk/0ibUMikaQyXtpeKiBEdI51aT9ZTD+PXpwxpAvNbyA
	 cFa3C1uqpLBlm05E1VU4IjQbHdQqkzEoVFmkDK9Ogbdi8K2QaN2kYA5oi5RqecU7x7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161981;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Ra6E7RYE1u65TPG0kGjH/XFPqfsZeg/sQgWwwVUig5I=;
	b=ZsjAqB6Tx5xJ36HlkPe7RqO5gtyyI86JUAzm/spBQaVW7dszWqI2PpcDoa5LXMHgwIig
	 UI/7ZUZtzJYiaElBHR1mpRsFHq8vFf+fjUMiRkAqrAO5blkd/S5zXz4q6WMY/y2CTUANT
	 Hc5qyXaj3Z3ozCrP9H4IGfhkgMWw69lz2JkU5w9L3KuMNmLJi3KXDCqBTsdk2/v8vbARq
	 6itRJS0g7uxDGL+FOPS7kMJWG79lfEckdQnCCpxP9m5y/ADj1nCNQo58+AGVA+tIw9Ifm
	 SvHx/IcSm02Zo54VjrxfY2MpsgonvaG5rWA7ABlesnIXFXLzGzY2KS6KSmN4jfsLffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogZ6cka2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7E1606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 01:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogZ6cka2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4445B1F000DB
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 01:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798161981;
	bh=Ra6E7RYE1u65TPG0kGjH/XFPqfsZeg/sQgWwwVUig5I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ogZ6cka2oZc/40NDAz9g/ChEcWE9j02WBp5I5Rx/UyZ0T5oBTh34Q7s2gws0Kq0Rg
	 Efd+z2mA7nsnFHq0RcjKaEXyQ9DejhHgVZUHzN3iv/VjmDa9LZoG/mV/bSn2Gte/Us
	 /9CkSb9hFNTxFpy88gk2+r930rHzFqD5TlfUhuWcPt/lGs9/5Q6FMElU46HRfaaqIW
	 rYwmC7Zopqmvx6GOOhYveO7aa+G9ushY0YHXY8wuo0rFS5On9PpjRbFKmVigdt8u9a
	 V0R7wdMxDcACMyOHaH/PIN/wdra7p/g0Oxq4O3IRDJb6hPQjp2z9QgdJtRv6Km7v0N
	 eHWFBRbvJ/DXw==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so1259995a12.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:26:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENulo7zwU03fU2HQxtyeL9RiVkuZXCavZ9VGGEgvvEXOVCSRhdUiNcXaZfw+uy6+XCE7MbAnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs0msW7V143ks4ibgp/ViJyy4DcPv/XKZ5C//v7IITkR+WKKU+
	nQ4AIJ2ny3wNBF6/Xb0gtf8jauX4Y5Yxg5HOTDmGa9lmrnvGY+gXZWqqYoJg6r9aKNRWXHZHn0v
	XdGukps4DpIr+xpkATJYo4dgq8S8b6m0=
X-Received: by 2002:a05:6402:2422:b0:6bd:2ed4:d103 with SMTP id
 4fb4d7f45d1cf-6d2ffabbd70mr5819875a12.33.1798161979971; Thu, 24 Dec 2026
 17:26:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011903.712-1-choam2426@78researchlab.com>
In-Reply-To: <20261224011903.712-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:26:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEJ2_m7qjaz4Ah_yHsYfQ_9F7uA2GKJMg91kryqkGDOwEg3e7AuDElfGM
Message-ID: <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -2207,23 +2207,23 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
>
>         smb_break_all_levII_oplock(work, dst_fp, 1);
>
> -       if (!work->tcon->posix_extensions) {
> -               for (i = 0; i < chunk_count; i++) {
> -                       src_off = le64_to_cpu(chunks[i].SourceOffset);
> -                       dst_off = le64_to_cpu(chunks[i].TargetOffset);
> -                       len = le32_to_cpu(chunks[i].Length);
> +       for (i = 0; i < chunk_count; i++) {
> +               src_off = le64_to_cpu(chunks[i].SourceOffset);
> +               dst_off = le64_to_cpu(chunks[i].TargetOffset);
> +               len = le32_to_cpu(chunks[i].Length);
>
> -                       if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
> -                           !ksmbd_vfs_copy_range_valid(dst_off, len))
> -                               return -E2BIG;
> +               if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
> +                   !ksmbd_vfs_copy_range_valid(dst_off, len))
> +                       return -E2BIG;
>
> -                       if (check_lock_range(src_fp->filp, src_off,
> -                                            src_off + len - 1, READ))
> -                               return -EAGAIN;
> -                       if (check_lock_range(dst_fp->filp, dst_off,
> -                                            dst_off + len - 1, WRITE))
> -                               return -EAGAIN;
> -               }
> +               if (!src_fp->is_posix_ctxt &&
> +                   check_lock_range(src_fp->filp, src_off,
> +                                    src_off + len - 1, READ))
> +                       return -EAGAIN;
What about alternate data streams? check_lock_range() would pick up
locks on the default stream. This already happens on non-POSIX trees,
but this patch extends the problem to POSIX-enabled trees. Could you
handle streams as ksmbd_vfs_read() and ksmbd_vfs_write() do? The same
applies to dst_fp.
Thanks for the patch.
