Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307663;
	b=MWd9AJjXz2G5qoUv6FrlK6XPw4UhdlK2jOHAVEP4GDo+v/FWa4vdcylaYaCNdEl8w+74
	 AOy/NU8e749uEyQ8ugeUQElxDhPPcjkzPaqkY1BnEI2DeCFnvkxSHxwXazlB3xYQhX52C
	 9OPjAzpzSNtl90KeGgEItjPmL7KiCQWYGgCi+7HUs/g74CD88ZokOLXpWJgRjL4Wu9mKY
	 wbSo43sjVJBJcs9W0O5oWJowfigZ/cDWQpi42TshxhzvdvlpOrosGfrHnvh2upDL8lmwK
	 9pLBXo2cMfXED65M2F+fRgsi+evbT3++7CAiQAZY+aKZTMDe0pQMAExvP/4cv+1XfGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
	b=K0ZVIhAu8zxTEKwWlH0TBoLmLP7wck5fszPKjT34hhHkKI15fij4FMphe1HAMs7ilbGr
	 Y6y1w0WidoCd+pJIFqclEjbijofBgLollL8JXIy6TBvYYebPzcx9HLXc1HBqrWtTMowln
	 fPAb/bW0iS78sAEIN4LzyVL6SeVHun2s6UbsY3hjMdSa4DkfEX1BfN6OjsMmG0kjou7qv
	 cOd47n1+xgMvlS9+khVDJFgbYIzPt67mO8W/87Li4PpsPNsRB0zx/tpwX73eQ1GU5LS+6
	 Il7k6jjxdJJzbdtLs+TzeesxtCKgCXBwY/+CVdYV3oan18JWF6Gk4vukL07OaWrgMGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6zL0Vr5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31F4606A332
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31F4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6zL0Vr5
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so22192950c88.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:21:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307662; cv=none;
        d=google.com; s=arc-20260327;
        b=sQhGtRTmdxofh9zQe0Vv3dKpQNhW6Uppid1vjPlnU+my7BptjOUPbpVyaCgQqaKt9M
         LSx9joMxz0MLechF/cZRY70C8t0UqTwkGSp92NHIGr0/n4pEtunwX0Z4Hqsi8UigGgjT
         VQB8zZfm73P51ePszjDSG0FcM/rcvpHyvhgnaTwyGYu8TD9QklWmA6oNEzSqXh/uzQtb
         2zCjZ3g/nW/rClmCwETrI0Mt0B9pcmNaTTgNkX7Hp1Fv9i39gaXmstJ4ETKWMEp2pF57
         1ef665eqCzLQAwqzAMhKCfMNESYnaec7Q9YfPbgZ/q0u/OKhIg9mTJGXqEtazR7SEr9G
         rIZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        fh=B6vmcmqBMj1VvfIwAU4ht3nxaukk1iB4H5NzeffU6BY=;
        b=qvDF9I+3cVW7MljGdWn1cEIuKQ+gUJMcSRtWPNkkSaz52IqWkABnXTkITSYNcb+Nxy
         V4Gwa4Bkjcb9KZTS2gHSfHsNM3zklVXWNFsSpgbtAG6SI9iyzGHrapV/McFcSUJ4m/RJ
         iPfttOIL4PRnHv9LTR6qnIST2M5MN3nRRT2rvpjo3F+ahSTE95cXNh2j/6yiznI+zTDa
         iST2hXFtHkPBefjJeI+EeRPs4fkCbOYkFztJG5bMajVa+vqPzywyUj10K8hJWg9yzbcH
         5/zJg6B/yewEeJKsVBRSYIXjdFAhLDA/+c8LJXC4wZXk6sQFoItAtC/XroSkee0BZLVd
         Semw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307662; x=1796912462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=i6zL0Vr5Ocwg/lWFcYtsAzNtIZwHDW6It1ZpxaMnIDIn+5NvkzO6fwf/tMxxvK5K0m
         TBA4DPnzYjVb5y6j4vYkYiz5ok7Utk4r59SiL0OJTpWJGlbs7lXTgTY8IAWvSa+uZUNS
         QXWwh/v0MRJqYEpF+auATukhmM6E9h/KNM91jyPW7nHxFmQOEn8ghcScneZy9ErIQ4v6
         F66q8dBw8gOlqIUB0s2MD2V2reqBTCOjdR7vW4dGMw6mBS0gAMbrhubfnDIfX+d5btg2
         cay4d5oMw5rsJHI9KZBumahJ0ew7QAznwzxqP0aUX+rR1phc/g3f/6U2WBo3ePKOT1Q7
         laWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307662; x=1796912462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=Bx3o5mkgGBXCxnfs91gszZ6FY1hKUpzaugRQZh138rnmaGfwIId7FwIE6TeKvJNAGs
         2QeNfrA7c/QF6AYNHMJGDHO9cCJ2LRNL1uYeLeE3DfW79E6dIfMnSQ+70yb/eXY4vMHq
         DP5yUKqAy3aPkg8IwQ+Exeioe1TlFU1JVncaac6pqRgDqNtQAW1iSrYOdwIN3Eqje2Om
         6t3Gxzxrql1LbvHTQZgSVORCZ0ebgYkbYLCXlThg5f5RQsHDh+ieLm/0RxgDN/DJlR++
         PrzX3L2a3zu/WR1+9+TkIIZgoJHhydBl4pU29LdfIDJA+3kRVA/Dl3MzV21UhfZRYWzZ
         wweQ==
X-Forwarded-Encrypted: i=1; AL+hErHrbIYJzX4uqoSH1nKn/iL7FgPiZfHMpf/5sEYso8MrvWKrjILG0O3ynuVlLSzb/buies3YEmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8qj6rvx24xATQuSVPnZHaGZKhWDCISdNV3+Y4QSXkA5NP3/e7
	pyVNMSaY00HPuH5Dbn17kSRRXjXkPxnlkIPEL6gN0VrioB0FbYHx/v1o27LVMlOvmf6mDwGZHJl
	07HZhI+HyvDbws49ykqdfMekyZYOTN1g=
X-Gm-Gg: AZFdTZcSeToQ6gXsoRn4pgIf2Datc+4tnKqsEViW4Iyb0imh1XVXALpV/JSXJhofLBy
	OzrlIVa9Yhvb/XkiFvrvjOZQ2CWhSEQq7ua/fDFpUtCYhylWzVP03SUv0wZ2a53/5yx2tF69hGR
	0zsKyj4ELRatZ3Ej2KDdpJoJhjK98pZwkcPzI0JVJGwMUOcjqa0z8accVaoA/SpQu7HP/wRFozJ
	iLbP2CWMh7QnR6buk0rGtla+u+ueJm9MkHX9288r7GEV2S8v+el7buSq9KRj1AU1xqYAVaDsZ2I
	vwIGKJQS6/IBincgIU3OlR6id76f6U0HC0QFik8TZbv7M3X2J/E5WLLBondLbB7PZBn5EpduS6N
	k04FDYflxk6a76t/0lCKpiKo3RoWbuLlMkmw=
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr44251585c88.24.1796307661494; Thu, 03 Dec 2026
 06:21:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
In-Reply-To: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:20:46 +0100
X-Gm-Features: Aa3M54oXn9uJ6kXFjuqw_5dvLn5wvoF_k-j1qOg3FxYRd7TctB7Jm7FJ-wSKZyo
Message-ID: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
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

Hi,

Thanks for your patch.

On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang <yigejiang86@gmail.com> =
wrote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port and adds the port to pcie->ports. If a later port then fails
> to parse, for instance because its PHY or reset GPIO returns
> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
> controls of the ports already on the list. A failure of
> mt7621_pcie_register_host() returns without putting them as well.
>
> On the next probe attempt, of_reset_control_get_exclusive() for an
> earlier port finds its reset control still acquired, warns and returns
> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
> probe continues with an error pointer as that port's reset control, and
> the later assert and deassert calls warn and fail.
>
> Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
> failure path already does.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on linux-next next-20261109 (630059a5a632).
> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, COMPILE=
_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
> No hardware or runtime test was performed.
> Hit when a later root port's PHY or reset GPIO defers (or its DT node is =
malformed) after an earlier port took its reset, or when pci_host_probe() f=
ails.
>
> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on =
PHY initialization failure" (now in linux-next as db7c929526a3), which cove=
rs the mt7621_pcie_init_ports() path; this patch applies on top of it (chec=
ked against next-20261111).
>
>  drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controlle=
r/pcie-mt7621.c
> index 79f973f8a605..2e5f42cbefb0 100644
> --- a/drivers/pci/controller/pcie-mt7621.c
> +++ b/drivers/pci/controller/pcie-mt7621.c
> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *=
pdev)
>         err =3D mt7621_pcie_parse_dt(pcie);
>         if (err) {
>                 dev_err(dev, "parsing DT failed\n");
> -               return err;
> +               goto remove_resets;
>         }

This is unlikely to happen. However even that, reset resources are
handled and removed internally on mt7621_pcie_parse_port() on this
path when reset is already got. Thus, this is not needed at all.

>
>         err =3D mt7621_pcie_init_ports(pcie);
> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device =
*pdev)
>                 goto remove_resets;
>         }
>
> -       return mt7621_pcie_register_host(bridge);
> +       err =3D mt7621_pcie_register_host(bridge);
> +       if (err)
> +               goto remove_resets;
> +
> +       return 0;

This is correct, though. This calls internally to pci_host_probe() and
if it fails we should properly remove resets.

Can you send v2 with only this change?

>
>  remove_resets:
>         list_for_each_entry(port, &pcie->ports, list)
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47

Thanks,
   Sergio Paracuellos
