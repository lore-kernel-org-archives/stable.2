Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159659;
	b=On5qECAr8k+XNr4AUyGH8UO3ZrFGn+ih+cg0yTQuG6/Zg82bQ1pgAdURrGzAEClYI2dI
	 8AtVt8uhLyJ0fyW6yfMHAOSFHsdGia+xejt3jNnJsiBnOPbqa7aioDh1zgLOgmgpX+1hm
	 22ZvMW8dm/69mh0OnT6NVqrtItLVwFB6e9nB/FgUQ2/hXH7DhAJPd7HY7M4FfTxm4doAf
	 OaD84fR7PAJkGkE1nuN+37Ic0ICeSKFt5UZmjiXOdcjKUeR6kCEFIWO2nak7IRa3deC6y
	 OVKcOKz308E+fr8tZ6Qo6WUG4rSzteZx334S+m8ACHxffKj1nP/G/ElY53GfTpIFCcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159659;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E6N7iHowQkTRcH+v/WNteHaFhTv6NA+FgaSrGOZ2NiA=;
	b=uG1565vFmyj+PseZeeJoeejBsbOMkVQEo6L6V5XEUnNbqjpMlvzAXLjkPDavj/uMfewf
	 8zxkBlyzVcabnCDBlM1SF6HQwbOxI7cMFFCAujEKwAdHRuBYLrRbU1svrYygzaWoa1R9y
	 9PXy1p8ejSg/YSi4QLKDtDE2XaVndOZ78o+ZYVx1FZidz1QN6net9gQK/ZfM7yS4w8roF
	 B82ybMyn4tqcuHX8yYAIEUNDyThoW8ejUGNQyfp34YQO6Y47Y1oFHwVTKfUkTpDVySSjg
	 B/43FI7IxbQIIwBsDGkXhSib0PDDx5V3bQFP+IN8SPQe8zdgxzJ0ZLREImXIKPhHTMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcZ5ilXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C01606A324
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcZ5ilXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1747F1F000DA
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798159659;
	bh=E6N7iHowQkTRcH+v/WNteHaFhTv6NA+FgaSrGOZ2NiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IcZ5ilXuR9Mi2Z4HqOOWCbmthy/TotDE8z6rFm5SvhLsXw0fAvkOyP8D17g6qRfhW
	 PWYw8ftN4iO2fyQKMbYoeMYW4uxVC8pPDtoONuI1k8Uo+XuJ2irjoC3PkU8dJwUdX8
	 nh+N+fan1/d3lxd62lf+K1ZddmAQB+mx+Kd3azb/+EDseVDDnFGerNw1fqxmVn7r1p
	 wv5I+b9tkTsMVVXi1yxLdnXIRG0UaGh8rV4Hx6pURKZKM/rPDLTV2WIj7rT5ChfFVD
	 8no3EPKCNuDlWt2I4LIYH9tzLnvKSh6tgu+7Pm8lhFBYSrqLouLhSmtTBFcRqefS/F
	 /D6Nsol7j/abg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c525b413cceso534064966b.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:47:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG55XxstsawZjmu9CS/gYj01zc40XIq6MMhJAt36RUQD6pB0VF6G2WRxpFu46EP9YgFZpVcMhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvWj04SkGeIAcs6KpZAxSNdcUSVTbHhswRGytLwDL2nTmZtBaH
	lQFiMlCtGXUiUh8b8m66PjVxMsltldXAzDP2tRmOHhSnFXC7Mzos33rnpGEW1Y/d6E+o4Kg94T6
	cVTBy8KHF+Svoxw+jIylGbwNcJrYEC/c=
X-Received: by 2002:a17:907:180a:b0:c55:4b52:67ac with SMTP id
 a640c23a62f3a-c59ea82575emr663144866b.42.1798159657752; Thu, 24 Dec 2026
 16:47:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224163013.3317969-1-liubaolin12138@163.com>
In-Reply-To: <20261224163013.3317969-1-liubaolin12138@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 09:47:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd91CwMaj9ernS9tTNA6njfzDuY3RK18Q0_4oOF+0nSZSg@mail.gmail.com>
X-Gm-Features: Aa3M54oyXas_hhy6qp1E2EdXNDzJX64nYYSlMqovEC9vbuHDNgsCRdTHUewlyf8
Message-ID: <CAKYAXd91CwMaj9ernS9tTNA6njfzDuY3RK18Q0_4oOF+0nSZSg@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial cluster
To: Baolin Liu <liubaolin12138@163.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	d3nchk@outlook.com, regressions@lists.linux.dev, stable@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 1:30=E2=80=AFAM Baolin Liu <liubaolin12138@163.com>=
 wrote:
>
> Windows sizes $Bad to the volume in bytes, so on a volume that does not
> end on a cluster boundary $Bad covers one cluster more than nr_clusters,
> with its allocated size rounded up to that cluster.  Since commit
> 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount") such
> a volume is mounted read-only.
>
> Accept this layout when the volume does end in a partial cluster, and
> let ntfs_validate_badclus() take the number of clusters $Bad has to
> cover.  Mapped runs are still limited to the volume when the runlist is
> decoded.
>
> Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A=
@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/
> Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Applied it to #ntfs-next.
Thanks!
