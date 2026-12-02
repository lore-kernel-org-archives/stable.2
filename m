Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238849;
	b=kWbXPs3npSyw2pGHcB1db7R15YMPpiNmnqAgJOL6G2+9/XrZGroGe104RgLPKwuVlDG1
	 W8/cKmmn1g6Q+sF3Sfx09Wzeh/Z9blMRJ0lzQ4AKM6HhMYCbk9lR/WtlFqt8dsqSECP6s
	 z/JhzdrOTBrfhSjEWal2mUJnauUGti8IcgZLQUoziGErwnpwyuDtw1J6ZU7q2GMxVYFYH
	 8SZ+9VcQQP8YgqmG0/92gG7qeFzra1xF8gg9AP/GLzjwfZJxr2RoVFsQ78RKu7atpJ5yo
	 jAy1OzGIxW+79Ellhz0IOR/VsSwWA4dytHNAuDTdCP1eoWej6Myu8EJ83j+qKi9TEGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238849;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ytNje5twMYQDP5QYosRffjPhj6YIg9QgHDArNARcPpQ=;
	b=h6bDFgA/V07UknUu8bDhgRgwf28ihp8OIZm/OFqekoZWQ/6oSzqU/VQi7ZReU4rZVfsN
	 duyzHoxfDkLeKnDOM8ysAYmfOuF0RTv3H6D68qvTmu4ZsBoH7CpZhmkZ9+JWc1hBQtPL6
	 J5/54XsjGoylnYw0LXEr62aAaWTJ4QkBgT7SIUxdax3nyPWk1aTAG/AITik3T+OVKHuXE
	 EDHWQAmCXHRIxRIUP2JSr85XX/MoqVb9VCaKF6STxBMBqKAlK4IpGOq7zMB3IiLYuzhCj
	 Z9rmAz8Vv5GQcjFVQbiXEdAu/MKpy/YRqQPHvgo/S7AW3cI4ViCwaAQ1uVSA0zgbKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="al73/WWI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F38E606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al73/WWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360AD1F00897
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238849;
	bh=ytNje5twMYQDP5QYosRffjPhj6YIg9QgHDArNARcPpQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=al73/WWI/S3IVXlFFwqW56zZnOg/tErfQHB37pvQYkLi7lL9i1L9V3jTsq7Tw7n7V
	 /6/OiAGvk3/nqGGsc5M5B85LdXbZZt8WKEuKymZqhz/mzlkHvIy+vNuv3rctJpk0sj
	 9BCAQmG/uCy2EzOxjA3Z2QNgkMwAm2LhD/aRv2EhlKZsizLRRiaPBJnImTlgin6RcZ
	 nDtk5cJHHxhUl1ttwgotMMoG+aAc4xoihQBlvKO2LX11zRIy+dUUaoE/jeJSeunabZ
	 NTwTvlXAIjIVHp2trkSNVN4A0/1XLl5LVckLUO47HhykioYYqA3vadGJ/1QR8qFxF1
	 KMrerXWpegSzg==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be4fea434bso137546e87.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:14:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEtmSEyC001o9B39pdH3KyaN81OZbS8+5qKaz0bbjKSEwRA89pOPAmCeQjeAE8F3cmhdNJq+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3P3MnSJJZPk+fcaO0jTtLteh3ld/iItjMXCSouo020O4kqO/4
	1geuWRNaWaWGdkww3puYXlNzqEHM+uISJ0Z1M0v74wiHilqBWglkZq+dG2PgVxnNKQ2HY8v0cEa
	t2aW2hr/HmjLbfxTVlcb6Ph34VnaRH2I=
X-Received: by 2002:a05:6512:85c6:10b0:5c3:182f:bac5 with SMTP id
 2adb3069b0e04-5c3182fbd1fmr5102611e87.0.1796238847720; Wed, 02 Dec 2026
 11:14:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad76455267e@gmail.com>
In-Reply-To: <20261123-acpi-mechrevo-gm6xg0x-v1-1-8ad76455267e@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:13:51 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h3ODz8=JEaG_Ah5-DvLnN4BpoQGZcFNJBR4Ez50_ffVw@mail.gmail.com>
X-Gm-Features: Aa3M54oRG08FrzfXaf-c88ec1-k6PNk4z9hpp6ZgVpta82S88ymSVLykZVl_H2E
Message-ID: <CAJZ5v0h3ODz8=JEaG_Ah5-DvLnN4BpoQGZcFNJBR4Ez50_ffVw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: resource: Do IRQ override on MECHREVO GM6XG0X
To: cagedbird043@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Mario Limonciello <mario.limonciello@amd.com>, Chuanhong Guo <gch981213@gmail.com>, 
	linux-acpi@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 8:52=E2=80=AFAM Xiuqi Xu via B4 Relay
<devnull+cagedbird043.gmail.com@kernel.org> wrote:
>
> From: Xiuqi Xu <cagedbird043@gmail.com>
>
> The MECHREVO Jiaolong16S Series laptop (board name GM6XG0X) has the
> same problem as the Jiaolong17KS (GM7XG0M) already listed: the DSDT
> describes the keyboard IRQ as Edge, ActiveLow, Shared, so the internal
> keyboard does not work.
>
> Add it to irq1_edge_low_force_override[] to make the internal keyboard
> work.
>
> Tested on a GM6XG0X (AMD Ryzen 7 7840H, BIOS N.1.24MRO14) with a DSDT
> override that changes the PS2K IRQ descriptor to Edge, ActiveHigh, which
> is what this override does. The keyboard works with no other kernel
> parameters.
>
> Fixes: 9946e39fe8d0 ("ACPI: resource: skip IRQ override on AMD Zen platfo=
rms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiuqi Xu <cagedbird043@gmail.com>
> ---
> I used an AI assistant to find that this board was missing from the list
> and to draft this commit message. I have reviewed the change and the
> message.
> ---
>  drivers/acpi/resource.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
> index 56df4599d360..144173f2c272 100644
> --- a/drivers/acpi/resource.c
> +++ b/drivers/acpi/resource.c
> @@ -553,6 +553,12 @@ static const struct dmi_system_id irq1_edge_low_forc=
e_override[] =3D {
>                         DMI_MATCH(DMI_BOARD_NAME, "GM7XG0M"),
>                 },
>         },
> +       {
> +               /* MECHREVO Jiaolong16S Series GM6XG0X */
> +               .matches =3D {
> +                       DMI_MATCH(DMI_BOARD_NAME, "GM6XG0X"),
> +               },
> +       },
>         {
>                 /* XMG APEX 17 (M23) */
>                 .matches =3D {
>
> ---

Applied as 7.5 material, thanks!
