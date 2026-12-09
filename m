Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796958;
	b=p2Z1J+NyAB2s719jWxVHf3EDWOdClvkFPun+sPOYxkVlUPCUKlrpQAKKGn2/79zid5Wv
	 hIq+6obXE1TWMm9D4/2La9A5ecwj4QGIjzOb+pdF4No26noEL0vG5BRoYrkNXb5brEu9J
	 FZdaz7qpB2zVMR1hoLhL9pE0kj5fy7YUQPS6yuUt/KSKi0W7ZOqEHQqEVAzBJC/KxIIG/
	 ZjxZlsZkbrMVYCbMTJpK3XLpl5iQYJxV60DXNQQszbtsPjBNWHXiJve7IlpF3T2v1W35W
	 +U9x3XXI6paicYdDR7bnGRWnQlyYkwdRe/YnJxsLyXJ54Uo6sGYDbxmfy+sP9tiE5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796958;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SVOeYkq12Eb+dsGb9WoFnbhmoV0UL58SQtpMEQ0cMpQ=;
	b=xs3FFC5Av3lVUz7Zmf4UWJZcMp1R1Z5iS6FOgrujTlaw5qiNFJa96b34U5G3T0LZYCFh
	 0gNLky6wTsOOpT4bVcZljXHJ94oYplvYuOVp4Ltq9y8VM+zNJuT/a5EC6KSt8AO9+WrYb
	 0a9C1maYPCnNFMDunCHpNo6LuRxAIUN+zEizsg0ldvax6wzBbEYjgbmbUsVPpGQR5M9k0
	 zGuFsHciqsJwFMOMZ6o5TlbJjrBqOS20MprDwROJFtIfrgeNcMc5PlHJ25QAsotO+8pbn
	 G9sXtUo5xT1X2vREKyQ1UKJazgEus8SOwl7KzM1uhKae1oYCu14eK0qh9U5482kzieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7DE5CqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63E5606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7DE5CqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DD61F00A11
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796957;
	bh=SVOeYkq12Eb+dsGb9WoFnbhmoV0UL58SQtpMEQ0cMpQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E7DE5CqMbYhhYmJOEC6GkONvKaV3v0SywyXLMAyQFW/BQhky44RT4cU3PqHZ3XP8m
	 7W96Yh9dxyvVuaxGGTqxWkocCrMbKC5Yr0UXNohp+CTJKQIrR5/cEKdWtXf8lUrQbp
	 WFeUnEDEKE2GpwAJxFTMTmaNvebLbWysWwPKOTw1kIO79xzuhQfX5RyU1rLpiX7jqa
	 iccQ/Z53tR5JTHlEbfCuzpEP3FGCx0QI6tAd7Cj6aL6cwtWJyuEIlp9AKdI2Je6X/G
	 LgrQ9pdBJ07Gh35qSaJZqV/E+N2YA6mbnTZ1iSL5K1KziSga3eZOhptbOR5p+Zi/qy
	 g9xkYAto2xadg==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so631042a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 22:15:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqiw1g4phlyhGzZEvsHbjHuFnkOcPQzIOWKF93epBOjzY/1qUmDsKLx/9s2cPv1N6VT31NRXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVd/yFCHBLI+cCI0jbvJN6Yi+/UUpboLrApopDNiP+P/7IfthD
	5ZQXS0paOqlS6kHi+0e3wFUYAMCWejTvjsGYYOcYo1irjlQW+OyPgg5CLIbS+FChhq2woV8jSRV
	NPB/enWgmQxfdeNgF/8MMesocjBbtzv4=
X-Received: by 2002:a05:6402:1f07:b0:6bc:a8dc:5503 with SMTP id
 4fb4d7f45d1cf-6be65e2ae30mr945149a12.13.1796796956413; Tue, 08 Dec 2026
 22:15:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207170958.3058447-1-icb@fastmail.org>
In-Reply-To: <20261207170958.3058447-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 15:15:43 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-au+qakCjpf1owMD8WGyXMN0YVmnUXg-4CQnQ1jzD6Og@mail.gmail.com>
X-Gm-Features: Aa3M54oF0zLTWJN8DLfiUqv7m_NpZjl4Pj4rRViQbcN6lifPCHTP_BDzvuuHwSI
Message-ID: <CAKYAXd-au+qakCjpf1owMD8WGyXMN0YVmnUXg-4CQnQ1jzD6Og@mail.gmail.com>
Subject: Re: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Gael Blivet <gael.blivet@gmail.com>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -5470,6 +5545,19 @@ int smb2_open(struct ksmbd_work *work)
>                 goto err_out;
>         }
>
> +       /*
> +        * A delete-on-close open needs the rights to remove the stream. An
> +        * open that wrote the stream already had them. Check before the share
> +        * mode check and the oplock break, like the other access checks.
> +        */
> +       if (stream_name && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
> +           !stream_wrote &&
> +           ksmbd_vfs_may_remove_stream(&fp->filp->f_path, fp->filp->f_cred)) {
The ksmbd_vfs_may_remove_stream() check can fail after fp has been
added to m_fp_list. During that window, concurrent CREATE can treat
this FP_NEW handle as an existing open in
ksmbd_smb_check_shared_mode() and return STATUS_SHARING_VIOLATION if
the share modes conflict, even though this open will fail the
permission check.

> +               rsp->hdr.Status = STATUS_ACCESS_DENIED;
> +               rc = -EACCES;
> +               goto err_out;
> +       }
> +
>         if (file_present || created)
>                 path_put(&path);
>
