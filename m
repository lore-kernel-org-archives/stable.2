Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842852;
	b=ADdDgn6jn//4RiTpYUHGdUUtuzTbyx2aTJbVQ4D1riP3BwRSCDK6lnC5RIqBVNzEj+Su
	 BE0KKiDfJ0hMsYw3Rb8h2k/xzSvIgFLotCtsb097G7tr+ekGio8AD8+iXbzwEKq52wAIo
	 S1hTxpf9qWtyH90+osFohf3POO0NyZDH0fiWjLhoop+oFOyg2Yn52NNRVvJSC/+4PXEYv
	 iWx8QCIdHkEw8eD0BhJ1DHX0H64JPgDecbjLSPD7nMhntyDSWBUW9d027vngcyElIvXT8
	 OPcZq/dybKAJ8lwKp/ftik+IMtC56vl6FN/ZeRyBxxxUpRCETS/oSo75uWYdZwKy3/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
	b=TaImZrCkVNhXDlUne9DMAmf6rqIXmpVHafcXSTV3T/dDwEhxUsXg83G88whvUZh8aDrS
	 egFDqGRZCHpDjjod1QiEk6gvLsIXigQPtcd4vxoLorc0F1czs7o/bsQTed5tbjvVCN+nW
	 mw1tm00F719WoMKIwiZCaOV939xLaW1tadiZ7FBNWnWEYuWRWMujsCUO0eoHPcGUni5gO
	 a0oXuYWgGa4dZKwAXuTtMwmMCmB4I8xoRe3oUsKkAI1zhc/ylqbvj34LZb8qlQwwmT36A
	 6ER1PMJKqcla5pazqoYb67qS0frNIcXg5VHDLiQknOr+IcwYOcFm58fnMmavmedGuIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtt2sT+L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275E0606A688
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275E0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtt2sT+L
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b503e2a87bso13965337b3.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:00:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842851; cv=none;
        d=google.com; s=arc-20260327;
        b=p9lxZEM4NXHToHV9yDnDL2SSM8+Of+HcrZFDxRiQSXVtrdCLmrWAf5nH+PWsHqTVii
         R0q6ku0JPmEyeJ6vU4Sw/BfguSDaRaB+TSEzk28CPSu1ObTDoPgii83LocJPXsk79y4O
         UESfdTKsUFrL/QnSxUOACtsKKekMqs2zb+uvtd25oaMLmTE4cXWP7qeOHwLA1jJ3p4rt
         v2elNWPzg+pE6s8xwkcTNDCO38VuRah/2MmduwvxWi4OeXu2OX0ZhqWGMnET6QtiyjnO
         qR2QrX2FIVG0r+ZbYBhpl4ZRscF+ykyJuV5FqF7/uHM5SXXwpAl8q4nXFPzbv8j6vSNd
         cQZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
        fh=iEGLXW3O7XHvkmr9J7XFqpNyg/jn6To8BD+koLqidg0=;
        b=mVmJcrfA3UFDEpTC5wALVL1YZ8997dV7jgYNvRS3U+Gbru8biSEIuYyGsiAkhZbfHI
         ukssggFgFt0An/DijBv4x2iZyvAWGfl4yAfNAJcKyyF4gpl93ACD3Big0jXKlDOvnvm2
         VdsP0f9V0Mrv3UuzRx0nmnECWJm279TX6oL+yr5kX6H57/uFpzOQJ2p6fRMfnltE+Kgk
         uwUXOkxMvr23lUCD7ExQkXijynYH3Ev6RE7RYrljwSIyelyrvGBRprwbeKDUuGBP/KaL
         2Efm4X08PnpNt4sR8g+2M+0N2IJJkAWHSaAMRYsS74/7cd/zij1RJfjKLrMwWVnLDLGn
         gJMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842851; x=1797447651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
        b=vtt2sT+LKo+5JErq5KDI62o9UySqbdyEKE2VsdWInE5X/OTcZC/bWZXgfea1sCOwQy
         +4Qo4hjsnLev8JtqBz8W3kVSW/zcMxjqHJvSn+euj27jJnVI2+KDroj4cv+YdJ7HDkz/
         7gafP/82KoIyA90qi+pBHPRjpUdgh+izoJOeAkkeMuI6ZnElCirfWExIFM+e4Y9C3FCJ
         FjAiOI6gH9RSJHPDIThCiMFnYoe6XyY/T4F8TF91eA9Uku1GeUVrfPqkK2Cwgo09auGW
         7IblFGtJCofRkpBvNIBKGRl69FBhidhXyTzPKl1Ysl2rGko9fTwlr8vdLlTGz7DBCklQ
         GhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842851; x=1797447651;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlIlubv19BvZi3xjdLTNy6WNhk9KP/Nup1/TNRLjKCY=;
        b=cA5RoSgpyB9UNmAZe7NmH2l0+KP3sjsHnFQIGj9wwAwELjPzeT8xS1apCrdH6RF4qU
         XqPzggTyilH8A//ADNAg+7gY82ERmatRIq9XDZJVleF+KnwN/A8OEvxTsmXXbBQ3ZFF1
         oGP++bIWg1jZLEoUnaWuI8DCdm+mxpDdEI/vc3MXeM7PbgIujzyVGFzcSK74VG0VPwDn
         o4G8sb90hRPt0/f5FR5L7ZGISRyGmjwT1OfMVkHeuzx8pZfLSyv316ypj7V9XXNETIIZ
         OZVLVke2jxzJ1eMNaCrZg8Ag1ub2d9ZmX26W0Uaa8uxFd15wVQtMxJlYJ1e2I8LrFhUI
         PCbA==
X-Forwarded-Encrypted: i=1; AL+hErHJ7HD54MXF3TxBgZurJ24HuzqeFc8x4fIKE010FsDI4dHjmT+BDOv/0O/KKlPmIsncKyptnLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zJh/fNJFjz2w+JyNJjwTPs+F26V5/oNXkUPgPhQDK8GknnUfD
	P4sHqFe8QFq5gbifX2yVv7px/AvSkyIcSlaJ1SlTmQ9kk1r6DGOovo1t8KVC/hc9Lf+vrwaWRB5
	KjQP2soBouzBITw6NAQK6fuSMXZdqoxM=
X-Gm-Gg: AZFdTZcGvJnGwjqr/9J8wTNIMoEYv+P0H0QweL954BNSBhD+wE182k9SCUgR1p8kpqn
	N9kQWnTezaN9rFXK/Wr28tXwzn19uU9fR8fvwg40/xzkqsTEVBCASN8h4bshXqv+/he/1Pxp4Xp
	UYErJNqxNq2Mg0BplTad2FXVXCA3kqATnHQ8olDp118maas/Q/zQqLX10v18JgiDMr0a9HCKTQ0
	eYzlLGaTlMDi7Lt2c7KFGg4vj+0QVSjM75LbnTEIIg/0JqXjBNyF//9wxdv9Nj2VMEt9IWPHNNH
	Ts9fNljZ0e4oPyDD1ttQ7amGROkuh7fdIFRdB3qNmCbwnJhQsJAAKC3t8GAgbEnkkbHG5zE5eEk
	t1bRXJl8+drm+J3/RPfMoKrR/jBtv8Ww5UTV3/Tc=
X-Received: by 2002:a05:690c:7001:b0:8b5:6e9:2182 with SMTP id
 00721157ae682-8b735bb8ccbmr20957887b3.58.1796842850995; Wed, 09 Dec 2026
 11:00:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207073351.774514-1-luka.gejak@linux.dev> <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
In-Reply-To: <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
From: =?UTF-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>
Date: Wed, 9 Dec 2026 19:00:39 +0100
X-Gm-Features: Aa3M54rhI4qAhMeZgrJJE42f6F9vmb2Qv3B_kIDLRjYxt-WcBjFKu7uJbbS8EkM
Message-ID: <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz authentication
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Kalle Valo <kvalo@kernel.org>, 
	Yan-Hsuan Chuang <yhchuang@realtek.com>, linux-wireless@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, Ping-Ke

Here are the 2.4 GHz uploads Luka asked for. Ubuntu 26.10 live,
7.3.0-9-generic, stock modules, Bluetooth and power save left as they
are (iw says "Power save: on"). Order: upstairs, then next to the router,
then upstairs again (the live system clock jumped back about an hour
between phases, so ignore the absolute times in my log).

Method: 15 s upload on the 2.4 GHz BSS (a TLS POST to
speed.cloudflare.com/__up from python; if TCP fails it falls back to a
UDP flood to the gateway), while logging "iw station dump" once per
second. Throughput =3D delta of /sys/class/net/wlo1/statistics/tx_bytes
over the run. coex_info was dumped twice per phase (t=3D5 s and t=3D13 s).

UPSTAIRS #1: signal -66 to -95 dBm (changing second by second); tx
bitrate "6.5 MBit/s MCS 0" in 14 of 15 samples ("1.0 MBit/s" once); rx
mostly 6.5 MCS 0; tx failed 1. Upload: the TLS handshake timed out, 0.08
MB in 18.5 s (0.03 Mbit/s). iw station dump at t=3D9: signal avg -76,
beacon signal avg -91 dBm, expected throughput 5.7 Mbps.

NEXT TO THE ROUTER: signal -32 to -54 dBm; tx bitrate "78.0 MBit/s MCS
12" in 11 samples, "104.0 MCS 13" in 3, "117.0 MCS 14" in 1; rx
VHT-MCS 5-8 NSS 2 (104-156 Mbit/s); tx failed 0. Upload: 98.4 MB in 15.9
s =3D 49.6 Mbit/s on the interface. iw station dump at t=3D9: expected
throughput 68 Mbps. coex_info: "TP {Tx,Rx} =3D {38,0}" and "{53,0} Mbps".

UPSTAIRS #2: signal -67 to -90 dBm; tx bitrate 6.5 MCS 0 in 9 samples,
1.0 in 5, 13.0 MCS 8 in 1; tx failed 0. Upload: TCP write timed out, UDP
fallback, 0.39 MB in 20.1 s (0.15 Mbit/s).

So the rate the firmware reports does rise next to the router (MCS 12-14)
and stays at MCS 0 / 1 Mbit/s upstairs. For comparison, a browser speed
test from the same spot on Windows gave 15.8 / 21.3 / 21.6 Mbit/s down
and 5.4 / 5.8 / 6.2 up on this 2.4 GHz BSS.

coex_info upstairs (all 4 dumps): Coex Mode 2G1PORT, "TDMA =3D 61 3a 03 11
10 (case-7)" with "Table 11(11)" at t=3D5 s, and "TDMA =3D 61 30 03 11 11
(case-3)" with "Table 10(10)" at t=3D13 s; reason "WLSTATUS" (once
"LPS"); "BT status =3D non-conn", Hi-Pri/Lo-Pri TX/RX 0/0, GNT_WL/GNT_BT =
=3D
1/0; "[Tx Rate] =3D MCS0" and RSSI about -88 dBm. Next to the router:
"TDMA =3D 00 00 00 00 00 (case-0)", "Table 0(0)", [Tx Rate] MCS12/MCS13,
RSSI -52/-59 dBm. Also in all dumps: "Mech/ RFE =3D Shared/ 5", "WL FW =3D
30.20", "BT Rpt =3D 0x00000000 (Mismatch)".

I do not know if the TDMA slots upstairs are a cause or just a reaction
to the low RSSI. If you think it is useful, I can repeat the upstairs
upload with coex_enable=3D0 (Secure Boot off) on this kernel; just tell
me. The full log is available if you want it.

Thanks,
Pablo

El mi=C3=A9, 9 dic 2026 a las 8:23, Ping-Ke Shih (<pkshih@realtek.com>) esc=
ribi=C3=B3:
>
> Luka Gejak <luka.gejak@linux.dev> wrote:
>
> > rtw88 selects the 2.4 GHz coexistence path before authentication even
> > on 5 GHz. This can prevent authentication, as seen on an RTL8822BE.
> >
> > Select the start notification for the current band. On completion,
> > COEX_ASSOCIATE_FINISH clears the connection flags and runs coexistence
> > with COEX_RSN_2GCONFINISH. That reason uses the current band, so the
> > finish path already selects 5 GHz coexistence on 5 GHz.
> >
> > Fixes: 4136214f7c46 ("rtw88: add BT co-existence support")
> > Reported-by: Pablo Mart=C3=ADnez R=C3=ADos <pabloriosmartinez@gmail.com=
>
> > Closes: https://lore.kernel.org/linux-wireless/CALTviDkEWERPrtc51WFB1K3=
Sn7wLdt6YhB=3D_Ck4PwBPdLcojBQ@mail.gmail.com/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> > Acked-by: Ping-Ke Shih <pkshih@realtek.com>
>
> 1 patch(es) applied to rtw-next branch of rtw.git, thanks.
>
> 37ef90f47728 wifi: rtw88: fix coexistence setup for 5 GHz authentication
>
> ---
> https://github.com/pkshih/rtw.git
>
