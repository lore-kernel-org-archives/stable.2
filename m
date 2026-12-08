Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698447;
	b=TYT/shr6Ydjj7obtAYej2hbuPfBgxfMNH2afD508teRxceGTuzZh3EgRtXpZ2bZFP3+1
	 Fi1L+Q71gr0dibmYcfmuWycw660F9QqVQvtQeTu+kQJaFKSGppW0tYhqTCP9EZU5QQE3h
	 UDsZ+N13jI7DwMkSFF+CET4iqHYv+zbvrOyqJXhGzn5je2KfFSbNdvhWVWiPKijUA9Qny
	 bCGz0U2IrqypRxhqROyIaDEFrVDXhSfSNxW6+jCXG1r+ciem6n3ZJ5YCmfkdvPeAdWewJ
	 yT88gzCyn/fRPOlbbe1xt+cYNp7FPi56gP71GObAJp6aSHuUosyCVEaB+iQIFVDfs9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
	b=nYC2J5hT/Tp0V96K9+K0YvoeTcp6thotpk2kl1DAjhT4WCBb0njRa9kmFYbIRPqjeRoH
	 B3A+c4TAzD0K505m4WTQUA3F8/qBKhE2ZVWh+5ubbQjur+HjOXbB8UpuT1yJhSqEn9wC8
	 JQnup4HgGNozXBGy9JMMy9oLR3ZM+SsE6qk+oawzK1X3ZPYDOApVaGy9Zpiya1/XYAE2F
	 Jko1Mff05iqkdri0jDN68plU4XX3+cBOPmqowIyBKVdCA6jkasq2qITzpZ3AYLM3pMDMb
	 HlInlRzaLKU75Xlrppnx1jjpj7XumjBHVlboLDpacd8jXK5hyZsp8J0EiIYp8swAlpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7x1Rz+d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17191606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17191606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7x1Rz+d
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so3101555e9.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 18:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698445; cv=none;
        d=google.com; s=arc-20260327;
        b=pTJx35apq9NTUSwd4mNk5SiMtN4nq3MGubtQ4jWZxZt97g0Juh1O/T9EKQnPtnwcbQ
         WrLi3wwRFKsrgtEnV6D3FeLuBpjauYNLyMj6NmF1mG6W9tnfHMqYC37UEX/Ks+d9i6An
         rmRu97yyxyVHL8ODQ/Ak0Xm1/+dK6BXEPJROWcZkAiyjONEcPBUHnAoRozJpXI4KExim
         PKT33dt8sIwTw+PQ+bl4HYhSUwWUlGcSQDtVpGv28ftVEzMOSshCmFP/JFyOvBYBnki6
         nYU5BSKtk6NoAjMzUC1zjEzT/XgLaH965eoZEs/ytnvQN9TCI+ZCpObC7ON7sjqpHJk6
         hIeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
        fh=SERLipAEfwHsffJK7y9lJGuchfEJF5yRVhUv4Ap6PRo=;
        b=fT3M6t1Fz3OuWzOpciwSkR1eRtTCfzeTU/PzWgBLb2aIsuqXFz3/JDku/LfzqZayF8
         YgzYwXMuwySEJFjhVfSYWAl3FfH7SAoY9JFOy/kVfIXzPhajLUSlbngNiBTBJ3GN5zGl
         k4SUTo+rUaA7eMllhPNUnx2z5SwL1TwmrdSUQPWYayiRIZudMefRKkAOxqcNZpR+Bc6+
         y7fEBjEfzPH2MmJIN/5lGdEHNqVa4dNhYcbkuoZT0yY8JcvJS/pFkibF1M7KNmP/X2vc
         APcCtb4rbK1RCT0yyFdq4toWirlaOP8ubatwrwiarLl2q5CLXfs0zYeoOUoTZDJu2tvi
         N5fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698445; x=1797303245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
        b=M7x1Rz+d+AaHKjYtztc6cbec414I45fVx/1oP0ayB0io3VBbLifDvXLtHkk1HjCdR4
         g0DWPOmulZhCjs2EbAVv5qzrqTziqPys/DKBO73t9+T3HXprQvuyT8qDPeF+SCv3cPr8
         rwiS+VxhS17uGWqzO7U/xTGpxh67OzhjNCypk49whxhqWxN1Qs6IfJi1qNZefSoLAG58
         8B3g2dA2DX0u5L3J0zpm9s+2zJGWSCEt9LBfTwKaCbn2OpuaOsW5JOx8uGWptXbomcVI
         Xb+SDtm8JeJ4TBOwIL1W+QLOIEFm8bxZFBZBVfkKGDKMrzj9B0ogP1jgjAss2J3SGfwQ
         IHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698445; x=1797303245;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
        b=F7oyacfPKLvXqr3q5lme/bq2EGDfXrugRUYZkwsHHJ/vN8Zz/2P/q6kKTLkX2Ma+sC
         681w81P7jOYWW1nL7rm1HNIrGtLFsmed2H8AhYBYVjt/lyTm7bnu7UgoetNhQwMmnZ/0
         QkQh6PMjWpTyKKD5IIBOzI/jot8y47ys7nC0wH9ZstVhu/NnirYpcw8nw3zkXLlUo+eo
         eAWrZdhlVSXIuYkVgPYNPluZ2+l/wqh4tW3saaLNNk1QxDfc0OGjOGF/wHS/HNetPrfA
         ceTD8X9zJHTtWvyzYDnUlc/JVRWQ5IGElk0Ut9gaOfdGHt4epZrPOFiIHsq9YxlAugnW
         8O3g==
X-Forwarded-Encrypted: i=1; AL+hErGxLSXWN7jIehDFj9B6x3kXCwaAc2NrCC95aDXYx3rHZ/Si7Fln3OWGMybfeKsdYIAGKLKcrCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYkpBtzYMmfb+KCDBXqS/R5FCJqLCo7jzwZvUCbsHMXHPLj10e
	cwXoH03WqJ0mdH63zdpruFHnOruDpF8HRhVlgaYQZZKpv1wLVNCDEKkT/NzFjediDx8AGI0ZvW1
	E/H5Dzagspm0y1soFt5SfVkU/Skzut14=
X-Gm-Gg: AZFdTZdWJi2S19IZJROFI+IEUXMNHllHG9iPXkD+vaHtCFpdQDmoNi48W7140MnVr5S
	S8a/Y1ngTs7xdUd+QkpDWvTo/VhrlbLO+/VBR3Zd7CfxcwtFQhOfEKDcCmkG0HiHx4I7380mHfx
	uwX3dexmCikHDx7mTGSqDJxzEFJI8ju9rifSpmUorlCgJmEsH0lJNhBsfb5qjnoJt1bi7PLaX7o
	Pq5abLy0rI2cmq/b9Nls90E2D3VJsFKY+bFO5PQR92EVioK9QCnqVPDd9hkmTmkU1BYUSu7RAhN
	qSG12eMPIYskVOttwmfsFnMJvA+AxQTPPLcKmMHJQdg2orYtZzTQqJ1Zw3FPs3JpK5arShxnjZv
	Z9nIm/paGIL/5xxRDrimPtYCV+t9Vjq0v6L6oY9U=
X-Received: by 2002:a05:6000:18a3:b0:4dd:a1ee:20a with SMTP id
 ffacd0b85a97d-4dda1ee026cmr2769291f8f.0.1796698445358; Mon, 07 Dec 2026
 18:54:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org> <20261207111801.3397360-7-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-7-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:53:27 +0800
X-Gm-Features: Aa3M54qHVxpY6u78zCGASBYUoxQZBj72Li2WyD9BwxMUw4CE2AiaLVmR5A65Kxg
Message-ID: <CAHJ8P3+qi0X_sY1aQk=RPMo8dmUZUs1BKX1J4_ZyF2hKX1Pr2w@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 2/5] f2fs: fix to zero post-EOF data on disk in move_range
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
> f2fs_move_file_range() may extend dst's i_size, but it calls
> f2fs_zero_post_eof_page() w/ writeback=3Dfalse, so post-EOF data in dst's
> last block is zeroed only in page cache. If the block isn't cached, e.g.
> after a power cut, stale data on disk is exposed:
>
> 1. write 4096 bytes of 0x5a to dst; fsync
> 2. truncate dst to 4080        // [4080, 4096) zeroed only in page cache
> 3. checkpoint; power cut before data writeback
> 4. after recovery, F2FS_IOC_MOVE_RANGE from src to dst [4096, 8192)
> 5. [4080, 4096) of dst reads 0x5a
>
> The same happens when moving to dst [0, 8192) from a src w/ a hole in
> [0, 4096): the hole is skipped, so dst's last block is kept.
>
> Let's call f2fs_zero_post_eof_page() w/ writeback=3Dtrue to zero it on
> disk. invalidate_lock is held, so neither page fault nor readahead can
> bring stale data back before blocks are exchanged.
>
> Stale post-EOF data may also be left on disk by an old kernel, so it
> needs to be zeroed when extending i_size anyway.
>
> Cc: stable@vger.kernel.org
> Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data bloc=
ks")
> Signed-off-by: Chao Yu <chao@kernel.org>

Reviewed-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
thanks!
> ---
>  fs/f2fs/file.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index cfd5ffbfc324..b15b556f4a40 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -3618,10 +3618,11 @@ static int f2fs_move_file_range(struct file *file=
_in, loff_t pos_in,
>         filemap_invalidate_lock_two(src->i_mapping, dst->i_mapping);
>
>         /*
> -        * Zero the cached data past the old EOF of dst, such as mmap sto=
res
> -        * past EOF, before the move extends dst over it.
> +        * Zero post-EOF data in dst's last block and write it back, so t=
hat
> +        * stale data on disk won't be exposed once dst is extended, even=
 if
> +        * src has a hole there and dst's block is kept.
>          */
> -       ret =3D f2fs_zero_post_eof_page(dst, dst_end, false, false);
> +       ret =3D f2fs_zero_post_eof_page(dst, dst_end, false, true);
>         if (ret)
>                 goto out_inval;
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
