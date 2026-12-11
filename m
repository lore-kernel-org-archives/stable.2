Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=rw3Qfxy7RVavLEZEGeajqwapSpr5xXB+hcBZKp7zL7VHERSGbyDFMVOCVX19RBbTvr28
	 a3Y2bqAPyXBhXfOY+8/AZqbT1dCLPhwuz2eZ/azsvbdw6FXAFrxU34QsxGR5gRd6AC2jF
	 yq2XzW7DSgPl6oNPDOp5EVEiMvUaBk0H1jgPRTi1JCjQaoUv6KmBIx9o0kJpVaai1+07p
	 cqnBeR9brNYcrTC1M3H2curVbZ+8i1zmpJ3CvMtcRw4AbdItxPrwONgn90bXjMceAdhwr
	 2NNoUtkR17yinKhU9fYXeKzoq35gxXPtZTM4QCS9t3RovyQWDQCERiWMthMhnsNeKhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=FPwmc9nob0gioaQaCYOowem0cwEcOo/chBjgxQ0rbex78oh1Px6kJpQaHncT1wtM8OTH
	 4JorLYI+XF1n6nFprcY0VKWyL46Aie22eTw/kh8BfIFfKuvdcX7T3toqbl1CXPk14kCB3
	 FVJX9p4A4WEC+sjPriZJ7BHA81IQ9vxBVgnSJyH5Kxjn9fw0dfS0ojjuRsO9loolW0V6m
	 HP8wE3YJOILzSi3XAB9qxMmNDTh9JbP5wJU58Ib1Hl4jdlYorGT8J+2J45UZDlUar4uY9
	 IWhycbW8yjfg29FkMto8FUzWs40+q4uUSF3hkwtM4cNolXFMAyGPmmsaqA05lO90e7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0861606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0861606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso82821066b.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=iQFAl1pLdGJ+YTh7xL743YqK+sdJ23DJ3SZHqiiJXBHX9+I1d8ZMndMCVqH0kAwWtU
         DAcP7zukbs24/BwuCne6xPhFDJ23CYwVvw7fa6bi48Ulnr22BMxuDirCApKZVQhUiNlW
         qrm47uo/WsvU9VgIlZqgYkZQNPBnq333XYxfKQSWR0ASNYKjee4j8Fi2DZS3YfCMzqXf
         5SDgql854ASG5WGJ0hmzA+ZqhkQqdYnAXOPxpvc1zYZunl1R7cRQ6zLtlg847PXR1bC3
         uZqVP0hRrsStrTLCYW5Hha7pQClGu9GFGrbrFdOCjr4JKWqnt+jKH434UPx19BXz7XO7
         pFvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=MWuUEH+dXrI4fZvN911fBudsKbyhblRP0L6vZwc5pwg=;
        b=eam1Jjq5zVcqRRtWvVxyzAAPpReqOr1tGnt0M05pYyvFUtHWLp0sNMWM7QY6DVy65N
         akjgRDLNr6BlA314aCEcPPyIApqjvq3bY7mME+Zw5iaH0AfM+w9ujCMQvvvJSI/pnCPx
         0LR6kvW9eNF43ogul21V4YxBgggGoN/egrHU/DkX1FYEf/ENnUFqXPJD7iPwNETATSVy
         TuPefaur2O3SrApcmJH9ljrkXRvdlpl6xP77X9FWhW+pGIYJZ8odIFC4REA3wAL5wK+7
         MYZztkvjKD6Yz79yb5LZgiRQveCfM0EtmYZrxTP0KUpAZuC1ysun7U4/8kqBME5ZRthw
         1qKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=NADDQJKI637nSk0mD+1/7z60L5KcNf1g3Wkj+39aeZ2IQHtMz/sX1nCogabvIvelj4
         DNZNEZIxdDQLyOBjDyqvgjY4uajoU8Mu1TKOwsDyyGwo6LYy8VosrE6dYDTtx7j+DVZZ
         qyX4k9BgdPHt8scBwDfT6t0mZSM4x2fomW7hniiAI5qxOYoBbSGY3a1MKACWRcIM8aEc
         ODZpZqgMyW8eOkPKKUviwwmALD66jKlBY5zn6Hd923qOgvdtMxU9e3xeYlg0ICH5awaT
         BBdDY0I7g5P07QB4db87FbmetpWcb0FjkVGHUN4o22UA3SwSbJeejpJ2IcBsbSvvWo9G
         +5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=nQ4L7PmdABBIRVkEr8Xw4B3GU8HRn63kp6WQMd9iGkzZLrRLb8dKVMulRyiNwm9bWk
         R8dXKnFmkfMFjjvW4VR+uw2meRH3bWiB706SzvXZiRrv6E0PbRbAC7ou8NZCx1Nmprt8
         wPBJZgHr/27T5pKGFio8++zhmDFg7NMe4LOn67LDWhIKbVH9kLf4DFbyFnzF3606XP9W
         1s+QdgfFqHrIPHVRNdufB0mQq1/UpThXxzTKwjm0pW+l4aMzo3jbg8xmqcIIQRoYRv0U
         6xLhzAAOzaNf5pfr8VPPBbe7jBdD7Gbkifdvkk3cmw7iUYBmLMr3KDxZ3nmO4jAdFSCZ
         d6Fg==
X-Forwarded-Encrypted: i=1; AL+hErEMEaNJdeqJMoIBriQ7f63eu/evGUgcL24fEvnIcdWRskP6W9t6A3y4KLqm4ALszlCfO82lyIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzBz4IS/yyN6CxSNGuYBH5Ov+hMQ/0N/sCTCfigq8bsiTTNNsf
	Rf4UmN+Un5SJTF6KemYlEjwXFxjzlfodi8t4PFTD6S8kmXv48vH6dLc2E81VIVd0q+zLgQ968cP
	cnxo/v22Sp58pp2EAUN9c3uxmU6F99KfyO3NXxQekWg==
X-Gm-Gg: AZFdTZd36PVpIXF5xEDU+h9gN0h+1TR81WAr5cfY05mSiChoW6puYIvzU/h7L78Yupu
	9TlUx/rYKDbVrc/XERNG2Te3JXJfdkKYzP8JxWMGWSvWKw7yjQxSvZcj8sQDEB4E49znx6mVTrB
	Sk/FhCRd6hWEbCuaXg0hlpad5fESh8oDn7HefYDt4lIGz0TTfWZ5YPULCyKDJLoLqNMQgJzMDTo
	wDXeOb69n3m7PGpEH/NA4R3n3D0Tb4qxjdTL5laRu0U+OTpICc1TSSpVx3D4gZ7sWy3Y/d5dCm5
	WRqtPOoyFPRGYv0zkkzyCs+R9jQqUQFyFkoCdPasp1z0D9TO6JExAqe2TzmJ/7sgOb3Vw48qmmU
	8FHpL4zc+eVitb22fgMFr1Phr0FPYFvwfYfWtyELkpt+C5CxN9XeutOVnhazmyh+zHA5tAOmccZ
	smzyUDms07nu14x8Y=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
