Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307167;
	b=oiR7bECWjQrTwMFQ+XGpnxe/0wkBJ/uyoTPE3UBWBZ9Ov67jZgLZwWWFq94QlkzgBJhB
	 Bz07k4bSRKmd+1tmCiVsLECMn5d+8iUOGLLVqXdjK3xUeT/I9nOYDDj9KAUB2qveUMiR/
	 1sTVRr0tVvATbril7J2SmQbjgYQIYCM6ohE1fa7/4Bn2Knb6MiAr9+vYN4htCThWFwz8p
	 J0HFi2fvgrzMZmbqrednMhTCAXsbo8T0stFuhRCin4swvOrmKDY8MMIr8k9XOgRtuHNAg
	 R/iC4JUx5OZCsnBOhmqYbCKMoSfQRlAQKRzkTaC1HlN49vR2GqGUV3z+KoxsTMnVKaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307167;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	b=OPWmWThFxr/XNay3pvCbWJl26OIOHefkawIc+Lk/XtMcl7fYonKe/p+/0nZ8Z3CRFCe5
	 b6sL1FQ912BgeF8F67u8MZjHZLZQHOTiwk2EirDHZ81WmVtvXhgO7odthyqWBB9+luh+K
	 8TFyY3luZOtVweiLtUiA2m5ke4XpTjCCf6ReMXjanJxOI/W1Omnc4e2StKDZxpXusRgJ0
	 XVCcEo42SivzANbC2V0H3W2WgI8HcjFrgf194e6IS15Gc6A882ij8vM4onCS9FhBX/+Sy
	 uxeOdmm6ISBpb+1QD+XpUecmloOIiGXYCZMniso/k15I7tbcTuVYaVcXPGPYWyUpp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UhDg+jZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88280606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhDg+jZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C691F00925
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307166;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UhDg+jZ/lEuXZIYmmJbqTbfGxy/6k2b4C4NKLccQ/HSlpmE37gvv3+hSIbAMxDlvb
	 sUrx41fxnGZNHnnyw2T1mFhWUGoaMaR4osctT/tVqHrEYZtl+1qKbtUA8ALgoYiA9t
	 e1XFP9RRihzOP5s9OVDG9bZmDbWw4uoTblHyavA7ScHE9n1Q7e038eyNxmtLj1W7Xy
	 hN2tdwI95mm4OD+QFRztlhtT8muHSvR6dQTXjR+Qr1bHGRqBxRTVXjiPoG7Gsb8X8r
	 T5Cl+d6FIOuZbOQe3h4DHmlGqru8kbY0trSBqBzwHpaxOaNg/YpK6sp3eJ7EBxyDLN
	 LqVrnw4ZDpvgQ==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3acd239776cso126453271fa.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:12:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEx3C0t4nn3mvz93s7FmO5LAxudJ03gf/QBOqszKE/5U4u2fhclITn54UnfhZJJR4qN25ArcKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uDHNAnx0LXalFva/91282AHBxgfAMAJAZ3OpVHG0S1ba3SLH/
	sQOcyTpe8pO7tEWeiuS1neWSz+hBUM3pxNLeIsczl2LCPVLBWgNFDsRXQl/KMd1aXJB4r/f2x4W
	buqns7wVh3Xsdk3LkhIkEdKVS5DqaLvU=
X-Received: by 2002:a05:6512:4006:b0:5c3:24fb:4fa9 with SMTP id
 2adb3069b0e04-5c324fb5137mr8472890e87.29.1796307165722; Thu, 03 Dec 2026
 06:12:45 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222606.1448637-1-elkin@google.com>
In-Reply-To: <20261125222606.1448637-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:12:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEYhQ6WGWhQNJQv43XiSKm_spvuRL8jedn2VEfmmwyk1MKLLqs_RFPTyU
Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: nomadik: validate DT pin config property read
 and range
To: Elkin Cruz <elkin@google.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Elkin,

On Wed, Nov 25, 2026 at 11:27=E2=80=AFPM Elkin Cruz <elkin@google.com> wrot=
e:

> In nmk_pinctrl_dt_get_config(), of_property_read_u32() is only checked
> for (ret !=3D -EINVAL), passing an uninitialized val to
> nmk_dt_pin_config() on other error returns. In addition, val is signed
> and nmk_dt_pin_config() returns 0 even when val is out of bounds for
> nmk_cfg_params[index].choice.
>
> Check (!ret) after of_property_read_u32(), make val unsigned (u32), and
> return -EINVAL when val >=3D nmk_cfg_params[index].size.
>
> Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
> Cc: stable@vger.kernel.org

Nah it's not that urgent.

> Signed-off-by: Elkin Cruz <elkin@google.com>

Patch applied as nonurgent fix.

Yours,
Linus Walleij
