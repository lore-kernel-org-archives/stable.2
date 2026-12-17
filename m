Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522545;
	b=jp4qvn2Mi/N8GDsWemVuwQwMA2kxjmlXPQuIWIrYfTyJfc2WPE5gJx1NH0RNNqtQdNUp
	 bHNO2rHb480eBQxG7J+kvWlnutZpEgd/WcW8XUTeCJT2tA2Ox0/kiLtFwMRsYLYOOzMbn
	 46UndzEYFxeTPey4WSEe7Cmcqdl/jlGeCrwZTAEoR/KH0jhGA98+cNFu6a3C5I3ft1BO0
	 yz9zV8dnHsdoL0MC/X4yXos3DqNr8Vfk0zgh6qRMKrdqEf6w05mMht5FUzieSycjAs5Yj
	 mjo5CxfyOPUEvJqTu/OA2ypZ769fDx0veccR+dclOkF964Hmhzy6fItVgXVIjho7Bwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
	b=DvbTmpfrsX7hxWw4UsRZYbmSPN1YNvIUw7WWXfSwjj6Z6ULfvyeDJHBjxz8E9hlZayW0
	 6QqidEAHr1jWPEtIpcKSzrlaC0S3lOfusjN4cXprBNC142ZcMUDpDhpoHqdK1ruADlnKK
	 z5tM5uUd0uV/WLMzYwxMBUsYZbDihTKFFE03Ss5GP4ijhaRv5eTCElPjU3H4Hm2ZvUkjm
	 kF3UCJYk759KPUHqjxEwhBtDOwgn2n4BCd0W1KAy1picHncD/qztRj1rBcRzC1Fubcat5
	 D6jIDd275AMj4fEoj5rZEH8tp9Ok46qiRpV+LVfNHjJ2khzW+/MPiAq9xuwpi8lbL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2D54ZU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0BC606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0BC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2D54ZU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so5922205e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522544; x=1798127344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
        b=AJ2D54ZUo6WUFnWL6Y5TdLBKxNj0Q3MDSiRS1K5e1LT3ZOA6qCmBtjBOpuZvnk6MDV
         hsxrZx1UN+/CjNu/nJRKZ0f3V1Eglao21Pbi1ptEBSK1K7CWMcD5KQpUV/FQfyD6DG/z
         hmjx7nNVkBwnP3T+xBWFEyqHHgMP2wOQnJohntqqYooFVpy6faCn3zxr99jdTXcxufVe
         +M5ARD9JswIuIzRNce4LuOnvUl25cQV5Gf848rsJNH6Y1o/kH9Vlrql91eSxCaakwy97
         TCrZPksoWwjrRk3Lubyft7gZLv83CrSeqSS1VoKiIJk879bApxIWUb1Dt/TbzGC5fYnh
         B2xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522544; x=1798127344;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
        b=dwwSKyE9Rr8wd38k1q1tghQkz1zTOU9xm+TGK9FMbNRQKmt8AzcEFlQmRP5JjYlTxd
         u+jwBmQibRGLVFHp4PlJmu6R5kP6qsWmcr2k4JQ6jIcgHPUbzu8Zb/V3jAs8TVV4uhe7
         tuPmwfYtnm6yMXt49dXeo9WDXvu2px5S+B6hBc9HiY2fx5OAF10AsY5waQ9Jvqtk/oJ0
         WGGyGcZg+JyPKy9xl5uO87gmiiwbKsx/IfFkD7g2w/SqfLLQi3EPr9DLYjTUUQIJYBJr
         35upC/GAnZw87YlE8ZtP0VVDsT1eIjTt9uuqOmA/Kv7QStMSFtD8tD2LUpZXsza4xhZ+
         El7A==
X-Forwarded-Encrypted: i=1; AL+hErEggO4zc3EHNfIujNR4hVQ1XVjCDvEiEa2QeqTTbZ4/dIx3LwtYiW9O1JxJw2lj7H4lBKRamNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCoB5QJfY5TacG+Z0NJuH+8DiqM15pckbah6MGZzrjeJAeScxq
	RH2ZVyqMqX5k8nXbESl6zvuyURbCMITWkVk0CLimxV0B/FqVNGFty1Dt
X-Gm-Gg: AZFdTZeJ8Gq7RuIcPf+Rzwkn8JbAYJRQ1q6tNz6XpZY9eKfaGKww64qufPk74/pl2i8
	m4ruNldz95h7pNa8ZqwO/NCIBw8YjVYZ1JbL81IYTkN/MGGgBmFKxHDzrDxuW6cQ+Df8yt2/M9I
	xhBaBFeDmeqptTIrUE4wY8e3x/skC4FRfYDx7v4aJyTSjd9GuwJd0dIdFE1gIRXxnLqAevmewda
	RxeWgvrq7McG80+JHTcZyQOtNnQEw99HBJdZI5cRgHQ2F6A0J3uUYg1FW6p1vSRp0yNkVyWyQD4
	IQZw29wSxws3a9DS6V22yUGDCch/G0rlajgV7XEAvLJIWCREYr/E3ZP4ywJFVArUKxp5pagGOW1
	nY2Z1bd6mOPCZJeIW0b/e2dWr8mS7ikN9fLHCgL229ayQs0l/g+Q9cDcbG4w3vVBqAAal0J+XK7
	asPJGjK541WVB5mjSLrbA6eZuEco998NCtxZnZ94QheBKCKNcnN04dX8/elnHXmvWWVRgsO85mZ
	sCvHgOed+xVtgXrnEmx++jayAU3Knu5FG4xDiSohTrcn4QTgt0ffGuu7jtlYXMpFksAcB1RW0Xc
	Un/j/7qh9ZQdG5j6LIEVa3yNnwGFAUieHHLaVVQk+vdSVixRWkm98nOSzZReI3aGRVTdEmmRsV+
	0/9aP4tF5
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr42355955e9.23.1797522543552;
        Thu, 17 Dec 2026 07:49:03 -0800 (PST)
Received: from foxbook (bgt136.neoplus.adsl.tpnet.pl. [83.28.83.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm252936985e9.8.2026.12.17.07.49.02
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 07:49:02 -0800 (PST)
Date: Thu, 17 Dec 2026 16:49:10 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Andriy Nesterenko <nesterenko.andre@gmail.com>
Cc: mathias.nyman@linux.intel.com, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev, superm1@kernel.org,
 leungantoine@gmail.com
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261217164910.7e56bb68.michal.pecio@gmail.com>
In-Reply-To: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi,

On Thu, 17 Dec 2026 10:16:10 -0500, Andriy Nesterenko wrote:
> On 6.12.121 a USB Bluetooth dongle (2357:0604) in an external port is
> never enumerated. The internal Bluetooth (0a5c:21e6, 1-1.4 behind the
> EHCI rate-matching hub) still enumerates. The kernel log shows no USB
> error, no handoff warning and no "HC died" message. The controllers
> probe identically on both kernels, e.g.:
> 
> xhci_hcd 0000:00:14.0: hcc params 0x20007181 hci version 0x100 quirks
> 0x000000000000b930
> 
> The only difference in the USB part of the boot log is that the dongle
> line is missing on 6.12.121. On 6.12.118 it shows up on the EHCI side:
> 
> usb 1-1.2: new full-speed USB device number 3 using ehci-pci
> usb 1-1.2: New USB device found, idVendor=2357, idProduct=0604, bcdDevice=
> 2.00

A bit odd that touching xHCI would affect EHCI, but a buggy BIOS might
cause any sort of trouble, I guess.

> Between 6.12.118 and 6.12.121, the only changes to
> drivers/usb/host/pci-quirks.c that I could find are:
> 
> 6.12.119 e93731c29f74 ("USB: pci-quirks: Release EHCI device reference")
> 6.12.120 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
> 
> Given the reports in this thread, 555040535119 looks like the more
> likely cause, but I have not bisected or tested a revert yet.
> 
> Mathias, I saw your proposed patch ("usb: pci-quirks: avoid writing a
> stale xHCI BIOS Owned bit in handoff"). This box is a home server, so I
> cannot easily build and boot test kernels on it right now, but I can
> boot a Debian kernel that carries a fix or a revert and report back.

If your distribution offers such packages, you could also test .119 and
.120 releases to narrow down the range of suspects.

Regards,
Michal
