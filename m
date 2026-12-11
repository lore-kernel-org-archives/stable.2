Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020871;
	b=uwk1qdPhMmT0ElhizfKm/+NCSDH1lnSyU2Lox3rctk63+2V7DQZxcOXE/6ghClOkBz3A
	 psvmW5+KXygpe4JxnaQVeHbJXiiKoOC+8CbqxGVU1tz13tljrjJCVPxJEaNUkIozxQxl5
	 AgI5c7cEnBk/qLASQ9droyzik6f4b11tSBYo6FeEuJA+kCyn5NmO6BQRJDt8RgLvxz8bW
	 fuQWKtj26rt1+DUY2GIzGf8UG+ApDs2efixRNZuGOUibNNQtYaMWAo3/o45w3Rbqd7lBs
	 XvVUj1gIoIis3JGnXYv7frNp5PwFa0Hc6jY3alABaG43VcnCHf2cu3BooNdd221Ce2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020871;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=kXNCRSE/xqoD+FDy8L8FXk8SORnsWCzP/1Gg0JKtplY=;
	b=AtM5Fx7JrMNCySXC/mMPmEAZ0xmaDc2uKJpTnjnEOiR5G6vb7ytttnry3EP/yerlTGxm
	 tXiF8ns3WkDIWzciAArcJVkGD3fF10f5hOXA4Ag3iEkluGKUec8G1CXP+38sKFJMbKwlJ
	 Oo0PY5iEJWacVAOnUSH5f/MsSEyM1IfpTujYuq2Dnhm7h8vJP/+gnzzZff4ZIySyoMPKQ
	 SLBWg2hOd+3oFfJif9X6IgLrWbUFGPtBOUyePpN8HThaN7JMLTC+WJ+WjSJwitNPfXfQK
	 ZkYnjxP6e3yaWkaVq0173iXdoWAt1eFWHhSTtE5U0I5T1b9N8WeFDIRrdZOSS9Xv/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aGCqFE8z;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C146606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C146606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aGCqFE8z
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b4efdc8c20so8961057b3.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:27:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020869; x=1797625669;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kXNCRSE/xqoD+FDy8L8FXk8SORnsWCzP/1Gg0JKtplY=;
        b=n/o7wb1uSbIiTL9Q+UiZmQNyICzZGbxwV2zX/SNkLiy/qMdHNCS2ggON8IH4cQtvrt
         NpmNJ0yYpMQCCUKAL6ljWB0BXWIvX7d4ahn9OAAhUnze8udctcMQhnmDEBVN1nqJfCFN
         Ygg2HObU6+qPdHDKfP/btrPdmvgodLYlbb/cbiuFyYisYjrVzVWtyUZ9iV/Q9XlGZzum
         X29QNglGOJbiUDZ5wTg0KVwc1dBPHpmyFBGvmjddjpSDQgT7nOsCoLVsE7EzlDcrUAoA
         Miz2/0A8L17yych6Tksihff2WqHrEvcToQAEUHD9zop2rkFaqaCAJqONLLXP2Lx27A21
         4gdA==
X-Forwarded-Encrypted: i=1; AL+hErGj0nScwoRO8lJZ/WsWI4TzD+q3fcC5wRA73aSnkaIPbSDJZhc1gRRAEMBiOKsJfLKp8gxJ1Fc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8eeEtphed0BF0L83knsAtZUqSMY0N6+0SGWcm4Jv2/kJgA3EJ
	byts6pdbwU13gQzw/Z4US5681kPnJsRY6F+KGJr33MeUWEP5pYgj6xyairHstU9aZx5YUMHSAMt
	fTm2nQsLGEibsuLsgYmNUi3Bs284iTKz2QHfpXzx5mjiHPcNVZY/WBwB03gZRYeunTN14x/vlVG
	MMvJAnI13xKynC310UJ+VUV7z16suGRHvAc5bogWXpJxfKJOvf4GJqM8fF4+7r00Xlpp19q87Jc
	c42csio
X-Gm-Gg: AZFdTZeTTcQl0Bul0ArNjIlTjn0U5cq2OKeUDO/scC07lExTh3C0ohK7w6Elx5TT/rt
	R/YyZgdmP6aOunaGzAChtEyUVmQaHJRcohleL9gvsfbL0+kGHCccsTRe38iH84jwMc/OzykAH0L
	quELjJ7TCg89ljofZ0cEG99U8fl9ZtWagJ5mJyrBMwloiw2vjPmm6JbDx4rdFMC7PRG7VU+BPMF
	ww9qfwlVKnD+2c2W5paGTzMGJYA6QFV4rC5Khc1j+ynKE6i9kOaTrix85F0PbUKUamyiR3tky6g
	dnpI3m91aq6zjRxzf6lmlG/MADYwpcAEKHlTO7HweY3qGMmMnsD1Be6YboMJZqdqs6J6xqQRms2
	y6cpz97bo9yokl5uzrNflmFpLHEm8mfjrSRyMK0b12ksmIbJioqe6NUFjoglqEsORNx6WaRzo0e
	UuwxhirIHLPtvnJJhFox/sbM1aFn/93SoU
X-Received: by 2002:a05:690c:f94:b0:8b3:15c2:24d3 with SMTP id 00721157ae682-8b75eb11d5dmr23924477b3.58.1797020869309;
        Fri, 11 Dec 2026 12:27:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b75eba7a12sm429757b3.41.2026.12.11.12.27.48
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:27:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45e83fd0663so1230540fac.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797020868; x=1797625668; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXNCRSE/xqoD+FDy8L8FXk8SORnsWCzP/1Gg0JKtplY=;
        b=aGCqFE8zbfeqHphPmOiRwoSKJjNcy5vWtw1EEWQik0Mv9g+yU425Pi2yDIjZ7q5vM+
         +gQwMQC1no2p8+exzPaxl4Ne88+iOGyR63faBM3WOd8Dv9lfUkGgCZVtcFigrE5UFC+y
         jtqeMRbMrwamL3uUSC78SGtW+XdU9MszAX5nI=
X-Forwarded-Encrypted: i=1; AL+hErF/XLwOf3B+kI0+sZWQ58SYsiVABnpr4kpiUe+8A154zg2sDJGV6qzTx8geyCublsM/Hc+/PPw=@vger.kernel.org
X-Received: by 2002:a05:6808:1a12:b0:571:58db:418f with SMTP id 5614622812f47-57fc62afb65mr4152364b6e.67.1797020868086;
        Fri, 11 Dec 2026 12:27:48 -0800 (PST)
X-Received: by 2002:a05:6808:1a12:b0:571:58db:418f with SMTP id
 5614622812f47-57fc62afb65mr4152340b6e.67.1797020867598; Fri, 11 Dec 2026
 12:27:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
From: Kamal Dasu <kamal.dasu@broadcom.com>
Date: Fri, 11 Dec 2026 15:27:10 -0500
X-Gm-Features: Aa3M54pjvRdhzmYMNKKo1dIhT0JlMndzmgRokIjepsDG7KHNyFEFdEMntVPRbKw
Message-ID: <CAKekbetDOz4jY5fbkiZUuHJOh0KJopCHos_aM-6gA0wMLg97EQ@mail.gmail.com>
Subject: Re: [PATCH] spi: bcm-qspi: initialize completions and dev_ids before
 requesting IRQs
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008538cf0662618632"

--0000000000008538cf0662618632
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:17=E2=80=AFAM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> bcm_qspi_probe() requests the BSPI and MSPI interrupt handlers with
> devm_request_irq() and only afterwards fills qspi->dev_ids[val].dev and
> .irqp and initializes qspi->mspi_done and qspi->bspi_done.  qspi is
> allocated zeroed, so between the request_irq() calls and those stores
> the handlers run with a NULL dev_id dev/irqp pointer:
> bcm_qspi_bspi_lr_l2_isr() reads qspi_dev_id->irqp->mask, and
> bcm_qspi_bspi_lr_err_l2_isr() calls complete() on an all-zero
> completion, which faults in __wake_up_common.
>
> A BSPI session left pending by the bootloader, a kexec or a warm reboot
> makes the interrupt arrive as soon as the L2 handler is enabled, so the
> window is reachable without any driver interaction.
>
> Move the two init_completion() calls and the dev_ids population before
> devm_request_irq().  The values only depend on qspi and the static IRQ
> table, so nothing else needs to move and the failure paths are
> unchanged.
>
> The crash seen when a pending interrupt is delivered during the window:
>
>  BUG: KASAN: null-ptr-deref in bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bc=
m_qspi]
>  Read of size 8 at addr 0000000000000038 by task insmod/78
>  Call Trace:
>   <IRQ>
>   bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bcm_qspi]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   resend_irqs+0xac/0xe0
>   tasklet_action_common+0x187/0x200
>   </IRQ>
>
> Fixes: 4e3b2d236fe0 ("spi: bcm-qspi: Add BSPI spi-nor flash controller dr=
iver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Reviewed-by: Kamal Dasu <kamal.dasu@broadcom.com>


> ---
>  drivers/spi/spi-bcm-qspi.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP) with an out-of-tree
> platform stub that maps a fake MSPI window and six virtual L2
> interrupts, and kprobe_widen on devm_request_threaded_irq.  Before the
> patch three runs crashed in bcm_qspi_bspi_lr_l2_isr (KASAN
> null-ptr-deref followed by a NULL pointer oops); with the patch the
> same run delivered 144 interrupts inside the widened window and the
> probe completed with no splat.  Compile-tested before and after with
> W=3D1 and default options, no new warnings; checkpatch --strict clean.
>
> diff --git a/drivers/spi/spi-bcm-qspi.c b/drivers/spi/spi-bcm-qspi.c
> index 5031b2142479..b2b367ebd21a 100644
> --- a/drivers/spi/spi-bcm-qspi.c
> +++ b/drivers/spi/spi-bcm-qspi.c
> @@ -1605,6 +1605,9 @@ int bcm_qspi_probe(struct platform_device *pdev,
>
>         qspi->max_speed_hz =3D qspi->base_clk / (bcm_qspi_spbr_min(qspi) =
* 2);
>
> +       init_completion(&qspi->mspi_done);
> +       init_completion(&qspi->bspi_done);
> +
>         /*
>          * On SW resets it is possible to have the mask still enabled
>          * Need to disable the mask and clear the status while we init
> @@ -1623,6 +1626,9 @@ int bcm_qspi_probe(struct platform_device *pdev,
>                 }
>
>                 if (irq  >=3D 0) {
> +                       qspi->dev_ids[val].dev =3D qspi;
> +                       qspi->dev_ids[val].irqp =3D &qspi_irq_tab[val];
> +
>                         ret =3D devm_request_irq(&pdev->dev, irq,
>                                                qspi_irq_tab[val].irq_hand=
ler, 0,
>                                                name,
> @@ -1632,8 +1638,6 @@ int bcm_qspi_probe(struct platform_device *pdev,
>                                 goto qspi_unprepare_err;
>                         }
>
> -                       qspi->dev_ids[val].dev =3D qspi;
> -                       qspi->dev_ids[val].irqp =3D &qspi_irq_tab[val];
>                         num_ints++;
>                         dev_dbg(&pdev->dev, "registered IRQ %s %d\n",
>                                 qspi_irq_tab[val].irq_name,
> @@ -1648,8 +1652,6 @@ int bcm_qspi_probe(struct platform_device *pdev,
>         }
>
>         bcm_qspi_hw_init(qspi);
> -       init_completion(&qspi->mspi_done);
> -       init_completion(&qspi->bspi_done);
>         qspi->curr_cs =3D -1;
>
>         platform_set_drvdata(pdev, qspi);
> --
> 2.43.0
>

--0000000000008538cf0662618632
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
H0K0rs+X8O45xZIUJlxzf5UZex3BLi1f/H+08rSQULWEtO/ECwkFod2DIzSX7fZdz5RQ1PpziEOp
goo/JZPYIeCmgt3rIyvMuupj8Ymb0J/velhpXfQuYUM52viw2nmqVcxCwBqyM3Iq7eI4xtEOFRmR
wxSizd3MSQMf6GCHA4/B/6ttnxhGAr3utaOU+x/RnzG0gPLTW1XRAQ0+GVc/tGFdI864OG1cyrRl
GvBnHJQSAFOIKwYrUk2oFpgMbafQ6osCAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
a2FtYWwuZGFzdUBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFOV9h+N/T9ZsJ40qRxh7NYYD+N6MMA0GCSqG
SIb3DQEBCwUAA4ICAQAKtKh30wv1/30230mCimgUjMWQE/LImRmyfDgrp2IhBVS6mDun+wH8thEB
WhBHQMz3gsGixU4ZBJG72eWi39IzQ7CGnisJwA0+hsGaGg03AVtFtqo1rXYRZ81MEDOb6BPYLigJ
RsHbNmrUGR+LsGeUwOWUeRXqBrYaYFrkgHKvVK1NEewv+vUY08n4tsezO3jq0HKhVDY46bMbf8vL
oQqqhtcQvu2+5FK2jpUayeubpzPwobjEG61RIhBvM0KivY4CB2s9A7qgjL1XBycAybIvG03BbFoT
t282FqXwk9JU6YihLlt+hpzO9UF7E8GZYlQlVIZOLOvytqilhua+2h77Yy8Jz/FJyIXKuaLPtvb2
SC2shL7jF28kQbP3QUKwAig+cxwbpngnUkd9D9cXSHVq9PPwYm0A4eAO0YQ/80Uq20+gXF++g0sy
NKrrV3i0T1dbCd86miGDKvarGzjh7pdsdwNY15liGP6Orib1tnWkJcbtP1rJty4r/mbbxcK8ILO4
IvTGFG6BfjJ+La0aRt69i1fQmjUWHLwzkLNpw9cJH8/MONZcEJeDkq9WELSyy29bagStk5KHu7NO
TH65sZg+i/4qmj3DEeEGTr/Shzp4YWSNn4W7NEelr0VgDlwa7xqlwZjXxG4MIJqy0SsQlAwEXtqd
nH2FpJfzgAetkuyU6DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDEca
ZUGCu6d0oT1M+zANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg1D+TD8r0xBUOYvp1
xntNZ7zUMYKtI50ObRsqJcfTJ/4wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjExMjAyNzQ4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAr5G0/YWOfDk2FDQvlLUR/PhL5OQu0vMfJVZgdsYGm/IHy/c5Ace5
UWcE4GomfjiRNNFgyfq+vpjXA/2M592OM56V8Oww7OhXBpi2jfMYqvQ4yZ1UQPAJeUacjS00WrQq
yvNkF3lo15TqTUxTw53oUNzNoeCKDWrMgKRSE4tmnoMla8bkf3xQOQZ/sAJMhV3gAI+0SQ+1ZNbK
N19VJ1xnlS8hhoE5uHubO72FYzB7SlsQVs/wJoValTcmC0DjB9Prohhks/5GK8C6Q5msy4/GClNZ
Jp08GxSoA2TC0Bp4McjPWoguKXTt6iJhziqs0ZgYAsTptxSikMcg/Vr054IWzw==
--0000000000008538cf0662618632--
