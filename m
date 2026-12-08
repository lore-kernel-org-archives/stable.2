Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742688;
	b=S/k4mi8Vyz/B8ajOARTo/YRp5K3Bs1HalttG4ChzznI+80omrXApNt57S+xicoLkdEtn
	 1Q5dybZAPyvN2QiH3VxsY4yjr1yqXQTT5nGuUroslOgvjQ3BSjOL6IbhJuLDTUmb9q4A3
	 9XeRQOTOkossW58fvgmjhSnyL1NvzIXi6nwPZNfXT9TzXo495VuA2iHoWEOgVvZh/gGOW
	 kBcTTrJpsGlGmqCqKZhl81Q8xnZe56Oju0/hFp0L/U7CAt1MppjsoKMgQ+H3MDldIorHM
	 eAYzbH+LTQ8dU/dRY97rTibEGR+C5mhnaXs8HFvY1O0N96MTx6GCNN0+eibkV8ilnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742688;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ab6Zi07eVsfsyLa0zbFUjNxPZX5zwZroV0nYhgm82X0=;
	b=fjBY3F86KHxcEUpF/wdV7yDb9exFI5a/DmhPXbxiNwQxyBWijQNYtDfY733tKHlWwDC+
	 oBDT/gX4sj0VChMVQVMSdazWYbsv8P9sh7dqS6hxM5Kukt9nkRE3NiTTcqd7PTSdw3Au2
	 XyS6fIiM6UR+kFmmXtLE3glYIZX0BxqStD9L4SliPRee28olu8AbQjEcQUvp+Cqco4KzF
	 fVDinzgwPyirITrX/6hl+9CLlUG/XMRaYbSrA8Zml1vkNGxKgNqrSYMWfhw/E2OSm+1bN
	 UFplDcaYf3zqkjf9MX2ku7Wvi+P4+GAbaMtWf45t56PkfseUNo/LcyVnh3444bH0mAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0A9IHsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8327C606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0A9IHsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1878D1F00A04
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742688;
	bh=Ab6Zi07eVsfsyLa0zbFUjNxPZX5zwZroV0nYhgm82X0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=h0A9IHsKawvLK/yhZ4w3YnEw+ibtHQnGrza8z22Qi3d+Cl7Qxd318X9dwsc1MY0fn
	 6u7bIOWz1pkt+zrg9KYFhBD/bQeF5V2GtwBEEh+UBpZo788Ryfb/JGR7KuLfJn8na1
	 SgB2Y2RHIj1L8o/gzEsLISGzxsclII/enyM3IhDGTNX7qpZ9toIkSITUp5VKAfIOWj
	 Bmtj+GQgRdRUmDLnR5ZFD+n1CPeswbDMmM3BlC4DKzrWj4qvTXbKdS4JqcvUAhX2Uj
	 mBkxs3gwH+oXK3R6xwGzsi/ZKFY+m6Wk8ixQkjFxg69O0poN4vjRt541Prf2hbDrFA
	 RVuy7fqNP/qAA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso6903361fa.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 07:11:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWSaZ++rjtLR7XO8iCO5/Xzw74UNSyxGZSJW3t6bTf4rudUCas/Gm1bUj1D9XeLA8H7c03GZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFqI59bTYg69oIuo0CR7SUzY6Y2ZZKVe6380ePpHoj8Zv6ZEXV
	13DmFw4r/GYXFPVUOiqhl30sqJhK2Cn8tbZg49khr910ELDGT+ORRgRTxE/Pswi1Nquz/MQNeby
	CmYB/HV+WGxW87rC/tfAQvNRRVReoucQ=
X-Received: by 2002:a05:6512:1283:b0:5c1:4cd4:8bcf with SMTP id
 2adb3069b0e04-5c3862182a0mr3913483e87.45.1796742686571; Tue, 08 Dec 2026
 07:11:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
In-Reply-To: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 16:11:14 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qR70S35l0s0JowNzZOqgqJ34LFxn6rCKlJE0kpWd4vjsa9Mq9hp5EJIgA
Message-ID: <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: R H <rhaag71@gmail.com>
Cc: christian.poetzsch@kernkonzept.com, rafael@kernel.org, 
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:12=E2=80=AFAM R H <rhaag71@gmail.com> wrote:
>
> Hi,
>
> I can confirm similar symptoms on a Lenovo ThinkPad T470p running LMDE
> (Debian 13 base).
>
> Hardware:
>
> Model: ThinkPad T470p (20J7S0LY00)
> BIOS: R0FET61W (1.41)
> BIOS date: 2023-10-10
> USB controller: Intel 100 Series/C230 Series USB 3.0 xHCI
> PCI address: 00:14.0
> PCI ID: 8086:a12f (rev 31)
> Subsystem: 17aa:505d
> Driver: xhci_hcd
> Kernel module: xhci_pci
>
> Kernel versions:
>
> Working: 6.12.118+deb13-amd64 (6.12.118-1)
> Affected: 6.12.121+deb13-amd64 (6.12.121-1)
>
> Observed behavior on 6.12.121:
>
> External USB devices fail to enumerate.
> Connected USB drives show no indication of receiving power.
> No kernel messages are generated when inserting USB devices, as
> observed with dmesg -w.
> Both USB 2.0 and USB 3.0 root hubs remain visible in lsusb.
> Internal USB devices remain visible:
>
> Validity fingerprint reader (138a:0097)
> Intel Bluetooth interface (8087:0a2b)
> Integrated camera (04f2:b5c0)
>
> Rebooting into 6.12.118 restores normal external USB functionality.
>
> Both kernels are distribution-provided Debian builds.
>
> I have not independently bisected the regression, examined the ACPI
> power resource state, or established whether connecting external power
> triggers the failure on this model. However, the symptoms appear
> consistent with the reported regression.
>
> I am available to collect additional diagnostics and test proposed
> fixes on the T470p if that would be helpful.

Please see https://lore.kernel.org/linux-acpi/CAJZ5v0gNZKoACHVHn2C-48fW-iHa=
SCY7brecgA=3Dm4Z-AoahJdQ@mail.gmail.com/

If you could provide the logs as requested, it would be great.

> Thank you for your work.

You're welcome!
