Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043672;
	b=WQlZxP4m8gSjVFTQMKF6poSA8GHW0Kfd6cB6HS+Dlxmfo7Q3JnnNnTb2XGF6x14JfvOq
	 sYIAbXEDZpbxn1qMkqSU9pakXOu1R2YuOddO2bKDqj38MW1juHwMwampHfAe7kvlI1Ohx
	 nK+QplbBGKg9r3EWuy76rkLKBSGHiQXpwzkhQbEtNOfIrcdt8fwy96gXp7K0p3JO4/ct8
	 /qneZGGRhLQcQwU3mbSDmthaswyBSG1EJkb9hBC9tQSsWUIiQDLTW0XVIk6HXr4fodu4/
	 i7MbldZqfM59WUxmwbBphAzinrV2TXqUcIPn+0yxgKVtlTAFkuoNmzDkLYFpPM7oiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
	b=FYHZ1t9mdMAJae8Qva0aUULTtffmIcIGlrc4KgL/oQo7d8KDeBfpNiUmp9t81z1+8V8G
	 oBkJW6rfCYgXvdtFYHrTOBk+Tjcy2QNFxD8D4VpOQMWj4GPyZIlS3LlMpr6QEgGdiQ3Pb
	 mso0Jm//UT29YCSflXbInbtjod78I2By8DjhbFXhbL84AQ5qrPGHo7BfKFW9i87ARah7i
	 G5bJI9vrJvlDpFzBL7DRo3SjXtv4n6IC1JnekHlvyQD7SMV+LWbRlaLT1pmgJixlmFlZ1
	 fPV+2PEGLbt0ckjLA/3PXjEIi2AFb0EdywCOgNT0l/DLE94aE5TQg+ygVeJsOcM8i/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F523606A338
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F523606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1081810a12.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043672; x=1798648472; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=eRK17m+FjatPklM+tFEpwJ/2i4jarGo9/8j455GmG5h6HZxPqKFH7lGVHe98/GQj1R
         EsQ15RNqhLoDYx0xjAXoGfHoOZd0xdPauYeiAKJ+pi9KK0zdOuE3U8De9PYG9lC5PKWB
         DI28cDZlSJH7qyJ7oS114d07NH64V1FmD6rUodmveaBZctSrfxDE6qHVKrJsRqxKY1g0
         rmUwWCUQPWOzOIgDz63KZ7UI/aIQgFja4kjORpvG4cN6JE4WjJxEmKuw1mMa/0sWaRT4
         mq7bg/+67EFGDGE4i3zbxCuOHt/WMoynD/9wR5tAuChR3eGqWHP7mj1K82Fr8iYjgicr
         TYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043672; x=1798648472;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=wxFA5IFQrbqh+Uopkt3s2kikneaaTJoiDo7kljg4svsot10wvdjz4kaGbTDrI6JR9j
         h+8SGcHapfdz1A0gDlt6z7SWkhP9NO6om+XvcvWIGo8qmD0IoG4Cy/AXxV63AwrRmDt6
         VSJWFSUpUocQCeUbh3OL+Qp66lkbokRpWwz/fPAXmnXqNo2HZpBc+/P0gKJIgDDAD8HX
         ZOO/WMiFrQ/lVaNLex5hBLZun4EOvlpbH3sK9xQ2WDOr7gcVaWjP+56pq/PalPReFcnx
         164vGNaYtOhXXJbyaWW//dnd80FTjXi3AhM3VsSrDq5WzD5FksxLURfzVirPEWhq4t1t
         pBOA==
X-Forwarded-Encrypted: i=1; AL+hErEcvgkQp/Gs+Ilmf6yb8mdJ0H4ItwA+PyQ4Rv4VCLlBOgbB2T7Ss0obSoT+Pw5ipGIJRfC/cW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUY9KQD6nXX431Mqb2+f+fl8vUCyIn6497ms8JYxMuFsI21Du8
	tNP47uoGx/nDEQL6gfqxaHe/lmwf38Jybu878NIHZChmyw8u+e2OV8Dy
X-Gm-Gg: AZFdTZd474az2hlyfxPaYetTFSHpXrSaRc+VU2WdJlaMoh/QyW8HQ+kbDAIjD8SzgVc
	95FntsKsONn8uwSD3AwvnLhuX3/xsqG/Oe7o8iTdOtEQAbIVELrjSYuqrAJarI15qIDZotiHpcB
	qp5TXScMu87128lDGX2ENg2wKhriyHVCakhpl4EhFh3r7YaQiXhpmViLKL19ceY3ltfqnR/U0G8
	mYbIVLcTUPGoVt0ofC/Tnt0HQpqSZVlMlW9EF9CUAxcFLB7SAsNbvprO8KPHs99Tfuy+rwxO7g8
	1LRMJbKZv3VaVYcHwfu29FUyY49JQ5eSNxtGEiP0abpS5wmZ/4jgz+GyEPlv2WwyMwOA80cm1fc
	UWrhWbxM4jXXiy9HkCKTcjM9kO57dxyUAd+I8+n1SxELnzFwlSArwpjIgK2+FDzX9a6e/lmtd2V
	pttk12L/bGgWxM7G5OqODSzuU8/S976Kr89Ke071Nncq7GkNWnCYJy7Bnt9isPRujegDDYS8Vu5
	m0oYe16JjhWNaAZ6ZJst7toER6IVDOsjH2hiDNAOiNlhSAYLJkpibSbSd8CEyf9inHZTGs7yBZq
	R1GXT72A7AA4eFmtD0asijk48RS/9LHRregdFJ6GAwrLyH9PqGZ4V3Y3DI/zD7egV81LIIQkRSE
	XsQ7r
X-Received: by 2002:a17:90a:f01:b0:3bb:fd77:b9ff with SMTP id 98e67ed59e1d1-3bbfd77be96mr412477a91.56.1798043671669;
        Wed, 23 Dec 2026 08:34:31 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm24832572a91.2.2026.12.23.08.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:34:30 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
 stable@vger.kernel.org, Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?q?I=C2=B2C?= host controllers
Date: Wed, 23 Dec 2026 13:33:59 -0300
Message-ID: <179804363943.12974.15589846603640101168@gmail.com>
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled.

This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
7.3.8 plus this patch, without my local initramfs workaround.

Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
took about 118,000 interrupts in between and was not disabled. The
touchpad works normally.

Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
kept firing at about 18,600/s and was never disabled. Loading
i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
stopped and the touchpad worked.

Tested-by: Javier MV <javiermv@gmail.com>

Two side effects I noticed, in case they matter:

- When no driver ever claims the pad (blacklisted or not installed), the
  storm never ends. In boot 2 it took about 65% of one core. Before, the
  kernel disabled the line instead.
- The handler stays registered after the consumer driver has bound, and
  claims every interrupt on its line. Here it was registered on IRQs 27,
  29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
  of them would no longer be caught. Lines 29 and 43 saw no interrupts,
  even though pad 84 is also in Direct IRQ mode, to line 29.

Would it make sense to release the handler once the line has gone quiet,
or to limit it to the controllers that actually have a GpioInt() pad in
Direct IRQ mode on their line?

--
Javier MV
