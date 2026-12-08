Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698744;
	b=qh/F2w9mhkPpOa8TviestzKNkct2tP7gQpURtxGMZdY9l1qxyKonWP4+pwHAID3sOy5p
	 JCKwQJ9e9O8rqsOE8X4W1gzCSdQAsCwnO5977YuNY+iA3VM+AbMgaws56mRIx9t2Pt3Is
	 HHr5Us9nZuiuWGXCtfLMPqIz484P9vyu4CIFh1vrIrQTOe437myN606p3Vg6DdQOHtDSb
	 cyougiCg6ddlzCSmta1imIXfAU8Wz3NUwz1QZvHquRAqusXGrVdgAMMZAwY0zqqlE/sCm
	 79qI0744XpU5fOl905xpnij1eTBfltt8fcYjtme7ROANoMVNNt9oGTGFeCwBzEIYv1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
	b=MYtDfD6EkcjoM5cxMXd+fF6zFj0C5KXqdktPMgCrQ1dc+D3gL0jZbq5DYwXp/W8Agszm
	 vObc9VE+aD3hmeTc6VKXNc7T3K1war31flpgyrod4liRXe85+JmsqERHiQfOhWl11KtMd
	 hBEe8EgU+BzI6kqk/qKnUCDNJOMZzkL5Elab3rCK7xbhS0q7Q7WtP17fX/8+1RE+OA5kF
	 FJDaVI31iOba71lAo0oSrXh5QmJcwr5RAJDO7VkQvw4iT7b5PvVLKVOP/PbQLFwOUV8R/
	 5NyCkqJw3RVB+E8C2v45S4ICgADAsXJjzRt0+FzC3nmG286FcoyFVXwjlgTMLLKxq9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVDjybQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EF1606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVDjybQM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso10560205e9.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 18:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698742; cv=none;
        d=google.com; s=arc-20260327;
        b=GZXL1egkEda6C1BMCZo93n1/Nv8soM6TALiaq0aoR9NIKe2Jr5GzefIfRzUsgS03aT
         LlVEARfvXHomJ/ijiVsSwbmCQPmLC84xQlwT7IlBL0vMXuF5UnM5Gg48jXiTZqbt/AQ1
         8E2sPv9TP6TZunSoi9EZmETPK+xEHAXVOUv49lxCJGzWH/GXIN1mwr3IPwSwBf4XBI3P
         p/EEUiFViaBeCPZ0AON6MZr6KlapZJ8RzKMDyZ6sL3pXnXwvLRkasENbmaKd3dVXkTJy
         ik7xh0FShNMdc83O9KwbekuSR6DJLSaBL4v68UXlW9+Uu4Zln7sB7l1KYMBRJJf9CeOO
         NqOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
        fh=lD94pqL/QB96soBzAf8S2apz+ofrJIqYukn7blLqais=;
        b=QZTT9weB8M02z9aRbtC9ry6zqNVhtNwxUYLj1EyI55t5filrSBl78PqqPVUqUVL7rl
         X55+guJrcyTxeo2Nm1BR0FtPRlgyWSX97JjJpMaKIw4uoTG9bnKBgHFqv3wD8q/8x8wE
         OARODYttqjy3N8tNZbIynVKY6kmi5blRHjH+mpo2INyssKZEDdwdckUzGvQfhNV7KFtl
         aPtu65jL4T5/Lcz8uofP+UnICs0uUtk+XTVrkJgAslmlUrsrhgxQyEUIL3hVOsFJcY+M
         KsGwj1nolLSFUk/rqPXqiwD7kj4RBjqfz9lTn+rTYXmV0s9EFQW77LlACcFXqt+lGr6p
         nYsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698742; x=1797303542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
        b=yVDjybQMMGtL146O8BVqObS9kSesY+w60ZN4JscSiCf8Gx8e67uUPRScqZ6baSzTzm
         Aqip+0R2dVcXDAQSy0mePYQslf/HASBfJv8/Nqxi9mQCXZxfXiO9xDMuWz5LJv5vDyLX
         X1LIQZX5L4LN0182029R/S25py/RhZScmQm/6lpHJRX6EnCu5CZpO1PvKKBcXwfXyRdJ
         B5RsitKQAivwCzNjxZfuIOQOSyz5xdIOo9Xx9KuhgVNc8bKC3K0q/ZnSfA56CbWrte6u
         cZf6PieNE8bWU7mJdl0XNqdypKWK7G4/VcS8vKxVdB4Z1QvhHAgq9x1wcn5dkPjo2oT+
         qWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698742; x=1797303542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
        b=cFVdPW7z4bLjSvoBWPaBXus8jgsDnoyh7Sv6P/QezYb/+roiTsXp43HPG20DlLkrG4
         /3MvNuxJHai3zgngWUurJfm+GmvwDNqSKVsiENGx/x/1nrgbUHODLCLx9EGigujEyJKr
         VPxXv3Gx1ZaJHVS/FmfjpGP8bLh+UJ7W966+ePRWdgwsRqt2LICVE+r1LaZSfNj1Rcu3
         lhr6q3MUMO/ayq16aQcvflFqi4aPFPLaO7eU2NzFzlKyAS0YxwVVnQoV+wbmTXxn3fH8
         akLB/rGTbgK+T6S6jk9QDWngwhIOcfCDbr4Wxi2wSr/Y15yMyEurl++7cMHnhSjS3gsj
         CNfA==
X-Forwarded-Encrypted: i=1; AL+hErH4PfiKP538SRafUBVK2JwpoH3E+wc9Vkou1Nyu7GmGdQy8PTM6FW5z5M5Oqv/iNEF7vtP5Rtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8tsjg7cE/2Fi7xZprPM5GN4L/gMBwEDpWUmx8+YTFhCNYAo0+
	pUVYg0wusmAZngMRbbLKDTFogWfRLA+TCQ7+GPKhscU7qhrS1rkFSKXoDEpybRX397mrWonkX+8
	WciT/+YviFjcIFwrl4AcXl4gTAjhGxQo=
X-Gm-Gg: AZFdTZf52NFU2xMKOR6izM/Cy+osediXUUm2SsS8mPtEa6PfWCWVPP+QPjqT1BS37VW
	QurB/HSCejNt7oABg4Dz3Q71it2JcIyRhZjocrVIaz6fSDnk4rGJ6sRpOJB70d5qwO0qI+6q0IQ
	8JMLNhA7z9Wmzrw7bNvdovotis/hJbZIPqJpgsCEpPgC5eEeY2DaOAxHPCqVF/TfslAPB6io21R
	/3/l+g6f7enAWUzx45uZAdv0wbIhVjvY4ZXcUmt7D15iapvx1e7nh34VDU3lrqKFHeD9OUlavuE
	v3W2nTXk/CZvxFUXUMz0Qtwq7ONYpq0Ww333YiQRgq7CPAz2KZX97ADKoXb8SKhC1uXFaMwJKiY
	EtO06HhZT6qeGUmBZy8WZMHYcDr8qUq1Bxbm3gA==
X-Received: by 2002:a05:6000:4b03:b0:4a6:9f2f:4151 with SMTP id
 ffacd0b85a97d-4d422573c54mr19391973f8f.0.1796698741966; Mon, 07 Dec 2026
 18:59:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org> <20261207111801.3397360-8-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-8-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:58:25 +0800
X-Gm-Features: Aa3M54q6b2NAywoIT30dtQxPAfyeaQNddOhc6qsj-OQrtGdGjEXd2n8-T2ASITo
Message-ID: <CAHJ8P3LZJZMXhH9g=h3ekeNRZnFeN5PEYo+qnqSSj_JK2mFMYQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 3/5] f2fs: fix to avoid zeroing post-EOF data
 of atomic file via original inode
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
=E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=A5=E5=91=A8=E4=B8=80 19:24=E5=86=
=99=E9=81=93=EF=BC=9A
>
> From: Chao Yu <chao@kernel.org>
>
> ftruncate(), fallocate() w/ mode 0 and write past EOF can extend i_size
> of an atomic file, then f2fs_zero_post_eof_page() zeroes post-EOF data
> of the last block and writes it back via the original inode, however:
>
> - once the last block was written back to cow_inode, it loses its atomic
> flag, so its uncommitted data is written to the original inode, which
> can't be rolled back by aborting the atomic write.
> - fill_zero() reserves block for the original inode outside the atomic
> write.
>
> e.g.
> 1. create a 4080-byte file w/ 0x41; fsync
> 2. ioctl(F2FS_IOC_START_ATOMIC_WRITE)
> 3. pwrite 16 bytes of 0x42 at offset 0
> 4. sync_file_range() writes the block back to cow_inode
> 5. ftruncate(fd, 8192), fallocate(fd, 0, 4096, 4096), or pwrite past EOF
> 6. ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> 7. [0, 16) of the original file is 0x42
>
> SQLite may hit this w/ 16KB blocks: its file size is aligned to its 4KB
> page size, not to the block size, so appending a page in the atomic
> write zeroes the partial last block via the write path.
>
> Atomic data will be committed from cow_inode, so let's skip zeroing
> post-EOF data via the original inode for atomic file in
> f2fs_zero_post_eof_page().
>
> Cc: stable@vger.kernel.org
> Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file=
 size")
> Fixes: fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
> Signed-off-by: Chao Yu <chao@kernel.org>

Reviewed-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
thanks!

> ---
>  fs/f2fs/file.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index b15b556f4a40..376576c1d283 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -86,7 +86,12 @@ static int f2fs_zero_post_eof_page(struct inode *inode=
,
>         if (lock)
>                 filemap_invalidate_unlock(inode->i_mapping);
>
> -       if (!writeback)
> +       /*
> +        * Don't zero post-EOF data of atomic file via the original inode=
, its
> +        * last block may hold uncommitted data, and atomic data will be
> +        * committed from cow_inode.
> +        */
> +       if (!writeback || f2fs_is_atomic_file(inode))
>                 return 0;
>
>         return do_zero_post_eof_page(inode, new_size);
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
