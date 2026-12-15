Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359617;
	b=MLGUiQOQluSVUcFGPeYm4PgH4oPP5HPQfU3KWAFYjY0iJreKXmB4BR5Fo02bgG+4t4xg
	 cXSmzTDi6Poiheti8g7vNdtkEAFCcZTcS8SlCO+rkNU2MNjopO3OUfIAZJ3F9z8Ds0hXt
	 uGZRTHAw0N4tb6YCqSwA2+JRK/i1hUXinUk/zukuOJkurngvXmxRAbmufGXPLoiFqf5xm
	 3ZIUvD2g083ObGEtb4VCFMHcou77TC7w7QX+xFAoCenBvJw1JvzWZe96FvPzbh9JQJ+En
	 WF+dlLW+nTaTt6275reLCNaEAYph5YAonjyN3DDjrTHrrVjgnr1RrIXFzj6aTckGvZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
	b=q86PO+hSOHiqH/YcNjiyhRMzjN3NW/znCeqLzLZtUUoRVN2HrUPZ6GjXoClL91np+udP
	 8X9vkIEGqSBfrr/Fz0liDSZIol73CTGuL4hCt/wk5CptTZgYx8jLW1seZ/Zdc9wDSvc3+
	 PhsWkSGUzS9adSEKZluAj9t3s4KpgL+0pN5LBkLCwaYA/RK+2lQxe5zogyetXVw/yVVaV
	 /xT9f1EIK1ao7HjfLKI0M6nk+pW2Ro8h57fiN0GJLQ9dDqSVd9RWVuiqw6oYwRAXaMmRf
	 HZVNih5qroNxZ7yZ7bHQ1c9cOLmkuwcbbvLJ19/zD8PaJ+rVKVOdPYelxqwmvBgNUag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6RQNQE0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC18606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6RQNQE0
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da69e7c31so1287939d50.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:33:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797359616; cv=none;
        d=google.com; s=arc-20260327;
        b=nwTCKJcXSpQGeNsCv16dtuHbGqRmMpD89h+vWlQ6f5nkyZ2h2BP9eI2DuHi5kstDAa
         xILPaU87QjgxNNtfrAOgZOhsniOjq6lO7NIregxBdGgw9RfwjykxHTxYN3Gp0U38tq2O
         s6+rWPIZc2F3MmyGFds0/ihokvgeSgYEyrcVNXFuFGRlotIif1j1mxwZM42YY6z9Jj/J
         sKsFGW0se0JLfAeqPl8tb9qi1mLK4PCHvjhACju5GGUA/C9ODJaTmyG4wCAdrqambvGZ
         pwNYMcOwyCKY3QXC32GhwjyXh37/Ynkr/cOBVdyrmlWKAiMqK6hyFL8lAcgxDE+jmrDr
         3nUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
        fh=vOL8zDY8Hmx9pfKmVvSG05GWfaTK3GA8WKt5yZXHLf4=;
        b=g+DI/qoU7dCwj/nI21bw+UJxPwejD8W6y3VDJMrYkPQ7KFRgZYJalcklT6cJ9/IbRV
         IsMVeLZfqTOVAvMjymfeoi1nJyVlCNwnSiRginoXkFEtIVbuibk3p9OX/ktV5VSlRZX8
         j//+hxzBsikQb28TI7dlEQgpcqtIHi8obrkjo69S/TXrSLwIUpAbXzv6LIrFafpESPTq
         Bb0CzJKkKk32qwh8wgXSA6fXmHBp4n3F158vWQchB9nfe+7/jgxLviM+ds/AuiA1cG1L
         J/OHu9OMAu3DcFZ2WWB68RElUAbNBCa76G+Z10UMC5SPjncwL3NPFGrTyMNIH0hpppLT
         L5ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359616; x=1797964416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
        b=T6RQNQE03tihCDwjxgf2rbd2m6NsOpas1TRyhJDSPe9S0D2MRh0Cfl2RlzDrxxhDqQ
         2t9/5BHMT3Hy9xzSW0Uv90fKyBysozl6Esc2+u3NYNN2XEeF6/u5FdE/w0gus7B3YLmL
         +RUWa4RumXsK9xgcgfk/QH7nNc6KNMSnuOM600q6gNsuM1PhiuNOqAuglF/KkZhlYOf6
         B0NEJcjtM5hm5VzByxcUaEIEapEq8Mp6zt/kqwgzO+Cy2NmHCdU2/vxw0mNwRy56Fgz6
         SLAnpgnE5UtRpHonlRX6DLJkJCjCEfBh5r0d6Z1bUX/4boCA8npeUrWFyJQA4pnkA4u2
         KGzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359616; x=1797964416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
        b=SYYhoMiBHHTrBoUt7otJr01wWwep9lE9lQKbAaHzS1DHeuvMJngOCcge9baCTU7pkX
         wrW6OP81JOWEU+n0RoTBGp4czEwXKw52VdYVoXiudrKdhydYGgYB+FUwh83b3aRffW7y
         R5PH1FnzTQLsHLO1k4Vlwe21Ii36RmQKgragUn2tE3pqIWhMprPn2w/cCGltSTuLHt/x
         ruLgDQ8M/+xfYKC4FvEZGZ0T0KosPf15bS3g/PNs2dPCn/JaE87FPtZehVtQo8Rig9r/
         a/mQ1BEmvL1fuKG5Don9HLDYpIwoMoUqyPKRS5xAx1Yg7nea8Ci3xT8DLaEWEftRWNoD
         FWqA==
X-Forwarded-Encrypted: i=1; AL+hErGeX/g+pvDI1T4V5zSI2lldvN6a3RASdxqTNU2WMG39WIB+W5CiX6m5lsTFS9OrSYcaWBZR/2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+zDAb+T47EOyuasRizv92H0aw0Nfz8iu8y9m5DSC1hR2d3yos
	ML9+569X2Y80Ur2CBsZ99SBKvWK9Po4AGA+nINq93LLfux1mcdxLldEGpFlKOByT1LiZETDQLb8
	rFa+Ce26iSHdeAGdL0Hug8nSPA0QBFT4=
X-Gm-Gg: AZFdTZcqkzw5ZYVtf9rPbmNHa8gQevq7dV1eBIQSlPXVvRQZMWDK0UIGWj3/Q3M4U2F
	VjXPbnIO6axlZKuXFIZOZpoG1TiraPIcrLCp+0OQltp6gkE7ExOr6jLk/jhq9mzdgXYYg7O6tkZ
	+HPm0GyWtXiYQOW9VDMlhCvYCy6ueFxcv0AZG0JtWYIe85b5adoa7jS97t8cdX0sxFbcf6q/ZTc
	las9YFX4BjOgw5zQg52m/MKaAZLvFR3aXUeR6mK0qohlyGutQEVR5GV2S1vlJAcmo7kdLgYBSao
	saA84wk4yRFvc9BctyW6PAMUcygU3niEITPK4EBpnJy/TLR1Mb/mwmZXfaDe7NKVjaEJGgzuZqN
	A0gmHRyDRxsZT2IhR8a5oVgxrg9/Yz//msw579sj68dFZGKPEONNR3yV+bXDnzvJpd68WDH6TFd
	fuPHcDa5B8jNI0aNqSkuyl68hfbaBBY6wR96ubeNuWcNdWe/owgYqmTaJKpjM3UfaUsVV1yIh/b
	DUl343p
X-Received: by 2002:a05:690e:118b:b0:67d:ab84:3bc5 with SMTP id
 956f58d0204a3-68093dd443dmr1433550d50.99.1797359616231; Tue, 15 Dec 2026
 10:33:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <UhFshYvLy86lUjSIv3-IkBg5cindK-vdX0Tj_j1_bYrt-KpnHS32hDgunkm4eAeiu7ZaO4usW8kFo2LUDlJB9b6chIiju2cPrkOmqDBhA_Y=@protonmail.com>
In-Reply-To: <UhFshYvLy86lUjSIv3-IkBg5cindK-vdX0Tj_j1_bYrt-KpnHS32hDgunkm4eAeiu7ZaO4usW8kFo2LUDlJB9b6chIiju2cPrkOmqDBhA_Y=@protonmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 15 Dec 2026 13:33:24 -0500
X-Gm-Features: Aa3M54psuxshosz2BUIz3clw096cTMKfuQY3vjqfikE7U-FbJC2uz4s3CWgau54
Message-ID: <CABBYNZJ3z_D6if=NSF6LxzFQmws9mLJAaBCHZDVCi5dTU9m7ug@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN
 for Intel 3168
To: mobrodykares <mobrodykares@protonmail.com>
Cc: "simongomezarango123@gmail.com" <simongomezarango123@gmail.com>, 
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, 
	"marcel@holtmann.org" <marcel@holtmann.org>, "kiran.k@intel.com" <kiran.k@intel.com>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 15, 2026 at 1:29=E2=80=AFPM mobrodykares
<mobrodykares@protonmail.com> wrote:
>
> In reply to:
> https://lore.kernel.org/linux-bluetooth/CABBYNZKsR8ycvJtyGhGGPQ_enNr2pMTh=
-btB8szB+vNd6JX_HA@mail.gmail.com/
>
> Hi Luiz, Simon,
>
> I have the same Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x
> revision 5.0 build 25 week 20 2015) and can add one data point about
> the root cause.
>
> > The transport unit sizes are already 0 here, so commit
> > 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size fo=
r
> > HCI data path") does not help this controller.
>
> On my machine this controller does accept Enhanced Setup Synchronous
> Connection on kernels without 3efdadae3a25, so for me it is a
> regression introduced by that commit rather than a long-standing issue.
>
> Good: 7.3.6, 6.18.65
> Bad:  7.3.7, 7.3.8, 6.18.66, 6.18.67
> (bisected with btrfs snapshots; same headset, same userspace)
>
> btmon, CVSD over HCI data path. The two 59-byte commands are identical
> except for the transport unit size fields:
>
>   7.3.6: ... 02 02 00 00 00 00 10 10 0a 00 80 03 01
>   7.3.8: ... 02 02 00 00 00 00 00 00 0a 00 80 03 01
>
> 7.3.6 (unit size 16):
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>         Status: Success (0x00)
>   > HCI Event: Synchronous Connect Complete (0x2c) plen 17
>         Status: Success (0x00)
>         Link type: eSCO (0x02)
>         Air mode: CVSD (0x02)
>   followed by normal SCO RX/TX traffic
>
> 7.3.8 (unit size 0):
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>         Status: Invalid HCI Command Parameters (0x12)
>   no SCO link, no SCO data
>
> So the Fixes: tag may be better pointed at 3efdadae3a25, which would
> matter for which stable branches pick up the fix. Keeping a unit size
> of 16 for these legacy-ROM controllers might also be an option,
> alongside falling back to the legacy command as the quirk does.
>
> Happy to test a v2 (e.g. the INTEL_ROM_LEGACY_NO_WBS_SUPPORT based
> approach) on this hardware and send a Tested-by. Full btmon captures
> from both kernels are available if useful.

Please check the following changes:

https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.gi=
t/commit/?id=3D8ea8d85924c3b4b173a65c56f4b1d236f251ed25

> Regards,
>
> John



--=20
Luiz Augusto von Dentz
