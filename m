Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894136;
	b=Q5StJxmAOW7RtwXzXB7gb0svokLWAjA63zbKEY/ko2SztSb6A4D8ZP7yTngoLjDvW1t9
	 GZr7ClV4oo69caj+9MsCWttHuEG85bXKnD82GWG5N3RM/mPnUo3bB7LhuNjwPdHnHQtnL
	 Eto/7Ud/ba+bUTwtqJ6eDykJIBsmJCCLdXJdPMrH11/F82bW+JyL+ZNuDAiEyXbk+jvZO
	 bF2PTLqDYxrTxTBjJRhS0+jRjKjZCis4IODe0LjuaeUjGG5C6Uxpo/JxCCaUm/jV5aLcA
	 W7IjjbAK46j+6NIK/cdWoS17vMtbfpL7xEpZ2azA56RI7bhAmK2VlRYDPfLfD3WtwNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
	b=x0KY/26ku1d5D3EKn+nyMQkogtHdKVrkILFRNSHsPrIXbAwnTLsqQ8G/lMdas52ENVxX
	 fLXgCgwMXnXEWv1dCiuA5StHsArU8i8E9iiaHo6nTHR9po14L0pdRAg6ojybUDRFPhDNY
	 Hgwr0vM4jXWhenRj7/C9ZbxBo9kv90o3enZA3amYckgHd0zRsDhjxZDOZb0cTwnvmQcOT
	 yvXuMce4SxETBzr3Er6jDQ5ZbaLtSy87TYY1J0s9oU9Zpho04BCsQrWDN9zye0KW+VXdJ
	 aKvUm6L4ZSk4m6J212tFUdv5zAU5ZglZ1NDkS2rLbB0vDsj42nqG4+7sH1uqhQfePVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdStqaNp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337E0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdStqaNp
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f9938cso110867c88.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797894135; cv=none;
        d=google.com; s=arc-20260327;
        b=Khi6DJqPl2y954uVpiBIK/AXBNnzGU56zT13h7ApAlPOehhFarMhGOO/hMzhWk3K1e
         tkO+CQEQo+NjprCj1cKAamFFcsuZUQZgLdAwvZRvlnJvaM9MPrvSYumsz75TVPtxKCNp
         Fm9TEg6z0po3gsL63Qonw6xxRidRyR2gKJeIKP7HYFb1WjXVibZFXIy2OeH70jpkO9B9
         CKZadDDZUO4vIaCIiCYMbCXB5DObsb1DceXnZnSc7qwh4BgzNhQSVh5xxNiBEbpE8A1e
         R7L/XZS+XLpVJH5vPdRIrzRmaJkrTYQwvbEl0GI7szsteqFtzpBgs/lvtEEJKuZzyVxd
         C/yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        fh=a2kqfvmPb1Op+fm790OCLyyRNSrqcXK1LSdhHkbttm4=;
        b=SNieEtQn+9h+yAVXbMjod4UXk7E+8S0lpNwayfR7heLMWUpRHINnAmjt60wSWhab0F
         y+L9fhrRacnkeoLtQynSfcA24JMLovpZ9L0VKYQpshg2cZKsKJkQoH2dNca+Urlo5ixA
         8eLRM4PicjL89/AwjGYu6nLdIOEv491IyKR5lMBh/34b81WqtsiqXuCcrsjSmewVqtek
         +PmT54aZGvF4ZFElz+zr1GKWJt4nW4+TNyxvxZzogUbOrJ5kPxAjqmP9xyay+wkIe3sv
         ZRIkzFid2vFp6PSM+SYhUBjEZdnG4IQ/AX4FZu4GdZUVaaZpDBMwTrfw9NuX7qt+Cz6t
         fveA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894135; x=1798498935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        b=tdStqaNpZnAemaFVw2bibOGmpvxKMU+yMhg8Py4pJsXWi38HcYEUdzwMTVxiQAxvuE
         y1KUcKgPERID6KeO1mPlpD6znT/uVbmNWqeKQBEkTAq9LJHqECssBkE1NLTlYeKW2pvi
         Hr8FGCspAmOIFQtmZzIfTNRr9Vwei20O/Q/aC91n/7fLk4tgTQZx+piTxUsYsPMuEAx9
         1ERCiaxpYzAZnkgBhE5DKedwyyrbZkdyZbESt/i5KnFXiGNC7RJRJM8oLMvySy5cYp/9
         Oer58k8X8nb3HUaNaQpld0P7YxxpW5KPa+zkvAdR+WVyfyFenBA2FzYeDDTMqJG3Dppe
         MEWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894135; x=1798498935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        b=zSolp8pdaOBmm4PXF7SGOur3YwqT6yE1f4CuKTOQnZ02Np7nWqCt36+fJ2SGgh99IQ
         KsHAchobJdgEbVAdORahLmdK1E8MUKBVEJIjf24wjx+IhSHx/SAzMVAEuIiHzVOPFSds
         4x9RRLQi9/nz+JL7OxqqNDXHnYp4F2aQLBioKu8aRM+QgYSjIdXojLQye/6HawJwMW/4
         j9nqI2avIfTsUjTalLmg7nptpUGM0f7SD2t+cvtuS/4xtw2EbSGeaMKItbx4Gr+aF1bX
         4E2LZ4sMO9JCtuXXGwTt/ZYRIZ5A4dsdzBepKVS8yVJzXMCfo9Z+wN24UkBI/pv+dZM/
         KEwQ==
X-Forwarded-Encrypted: i=1; AL+hErFjAS6Jzw31W/T+uRP6lUU0v2PxWt7yn0/3M8ladfv3zfR0ogTA+WMOiC007yNYScjY1SD/AlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwcc8ecS69b7PhppJrg1VkxDD6oFM7A1gLkE4Moye4tG0Ec07e
	P0YRq2PGp8TqTHRdAuuUSOaWm2b6eUV/oyqriZe8mQnnR0ldrWVHZ/9nVnQvfbRWIt75+ctS4Q5
	PXN7E6g1IFsqUlcRp/SU1IS5ik1oQwd7vIjy6
X-Gm-Gg: AZFdTZcGl6PYvu505zqrN/yoZVKfGdssepz3IckvTniCYxxcXxR0xMfksrGyNaReXIQ
	xGAsC+upuDLjt2hMLMvx6GrledPPOnFy9XbXY8HmNLaWzG8naEGNdgCZRAAb6xB6F9gCMoaKpUr
	eXTmmdwPi8JPG+Is5rIcZPDhUswPsW9feKYOqJOqThwD69FPkJZrIyutwLDBLNb1NSTE7TWL9/d
	kRl2AIg8+4als45/sGmVyY/WvMmc3x/0m1uC1uwaV7cQ9+kNZNBRcF5U1erTGRgZgqUJTLd0kIQ
	VjywW87FmHPaqjfi+I5af7HuQmxnX3coDU+5k4BI78wuvYgPEpBNZb/VfSFrxH03M/CWop7E2l5
	KlMiHjS2N45NtlgwWs3AikWbo8IQlytwZ/WA/Z2nx+tpiUIWUiPrImvL+04VOkx2Pboeh0jCJH3
	BYVaDfaglPqX1Z0Po=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1c9b5bfb285mr87862c88.6.1797894135234; Mon, 21 Dec 2026
 15:02:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "jroose@gmail.com" <jroose@gmail.com>
Date: Mon, 21 Dec 2026 18:02:04 -0500
X-Gm-Features: Aa3M54qo_6AkioUKqK6ueBZiN4OEgdKi_1Ciu1yVbjApfyfS2kjF3T3x9Es0DzE
Message-ID: <CAAZKT5A4RDdvm20xsKiorQ5dZybf-WbnisHuDY0T9_8V4SaiBA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
To: gocoelho@gmail.com
Cc: ernesto.salvetti@tambosi.tn.it, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, marcel@holtmann.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[Disclaimer: This comment =E2=80=94 as well as the troubleshooting, runtime
workaround, and summary below =E2=80=94 was completely driven and written b=
y AI
(Gemini). I am not a kernel developer and have no idea what I'm doing
under the hood; I'm just some guy who bought four of the same Barrot Blueto=
oth
adapter from Amazon, threw Gemini at the problem until my Xbox
controllers worked,
and wanted to pass along the resulting notes in case they help.  Let me kno=
w if
there's some way I can help.]

Hi Ernesto, Guilherme, and linux-bluetooth maintainers,

I independently ran into and debugged these exact failures on two separate
Barrot 33fa:0010 ("USB2.0-BT", bcdDevice 88.91) Bluetooth 5.4 USB dongles:

  - Host 1: Ubuntu kernel 7.0.0-42-generic (x86_64), Barrot HCI 5.4 rev 0x2=
02
  - Host 2: Ubuntu kernel 7.0.0-44-generic (x86_64), Barrot HCI 5.4 rev 0x2=
04
  - BLE peer: Xbox Wireless Controller (045e:0b13, firmware v5.09)

I'm glad to see commit e11fc52c7a72 ("Bluetooth: btusb: Don't use LE Coded
PHY on Barrot 33fa:0010", PW_SID:1247207) was recently merged into
bluetooth-next to resolve the 4-second 0x2041 timeout and USB disconnect
loop.

However, I wanted to flag that patch [2/3] of Ernesto's earlier series
(PW_SID:1197748 =E2=80=94 "Bluetooth: hci_event: Don't drop LE link on busy=
 remote
features read") addresses a second, distinct failure that we also reproduce=
d
on 33fa:0010 and that does not appear to be merged yet:

1. Extended Scan / Extended Advertising interaction (0x2041 -> 0x203b/0x200=
b):
   - Like Ernesto reported in [1/3], when we initially worked around the
     0x2041 hang by setting HCI_QUIRK_BROKEN_EXT_SCAN, le_init2() still
     issued HCI_OP_LE_READ_NUM_SUPPORTED_ADV_SETS (0x203b), which caused
     subsequent Legacy LE Scan (0x200b) commands to fail with 0x0c
     (Command Disallowed / -16) per Core Spec Vol 4 Part E =C2=A73.1.1.
   - Commit e11fc52c7a72 avoids this for 33fa:0010 by keeping extended
     scanning active on LE 1M only (HCI_QUIRK_BROKEN_LE_CODED), though
     [1/3] still looks like a genuine spec-compliance fix for any adapter
     using HCI_QUIRK_BROKEN_EXT_SCAN.

2. LE Read Remote Used Features (0x2016) returning 0x3a (Controller Busy):
   - Immediately after LE Connection Complete, 33fa:0010 initiates an
     autonomous Link Layer exchange (e.g., LE Data Length Change) and
     rejects the host's immediate HCI_OP_LE_READ_REMOTE_FEATURES (0x2016)
     with Status: Controller Busy (0x3a).
   - Because hci_cs_le_read_remote_features() aborts the connection on
     0x3a, BLE pairing with the Xbox controller failed immediately with
     Status: Busy (0x0a).
   - Bypassing the immediate 0x2016 failure via a runtime kprobe workaround
     resolved the BLE pairing failure cleanly on both rev 0x202 and rev
     0x204 adapters.

(As a separate userspace/SMP note for anyone testing Xbox 045e:0b13 BLE
controllers specifically: with BlueZ's default Privacy=3Doff, the controlle=
r
also stays in rapid-blink pairing mode and drops the bond after ~60s unless
the host distributes IdKey/IRK in SMP Phase 3.)

Would it make sense to revive/rebase patch [2/3] (and [1/3] for general
HCI_QUIRK_BROKEN_EXT_SCAN spec compliance) on top of e11fc52c7a72? I bought
4 of these adapters from Amazon (at least two firmware revisions, 0x202 and
0x204), and I'm very willing to test patches or collect btmon traces on
them if it would be helpful.

Reference links:
  - Merged LE Coded PHY fix (PW_SID:1247207 / PR #1410):
    https://github.com/bluez/bluetooth-next/commit/e11fc52c7a728fabf130adcb=
8f87d002b5273477
  - Earlier 3-patch Barrot LE series (PW_SID:1197748 / PR #1035):
    https://patchwork.kernel.org/series/1197748/
  - Patch [2/3] (0x2016 Controller Busy):
    https://patchwork.kernel.org/project/bluetooth/patch/20261031-barrot-le=
-fixes-v1-v1-2-30e2089882bf@tambosi.tn.it/
