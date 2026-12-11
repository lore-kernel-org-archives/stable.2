Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002936;
	b=E2SNyqlhDz6RFirvOsGHUvxs740WErO+3iQ74xULi3eBa7wQFxHWpDykSQSrxwHXBrXh
	 qfK6A8L6cjM3H3LmOUqyOHAMNsJ7EYFf86ZW5BbCXNLQn/lx7Gwo5aaFAA9gwhYwWXcrh
	 IGQJVFZ61YWWXB/vMRhoW58t+xkXPflgMq07gH2/9UXA08ph6/tEvnmgh3fKwt9R33pih
	 88L+NPRwVbXqr9fn3p72Rim49yaini7WxThqPNg1OLtdwzGVJTM2ItoysC/5uncmN1FJE
	 cp8eH0KCxKJzl94N0euqP29vnz3hFTc6hqD3OLUKiN+hu3P58WSU62I4tHsjLrUGhgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
	b=XJqB2EESvsHbcpvXWphk6SbIA/0yXwkfUjhd8EXJrB/3fGxTCpJ7RIZvA+zuBK9PcnE+
	 IgQyszd085d7XeWbYQhhrQGQgSZvqkA8p1HQ8FyekPk16lCvwGx0iaEBbBXDkMxQo2TPL
	 n2KOpSKIs0LL5CBKciN8uLRxVrOY0Ii7jwEZJIwQwGaaTn3X1N0yM9d1AP160cs0eEubB
	 67PIT6lJgsxTlB1W1oeWkSyxvU2kk9AuYlj33pt7hcx5kh5FmqadE5CwaAJ4MwXQoCA8x
	 XOAxx+zGxLi2m5OatYJPgOe59iUgMC7IW4VMynZtO2w8w3MDdFBQh8MP/WVwhgVGVhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXj1PYg4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143B2606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXj1PYg4
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b2d14968c9so9447267b3.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002935; cv=none;
        d=google.com; s=arc-20260327;
        b=cf2lIncUu0zRwHrWZbuFABb3Gf7bAY7igXBicRh2t/5DTPibGN/LeNOHv2PKfirDUh
         j8vySY6ysvI/wmkmqr9WwZOOCbh2CpuCzXTrmEJlMlau0gx4v+K14IsZWiQaseWqG+Uz
         aJHTArPQZ0S98YtaMdoyRL2qPWnkORix/47SLYIt1Iq/6jG15cMdC6+jGT+fQDrwwpt4
         YFIAAUL4VB7BnZUpWBAa611GVIip7hKBX/OPVgtzvLoeM410YhBWCFhzxUeg/5ET6tba
         CPwStqyvs/sRXMqxJ4vEVhcca2d4OTurybBHKgKtrXaS6yeHpQhRBI8wf0chN/ZQVqfT
         bFuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        fh=vJzN/lI1BXQiFj754ixNlkh+hzyGfh91/fkq/mFYyt4=;
        b=BbogpVgE8MtE9qWtpR94ywmXn6UR/JcQGiUHtsv/pgqy6z+ruLKz2DpfiW9c3WVtSN
         wRmL+S4wuxaTgZLZGpa5I7hKfSP6bpGcww13wH0E5h08OUtdFBPTCOlJ34W7up5IL+mC
         MC/9u0CfBeeGIvDBD9I8R6oCqF17wMTr1TUIYkGLLILHLyTYw5jLyB0ziyPGVJ38HD3P
         oBLo2fxQ71UQ2wNn3ujnmFmuy4PD4RYrdCjWHWrxqQ0vAf9PfYO2VLYPxCjqlkJgztQT
         ijczEsTnHZ4WPMtdNveyL92UB5Vp3cmtHPvFz3CQAeJoFZbZxgwr0zMGSiCuCyiRPcsP
         IlkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002935; x=1797607735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=zXj1PYg4Semua7g0Hutn91d4uofds9wrytGDo3adAfaVJXXRArBbqQWbAKM42FKIcm
         EMyAScoHiH3KFZA+SbXj0c08JMdy0V8VRF/IKxDxhmH91+Q1dHg18ws0i1aBr38/4Ka2
         CHO+QiBmLZV/q6GsmjE58BSS8oUJzq+SD2/GinFyWhrYHSrNNElhH+ATsO8eRRRJIKwm
         yDW0l8GS81YfFPU/X7SY0woaNzaybfKLG6b2u4zjSULHzlQL32Fe2ZIupHBa3I/x+4Cl
         +SEDzhl9XTCYJy/J+659cddD/M2swtXIMP4MnG+ywEHjcjRQYzNzJDJMCTTtTDETXtcd
         xDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002935; x=1797607735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=xnaNwa5O1n9AP/ai8hlr5o3VLYS6LEYbd0f2nGnnOl64yrNcGVEgFKF0VZkJL/7XB9
         BsWzs0HhOyRLtuJNdE2f7PmpI06Y7nugSTplGPxc6F4akC5nvwiGmPEyi8UPt2MW2Csm
         X9mU3IeD/UEHns6O04GBXMY2rCW+j3lWihGCcf33Bq8/y+I2nypUXMfr2rTOE6DtP3Qn
         wg7L8jmKadNMiQtHWd3KKljS2BbLdfEI8gGQ8C/v7Odo3dQgNqOtyWa/mJUCVbChGigZ
         1bNEycsW2BOw2g2RDQBuzM6ofEVM8Dwh2Dt5XbDZ1JlZ7do2vVizqk7RwvCTmdo41D4b
         JQwA==
X-Forwarded-Encrypted: i=1; AL+hErGt3bJCquvy2eo/i89wlnp4dBbzOhRNLJwao4fs7QgHPrtR7mejzdcvX9wfAAorccoukwzoYQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzOmhopKoXaIesxFFJCOe5HhDkwbDpIZAt90iN8lR+MGbnrmiU
	4Gn6GsJTmQumbZQQVqyMNLgzc/mUILhB/zdXMlIlIJOREkfbeDB50/HW5OylmeNXQHGZe0X8Gk0
	/dq4eMoIaV/1lV1ejb3lYTCDeIa44CDk=
X-Gm-Gg: AZFdTZeJxBUM9eIEOlfMZ8n3fDKLfysK/pDOJvj6Ija8MUfCOwnO/AbjpfGv+ypx9lt
	kMG9UB8B1HCy1095yPnSPWFe7Ipc8AHSnk4DfLEAoW8kO//rnJAP8A2IBfM/FKUdpLC14CFOPQQ
	G9Mut2KZCS4esoGoLPZ6KR1cvBW6f24Lkj1e28nE3tDjpRZxa+znX/Jt/g/1Fnro2ZT+Np5ZwJz
	i3mmgewVPOZieJNPzGmYjO13orKGGQ3+8WvdCJnslW9zS+bqKC933dqj06kRzOVVviaAbJaKD9M
	4rjPcFJa3DQDLOrp6Bkzn1nMMvjtKk4nZn7gcu1OC3n60CLvKlS04IWsrIPX8xPN1hTE3uawMVu
	WYmV2iZxl3Z2Ct+wkzQtBs78OdLYmLwbNn2mWDYzbCcdtX+4aUtxCd69XkhKy9Zne62N10yhGcU
	Rkp74cr93kq9mfmYQrkx9yR+MzaKSRoUCdGCYDGRi0UYFWQjpAGGDuoNw3
X-Received: by 2002:a05:690c:f89:b0:8b4:e10f:bef6 with SMTP id
 00721157ae682-8b75eafed47mr15106117b3.43.1797002935076; Fri, 11 Dec 2026
 07:28:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com> <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 10:28:43 -0500
X-Gm-Features: Aa3M54rvTE2vF66nsJd2Lh1WUM5rLC1ggfqsLYCydLoa68m774uD8ffunNlL5ws
Message-ID: <CABBYNZ+m3aWD3-XALg_XJt+zHF4symOyUXTvZ6T_2Z1gPVi9Ug@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Zijun Hu <zijun_hu@icloud.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>, 
	Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>, Marton Toth <marton@martontoth.dev>, 
	Jens <kessmeier@t-online.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zihun,

On Fri, Dec 11, 2026 at 12:31=E2=80=AFAM Zijun Hu <zijun.hu@oss.qualcomm.co=
m> wrote:
>
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b
>
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but these controllers reject 0 with "Invalid HCI Command Parameters".
>
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
> btusb controllers, to avoid the same issue on other Intel btusb
> controllers.
>
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Si=
ze for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
> Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
> Reported-by: Marton Toth <marton@martontoth.dev>
> Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.de=
v/
> Reported-by: Jens <kessmeier@t-online.de>
> Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@=
t-online.de/
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  drivers/bluetooth/btusb_main.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index c18844e3c5ab..0e4c42904f88 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf=
,
>                 err =3D btintel_configure_setup(hdev, btusb_driver.name);
>                 if (err)
>                         goto err_kill_tx_urbs;
>
>                 /* Transport specific configuration */
>                 hdev->send =3D btusb_send_frame_intel;
>                 hdev->reset =3D btusb_intel_reset;
>
> +               hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_S=
IZE);

I don't think we need to set this for all Intel controllers, only for
the EOL ones which will never be fixed (if they not fixed already).

>                 if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
>                         btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SU=
PPORT);
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
>                         btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD)=
;
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>                         btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED)=
;
>
> --
> 2.34.1
>


--=20
Luiz Augusto von Dentz
