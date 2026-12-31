Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676251;
	b=a6tPtmd3NebOdhHT8DGEiFLLjsttQGEPUn6hnHeyOsSkq/xjeXsgu4SF8F5sFtgd33zf
	 IjsGGYiwhrJ7pzN89DvDm8XeRlDRH+6KhnR25Q2pLqgCI/JuKWGWX90fug/PlUXieBiAc
	 PRt/sYf7xg7FVSZnHEbRRXFQJVlaQKBETNByVWToT0rZptzD24r3msEuUiOPsDRPcGdmZ
	 GFg/97sqWpD0982oHBeerdPXlnkEIfVy/GNhYWLepTEyy6Al16Osj0liGTG6zeYxS+W9q
	 KKETOVpVvwdv17QX/INjwOTk9r51Vj7SvjP3fNMP5yhzCHTP1i+bCYwD1mCXSdgkVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676251;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=cHZaCy1025UYDQ84vnmwjsAE9dO+nHoyQorsVpj7rok=;
	b=wAmp1I3QIxFtx2Hn5fzoF+QsolXHmTgGRPuytC9vyhSml6lisVNwHuHwG9UmVRuAfS7d
	 6GX6h6I/GUeFYa8R5gaUVvjA1lUkuswn/qoDbbWHtB3lfn3TPgYdXrrRAvIB08AeL8gcS
	 V1nIvrwmr60g9Gyl1yfRnkwHVjhY0aE6tgVI0+PolVDTKcabOWP00m2MuQP+GV/mVOJFL
	 8XvB557ayyFs3T3Ye7qwCCWZwzcQRsB7FG7MMTtK5dK/Zt+0lYDgGBYZwFw28QfVpYGuH
	 Irtw5uSy/qKOTXFqIgiV8+OPR/TWvglu/pI1kXCklD/FVabIYXhaOtyy4PBhWpi5BPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoP0jCxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC18606A68D
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoP0jCxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200DE1F000DB
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676251;
	bh=cHZaCy1025UYDQ84vnmwjsAE9dO+nHoyQorsVpj7rok=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZoP0jCxt/O8wjnQ6ulcntyDS25JF+xU2XH2BCWqRELCLtmv2GruxX9R6YRcmsWH48
	 cmB7CeCd2KN16APkAzD8VJx9DlEhOLAru/6P4hghQcgV8HTItk+OfLTKAHykAoYKar
	 SbzvH6i1XRL8qsqQBilnj5AQwUoJdYtY3Xc/tP9UM3dxHjprIxBwq2StTJ7sDlCEd+
	 sQcosZcmApuhls5jFQ4eMMXdtVTfXlE6ef1JfW9PMUdiJOvyB4CfLQNJ1v7y6gZGWT
	 cS0d0w3NGH1q6EX7z8a6YkzPw6lGvCZAqIpiWfJev1feHDBYx9ukeipZKqy/oQKud9
	 wnRZCrcO5k37A==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598f0c533fso1068494666b.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:17:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcn9pW28U4QgYFUB5bLYK22r8llQUxEY0poh4PfRk9c357Wo/5X3FaSWDMt2aT4B4CRMEvQ+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI+20JE4zEo3HULUIA+pJZ5Qt38pfno37cwb/WjVL3uj2CVZYO
	mWzPoMVybt9njvswjuaOLF6N97If4iut/jXAZZG7iOZ2NHqJ44nMnoib50kmkcGt3yFwo80/0d/
	sUELi1uCZFmVnj7YS3TWFGc7CeCpmOJc=
X-Received: by 2002:a17:907:d408:b0:c55:90dd:4aa6 with SMTP id
 a640c23a62f3a-c59ea5fc2admr1579700066b.6.1798676249812; Wed, 30 Dec 2026
 16:17:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230161508.774554-1-icb@fastmail.org>
In-Reply-To: <20261230161508.774554-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:17:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_rjWnmfZZRhFSRe=MnVo8RABCHNmoprONFg+32XYseig@mail.gmail.com>
X-Gm-Features: Aa3M54p6SAVvpMja4E0NDaOvlJ-xh0yvBKMluvODCq8w1RHLVKBoL0bF7sbbjlU
Message-ID: <CAKYAXd_rjWnmfZZRhFSRe=MnVo8RABCHNmoprONFg+32XYseig@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: honour write-through for a named stream
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -583,8 +583,19 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
>
>         if (ksmbd_stream_fd(fp)) {
>                 err = ksmbd_vfs_stream_write(fp, buf, pos, count);
> -               if (!err)
> -                       *written = count;
> +               if (err)
> +                       goto out;
> +               *written = count;
> +               /*
> +                * The stream is part of the metadata, do not wait for all data
> +                * of the file. Some file systems have no fsync for a directory.
> +                */
> +               if (sync && filp->f_op->fsync) {
vfs_fsync_range() already returns -EINVAL if ->fsync is missing.  And
ksmbd_vfs_stream_write() can now return success when count is zero,
but It will call fsync here.

> +                       err = vfs_fsync_range(filp, 0, 0, 0);
> +                       if (err < 0)
> +                               pr_err("fsync failed for filename = %pD, err = %d\n",
> +                                      filp, err);
> +               }
>                 goto out;
>         }
>
>
> base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
> --
> 2.47.3
>
