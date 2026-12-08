Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698409;
	b=M74UexcTl7F7nf27RjKnTOfE11YKoe2j7bcgjmnQNjS09c9SKAKBk+I9v4M9mAW13cWs
	 E/5Q+I73dSMNRqmjYyjmBonWzLC1QjzsIdXMpP1lOGUe95wvfMsFasfn6tCo/dcHdPLCD
	 h2Cli2bPm0bHznomcwDbnIOFjYoazY9a/DqhAtSvSkmLuvKlRpJAQn9WQLjq/C4zA9o4N
	 OJzUt2sgM+L12HEyjazGXgXUIA9EjwENac22hhafLSSMJvZJMMjMWi01wOHEteN9KxLJr
	 Jb9e/gCb5gTUTktAyK30caTR9Eq9cM536DzglgmvttD2WcJto7LKfsNgEOoWNMd/wRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
	b=RSs1ImgwVBRjI9sdzP11QmUI9C+IBrZGTLwcjl9bSU2akmv+OezneUDKYd6J9CoVfZlS
	 4apVymy5SJykAS15e5OxMilfeGFtpfR83EFiMLJas2UW6WTFmW+5NkbDE8L8fDDPcZhZP
	 fz66Qmn6Tio/wLqHgZiqRYryUfhNLZTm10ksQsF+x0I2+rlqWF/ZSG/7rzDN3PqYxwGNX
	 2BFC69AUDjLNt2TnSsB/K/6+yVpyY6SDZg5pThai+VI4E6nje4UqspEF7tslNVmCyGqeP
	 q1zlBO/atnJpkCT/wUCELD0XcNjYsGZgquhQL8ztezn8VIGANzDAi6Mw5ZH4zYxzRvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUyzuxXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2AC606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUyzuxXv
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so3101215e9.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 18:53:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698407; cv=none;
        d=google.com; s=arc-20260327;
        b=mx7Cy+aIiAsXJrv+DeQjTBe1dbwencU2FtnBjq094XA7C4hpovATtpaOs+M+renfoP
         yeFnlVR23dF+1qP33gmLgxCOoWP3r4yYNE+N0aMZnG6tGMegCZiygMeD0mtx7WlcWm3O
         0cFnzeFTcAV3YXk4iCbdn1YpGyWCPqNv0Z16+WOJytEgyH0zTteRn+/TxWaxNBuMY7du
         AvJJFfr+odMx4Wza5SsoQoSuqhRRearvF7ZWYsazEAI21an9cZFpkqj8n5ZsfmBKVTeg
         JbFkNRQos2sRcBz9T6CHYhCsmU6hyEE0PdatGLYI2N3lQaKp32k1NYE66uAwyM1G0CJH
         BYPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
        fh=/vkhlE9JmIv0H7IEKl59JK0Sug9RzEGG3TSc7FXrda0=;
        b=DWn8LRF44Qarqaz4bgjQ/q+mWRLokelfYsACMApr/i2WSC1L+o2jr+T9yW5LCwsH3C
         Gl43GUKmS3NID9mFC2rs90oNCZmOCXCe0QdrcXCibnwpMBt44PodZQyjEvrZ2G8pgH2H
         WxmIquO+EqNvzfKS1yxuaLFwyX51x0fy5G28IHtzb78kWKLrsmTPootIvE9Jpl8Hdp75
         C1iIGYZD5sga6wTWJhWcmQ76M9gr2ubNAjbzPvFwsC/whwygUhTZ+NA7BuKmiHJmPpw4
         2Ew2Z++k/U3pE02amSwsDQG8ZYWNrzV+oUI+A8d0nvPQXWF+FVAFJBu8y0hP+09s1ylD
         9AXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698407; x=1797303207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
        b=WUyzuxXvQvGowOdjGw4/2bGW1BlmWDM9jQ7CiZaMy4LKLjL5t36n2tn93xfYLjG2dV
         hXVoBlrzNyL2N5bKr+5Xo4ORtvdHQBZE+zcMvta0o0kILvc4kex4bciztnEW1kglNO7j
         XDyilBCKVat2P1jud+VvAW93SBtmRVt7wGHDjPjXEyjxRgnSzeljEaqGG4pOyrPY032s
         pNYdsmKxpAOGq5D8Yzkc/jdgUQEHqcmUw1u4GfSR3o0gGboyaKcEX0xi9bNTCUJKggij
         pSozL5EsYCfhK19a2h6aqR6lJOCA87YtBtrlrABOBieplvAdIe8NBhqNJjoosuHRiMfD
         VAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698407; x=1797303207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
        b=ATZXVU0KzHre0h5GGEYQ+oxHLyBeL2P1VqqSo/zfUEvT2EGdc2mFqofxlODEccIq68
         wK+o6P9Zvwg3jxOOqb0HxDExBM8RNQmui+aWh2Yg7jNldVnulxFTEXJtsPZ7qCtD8wzE
         kY95umGzx7o7B3AoKSOMHZz03AXVsyWSM7EkbVG+h/Y1bCDusCJ9TaJVBGDz0RvE7b5T
         jv/ggsqlsubam3PVV4F77ciisB3qlWWYwGO13IMTCtmiAJcbIiihvwqS6MB7rJxO41xy
         hhHv6j2OvckJK66gOwndy0FHvPq3hwD9EY+O/+PY1EQ5eafGwaxum6ty/Df3XZl18TE+
         6O/Q==
X-Forwarded-Encrypted: i=1; AL+hErGqPF2tCRAMo+EIzTJp85hkD9/hoCgOvCzS21bnatQWOpbJgKOQvAZ7VONsTAfR8y99XbTRD/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y/JDQKUCjKu2drgRMlUTD6BPTmvhJaAzSz2HobCzOtMi75KGM
	09SlGGCvQi7BXXIgThtf0bONLtm2hf+LVHnemjBur5be8xv4svRdH+JYS0J0BD9F17Wl0aIHzBO
	JAeqafH9Y4NVeATbH6af6mu0gnYWISYc=
X-Gm-Gg: AZFdTZcukHm9A0eZ1g4K2zilw9qj24TmK74ODPSc7O8q89RiK8w6zng5tLuHE2+uA+j
	5rC52+kDwiRUV3rxsBL+D0Uk4J3HE/jNhLIe5X1xwPNXOaALDJL122WoPuKYCGiys7CPNunhNva
	xWxhjbhG/JFwwBSfKJ7L044Uya402DUcWgREKSUehokATYqDA3fizmgrCEXEnxZsEYN+KbbbRYz
	e0dbEeUQInXeykEke8YCsynRAmqpTX0zc+8NRhzhGJl0QEbFEcTkuMYiD3wkzyVEZ+bNx7ZktU8
	nuw8h4qNgXDhMp67hnzHV9kyU4k3Beb9BE2ALoajxdeYgmp9GCyJSK1f0/GjNazg5Mfpyrue2h/
	3MrOkzKg11unZlSNBaf7qxOVlTSvpNNhD9w5P+g==
X-Received: by 2002:a05:600c:6c05:b0:4bb:b39d:d447 with SMTP id
 5b1f17b1804b1-4bbf10a4ec3mr130134915e9.1.1796698406983; Mon, 07 Dec 2026
 18:53:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:52:50 +0800
X-Gm-Features: Aa3M54oKQYphvEGSGNruoJrERznYBiHamTylMlaHuXqiNhLwmrmmb4QF9T0sarE
Message-ID: <CAHJ8P3+Wqc8YRQuuk=mKePg=kqWLSMR32n9XvfpKSOxh+TsouQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 1/5] f2fs: fix to zero post-EOF data on disk in zero_range
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
=E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=A5=E5=91=A8=E4=B8=80 19:18=E5=86=
=99=E9=81=93=EF=BC=9A
>
> From: Chao Yu <chao@kernel.org>
>
> Commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
> zeros and writes back post-EOF data of the last page when extending i_siz=
e
> via truncate, fallocate and write, however, f2fs_zero_range() w/o
> FALLOC_FL_KEEP_SIZE still calls f2fs_zero_post_eof_page() w/
> writeback=3Dfalse, so it only zeros cached page, then it zeros
> [offset, offset + len) and extends i_size, but [i_size, offset) in the
> last block was never zeroed on disk.
>
> So stale data in the last block can be exposed after i_size is extended,
> e.g.:
>
> 1. write 4096 bytes to file w/ 0x5a; fsync
> 2. truncate to 4080 -> tail of the last page is zeroed only in pagecache
> 3. checkpoint (i_size=3D4080 persisted); power cut before data writeback
> 4. after POR: fallocate -z 4096 4096, or fallocate -z 4088 4096
> 5. [4080,4096) or [4080,4088) exposes old data
>
> Let's call f2fs_zero_post_eof_page() w/ writeback=3Dtrue in
> f2fs_zero_range() if i_size will be extended to fix this issue.
>
> Note that even if truncation zeroes post-EOF data on disk when shrinking
> i_size, stale post-EOF data may still exist on disk, e.g. it was left by
> an old kernel, so it still needs to be zeroed when extending i_size.
>
> Cc: stable@vger.kernel.org
> Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file=
 size")
> Signed-off-by: Chao Yu <chao@kernel.org>

Reviewed-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
thanks!
> ---
>  fs/f2fs/file.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index fcf326e3d19b..cfd5ffbfc324 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1971,7 +1971,13 @@ static int f2fs_zero_range(struct inode *inode, lo=
ff_t offset, loff_t len,
>         if (ret)
>                 return ret;
>
> -       ret =3D f2fs_zero_post_eof_page(inode, offset + len, true, false)=
;
> +       /*
> +        * If i_size will be extended, zero post-EOF data in the last pag=
e
> +        * and write it back, so that stale data in range of [i_size, off=
set)
> +        * won't be exposed after i_size is extended.
> +        */
> +       ret =3D f2fs_zero_post_eof_page(inode, offset + len, true,
> +                                     !(mode & FALLOC_FL_KEEP_SIZE));
>         if (ret)
>                 return ret;
>
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
