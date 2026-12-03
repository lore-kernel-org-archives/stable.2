Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309708;
	b=ZpmiZsrMrCP6uYttPi5fzHgfKkbdGGhV1nZsh7zFW9a95OgE7dhbWrl3y3GQAiRQh6+B
	 RRX56uWbIcc0Ve/+Y/YyDVhP7NoM3QbgKg3A/pugV/trikMXyzAqyadPU/KM9jaxlx/rz
	 M1ZHSyzjufM63x5o9qz22+OSNar22YGgXrQUxoQhYbX8WP+WvrR3CIklXvwbLpER/Po1I
	 aeqs+iDlhjcE14E9OJMAypfq0tEaVHJDyh5P1ud5D2of1nPoGst0PwQz2cSUDbeuLh4Vw
	 xGbsFVHFG3RPCIwTjBRtY1tiKlxSDTbGsZ/q9gZC67Lerdm3tVW38fTzM1YDstb0QqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
	b=zPdboCCv7oH80HPPX/TVg8pfr/PxjRo8uB1DvRyB5+uLhwbXq0TvFhiZ5npM1o14t8f/
	 1s4gnX+kJt3ylqDul/5u+r+ul0MUmO60Kh2Th+EPuaGujnYCvXA4e49soophYNeSzRq8o
	 hHIZQVNBtMW/MYf155eqk9hNBgTRY2KyP3aSd6v6yl9QxMNpM32wyBVck26HBsBFCt7Yo
	 anV67zOa4010qsRt8mr5aY2Y3OdJkXt9ApF/7cSDBOncBPx6EsBn2iTBOwUoSPlIcZzvB
	 NJcMX9kyNhLE5WZkwvB3zYaKnwx8TfBJo3Xp6jdhGgLFHObiCS8XgkqteFDzEQ741nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxhwCQQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E44A606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E44A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxhwCQQK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso5055023c88.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309707; cv=none;
        d=google.com; s=arc-20260327;
        b=NmDzVT/niY0Df2FZOI+uvDkIDCmLGAU5bXUow00eW3AOqStQbec1KNI9FU2QSxS/qV
         LSX48nyC3lL2b3K+aE5jGicT4TWpmVCqc487DjYkL9GXQSaYooFIIpyOsrlmnTQYXRL8
         Oy1roR4U6krH/cViFj3vXe0FAhVptY3oKAiWDlou4zcYgI/ts8eQY24ICAt9ytMfmfgx
         FaRK4wfOHu9Xzxx4ajs4gyt6iHX3kCQsbF53fVC3GDwgbrUuyTIEhGM8zvjgw2JoAYav
         KOGMIumsgnQK6P/4lA7/hc6MeG4c0GebgClWCFCoBUOVPcnnEAejjDgZocA3IafK4OOc
         QI4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        fh=BwtEWBp2EDEvcFVnJIazQ5A1dQ7IG4FQUn0JD9MZH+Y=;
        b=RpDDI1shmC34CdfA1WJ1rmwOtQ400ihWWwTttd7M0Ud4dH4X2JK7hM8BkNecvBMBD9
         McLBYXGP2tJFG6WBG2D4XVRpVVbwEn4nbS+6K1XZ4qaey/csOybtqRQgb4281B8CvjFn
         GDrE/KLAV3okFnigRfKwV0uK/sfqcYBP419m1Ql7/aSq7Xu81hYIRWmZAzj9u5nxTr+F
         aAbofB5thLhMsaqPUB8J9emDtIdGTsHtryEP0CNfGoZ7MbvCmzD/Wt0eOR3ttdD8Py/l
         xbJ6pK9UfHTIiTmLQOTH2fTt+QM1je2qta0KvTKNwKnltbmREObWWmqxg5X/40sdEhrE
         3j/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309707; x=1796914507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=gxhwCQQKOn3rImOG9opqi2jLD/cszFlD/kkYjAmDyyPGQb1Vt2ykg4kN4CWZPvdHTC
         39f4LtrQ3FfFHpjDX94HMAd5X3s+PbuGrQAX4HmjbGd70Y/nPR7MAq9O2nXsUpNCmxDr
         FJVWV8ZxlZb7pzqKWbfO4yjbtmAw3jMSUsF1r+xgfYc7Y4GjwHAEKPrwcL7kgz+MP6ZO
         fzoW0xdyj8N+Wg870BhTs02vDiX6UZsn4wZ3Eh7PNprwo78yQPKnDQyyEGNRGXRU1xgR
         yU9UGeA8u4ZFMTTu4oI9evUnh/Ak8V5bwzWo/UmlawV0wfD1bD3tmtxwzzmKCoBJ68l0
         b/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309707; x=1796914507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=NWmH3y7QQXvWVSKqhigPBZWbom0BH73ZxhuYKC6GvWlHHzi+W4KTIL+tTH8u5xZvDx
         1egMDgi/7jDEhiICVBifofNeOfNJ/6PI0soIHTptKknJo+Cmnni6y2U0hFI6JAwB36u1
         qOwjuWb+ohV0A0WL/G8GZydXCXWhHBJFlfPQvEq7MCZf9kJXFUDYa6eYHbxD3wGmjK6x
         sLhEMYyQLORlNJbx8gIADFMvXBz5J5Fh2t/rwTzlL62P5xUisEtDh4MZ2xJ44n4qFqFC
         Ktcrfh1SnKXNcHz22Zl1EjLCqyBHU5RSGyX9zgY/lGKeVFzTuqBRT5oN/NCTsC95a0yB
         sLaQ==
X-Forwarded-Encrypted: i=1; AL+hErF8wfG8P8Xk2aoOwYHXCqvf7pujswGyk9W9AZKzZan8Ue7cApMtOIlOEl+MCewku+94XvXgwNU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ct1/Wj40JXhedE5Sn1QAkGA6zLpZRfyOVytn4KtQAjKcr8Gmu
	3zOVhSNRMFKTM3bN+PDDxB/5GBJxocImmX0BwD3iLLgj0T85M5KshUoTsdtkVe4RyNmGOwE72aW
	zvV62fhptiuaW1WTGf+NaXS/gHIBat44=
X-Gm-Gg: AZFdTZcf2B5inqMEaDyo+TDpDzCokvqofMEGyOfLWk16IbCKOssCnTGTGbsEZB3KX4U
	dlrYUOK7tjRLYZwU6U3T4CHJaGKKTR1c+yQk3zX8855IEmnL3ownJNE/EopytuDZwgLDTRYa6Iv
	OXpFdODooZBmAY5xz8sVWu+MzQiFBu39EL5Q5t93gZ6XR6tnKeJK7NPLCwBqaXw2Mf1btiKDvRV
	5EFa0P+T8x3sALExMegooRYnhELuMmqyySDEK2I6hAMq1+8W8t7VsAExLoEuFVlYeWuxWqXhjkM
	EJjonxCXnDV3vM/pAD7OsPscbyyGoXi52ZlqRW8Mku7krf/BRjHTXr+2z/l4uSi/en0EZYB6qBq
	QjNAVPe9NbN7GHmJysxTTaVZDAux4NS12ew==
X-Received: by 2002:a05:701b:42c4:20b0:1ac:9ecb:acee with SMTP id
 a92af1059eb24-1b55feaa3femr40883815c88.39.1796309707112; Thu, 03 Dec 2026
 06:55:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:54:51 +0100
X-Gm-Features: Aa3M54oKbBSDqWxpyjG57z-JrSyYfgAvx0rXIqHLKMO1wzL5P6yZxfy8plr7FIs
Message-ID: <CAMhs-H-nt1tGZPqmPLvWzJoEjxkwc8Yz8Y9aPJ5QoDFg0wu+PQ@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:51=E2=80=AFPM Yige Jiang <yigejiang86@gmail.com> w=
rote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
>
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Changes in v2:
> - Drop the change to the device tree parsing error path, as requested
>   by Sergio Paracuellos.
>
> v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.co=
m/
> Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFa=
R50eqS_UxAkw@mail.gmail.com/
>
>  drivers/pci/controller/pcie-mt7621.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Sergio Paracuellos <sergio.paracuellos@gmail.com>

Thanks,
    Sergio Paracuellos
