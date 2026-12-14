Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282450;
	b=wMooYGe8Gq3xsPS6AQ5ToE7Ds3mJIwciiiwhQUUAFHciT2V6S8jHXp4FyfOrY6FbnD4/
	 bc77Hgj7y/vglBiKpsK7HdI5JbbOwXyKEC9t2Ejqqahiwem6jnEg88iNJGORbS/BYI1lJ
	 h/W6JA+uyUaW954LIU6KxJlySntvjS7kERX/1jyfcRQspkp6xnd0ZxL3gXdHblS2p4c5S
	 E101SbdgIUhAegUMk59Ln62k7nFTxtPfDCJaER/3kIXzVNcgbz2gj8GYJUoJKgblg/YrI
	 ElNqYHMarm4ccgSNVFcZg1sZSMHGwF0qg61zQzbUhQPSwyFF/DBxqEUujJaqJhjUfxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282450;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7qQyK5SM1MQ7ARlLyqs3vICf5coMwPD208EAQrUkFqk=;
	b=w9ampFETmAdwrK6RkuWtHv2bGQVOo/2nR1DsjnJGX9PcxmWUFvYQOD4pSpRkIl0xc51P
	 M8ZcVt1ZUUPOG3YFySPlDTrS0jIUUu+F/9kDw7I+oIlkLDa+S5fQiXZx/QiewEv5oBfh2
	 yt5D8p7rHmrOr5LCwwrnMKziCBrsV53noHoJ9+MwH31JVuZ7rHcoCmkX136ev0hMIoruM
	 kefzORlurdewIdcUSD9j+yTNPQk+7fElpPLFh6Ld+LSJS85P17jDhjzjZuF4VBQupWnqW
	 FUtogWmjg/vfZd7jnaR4ZDzadwyC73mvq0aMHRAEJmRNo164ZIvG8Jqkhz/dLj274ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByR90QVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97844606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByR90QVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BBF1F00936
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282450;
	bh=7qQyK5SM1MQ7ARlLyqs3vICf5coMwPD208EAQrUkFqk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ByR90QVr4EofHKy87GskWyGEkT+VaLfSI+C+ifyfsMQgimeqhUpY3f8nbWzgHdPkO
	 9SWUlZMTz+u9YPAxtDy9kEdDxwDY8bxU+4XzNFMsDnreVeapQb8nclchYgWslMn6yd
	 y4CpNwx7htD6P11XoWaAlFECv8KHylZc9mcm1NKtQo4un9sV3w3uFM6PPkQ1pDDRf3
	 ZVr8g5C6P69NZgbH4ncbh+gWpMYAMCmfLxKVchgh6SKBLCLnsnmkV+EfNWL0V9UcDY
	 vms4elQMb38ELxxkmrLE2FHBh0kFsev5rqKwA/aaNMjqDszyo7K1wgek/q56YwqKtq
	 jVqTWRVGNdTSQ==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so808101fa.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:07:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFNyrYF/1s92EiVNTJvvBDk4tR1HCArRfwGrW/awKLszMc/4qoxLaLfXBeKirjz3wG8Lg4w8Q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsVin0+z63DVF3XPcKAjQNVtuitujRMEVA59XIX1ViQjK2x1Hq
	htEOnPPh/3+IuKKgPrWq3uv8/O3dBB9lP10xC3l+BzCjcX3JYx+TLYIRDghKSzSTZxpB2jGarKs
	FjXN38JytDVMj/p5kBlEFGdYofAbtwWI=
X-Received: by 2002:a05:6512:3e14:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c5189208bemr2015904e87.27.1797282448845; Mon, 14 Dec 2026
 13:07:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212142050.1157446-1-gabrieldesouza@usp.br>
In-Reply-To: <20261212142050.1157446-1-gabrieldesouza@usp.br>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:07:16 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0haDng5PQn7CDz34Drj1WH5cgSQOtgq=CbzEWEsKYQpUw@mail.gmail.com>
X-Gm-Features: Aa3M54r7YhVoqzuti77W70aR7FRp-DCOFOYHssmnjwBkonXqJ9mcuOr9jZz90-Q
Message-ID: <CAJZ5v0haDng5PQn7CDz34Drj1WH5cgSQOtgq=CbzEWEsKYQpUw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: EC: Honor DSDT GPE on Lenovo Ice Lake (*IIL*) laptops
To: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
Cc: rafael@kernel.org, lenb@kernel.org, stable@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:21=E2=80=AFPM Gabriel Monteiro de Souza
<gabrieldesouza@usp.br> wrote:
>
> Lenovo Intel Ice Lake laptops built on the LNVNB161216 board ship a
> broken ECDT. It lists GPE 0x6e for a non-existent \_SB.PCI0.LPCB.H_EC
> device, while the real EC device (EC0) in the DSDT uses GPE 0x43.
> Because Linux prefers the ECDT GPE by default, interrupts on GPE 0x43
> are never acknowledged. That triggers a level-triggered SCI storm
> (SCI_NOT) until IRQ 9 gets disabled. Once IRQ 9 is disabled, brightness
> keys, lid detection, and AC adapter events stop working.
>
> The current ec_honor_dsdt_gpe quirk only matches "Lenovo Yoga
> S740-14IIL", so other affected Ice Lake models still fail with IRQ 9
> disabled. The Bugzilla thread has reports for the IdeaPad S145-15IIL
> (82DJ), V15-IIL (82C5), and IdeaPad 3 15IIL05 (81WE).
>
> Replace the Yoga S740-14IIL entry with a match on LENOVO and the
> "IIL" substring in DMI_PRODUCT_VERSION. This uses the same "IIL"
> product_version match already in arch/x86/pci/acpi.c, so each
> Ice Lake SKU does not need its own entry.
>
> Tested on a Lenovo IdeaPad S145-15IIL (82DJ), which only works once
> matched by this generalized rule. IRQ 9 stays active and EC events work
> with no extra kernel parameters.
>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D207749
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
> ---
>  drivers/acpi/ec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
> index b896a77d9f..aa86c686f2 100644
> --- a/drivers/acpi/ec.c
> +++ b/drivers/acpi/ec.c
> @@ -2009,12 +2009,13 @@ static const struct dmi_system_id ec_dmi_table[] =
__initconst =3D {
>         },
>         {
>                 /*
> -                * Lenovo Yoga S740-14IIL
> +                * Lenovo Intel Ice Lake (*IIL*) laptops with broken ECDT=
 GPE
> +                * https://bugzilla.kernel.org/show_bug.cgi?id=3D207749
>                  */
>                 .callback =3D ec_honor_dsdt_gpe,
>                 .matches =3D {
>                         DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_VERSION, "Lenovo Yoga S740-=
14IIL"),
> +                       DMI_MATCH(DMI_PRODUCT_VERSION, "IIL"),
>                 },
>         },
>         {
> --

Applied as 7.5 material, thanks!
