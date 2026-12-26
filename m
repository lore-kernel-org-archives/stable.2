Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294632;
	b=niVgi/HLTiNzZpuHCAd6PnUmiMGPZc4GIBb61Umm8lUkUoqoou3YjvuajeiX/5+l+ofg
	 D7bPdFwuoYDg7EW/iH7RRhiaoVQ46vOrqH0OCG3yYZ7O8v+95Fj0+M0H9vu/Jj+AODTii
	 rBGbiXwlBkHQonnQdLVQF5eZq91DXgp6y7HXC74XZZ2Is1acsz1A+NcTnIm3UZjXtLz3e
	 CbfP9NZAQzFxyG5pRFSYPQJ52hz+RxFSE9bPn4UKzpgdi/50O3oTkiT71E4y9ZN/Fycns
	 17Sy839CyaOrxuBgyCjKizEMeUWnUjNU/b7L/opcBG6LRDmb8/SxSKmb5//xOrdhiLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
	b=kRvkThkeKoH+ZGGvzbCi1IoysTdGjG7Wjdvnuz7xkFthwoxxWhVErsUAfO2Ppmkb36hG
	 h5ZTUFF9KCh7LB1IsUjn7w+TuzN6doAvTqqvT1YhczIF2iHJXTzNnJ+Y4+SI5nYSCxNBE
	 0RIhGeZmnmJoMHPDli4aTdlz4TdOgxz4tFgBaREuBdH/6dRRLhRrIKLJao/k+7euemUTW
	 +c30jTxk7pouBYMiMmUjyM39E5vdl3CuS/gD3MbJT2ILM4/ToDS+AK0AaVcyXzdzZ2s0z
	 7w4s0MOcP5ZAE1D+RzfhHEdmjcQJhAZFvrNa71Te+m0ZAK6N2AE7GR8zjyKg1QJxWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC6cis9H;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC95606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 14:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC6cis9H
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3bec6810a57so37423631fa.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 06:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294630; x=1798899430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=PC6cis9HyR/mT9vN0UO0XwMt420ZQcCWdtApRsEgy3UzMbxSSmXy7dWsQ6RRzZOrZL
         g6vx3GjGWpN3HN1/oS6YpGbKgf5o4foxGuhRIx+F+2Uxsa6/lqfkQjurOL3WaZRT0ZAS
         M+TezQZ3PQeoQAVuWOhtlPHubWl5ZmQ4jWdyClUTY7F2SNUauK92wjxR61qLxZih5ivL
         VwXcprOxM2bK1ZPVuHPrXA1GB81huh/XWvuUDwXIPY83GxU/aaXueP6QBAol8a0yDBMF
         6lG81AMjAg9iBkqUtqnZFFqN0PB4/oL/CR3idnR5kmWvnnLfUbop687PQSEtzSFS2tVS
         ghbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294630; x=1798899430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=ZG2GrIVR82M4vNmyP79YMHOjg19V/gdy4STcSisK+Gil4bf9S0ZZ2zCuTZ3r9PDxTO
         jTgoh2OLGgZIA5USPp+GV9j1+iYW4eYg+4rf5fwPK4HyppGxKws/O7abt96OysFSxZPO
         NrmVTpQdU3w2SbpNZy7/38azokJe+abWt9Adksm2DCeOjvD0jiA9qxHsHFtf2PNxNrxt
         5daCoArDy9F3eEbObX4hto2o+Kz3vgVmtJ+ecQFhJKvlEUajjSaVvvq5fwnf6xjOWAHp
         v1yeK63NnUCFgf6KGdcz15CN6Sx/1YHW3o+kfXJB4WEmXpTy7J9mvoS2AJWT6KlJw5br
         JI9w==
X-Forwarded-Encrypted: i=1; AL+hErF8D6BR4X/LM7WANUwCCYqB6Tn4S0yUBL/mcTj2uhn7nboWbConz2507L7Eq8SaQOH2i+fWBIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeUZPwIiyy/mQLMI0qPEPfrF+6jFEpkj94/ErS4EiK7IIyYKFO
	t/vTAdDr2v6YZZJ/3r8/lVHEZ71q8nr6fVnAr2vNJW7DaSa/80ZsAYO2
X-Gm-Gg: AZFdTZeIsvjPMGMUnozVYneupxjNJd+1hiJ6BqH0eqNJ9YqPJ/1ZecdsuqH7FHu0LRN
	oMOwwKDA8v0/Dt5mVEpAMhrjRzN1sS14fcaJXMmV6X2MdwcTB3f4no8hv3Jmo1GMvtyfoaddOe/
	poMyItenUJUD6TAvak5rXmbn6MEFO7Rz74KpHpVct7+KYL0MBcZpzINbO+TkFVMaskK6+cTZhsy
	nVFhhlNUDGldW/1O7NXrJDOrgspG2u1xVcA9RYTkkcbK0lR8Clbz/TCB1aexHZoPN1L9UQs4ewI
	+FB3b71GhHSrH3swBCd3uBtiNT+vIw/ULc/7MhQtVkmKZDbvwpI06pmLoG9SNwjVLhX13sdCAVQ
	Hju1MVg42IOdYer+kIYdzFF/oT8v6IgAtLBdSoIziTLDpNGL2/m6Hj5kKVxeffD3rfFNSnexgPo
	AcnQ+peg87k10JeSnKz2qJraMzWp0UUjZVWmPAMUgWs0dlhb5/lDtRiw5Ek9+78w8NstY0dHawM
	hoCQ91sFFLDh4BD0Mt5sMWyp9Ut690aMohVe6eGjLeMiewhrP/TR6eKXpQMTDuGX9FGTQFwGhVs
	HZEu0YV5Y68Z6vZrPx0qKNtNBt8HaQwqxicKS0KJjl/JYoYTsAxO8K9QNyTJ60K17w==
X-Received: by 2002:a05:651c:a336:b0:3b0:22b1:5f63 with SMTP id 38308e7fff4ca-3c253b5a0b4mr31879561fa.14.1798294630008;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm49838281fa.34.2026.12.26.06.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:08 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 16:17:04 +0200
Message-ID: <20261226141704.24464-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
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
Content-Transfer-Encoding: 8bit

Hi Stefan, Uwe,

On Sat, 26 Dec 2026 09:44:33 +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

I don't have a Pi 5 either, but I tested both on a CM5, which also has
the D0 stepping: stock bootloader 2025/11/27, next-20261211, and a draft
CM5 dtb whose root compatible ends in "brcm,bcm2712-d0", like
bcm2712-d-rpi-5-b.dts.

- os_check enabled (the default): the kernel didn't start, and the
  board needed a power cycle, in all three tries. I had no serial
  console, so I don't have the bootloader's messages.
- os_check=0 in config.txt: boots.
- "brcm,bcm2712" added after "brcm,bcm2712-d0", os_check enabled:
  boots. Nothing else in the dtb changed.

Phil confirmed that os_check looks for "brcm,bcm2712" [2]. Andre wrote
that mainline U-Boot picks its memory map by the same string [3]: in
U-Boot master, rpi_update_mem_map() in arch/arm/mach-bcm283x/init.c
matches only "brcm,bcm2712" for the BCM2712 and otherwise keeps its
default bcm283x map.

[2] https://lore.kernel.org/r/CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com
[3] https://lore.kernel.org/r/228b6779-9262-4b73-9864-d887da78fd0e@arm.com

Best regards,
Artem
