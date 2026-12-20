Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751557;
	b=qsYJCPGGuuRFEYIdJTacv0B/TqPRx/YTxNqg5zEbnWoceQyMCJzDH+C8tIIM8KslivEy
	 7ffs2Ry39J7WOKI8kTUs/H3/q1XsuaDUWA6184eekiGO24owNVhPX1aVmcwAHi9AOlJ6s
	 sZZVag1jBZ+FjwyKxRB/rgnKrslxqB3DhNg54uisEc9pORr3u76dOEvXkG/FwVjElt0+1
	 HiWe6TIa1GPGUxDYxOmWvHeTPur9I0rg0zGbcXEQYGkcoUHwuKOVlbb8gxhx8e1TUH76F
	 DOyliV/0No3x7Vc+UQ1BRgEcQCJg/zcgy3z96fXQfRPF6uNTG+vwa1E9UvfVhC6RNSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
	b=YPzZNro2Bkr1F4mLqphV2EDADtGN43xJZvjChIIVThiLbKTWYN7DFxLFiBA+oADeYvaq
	 EqdKMHFaCUXE5xIe27rvwlGWrh0JVzLJVPZPcy6ZnbK+GVzsrOrDGvEpLULFbi28m8S6t
	 FmzKuntM/5vd/BdtAyeWZm1izeKqDGldu97CYLeP/wrCXbVbJ8YiY807cyN/hkJ/g7mfz
	 WvV2LAJCBaYtn3dET/gsgcuNyqDtp/f9CpzPWwVHJKAdzXcUemehIBt9lRm4FiFq4Ed+x
	 ojvezcQAXCJ0azYGpsziCjmEdVKVhKrZq9z7nUrqvdsPbAA/RYX5niAMYnrASbCcKJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DA5606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DA5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so8754427b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751556; cv=none;
        d=google.com; s=arc-20260327;
        b=ABDYwfJvE8txsfmm9JAlc8TgswV43FWF30seuiQhHKlUfXTs61tkkJYoB1BSOSCqDI
         xw1XZkZTL+bpN20M/C04yztJJdNrK3tcopCkUqJH4A9z24526met/QuUh1Mi7RGQ/Idz
         4T33hN0nxmd5hj+J1srlrFtCnH3aCwRqp/H1u13EKAgJgGQwcLQqNCSREPXcHTgFCUz0
         8HObgeuyF+FwO+h7yOLqsvP+sLg8wC14O6bDJ6e1esmk5jdhwhBsDqOVueoHQUbAd1/4
         SpCiBpyNi4Q7M7+jqkS8oD1OGe9xFo7RBq35ZFRxhVf/Fg5hK5JLfdAnmWpWpGgOykFJ
         DCbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        fh=iUYVgimXcGD53sTcmyd5dL6bxoKu7yt1y8+2IxmnGbM=;
        b=YFOm9nUqWoLFTaz1+v6zgPW4KNfpqzIgK7YrrDcQuZnm9JZFuqfYKOlQV78o1/Aup9
         F7ZnNR4Z+BOP50VMrHBQN3CX0nAEB5YP5FE58Z4W8F8yV1sqieMC5cSC1YGpoJ9X0uWK
         x4P+ZpKzSSOHSQiq0c0hTC5Xft8yhPfwQg1B6v6DJ92zpgNHeVFc6OUlR8l7X0dOaGOJ
         rjq4ZTGUiOcg7kbOpaQmMLRePZpz76M3MAM1SM5XAAv7/G7vtZ42bvxNmXtHVPDNGmqq
         gNhsDEgJ3bf0lwdA7rHsigBpnGBE2kulOeIWZNCrZoyB9iRbVzHQ8EzcaIAddTCeV3rD
         4k7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751556; x=1798356356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=rlnVYemr3lPqRolBLEwl03xPI6Ucgf7M1Ge0MV8okE6107CqKy4SouOJr3nOuZMtlA
         7z2HM94AAaJurN5NU6hvJlVG9Js6b25er9uFCZ5njVjCgYke1PBGwPF8gMsm7dGzGNcv
         Lk/Z3Ub2tazZRxPSLEkO3mLl3w23UEKyVKSbDibw7I3OyTGbEI3LlqObyeyPn8jlhkBF
         /HZZButetUc6mNTQKyrPAG4o1pLQ+kgfVepvhqD1AoTi8ckpygwrjslUoK01dOnVtlxh
         s5gUTfeR3XtTPUm9CLvqVYgrYUykZp3xP+5a25JjLUdpVC0e9hERxWgDdMG6UFo5ieYa
         KsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751556; x=1798356356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=PYEGeKOMnb3gunrAKR5SMPVERDeG28BUPNFz7iktvkekOYNSbxiCFDStfcfiAbwEkp
         QtwaI43oUxBhLo7dMXLVmjTiM+ajYMY60nmhG7ajNcWrx+ANJhZjv3yeDrQmvkwPLwTI
         LN0ooi0GJQV+6WVCwnPfQbnFpSyua7AAfVu2jTWP170DCuhS0mK6rlXnOJI5vXhaQBOx
         WdaYjU/ErngJrxkcdv7YmILx5UgZ+gbOi35NC45e2qRmTRzIsTYf5QWOAtpZFvRCsHD2
         FCWuRZWnM4/bELrWOt02I3HZkHklYcbP/yPCycsFWKJJcdKL2+wyxnPjXqpkrmEWWr/3
         pbOg==
X-Forwarded-Encrypted: i=1; AL+hErEiXnV2Ox8hrLmSBZdm3eKqoLHE2GC00WRsRBdizfY7U2hQSNzAU6F9WvnmN59f3b++0KndOr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY/c8bAnRrG2ERQjjmFuLhU7Mu5+EwsgIDbxBbpnHNHPLL/Wt/
	+Z4CphfIw5ZoB8s56vL4KAs51X5aa2I0tkdv9d3cQH1YFg1SpuRUIY2zPInG56VCDXsd0E/qFK7
	uAfbfIa8YOHNE1dG8ajegmbJtgn+ujRA=
X-Gm-Gg: AZFdTZeIpAhmuIB8hZiDpyvAP7gb1v2rS+f62Z+aCdPZ1DZKPyFnL2spTRUaNjeCES6
	OwKB/wGLGE7K6R0ByVMj/L9KleIGJ/S+XhCwk8FBe6ejhFYs3ssjky30kEPAN0irze63KhsAsMK
	YJ4K17ovuOrLb+oO8Cs1Y+vn/KOjOurSjQiiKh7Tjr3C5MJ/ocF8NU5NZQGu+l8PW5aNZQa3B3t
	ESbeZ5NA2E9jhnio2K/8nTtG9tlhidN0mvRELPj1YXLHeZ78IOVquZOILX9SCEMAAcA1FzmblMP
	mA8Fyk99UZPsWMBJWa06Jl3SkqUs52gESdCNTeOYl2B9TNGWwrtXO3fsbQrJyCcSSi/Qtrw6y1x
	WAa4cc14HRDNAF2ng4e0q3iOY8nII/GfKFkEZU4xpwIypmJ4NRPaNCW/d/9g=
X-Received: by 2002:a05:690c:e650:20b0:8b7:b6dd:f77d with SMTP id
 00721157ae682-8b8e327b133mr8283557b3.13.1797751556142; Sat, 19 Dec 2026
 23:25:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
 <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
In-Reply-To: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:44 +0800
X-Gm-Features: Aa3M54rhfMT0Fp1f0b7cOVLEg1UpA97dsocNYtuNvrRilESXCWEL6XuHc8gDveI
Message-ID: <CAAwbnpeMNGC8B67=j4xaMrDmHxn1b0s-ja_XRnFrZzh5shtqEQ@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
