Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178227;
	b=aR1GDNGFCghNVszMc6ZWlz61Ya0dWmtC+IM8u3rZQsY+0mUSS2kSMMZ3HEnOAQ5vpPMU
	 d0zjA8Z1mvzTtt5BNFfVhFbkjrNiNJx9mMCZKUr0g44uyxV5ZUrVSBtIhmJYQntPxKi59
	 Ezzwza7bB9lnusjqzgaYNrdEm1ps3QGexqcSYL7e4hpb7sxtV7MvDCHE368GtfhELj08q
	 BHpkh1BwtIahI09fAEPWR0hkS+1Yl2F/0443NjU8AcUUDafEHEUxJrXA1kK6FpMGLGxsZ
	 uuoyFfANSbE6kpHxdjvq6om1ltpIWg38miBQ/aeUwBetzM0FSWHJrDwqTT/zdRQWvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:From:
	 Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
	b=xxAWpjZniLGced8gtC9EWXln58uOEIzHkP/3ZLtN1OzcWwK8sLgoX0adOoglkm2uAJmy
	 BSVIZw9Y71temB7rkJJX67J6TgfwJ20Mxwzyd6D5B3YMoo4bLZXIhPgj+JZyiUV6zHmoZ
	 nQw2yE62WQnzfAohYsurz+6La2FpqLyn/cIXake8AEeGrPYYzaNgC1wVteLZK1Bo8apdm
	 RY99Zpp+j8alp4EBWPgLDZDgSuQbs+CqzwVC5AllRJC+M4q9e7v8SSwwHjROxEFscUy56
	 apsR9bv0TMSPGx5tS6WwV8UbgX26/Br4FVAbqoLO6j7c74GTgy4sOK7NRqT7poXR9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=floating-gate.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B8B606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=floating-gate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso23792005ad.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:57:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178226; x=1798783026;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
        b=apFCdBlfE6wrOsuPfuwq3ERQusJbAUm8WHjAZMMfiMV6j8suhK24CS/x9P/nXKH93g
         QZw2B5cP3QtUXiBtpCnSz7P8IKgsMqJBHfz7S0rNBCjxycO5l6lsFyliSMGG9jBTMGQc
         b+0u9VbgbwqhNMxe5z1ndrkYilsYhuaqoFQS2cM/7aS+UsdrTrAaepwJf2Bbly5K5Vz4
         DkQ0JCxkew5Ik28NfTn98fm0qpWDBPQMTI1uLNnd1qfYLrotb6m2xGNfOLKpivRxcAEr
         g2digcsEJu8/M/oQROaI5xqE9KG25iRu/2PU6xKVFMD1pLWx1fn4T4zzf+yo81OqSjq8
         zn2g==
X-Gm-Message-State: AB4q+uFVJJEkVbf4Qn4Z7baTxsJaP4Eemf/sX+/YERMDeNpyclhCro3D
	XUrAAsf4vM2Mrob55McYqyYEDyo728bEfQ/7VgMEpuXoKXrn+Mo+uOoUbuW9mMyJ
X-Gm-Gg: AZFdTZe3TjiYOU1MsRrkT6/b60iK5Tre1TQECkcx6Bsxb5ptBzQNRUGKjc4c1qUcbPX
	T3sU2AovJjOz21+De6r6ktFnbAL2IXK29TGhanL98PSf4CqjI9T8vAvYB4pK4bJ6Eo69keoddjL
	j2ILcqiCsFp7/tIya8ZMfaN/NR1vFeYX7aHwHy2YhCl7BsuVvoByxrCz64bZ7o4HAP4OKDEWujX
	ajbwJztEy8S7Q+GYO4VkJxVIrl3vysVs9kDvP9fyjTjeA+Qs090Nc2aeNKaYDSz97QBpwYvVLZ+
	Tx/+ygV9obuHCARueex0amDurb4UORyh8XsR8kWN41tr5QTS+tZjXvAtrKyVOhNslqNmEoyEScL
	eyxjav61QXZn1A6K0tydMGdOCFb4NiZSjrqYxRYA+EzRctO1i7j2Iibo/VH5uHknGogIEazKGk6
	cjEDt1K215TDFXExotNZPNC5vuRh0ifmfAcZfgOsaO2toqOb0PMohXOCeGxTdCInqVqZFU8Ho5o
	f4UkMT8mI/WdCQBUnBhk2Ps1ERYhlLfm9Z2SQcC8rY1wowY/dCd9ACYk+DIbqsR6MLTZ4iiwQTm
	ZCjSK/GBL3rjGEmz7T2eXHa1wT9a9jt+4mI7siwtqUlOTJG3Lq6ef7TxyCn4CHPxe+ssLGxLQW0
	paeswbhLxlpgxohxiU2skgmp2CUxU4p1zpWwQJw==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr8877690a91.8.1798178226131;
        Thu, 24 Dec 2026 21:57:06 -0800 (PST)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com. [74.125.82.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm26889972a91.13.2026.12.24.21.57.05
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:57:05 -0800 (PST)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4709363c88.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:57:05 -0800 (PST)
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1ed4:a15 with SMTP id
 a92af1059eb24-1c9b731b864mr10088257c88.15.1798178224800; Thu, 24 Dec 2026
 21:57:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5LuK5LqV5a+b5aSn?= <kimai@floating-gate.com>
Date: Fri, 25 Dec 2026 14:56:53 +0900
X-Gmail-Original-Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
X-Gm-Features: Aa3M54ovFNezdjqZcK4jfK-BDWplrc1s6KOSrLtgrZtjr5fnqEVUDjt1GhPrICU
Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
Subject: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, regressions@lists.linux.dev, 
	linux-sunxi@lists.linux.dev, linux-gpio@vger.kernel.org, pmazzini@gmail.com, 
	linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I have confirmed a regression in Linux 7.3.11 on the Radxa Cubie A5E
(Allwinner A527).

Test results using the same board and USB root filesystem:

  * Vanilla Linux 7.3.10: boots successfully, SSH accessible.

  * Vanilla Linux 7.3.11: fails to boot successfully.

  * Linux 7.3.11 with e7876aaca263 reverted: boots successfully, SSH accessible.

All three builds used the official kernel.org source tarballs and
equivalent kernel configurations. No additional kernel source patches
or out-of-tree modules were used, except for the revert in the third
test.

With vanilla 7.3.11, the LED heartbeat was observed on the first
attempt but not on the second. The USB root partition remained
byte-for-byte identical to the original image after both attempts,
with no persistent boot logs. As UART is unavailable on my board, I
could not determine the exact failure stage.

The culprit is:

e7876aaca263bc59982821b2c60f5239976888e5
("arm64: dts: allwinner: a523: drop the PA GPIO interrupt")

This commit depends on the following upstream driver fix, which
appears to be missing from 7.3.y:

c91d61f68440579b3cf7d802e939217c336ac938
("pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs")

Removing the PA interrupt entry without the corresponding pinctrl
driver changes leaves the IRQ bank numbering inconsistent.

This backport dependency was also raised during the original patch review:
https://patchwork.armbian.eu/project/patchwork/patch/20261210152926.355111-4-pmazzini@gmail.com/

Detailed test results, kernel configurations, build audits, and boot
logs are available here:
https://github.com/canta-9142/cubie-a5e_7-3-11_regression-test/blob/main/RESULTS.md

Reproducible NixOS test configurations are available in the same repository.

Could e7876aaca263 be reverted in 7.3.y until the corresponding
pinctrl fix can be backported?

#regzbot introduced: e7876aaca263bc59982821b2c60f5239976888e5

Thanks,
Kanta Imai
