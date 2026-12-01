Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110714;
	b=a/utF2ZiSgD7AWw9D7o0LGj+7vMLk9IUqLyZ0T3ffZbwsOxd2a/Jv2yicrx5rfws+3pp
	 ASn6eSYbGNfzTkaGaykntC1Qa8/4zQAJT+Qr8jDuw+HupWmRco7eDOjyzsLieW22P/BC2
	 x54Hs0UcSrmbiUSen/kL9c/WOvRCBfmWTk+xeh5/o34vogLB+OIlWhbOS1jqQBXGCoXsa
	 f9jZZeeoYI6hqTI0ekc/UQX4AlJqmGqVmQLBkUkqO19bcmV2isKJnomeNiBYCPdoU5riS
	 EGsfKkFbgTOdLFIV2iXMiYZJihYjKSk3HLkxr6VRYD3+BCO4zGWjWrocRSkRr8A41cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110714;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=32VdYGfIOWk0GcWpPsmVZUjAlZd+TdaQenBABB7smoE=;
	b=DjprFLom2BOMs8Ezz7wNJ8vz63/JBqpHNM/WzyUMpPR+74otRc+4zia2u9AbCVaKEQvf
	 jBaaFLqk5V4Eleg+ashV0DTrGcaAvykf8o7ujySMiAufbb9byWnl9KN8mmWBetwjqEHMU
	 CbzUKkIG/aLgHOfLXakFiLyufNYr2NVJqxWj+nsiJ4PxKv+PQW2a/HIeuz20j3DehRXaJ
	 dz5W96vKy40/eoGRhTw9+mezidaTKoQwQu3okZkQY1RE0nare6P+I4nhlSiERWusJlxdu
	 0eD7g3s3olH3Gl9yS1zfZ/BZITo0QnJ1aVU81H/9Nr7ua8zp8yX8A8mv/tSYHxzoCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGLyG7eX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDBE606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGLyG7eX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96891F0089F
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110714;
	bh=32VdYGfIOWk0GcWpPsmVZUjAlZd+TdaQenBABB7smoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KGLyG7eXb42VGBITTFFc7zU+G0nkHm9itVeSWi44mXEqo+tlj4AgfnyzVNC+769CN
	 9yngdXr15iT+A0vEkJCn6rveDyeIS2li5FckKGFuQ9a/X732CYX3gumhEA5EPp/ebD
	 +ar6yxcGp2G5nkHoLga5NdRJ0Q8vM6HDPMXcq00M0g8seAlsCOKSzcG8bELHAYJIBi
	 4ZnSyDtHovuD20PGlotZiz+769tLRqoCDTkhg2+tNFlQYZG68DRH11FCefGOSbfxYv
	 TLV3MhUCqC5rozG1JvvTw93mGAXo+bOXfuGhoXv9IsHG3o5PpTTSscJ/NnlPL9FzFw
	 nug9tLQ8sufVw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3acd239776cso99392161fa.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:38:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6yN+rhkC+OEQyOpSYZrjtP7UgEa0P4Kk+VK8aF6ReRIkwZUF1YDkVBzQGA8niY+0DGd2c+lU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OKNaoqq82G2CNKlhB9r+w84qTAB+ltMVT91tWPjDDtv/tZT3O
	LJ1sMtEiskRHWUwgP9Issv37TEkCUu06FaeKnf6zTnLanm5qePCbJEssi8vkA48mLUaC+yLYzbD
	IYwFjIx5CMzU282yvh13F/v3k+U7WImc=
X-Received: by 2002:a05:6512:6d0:b0:5c1:5bcc:befc with SMTP id
 2adb3069b0e04-5c1bc7fb293mr10185441e87.38.1796110713459; Mon, 30 Nov 2026
 23:38:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 08:38:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=mnvWW-r4i9HSCuxQ-KvXXvLL9cbekiup5MtxG44mzMQ@mail.gmail.com>
X-Gm-Features: Aa3M54qa-AWtLDGEa4QPAed8cOSMM2SgLMAczszMs8OaKpNRLNixPHNclOyYa5A
Message-ID: <CAD++jL=mnvWW-r4i9HSCuxQ-KvXXvLL9cbekiup5MtxG44mzMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple
 board type strings
To: arina.kharlamova@mbzuai.ac.ae
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>, Hector Martin <marcan@marcan.st>, 
	=?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, Kalle Valo <kvalo@kernel.org>, 
	linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:56=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> brcmf_pcie_prepare_fw_request() builds the Apple board type strings with
> devm_kasprintf() on the PCI device. The function runs at probe, on every
> bus reset (firmware crash recovery or a write to the debugfs "reset"
> file) and on every resume that has to re-probe the chip.
> Each call adds up to five more strings to the devres list of the PCI
> device, and they are only freed when the driver is unbound.
>
> The strings only depend on the board settings, which come from DT,
> ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
> keep them in brcmf_pciedev_info, and free them together with it.
>
> Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection fo=
r Apple platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The patch looks good, makes the kernel a better place so:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
