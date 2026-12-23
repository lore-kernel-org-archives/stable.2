Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798021796;
	b=ozWo2Ula2Y1IJCIjdDAAArSDMPIgQ9b9NTMAPbQN7B8/Pny5Ippco0+hJNt/IDJccbfM
	 b8DvrQrnWHvA2EhlDj8PUj9gggNP+7ATT/CX4twuQQUbdDZWjZkifhvFwsxq2QQmh9i4+
	 6reOqOasW3qUkf8LD8bz5KRgzmfwPaimx1ntjmowB3qnJep7mqAFLiXHi+B5j89SnVufZ
	 dexBMFmyLrz/YyWGCCKJEtCwWLoXYZQ4FDnimgogPWuxoBrEN/SBuwQw+QBSu5tdZIN7z
	 YsiBa2RyR8qmFiADgubdwgylRbCqqPKiv+PQxg6Z8yohkyGT9hfVqxu44Vldmjy8fdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
	b=vX8BL+Hh9wwMzkZ+aMpI4d7P8yH2Nb5Ja6VGlWOWj+ro7oKbdZ35t3cATnj01A88jBgA
	 jRktDZDfg8oPA49wf4bFPGSYs2wOxKxubL/OUYO5UPYhRoZJLQfv+XKtYjx7OEePZwNvi
	 mHGkn8hmqFZkc5EO/TxSpYm2f7ukLrwL1JW07GsO1Li6UpYVMrdzW9PSHLJtZ6lnELQMB
	 cr3GO9uK9SZvhxttZ6LKnwefMvNdKLHRzIQTxL1wd8PyVFGnpjZLPmJbja9aNYkaVVOBL
	 PpuShwmeFle2wn6JOLX1a0f4ej64LPtFRhqBTUv38ezN/bIdv0EK0w5d31y1jNlPHsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgqSa51Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F0F606A339
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F0F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgqSa51Y
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2789601a12.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021794; cv=none;
        d=google.com; s=arc-20260327;
        b=Zr6MOPSC677jPSbG/E3B7wQWe5vwWURB753X/PwjntrfnTuBJgZvtp/3OZm8VFQksA
         +hBpuFUhwPzoT0Ektfu5j3PkR8ys0ajp7fA68Jd6utG7ZAiEB+LAa0lHiMj8Z4WyotBs
         +vvG8heyUBL9OSTESWcoX9THnHGnsaw9CkDniQ0VlzzYv+djp+ucMF1kpQJjD84iv9w/
         BmqxRfGN6s5Nt/X90cpczusP16CDAQwDcKasQFQPy+C5/uhUYyOwZOJ1L8tI8su98iZr
         Xn0AOaS7ds9kcEKzzn5mfAHS9SzWfgr3Hj0tZZ5qFfk6ZxREthQNqz5K3Ujy2Fkwc0nE
         KgEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
        fh=nY7o88ovAVFu4mdthGirM8jueZ/uaLFdeqBxoAPDejc=;
        b=A1F2OQdxOXqZO5OurT6q3VBUpIOYW7U/u0haiTPwCIXWuZsHhhGXB5iv07y+Wua0+a
         wEPW5QL/PwEkfLSgV4RpNXJ9E0n1MXvn7Vjr6RHa6rJ0OFcuYnsJhZRsz9ODEkn7QA76
         fzBmWGH2LnLLmayHCN2nuZRxPWISlq2WSeJ0H9PPE5wrF6rnQnjNgDf09RukfHz/I61x
         jONiun0ul/DB7GRuoqGUzMRaEml1xAg5T321oTIgHvj+kFlHgOhcHizSPm2W7gaTwmpv
         OWCce1ibsHyR/oaOLgSqiFD4SGSihRKo6fInzjkZz/GhQF3HKRlP1owTv6skEf0o7/w6
         Ptxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021794; x=1798626594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
        b=OgqSa51YjOTM1E8RLTHmI4D0sgh0+grv6TvEZL9z9PohORCTsZURlYLC29i9za2pif
         +DOHOISN3mdepvwRDXFtAQY7uvfFtRUub/jasD+86HQo7O8YAQiAdGS+FZ7FR4bo8tPd
         KrjSRgduIvB85/msm4oO6UrBjKIWPGj1ioRNOTlCdkuhMzA9AvMvtq+oHsMdBlZAA49j
         YVL+sFp0q17aOA0r4qHUu5BEFAH6UmHzs+EGcm7HKm48O3ADg7XvXWti4QkIqjwx8g6x
         n+BVRDoI0Rqequ6c0FlKDnONVFC8wgCngS21QnDW4ZoUa2pQ5wMNWV9XlQet/jc/Npoq
         ajVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021794; x=1798626594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
        b=SpSxOAcBtXa/ekhKZR2dQ1iz3DFvH0kklWppKOARevjEKeHTZku7BToCys540MwyE2
         d/n0Cx2UzsDGM4gBAWvMB0EDWymBCz17hgO6FJjVxXSbO+53OaYyKvf2N//OkuqAAxQw
         XjltJgN5g5emGuE6FRtH33oenP7BhXlwUH9Hvl7xGOBz1PF2wHS+CUKkMqpnGUcukfBR
         tvQxBEWreYC6Kc69rEQi0zUp5ykjPHZhUJrkpIn88kewYsKoxcw1+Nk3fPi0CaFnnYRN
         MHl6Kdu3annkOZVoBeQXY6l3QF6VZAH43LjY65aJBNdJd4yu1yTGuaurrlxhH3cJFXkP
         eNLA==
X-Gm-Message-State: AB4q+uGGswBeOTSZTQGF4dY65Bt0LmShD89yFD051VyJRa2eJwIOfIEi
	N3qaNqCYeas96544jl9PI5PNJKc8vE5zKa4LVA48wQjsZU8uc5/bfyJKvcAL6PuoguQKbWdVrqM
	ZiLWWbQUyo3tuIka61fOMszezA/cakldrFzzqtuLnZQ==
X-Gm-Gg: AZFdTZcLHShMQkp3ZpdhsIAT+egqp5fAjHetaCsaaGldh4JPPYVK2/BnpTa3kfQqU52
	iffp+BXEgAGPCjZlwkbvgQLav5Nv1U4Ngv9L4l9v9WJwEIcGZtm6j1FlFdU06gV1OhVjG5XT6Ny
	JgqMEFfLx+LLXK4X+mwKmLaboQVd37xPD/jiqhjmS/oRhWe1LUprM1CmEEoPCZpLwkSIPPKf3AI
	fLWjYU6a3uuBG5CfOwBnZJqNdqQvB5K6NDsFNIKgYCCc87AZBPguaDgiil1GkTZDbWiCGD5IcH5
	frVGHnEmVG1uU/Okj00XTg8kQULAyUyVPYchK9Ffaf0ZqxRph/UFMzts0ueKbOoojKigrYqwt/i
	vX32LxRwavnjpHVLMEv7oROcVG0hnT6KFiwn6o0mvRh5MQC1fA7MJEPhERINnQy8b96S+S6E2dZ
	lxTtSHdatbo7FIUhFF9g==
X-Received: by 2002:a05:6402:50d:b0:6d2:1483:f333 with SMTP id
 4fb4d7f45d1cf-6d265391632mr2901948a12.14.1798021793961; Wed, 23 Dec 2026
 02:29:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CADP5X9+SK=hJjUiV3yyRqpHqRT1GKPpGC2BBRGO+Hs+rULD0eQ@mail.gmail.com>
 <b5513920-cda5-4b8b-998f-a35bbd750ec3@leemhuis.info> <CADP5X9JUzpAN3BCJ5z_EpCH6XBgmVoxv0M4VMxXOE1cNLZ+9jA@mail.gmail.com>
 <4a1cfffe-5646-4abe-a685-f74582289fe8@leemhuis.info> <CADP5X9KtTC+xerXub5Re74Z=wmSYmNWAFqwBhpw0syd+=zrP9w@mail.gmail.com>
In-Reply-To: <CADP5X9KtTC+xerXub5Re74Z=wmSYmNWAFqwBhpw0syd+=zrP9w@mail.gmail.com>
From: Domenico Suppa <domenicosuppa@gmail.com>
Date: Wed, 23 Dec 2026 11:28:43 +0100
X-Gm-Features: Aa3M54pWHGMz_A4q3yEE_aXGRw3YKRGon-U13O7fFT_V3YAGL8K7aWz0p8KBYHo
Message-ID: <CADP5X9+EtQ4HBasKGU9Kf6Qd5WuqfCTYXULVwDNEE-_T5zWWwQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_Regression=3A_Bluetooth_Intel_=28btintel=2Fbtusb=29_brok?=
	=?UTF-8?Q?en_on_6=2E18=2E69_=E2=80=94_hci0_UP_but_no_MGMT=2C_bluetoothctl_list_emp?=
	=?UTF-8?Q?ty_=28multiple_machines=29?=
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten,

confirmed: the Bluetooth issue was definitively resolved in 6.18.70.
Thanks for the feedback =E2=80=94 I'll make sure to send a follow-up to sel=
f
in the future.

Feel free to close this thread.

Ciao,
Domenico
>
> Il mar 22 dic 2026, 10:22 Thorsten Leemhuis <regressions@leemhuis.info> h=
a scritto:
>>
>> On 22.12.26 10:17, Domenico Suppa wrote:
>> > Thank you. It now (ver. 6.18.70) works fine.
>>
>> k, great; next time you report a bug please write a follow-up (e.g. a
>> reply to self) right when things are starting to work again.
>>
>> Ciao, Thorsten
>>
>> > Il mar 22 dic 2026, 10:14 Thorsten Leemhuis <regressions@leemhuis.info
>> > <mailto:regressions@leemhuis.info>> ha scritto:
>> >
>> >     Hi!
>> >
>> >     On 20.12.26 19:39, Domenico Suppa wrote:
>> >     >
>> >     > I'm reporting a Bluetooth regression between 6.18.68 and 6.18.69=
 that
>> >     > affects multiple machines, not just a single model.
>> >     >
>> >     > On all affected systems, the Intel integrated Bluetooth adapter
>> >     > (btintel/btusb path) stops working after upgrading from 6.18.68 =
to
>> >     > 6.18.69. A USB Bluetooth dongle works fine on the same 6.18.69 k=
ernel,
>> >     > so the issue is specific to the Intel integrated path.
>> >     >
>> >     > Affected systems (Intel Bluetooth, btintel/btusb): Lenovo ThinkP=
ad 11e
>> >     > Yoga Gen 6 (20SES06500), Intel Wireless-AC 9260 (USB ID 8087:002=
5),
>> >     > Slackware64 15.0. Other Intel Bluetooth machines are affected as=
 well.
>> >
>> >     Thx for the report. I'm not aware of problems that were introduced=
 in
>> >     that range, but that doesn't have to mean anything, because it's h=
ard to
>> >     keep an overview of all the regressions.
>> >
>> >     Anyway: nobody yet came around with an idea what's wrong, so unles=
s that
>> >     changes, please:
>> >
>> >     - recheck the latest 6.18.y release
>> >     - check if 7.4 is affected as well
>> >     - bisect as described in
>> >     https://docs.kernel.org/admin-guide/verify-bugs-and-bisect-
>> >     regressions.html <https://docs.kernel.org/admin-guide/verify-bugs-
>> >     and-bisect-regressions.html>
>> >
>> >     Ciao, Thorsten
>> >
>> >     > Symptoms on 6.18.69 (reproduced on all affected machines):
>> >     > - hciconfig shows hci0 UP RUNNING, but "Can't read local name on=
 hci0:
>> >     >   Connection timed out (110)"
>> >     > - bluetoothctl list is empty
>> >     > - bluetoothctl show: "No default controller available"
>> >     > - dmesg shows firmware loaded successfully (e.g. intel/
>> >     ibt-18-16-1.sfi,
>> >     >   "Firmware revision 0.1 build 201 week 12 2024") but the line
>> >     >   "Bluetooth: MGMT ver 1.23" that appears on 6.18.68 is MISSING
>> >     >
>> >     > On 6.18.68, the same hardware shows:
>> >     > - hciconfig: UP RUNNING PSCAN
>> >     > - bluetoothctl list: Controller <BD_ADDR> [default]
>> >     > - dmesg: "Bluetooth: MGMT ver 1.23" present
>> >     > - Bluetooth mouse/peripherals work
>> >     >
>> >     > The rfkill state is identical on both kernels (tpacpi_bluetooth_=
sw
>> >     > Hard blocked: yes, hci0 Hard blocked: no) =E2=80=94 this is norm=
al for the
>> >     > ThinkPad model per ArchWiki and not the cause.
>> >     >
>> >     > Full diagnostic reports for both kernels are attached
>> >     > (bt_diag_6.18.68.txt and bt_diag_6.18.69.txt), collected on the
>> >     > ThinkPad 11e Yoga Gen 6.
>> >     >
>> >     > The key difference appears to be the missing MGMT initialization=
 on
>> >     > 6.18.69, suggesting the controller is loaded but not registered =
with
>> >     > the management interface. Since this affects multiple Intel Blue=
tooth
>> >     > machines, it looks like a regression in the btintel/btusb path r=
ather
>> >     > than a platform-specific issue.
>> >     >
>> >     > Please let me know if you need additional information or tests.
>> >     >
>> >     > Regards,
>> >     > Domenico
>> >
>>
