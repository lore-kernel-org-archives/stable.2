Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277216;
	b=OyOJTQNsOn/SdvOD9LpT1KhLsxnoBjlvIUd8UWU0UzybK3NSogC47OL8nb/+yW8CNmGp
	 cppmB7CZTXkI+d5tsilYiaOKiRV8aHvvWYF8APKgr2jMyXRKKLnnqaaRNOd57G26UWGOf
	 IBorHrah7r/7RiV+xbVgu/uu9ZrimVbdyvBspOor8AeClbqFnwbRtPZwhYPhT3tR9NajC
	 wYsz7rxf01Mmakj+NiDYklcpkb6AoW7yljBjrO2jLNSztGlViiDLpZwOyfzFTPQzrXIbp
	 xLYZqKgsCQHX12Qbbm1RldDqGJtd3mWDTGoDGeN4g/mjt5ibAHsaT55pz6T91JZ+fDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
	b=rjU653wpWhO8f+qqUmTR59Y+S9M+KiBFjhCX6tAWNefGemBFr4Y9SzY69YNQhPmWTU0t
	 3/REfTuQQ3mo1nq/BSR1eGnmaVdIqwLu2X2uAu4WmJsmJ5Lphvu7XWJsNVaD6Oc7SmpaW
	 Md0s4vDNpfQ1pRVunYxsG3/m2zKi76aCPTke2jWpUjzvKTICWRqRzHLgcaWuuSOHpkcsf
	 tM3BYRszxPLzM5HvAR3Q+oPstgJB1NEXlHu28HYl8vn6jisQtlRC4DiFKI90QdpSIS9qW
	 wwPJYmSomxIrNatdxql0V32WJ2/tnHqy3682M+R9PckPVaea5zOquECkCoWBS0HWGeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/+Sny3K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DF2606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/+Sny3K
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b2d14968c9so32997477b3.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:40:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797277215; cv=none;
        d=google.com; s=arc-20260327;
        b=QMLwVLIe6BK4ZJKWvW8yyUvWkXx1+1YR2AvpenAMXIYcfZWxIM5PqBXsbHLLL6mGBM
         K55VkdpZ1GrvP2sE/+01zHHJZ3AGF0VPkeQ3p3tsKuqnaGIpTplugkhMR01H2kyFtpJL
         DHgilbh2ulN4MqeAyFDBLx+jjdE28MyVmaWjGvwquUERyMF9/mBbxwZqsUcdE6p/4vwD
         qtBwx7VqPKbih0tfx+JclX3XJgA68EekzSyozMeHm8QuFWu1VyDhokKANjULmvFNuylC
         qZmQYVdfwsC2HdwZHq7BURUsYqDYFzHC7V1e2u3EMmqjBaa7q0KoDzn7RbHr6Ss5JCQC
         VVXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
        fh=zcydNuwFPSs/ArJ2xDWZgbj+RmMtJiydBQCXxSBYe10=;
        b=RIAd4Bkkhba0L+lT/0DU9aL+3OWclZ1r2O7pyLvGyaOUZbPiNuzl7HHhvDp1K940jl
         v0U52CoF9kWNOTmZhhq8gmjg8Tf0Yka5tT1+rqULIp8jURJmZRvWc/lmvPEBDox/xXKA
         HpmMIAsv3qKVDP/Fv63jA0LVQAk8h8bBsz/37wlsFhiyEEHxLYuhZU8raR0EC+A/8rCS
         J1iYaJPlMHiKYxmYeFiGIg14J6/jskCjN4AFbuXFs8TK7OTnEoyZgeyKV2u+VQGdfASQ
         IiaS5vQ8tK3qQFVpdNj67rq/cuHNBHopnsLu7s8n9qKr5/P/9MN2xg2uNMcUU9N8UVpX
         Vzyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277215; x=1797882015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
        b=e/+Sny3KOXSmtUIF1keYdT0Y+pUnEKgtrz46NVoZ2jb3/VeSXWEbvpOQkGFGwOJh7H
         Y1uUAmBs0Ms9t90qMg1Whzhhil9+EhKj1UQJnXRDLmnehFtFPrsimr86qOLeoFN2tM45
         dt3X2WtSdrAVDkT5lupEmN8gQrA3ue942Ualr5jDurIcwie5FYT9dQUzkdTxajUdcUbF
         xs6tnmnT29wSFkLkFbHdEEb94i7wGU4vxWvnPWJnIArHrWaeZPKroEfJ2RkAzjnTeDw1
         6YFUft7GsbR6yozpkoPQF4tj5MPyNT2ZgKbLaBNTeuwubEAdD9BasuGyY2agc5kRO4OI
         l3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277215; x=1797882015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiSY34kXJzHuIxV/9mNTO4TZtlHcyI64Bj+NC3mtzUU=;
        b=xf1KenztoFRWmbeDLDx+m9Ag20fySM0+t/udGNHEPnKM7RDNC7sp2J4EYb4zgRqHUC
         AFIcb0IxwLL7YTOSVYFiPwfnSTYx8vBzoEQ+jLY3mhmi3UTsl+EHZGLEf2dR4OpVAqGF
         UqxsanIM18dqrVt6+8vJAAcFJ9wL1yZZgsG3I0KN7eARIVq8oByr405w7yBNcO4mQmtO
         lQBMGgOfS/Lqf9z3GC2YTUsl+7tYVwHlI/8oTK7+0838kgYCixeWiBq/HpowQFXzl3QE
         KN6UXS6cbXMMyYAjnXP1sJs0JF6jYHGrtAqDMbUA/3/Nhfke+n2R/NCXdnLCJOXGtIjn
         1Qag==
X-Forwarded-Encrypted: i=1; AL+hErFQ4TD2j5bCmx0Uc00RozWZxi0C3sb4rBgDATcFlKO4AWAzGchwhAckO8kYL43ghPPals9nJ4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHFbyNDJhvJGdwYsTXA+QXOSdcGKBRmcFJpjmfAv3BUHXCiElS
	8+Zr8gJY4I+U4wn/AeVyQBYpaMODndvpRexUnnpZuthKzROwURAG9dns5lizY9H2jgkm+UZ1mkz
	T1IZ4hp37IJ1ce9C8FhLCUxbBzqhISek=
X-Gm-Gg: AZFdTZcMtjxrnrt3jomufXF3APKHKZ8kuAOf/BF6jqYGVgFhQ3SCmq8GaZMx8ueuKsf
	tNLyATlrfn2gAAZ6q6HRlPF6slXL7l5OUKE6GZpohGHEx6v6xQXM9FPqbE6zUDen/7/STAjoR4V
	wHI378pmXQCixpDqJYWXcLyMjEIc8VwKdZmM1Tv2mL1V3tvNnXM7bma+DxKmOn+dNMbvdnvavTT
	W+bVm0UP6GHVHPnIGsI+gJZb2f8G0XyXZz5kJHTkLTCrs6uoSmelOplDLkIXkhyp9W/Lj+dZGhO
	vHr/10Hdfq85ECH3CpZuc7aQEZy5OLI0VeoICFdc2yjF+qYgD6BmMdQy+8AjQ0NPrbnMENz96e9
	70D2vgTHnC6vfgTjmwui1WWnb/IA/Nc+G7Sz8asc=
X-Received: by 2002:a05:690c:39d:b0:8b7:71ac:d634 with SMTP id
 00721157ae682-8b7775d56f1mr30342407b3.38.1797277214693; Mon, 14 Dec 2026
 11:40:14 -0800 (PST)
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
 <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com> <276310066216b4db13d4872d3d26b198e3ef2993@linux.dev>
In-Reply-To: <276310066216b4db13d4872d3d26b198e3ef2993@linux.dev>
From: =?UTF-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>
Date: Mon, 14 Dec 2026 19:40:04 +0100
X-Gm-Features: Aa3M54rmGWm9kzW987s68-jSnBtfvL-t-tnPamE_0V8UnFMnhMOhhKX3qqj9Uo0
Message-ID: <CALTviDnREgFr+bpJEx1f9V2au0docYB7ka7qHH5EX-oiGfg1cg@mail.gmail.com>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz authentication
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, Kalle Valo <kvalo@kernel.org>, 
	Yan-Hsuan Chuang <yhchuang@realtek.com>, linux-wireless@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka,

Here are the runs you asked for (Ubuntu 26.10 live, 7.3.0-9-generic,
the 2.4 GHz BSS, upstairs, same spot, coexistence left enabled, power
save on).

Method, identical in every run: reconnect, then 20 s of UDP from python
to the gateway (port 9, 1400-byte datagrams, about 45 Mbit/s offered,
same receiver every time), "iw station dump" fields once per second,
coex_info at t=3D5 s and t=3D17 s. Bluetooth was blocked/unblocked by
writing 1/0 to /sys/class/rfkill/rfkill0/soft (hci0); the script printed
soft=3D0/1 at the start of each run. Delivered rate =3D delta of "tx bytes"
in "iw station dump" over the run.

1) BT as it was (soft=3D0): the association dropped in the middle of the
   run (station dump empty from t=3D9 to t=3D12; coex_info at t=3D17 shows
   "Network Type =3D 0", no peer, TDMA case-0, Table 1(1)), so the tx
   bytes delta is meaningless (-0.07 MB). Before that: tx bitrate 1.0 or
   6.5 Mbit/s MCS 0, signal -65 to -107 dBm.
2) BT blocked (soft=3D1): delivered 0.39 Mbit/s (1.07 MB in 22.1 s); tx
   bitrate "1.0 MBit/s" in 20 of 20 samples; rx 6.5-19.5 Mbit/s;
   tx failed 0; "expected throughput: 0.875Mbps" in the station dump.
3) BT restored (soft=3D0): 0.46 Mbit/s (1.21 MB in 21.0 s); tx bitrate
   1.0 Mbit/s in 19 of 20 samples (5.5 once).
4) BT blocked again (soft=3D1): 0.42 Mbit/s (1.08 MB in 20.6 s); tx
   bitrate 1.0 Mbit/s in 20 of 20.

coex_info in the blocked runs: I did not see "(BT disabled)" anywhere.
"BT status" stays "non-conn", the "BT Rpt =3D 0x00000000 (Mismatch)" and
score board fields are the same as in the unblocked run, and TDMA was
case-7 (Table 11(11)) at t=3D5 s and case-3 (Table 10(10)) at t=3D17 s,
exactly as in the restored run. So blocking Bluetooth through rfkill
changed nothing I can see: not the reported rate, not the delivered
rate, not the coex state. I do not know whether rfkill powers down the
BT side of the combo chip in a way the Wi-Fi firmware notices.

Other things in the logs: the station dumps at t=3D10 show beacon loss 7 /
11 / 21 (runs 2, 3, 4), signal avg -87 to -80 dBm and beacon signal avg
-112 / -112 / -113 dBm while the instantaneous signal is -67 dBm. The
per-chain values often differ a lot ("signal: -67 [-94, -67]"), and the
signal reading jumps between about -66 and -115 dBm from one second to
the next. The live system clock jumped back about an hour during the
runs (14:38 -> 13:39), so ignore the absolute times across runs.

Full logs attached, with the router BSSID partly masked:
up24_resultado_enmascarado.txt (the earlier run, you asked for it) and
bt24_resultado_enmascarado.txt (this one).

If you want anything else (for example a run with coex_enable=3D0 and
Secure Boot off), tell me; otherwise I will stop here with 2.4 GHz.
Thanks again for the fix on 5 GHz.

Pablo

El vie, 11 dic 2026 a las 11:53, Luka Gejak (<luka.gejak@linux.dev>) escrib=
i=C3=B3:
>
> Hi Pablo,
>
> Thanks for running those tests. The rate does come up beside the router.
>
> On December 9, 2026 7:00:39 PM GMT+01:00, Pablo Mart=C3=ADnez R=C3=ADos
> <pabloriosmartinez@gmail.com> wrote:
>
> > I do not know if the TDMA slots upstairs are a cause or just a reaction
> > to the low RSSI. If you think it is useful, I can repeat the upstairs
> > upload with coex_enable=3D0 (Secure Boot off) on this kernel; just tell
> > me. The full log is available if you want it.
>
> With Bluetooth disconnected, the driver turns TDMA off when the signal
> is strong and WiFi is busy. That fits what you saw beside the router.
> Upstairs, it picked case 7 while busy and case 3 when WiFi looked idle.
> Those settings could still affect airtime. Writing 0 to coex_enable
> pauses policy updates and can leave the current TDMA case in place.
>
> Would you mind repeating the upstairs upload with Bluetooth as it was,
> then blocked with rfkill, then restored? Please leave coexistence enabled
> and use the same receiver and upload in all three runs. Could you check
> whether coex_info shows "(BT disabled)" and TDMA case 0 during the blocke=
d
> run, and send the full log you mentioned?
>
> Best regards,
> Luka Gejak
