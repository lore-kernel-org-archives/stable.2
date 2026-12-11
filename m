Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027137;
	b=ft5l7MNo+bmjdiutbx2sEFyvRgfTgz2R3n4Bgjs++1MgmF+8r0+6CkNd46vC1Z0F7X0S
	 thRakvpKyZ1x8QBRQ63aIK9hOIhUNeAaQnXjI5KyQrh3Wjx5pcPboMaftY3BLFU6qpm5C
	 LoXkOHmO41s8YGkxr26eJLWF1cYkm27Gk2LiUINu5O/CcXW/ne3WCAi//17t26JJpHfkG
	 ew3EjhGvyPpimWn5rpv2NFcgTTTyYjkRJYw4IZbMcyow435v21XWnR6CHtJQmD7Zl32cq
	 7kjTiIIAZn4fwy34MaS1DEVnNwS4/0OMYMvrfEMtRIpVRoGmAhUkkr1P9AxNSw8q8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
	b=UY4bT/KGapxz4InykyBtgf5BCHx3qTSnafcfvzgVofRypwLJMGmYvKvO0ZHzWwfBXEqg
	 lIxigRd04gPDD2rGsMkYneey2P0UM50bhh/UY1iPpAZi4S6rnfb9CenaJMJiXY+VqPwU6
	 8IWBc8eL/DhQpLsvQeKsPMqKDDegQm60ErFF99Q2iR1s0vJm8btq3prnpR8YQqstGkWcw
	 qlC5x+57f7axNskyXQ7EgtJMwcsIbFl/ER85p1fVOCvuG3k4U8n3zwva2Pc7ImcwW3JDw
	 oeuOB4J8UpMiLiMdDr53m5EW9TzaU92MFpLVuRL041epgu84rBX2TD72KFORTgeOcww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbJMOK2U;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EE5606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 22:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbJMOK2U
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so13451245e9.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027135; x=1797631935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
        b=nbJMOK2UxIaoVqz5qGxEleO87++K3VQbpe/FBGHwC6Ys1zcEFGpLb427M/ZbABhNb3
         L0d4X1Mdhq1QhJdzdpJuvF2aqRg+r/tC0MRzWR9HsEpxbxFxGNKFmSA8C/C9Qj5AnDLJ
         aSywHIGDk1/C8tCd5Zm16XmqYxGq0b/sKgPa4DM/pGV+j5f4pKiVhTnxfG6MzqDhx8EE
         +V/FiSBoEeYSVUCNfwRSqpslC+oPcAmEMD1PsQxm/LFxool+8aGpSY8Hefc9KXElaIoF
         MGeAq6LwmhXzX+tPVadJad+GRH03hoCTka9CVGtGKkmPcCPCXg87UcHbS9u9L+8UpR+S
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027135; x=1797631935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
        b=QBianDUeLFmeUdSCrMBO+YfoxJUj1VMO4KezvPUOUwC/PRddCHFVBa1/xiRpSTcpyE
         w+SSSgi/Uoi9WGuqs7jR3rZo3lX75SpIawr103+uul1K5mjMo4Qz5TwR7dv57427a4yu
         iJ4kIm8wF10pQKVB9B/4oq4Lm1jy07kmqfs6/mbBnmBtAttg185o3q1WREK6hBqWOEL6
         mQggxHZeDG/bpDT5QVsBKngWUu2hqE2Biwi02Yz6otADD6QBdSdt33R2kltyMcO8JAtt
         YJ2v/UmOrFWY53Yw0V7lC6w8KXZiiYbVb+qL6Pa+KRZtNDWGobsxrr6JPrhQsdWNJWI+
         qj+Q==
X-Forwarded-Encrypted: i=1; AL+hErHpN3J3YrqFPPk8WsuTOE/jtNuoGxIQh71bO1oagD0pbKpGgAUeV3dASr32upBxWuteu4S9le4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lu+KWyr6X86wtKKElGi6MvNXpDcLmCUAbbGig8ySj+JjVkx4M
	+rvqnXDX/MemRvaQ2AXoRFikVvICWEsfV1ON9IhDXDEQSUhNmsCZImWe
X-Gm-Gg: AZFdTZfZmGxPR+5hP4h8VAX+nofPc7zqrzYYKD+z6dfcA+iVhYoPvw978FVV7i5UetA
	Zj+YCs6yjuBAjxf/0IeCBT9n1pJfHZ1jeOJdhrt1KzWUPEHGvA88floKzmoxSYS/eMC49SeDdIE
	IKh/4psyeVCbeW0NIbNhvmOeQl+u5Wh+n+DVxU51DjZ68gRwwBogXpX+D+yAWX8u7mcApxPxgs8
	XNrMx6h2Vtj7wAOmCDqqmrOq4gYUkmdJ3SVpHyZWDLqTMP2k4lCGeH0rzXtk145rMzdaHQr5I0O
	eS58YNKd5HZauy4c7DKIzLFYvOX5Sf/NWa4/lEgYxuJBwgAQOh4sJ7Jug8t4D0iON/M6+TmNX3E
	sgzGlJZuEdaH08vT5AcCCbgpU6vGOwywDLZ/i8p0gNo6IbMHnNqNikCUvK2KJglXBdMxmvM5Ss9
	HozAPrZbbVBFhUqgqbDaXlYFpIiiBAZESs/SYD2+dukypE1Uy1p4tZR6A2X5+fGEemmZ2UcNTn1
	QsZS2b/jr21PPjycEfGoFI+C2LobJzGsh5GGOqAPkMzXHUfdvoL3Q90isOTum+ZtgXV9CFoLw6X
	XdNqYtljby/vjMFHx+IRBGiTeP/9XG6eTBZHsf7HoAUMXF9tFMqLIPvsC3fG
X-Received: by 2002:a05:600d:82c6:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bc309e75a6mr30369065e9.8.1797027135120;
        Fri, 11 Dec 2026 14:12:15 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm63066465e9.0.2026.12.11.14.12.14
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 14:12:14 -0800 (PST)
Date: Fri, 11 Dec 2026 23:12:25 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Antoine Leung <leungantoine@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev, Mario Limonciello
 <superm1@kernel.org>
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261211231225.5c512aff.michal.pecio@gmail.com>
In-Reply-To: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
References: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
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

On Fri, 11 Dec 2026 02:50:19 -0500, Antoine Leung wrote:
> Hi,
> 
> A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
> internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
> on the same machine.
> 
>   BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
>   USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
>   Subsystem     Sony [104d:90b6]
> 
> Both LTS boot entries used systemd-boot, separate kernel and initramfs
> images, and the same kernel arguments. Both initramfs images were built
> without the mkinitcpio kms hook. The trace arguments were
> 
>   ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon
> 
> On 6.18.67 the screen stopped at these lines, before mounting root.
> 
>   [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
>   [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1
> 
> On 6.18.65 the saved kernel log shows the same PCI fixup returning and
> xHCI registering its buses. The machine then reaches login.
> 
>   [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
>   [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
> after 103361 usecs
>   [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
> bus number 2
> 
> Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
> Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.
> 
> The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
> assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
> 7.3.7 as 2d181665cbb9.

Hi,

That's very likely the case and it seems to be happening on other
machines too.

> The evidence so far is from the released Arch kernels. A single-
> commit revert would help confirm the cause.

No doubt about it :)

But the culprit is almost guaranteed to be this commit. If you can test
kernel patches, you could try the workaround proposed here:

https://lore.kernel.org/linux-usb/e40869c6-cc42-4175-983e-79527f888f82@kernel.org/

If this (or something else) doesn't work for you and others, I guess
555040535119 will end up on the chopping block...

Regards,
Michal
