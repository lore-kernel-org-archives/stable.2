Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343519;
	b=5aJtiAAsD4C+nsnq3sBz2pqG6b3VByTYOQ467HXExhX6uZ4yp9qz1iUyXI4L+fxP3qMt
	 XTytKA+jNdkOoG48Vk0ZEP0guwRYv5Gqw1zwyij74RLp9SIeE0F/lZx7SUaIzTCq3eNjt
	 Bc2XUNLt5dGmeX5bacgFz3cQc5tZNT9NKXEWkO8TwGnc9KJgfyWG+130hdpZWfSduldwj
	 HAXe92B8EGuJ0TfMRgN2Ldv4aDcW0FMr90lXGaK5fyhXOzQo3pvR8D/RS7HichhEnlc04
	 p0uUFQcSmv9+HT5sjv5naYugQrh+Ty0fhjLWCv/mr7dqUjBo+WJaqbaBJIFmCTrpSwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343519;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=oXOpaM0uD+Fnww4uR0N+orwMmrvABXaPwBrh4iloO9E=;
	b=I09IuZEiB8JlNlgf3BdYimD9cLYfO4BJjTR4GyYDaCTHAYpTIsUHLkhGwFusL3vkiMr9
	 X9WqFGsWNJ6SQY65Pd0ePGtBMDuS0H+064kz2vmgTpo1ddbdL6f1NWY4Xme/49qLwE/kB
	 3Vkd/AHqmbVtbPaFIXKiPsKRiE0ADRISXFk+sBcS/M9arY+YQB83oax8CmGiBT9H2iCTJ
	 98XS/FqaBObPoItCstS3/Z1ApxsQRppegd/IRBsfQ2h7rDB+5Okq8JWtRTwZjDTsm2Usq
	 21Uj73N8bSaWo6PrslfU/7f4syHADe2967Y3IVyS/pAr4XFKu/zo/s3NrPVcUcFo9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atp17Mhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D84B606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atp17Mhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD051F000CE
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343519;
	bh=oXOpaM0uD+Fnww4uR0N+orwMmrvABXaPwBrh4iloO9E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=atp17Mhj4Ef3WzOSYEZ3a1TDicZ6+3B8a9UKSYxy+mmhw7bBuU39kjcXcVnB5Q0r7
	 MX6BcxfFFiTrVpIPS8ng9qG0CicnZ/z3jwWq+F1udo23AuJRZIRIBuG8may8FX9wDp
	 dHtW8DylAlr19bj+enU3ABWroC09XQvbf5gs6kLcyvB1VjKQ1Wr69B7M5aMwBfcP6R
	 d77lZ3TcULJuH6oB8aSXGBguASra5liSuYNJoI6dRKZYvXbOejKJX9l2RsyPFi86xF
	 q8JGuSSLh0pywfcOov3BlcbMeGM66QZjFaxo3iFPERoM9YXGdDRHLRW4hX/RAK8TVQ
	 PdtrkHiXBYMaw==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5118deebcfso72971366b.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:18:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7EY7eKZi0z9COam+uwdV3nww0kRZT5dM2l8J4LBz1DP/CjtOdzVLmW0/so8uVQ0SoyXBCaiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KPAPUSRiIjxsaD2mgtkgVM53r4W6O3fcUg3B2LdUQgWW0KyfE
	8U6dobdi38UEFOmvW1cWcr+nkuCun/NNdWoQPMqxTVSl5XmVBWaNOFykp0xfX+Psd6aw3YgoMPR
	aVK66npNKr1zSua80ROw+9Ft1EGJ6U2A=
X-Received: by 2002:a17:906:ef07:b0:c40:4965:72bd with SMTP id
 a640c23a62f3a-c52621f952bmr14355566b.19.1796343518200; Thu, 03 Dec 2026
 16:18:38 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203141229.3570996-1-icb@fastmail.org>
In-Reply-To: <20261203141229.3570996-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 09:18:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com>
X-Gm-Features: Aa3M54rbgEGnyAXi28gZqAFHhr2zzV7zGYxAHQWzjLQ8T0bJ3Oc847fEpk0qct0
Message-ID: <CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: use wrap-safe durable handle deadlines
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
> index bc1955b87855..26e10093b2ae 100644
> --- a/fs/smb/server/vfs_cache.h
> +++ b/fs/smb/server/vfs_cache.h
> @@ -152,7 +152,7 @@ struct ksmbd_file {
>         bool                            stream_del_pending;
>
>         unsigned int                    durable_timeout;
> -       unsigned int                    durable_scavenger_timeout;
> +       unsigned long                   durable_scavenger_timeout;
Could an expired durable handle become reconnectable again on 32-bit
systems? The scavenger skips handles with refcount > 1 and can exit
when none are eligible, leaving the handle in global_ft. After more
than 2^31 ticks, time_after() can treat its deadline as not expired.
Could we store the deadline as u64 and use get_jiffies_64() with
time_after64() and time_after_eq64() for the lookup and scavenger
comparisons?

>         /* CREATE action returned when this durable handle was established. */
>         __le32                          create_action;
>
>
> base-commit: 030c481c019bec1fcb3fd66287ad80dfbdc1b62f
> --
> 2.47.3
>
>
