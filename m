Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751462;
	b=RUJz1kS8MMQaCFjJLFsUt0Id8Cf20EsWn1v3bKamlmeH65CmGb8t3wwBCnVrV9Pp6bMz
	 Rb6G5Fo1lty3UqXOzndp7oL6m+4dr+mGnywgZ1dxzw81MsmaXiJxByOxA2x27aRDoqMsQ
	 hoVocKRZkJIxskgoo/uGATfU9KhaFypiAwjIq6S8cTUUGULvegE21m4FZfwyH7G9rkGA5
	 daNh/U/fVgo4RxkCAvidKOmqs3av8ywhLmxiq0I0Pxi7DM6ZFgA3kPy3r7QPHntieqLwv
	 FwBhcfZjwpDlYVYuBXqU4FB9cMGgGTQ/QBqLeR+zs9zwfiEqsM3UqxYsEJOrxijczxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
	b=wtfX4Empd//17UXvtuyxzX5gyF/VCF9VvRagcv43vpM8PqYc6zgWqLOX92QF+AudRrTx
	 LpqKkjKZwLBDrxGP4aNOdfMAk5vsCJjzsaJdcRvcMOFPCtb/Eu91uI7Op0TDDdPU11JBw
	 +1RWrXu8MvpL17Um+Nob1To4078sRFGE2+mNN7zavpu8f3rd+oSrZXpcOdmX3N+Cs7p04
	 ARJqMZk8MlJSbwvXgh+sq96ou1Cl3OsiqIdUT1ehcFWzmpxKBmlF30W8Vqu0wDWu9HybL
	 hFLTNR8KXYjQpgGfC00DkVneUqVltENE57tZDc7sDuzV7pEfdiPAvxkisFcJQlYCFXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G8W/Y+mN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55B5606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8W/Y+mN
Received: by mail-yx2-f11.google.com with SMTP id 00721157ae682-8b8e5a8e687so478367b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751461; cv=none;
        d=google.com; s=arc-20260327;
        b=OFSNZ+kU6gb+BeIUZF1L1YLEzA3LzlqJQvqOd9FcZScdyAaHl4MJC40lB0JazlhExA
         psCG7YLvtjUnTEC6z6sJNp09Z/u+CJGC4kozH4QWm0NNkjASlod9+6MH7xayMx7yZl+/
         k/GuIY0r1NJxWxzAOhEb18NjuOOXxSKhbG1I5esfg9za9xlfffnZ6FSNlv8FcpXmTYtj
         zad6biDPUk4e+Ja8clb62CKn//cS7P5hxI/4IB8/zrSqOFqKa531WVdhnnepZid58tyo
         QkIaJanrhh+w1PArht6yhcTDAOR3AYWah1e2OftJaPrNMxzuxoWv/94qLJaSr5Z7ptrA
         Z4Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        fh=H9CFivuQj3DtVHsfbpqmyvg/Kx/5QjbLmuI0rOHDvq8=;
        b=TfFDyfWVcUBCJuCxWuOrFwZDSe9Vw0Z6OhLQ7WLWbjX0xaD49BYdRVNs6bIAOtb2ty
         qX4IdUlM2L9VzcCkOWYR8qWeHi+666gUnUTvGcRiaVB/ojJwhnbiQUHfGJxJUs/OUjmM
         spwQHsxMFySwtFyuwO4Kg0VzedIVknqzxlT75LYBa2aEqn7f6zCn73kYG1ly76IhQbM5
         NhaTRKjl/p6ymyY8HtlpDTS4saFOgl4m3p4RWufw1MqDMH3SNy+BUTdo+kboya0VkZe9
         /nckz5zHBvS/qTmsFu6nMo+J/IkL/LJ07LckswhJ4n27pZJwXIXyX5yxEzqJvUdxVWRA
         xAfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751461; x=1798356261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        b=G8W/Y+mNIEUJiUMIEYHoDyQawaxhE/rpjpHZc9Yqq2NMcHw5+rYWpoCXmL835AleHj
         KDdQ3jv+ChZrQrj6uWvEsuur/uOEyfeagHo5DAgFk16+uZSbddywXK2lj3K+GYfxOKVz
         5REkI3HD8ng+Gqx5+MvQeAC6vsEs8GmaSMhSLODhLSdSqqtnbrocbHT5UfjoeTi2NuFJ
         +nWgoWwVh3fEqMdK88AVmkY5d7b0qWqbyVAqoh3qYLT9IsY8MMHw1ZJFRTFglnremQ0N
         9lXlXOKOMgMYFAO6NIxw4dSLWQnBRETyvLhvg9pYuNRCXQnFtFpKZlo72jYE/Cw2LOmt
         ACbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751461; x=1798356261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        b=EGmLFjmaJmJhKb+0OdLwIF4AZwaUtieLwTmUJs5rQPznxx3Eoc1GfRWUBPgAA6KrHe
         1GZ9u6eShpqam1rDt8FhoCn2Csy9qxhfZtoy8iF/25qCW5coOe3UeI0NgeCZX66k9672
         GYhzdwlXL1WH5ikHTCWS2h7EchDQoFuXeS9T8o8zqUX/lHYTMr2fQ5ujIVxqeOh/r2i+
         zBk9Z9baQA+1MXzLnNukNHrWJ6keiUoN5r8JUVO88/AQY+MZzLLgHk13ebQxHKww4zjB
         5kSPWzOOELXGmk05xRmPzq4Upm9ja6MRtyUdSUSr5OC6ukPXA0pWfSi/TsNpBMVC4zUj
         bR4A==
X-Forwarded-Encrypted: i=1; AL+hErEYu3B6nTi67iis+ftHPPKMBawngXMVYpxvwSyfXc8/8W+wcRYnr6+DFS616QjThFt/xPtD+Qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiORaReogtC4IkwTcu2H/bV9FkZoZLincNGOxf6BvIWTXsVNHN
	EVLJ6wZN4IuCRs8fbbku7Rh71RzRpFpDAYuy/cRnTYcRaGlIrEy/ONB/D6bxt73Zqmq6HksY4yl
	0eVQjUkhTwcxc1DB7H4GWWdbncX+L8fA=
X-Gm-Gg: AZFdTZdxO3VHBO6sXMXFnoXbBT7bUrnP73O1dPIAqKMpqfpCLpP1oizYYMniE0Co5rP
	qtptZRaaWRfVGwHtpHs8O9PvlNu1YXqfK7ty1JR0T4ZYAUtHUUFCOhHRfDqwuDh90kJXHb4Xc+5
	toC5RPJEPlme5YYUSTbF/Op6aY/S6uqrgGongxIMSRCRMrFRC1tSkAP9C05/uN8qlOcfmFjaAAP
	4Ll2fr/pb751L0vmO0xWAu6AjSXSV8pHa8CzAqLjya2Kymd8XcNXhaetwCie8QfAMWBUxpCnxBK
	5TaLUQvBMcnMaEc0gjrV/4i8dCEyBkB0GegcQEjUGNs2WlmY0rd22gnFwMP+no0c4sfip/+lu+X
	6pmhHqFEtZEdVdQNQaJsBF2OtoknuccOWft+hyXJL6BkumfS0ihOSn4jHmJU=
X-Received: by 2002:a05:690c:a0c9:b0:8b4:d6ad:55f9 with SMTP id
 00721157ae682-8b8e33cfa79mr10176587b3.16.1797751461021; Sat, 19 Dec 2026
 23:24:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044643.3921444-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044643.3921444-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:09 +0800
X-Gm-Features: Aa3M54o0m4AsLU5c1N0lVFU5a7mTvtuJfvoHl1ceBhXdaaW2n-258E4ONTUr-f8
Message-ID: <CAAwbnpf2MxEnPivj1ab+vuuZc+ofuik+cmtqob3dKWn=dCDD_g@mail.gmail.com>
Subject: Re: [PATCH] tpm: flush space only for resource-managed commands
To: peterhuewe@gmx.de, jarkko@kernel.org
Cc: jgg@ziepe.ca, noodles@meta.com, linux-integrity@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:46=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> A failed command sent through /dev/tpm0 has no resource-managed space.
> Flushing the chip work space in that case can invalidate sessions left
> there by a previous /dev/tpmrm0 command.
>
> Only flush the work space for a command that used a resource-managed
> space.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/char/tpm/tpm-dev-common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev=
-common.c
> index ee91f45..5c12a11 100644
> --- a/drivers/char/tpm/tpm-dev-common.c
> +++ b/drivers/char/tpm/tpm-dev-common.c
> @@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, =
struct tpm_space *space,
>
>         if (!ret)
>                 ret =3D tpm2_commit_space(chip, space, buf, &len);
> -       else
> +       else if (space)
>                 tpm2_flush_space(chip);
>
>  out_rc:
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
