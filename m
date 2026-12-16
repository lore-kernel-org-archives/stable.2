Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433155;
	b=bMW9DNoyMF6GQ+hwogvQiB/8tOQCDAnerP2uLIcWhCmvM1G4qokolOdOQu3Qc5UvfRJG
	 Et5gOjlploH/DENHX9HHzutbBmCuK8qlBSuxbRwjwZGqFbWRi+AcAZ49KB+j0OdT+EPMA
	 wOblOPtcp+2h3gLn3vjIOr6cgnheSA0HpQAWP3trVvBnBib3l1mnHIM6ouneHvdGVKRmt
	 LX4WFtfTbpwZc6YB8BhFRR7ayRyUipzMMuZSbdxK78Ml2VSYD/PGS7Xsrx2P28p72Ppbr
	 3UAM7Ef+ZkLKtTA4VmEHpOcMbN6w79kaBFf36WDJmF3ltof7FdHqhRsop/K4GMgDxWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=UYSyoQoOiueM+V1imK5GJPZBJHH8HTedLGw14pP9Dwc=;
	b=V0AbeSRxpGlj2znJ31YlR5Oq8UBFz9VCpFgrUG/qeBVy2yl64M2us8XPuYFhipzYXG0W
	 EqSydxWETADS+1uPE/sdmANVR0WX8399ZrvjvRU4aJ4H+HyNZKi/DM36/gOiHA7+znOWQ
	 W0eIcERcGcCJOExSEigsLV6Xsd16LVw1SApd2hYHI3AG/qV7RVRaY5w3rctanA3XrYfS8
	 qa5+tEVbWddP3Qj5hByiKZBU+rxlIlXGDYoaI3n6SUG2Us2eMaynTlSW7dDJw+dz0uwAh
	 ErHR+V3bMhydQ1D27DAKwDthj2MWk2jJDNbUx88O1QogYyqRXM0iTy8IlTJonusQtvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Fe0QcILj;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6881606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6881606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Fe0QcILj
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2151666c88.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433154; x=1798037954; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UYSyoQoOiueM+V1imK5GJPZBJHH8HTedLGw14pP9Dwc=;
        b=Fe0QcILjGFbroreLzFtoSzaJZVXY1jCsZoLoRZqVpidPavNyCyiqt2CX+td2U4sMbv
         hO4MaeAf4VDmTykIL2P5miuQuvDhhUC1M1r8ccbnnJ1wSei+liyyXLJySqqLAWwBbXNr
         TQWsjbDJUAMlZlxC9na3tX2Hf7o2zVD0Y6wIfIpcyB8GWGCYLhHu0MFq28KhkOhzQZzS
         fVrQTGeM63hH7BZfG+GXtYqOrq3OCaf+0NOvs6d3ueJgp+YPrIyj8jTABi1IGs2LDuw+
         OJ5M5VkhMqzM+ZP22hU/1/1jiEAJ97m7goODhA27mpji9nHBawNgyfRlaCFmaUZyJ/op
         N6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433154; x=1798037954;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYSyoQoOiueM+V1imK5GJPZBJHH8HTedLGw14pP9Dwc=;
        b=wwbjg6RKac0s6YDeGOHWRMYnaZahTeeqh97SAzVTmld4Tj37+w1IHCdHIEHSioXjcV
         THGg6ckuQekknRjEOceeJQaM+pPrBV3QfYPo0ie2xoxtojQfKzcy42oNf6BJ0Nz42r5p
         DBNNM8DCI4vSBNXZQvKqehcY6/Qk7+DQ1m2GVQO62CqThV0V9iilRQSGoSkMDBNyd2ka
         eQs2qEY8+sbiCsm2qNH3Q4HwnvwSaqsIBcxPlauj/XJAYm0A27sBnBB8wBx9AdeKWwPG
         TQavWniDY79j7/EbRMv7vCo4dlEJ8miqHF83dUTOrBJgk2JYDqt0CclESK1qfTDC2IEj
         1wYA==
X-Gm-Message-State: AB4q+uGOVoNQeleJoeodozC8YjeVfx0wHR5EE1Z0BYep8h7smKAm25aO
	nUkJ27Gr5y1SKNKH7FPa3aII3Bm71G1NsxElx4EmKwbfUUjd+w8Rt5kU/2d/ut7NcDLzoISMpqY
	ShZlT
X-Gm-Gg: AZFdTZc/Q/xF/E1JD5G/CUxAxJlXgGX/+MNitAUxUxoMEPszExqCNAsbs2Z7RjJQXSZ
	O6hjMH6Pt0bKXF/2q2N5bcULu6S0GIc/wHCcZfWIs4D6yRamRacYRaDNNHHK1TJ3yU1xSWD0OC3
	asqObIyz+Ad77LtxE4/Tw7/2i0PJnxKTTap+fE6k1L5FOyFE6af7NojD2jAdgE+oyr+w0NgmyTC
	91wWdthrFe/dWmihARkULRydMM3Hl9yMnpc9WBO8E37UFXz2ukTwJgngNbUO3pqpCtlYi1qn3Ul
	WnpgoCFO4/zJxnrkiR92CGKWFoGk4R1fR+AUkGdRkaeKRNWn7v2UU+EuRZgrb+G+xpXcFi4AZGd
	SJ7afnwHMYN6Fe5f7cnvg378sMweJ9jbZOYzdVdtLcfn61M9ZiPysgo18eKgkYNUiGLdxCeFnMn
	ByE8VtCkw6kN1Appgbvcfu70p9Cqngw+QM71m1R8Noiw8/a5bnlbA3DhnNm9BQMYVsC5Vo1N9oc
	5shl/chJcMni5IfuOrxFb/q0OtA7G0leNkkql7RrfvGgFGxXVQKDAjA+Al5CCt68GJhSWvAvOE+
	P5T5iiXmc7FTONRfe5tquHYBGe3j+OFep2exTaE3FAruBGBRKmFzi6HfE1KYvdvP
X-Received: by 2002:a05:7022:b183:20b0:1b7:7637:2517 with SMTP id a92af1059eb24-1b8eaf72decmr2430011c88.8.1797433153705;
        Wed, 16 Dec 2026 06:59:13 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm11351898c88.14.2026.12.16.06.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:13 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: 
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E6=2Ey=3A_=28build=29implicit_?=
 =?utf-8?q?declaration_of_function_=E2=80=98disable=5Fwork=5Fsync=E2=80=99?=
 =?utf-8?q?=3B_did_you_mean_=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:13 -0000
Message-ID: <179743315255.312299.907164557814927071@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
implicit declaration of function ‘disable_work_sync’; did you mean ‘disable_irq_nosync’? [-Wimplicit-function-declaration] in drivers/mmc/host/dw_mmc.o (drivers/mmc/host/dw_mmc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
drivers/mmc/host/dw_mmc.c:3597:9: error: implicit declaration of function ‘disable_work_sync’; did you mean ‘disable_irq_nosync’? [-Wimplicit-function-declaration]
 3597 |         disable_work_sync(&host->bh_work);
      |         ^~~~~~~~~~~~~~~~~
      |         disable_irq_nosync
drivers/mmc/host/dw_mmc.c:3597:32: error: ‘struct dw_mci’ has no member named ‘bh_work’
 3597 |         disable_work_sync(&host->bh_work);
      |                                ^~
  CC      drivers/usb/musb/musb_host.o
  CC      drivers/usb/musb/musb_gadget_ep0.o

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:1ee71a3e2da6680cef89b0606db33f232216aa6c
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  f3a897cfb19716e30b35b18e02d6da552c713242

# Builds where the incident occurred:

## 32r2el_defconfig on (mips):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-mips-32r2el_defconfig-6b2299441849c4b872307c3c/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2299441849c4b872307c3c

## defconfig+arm64-chromebook+CONFIG_CPU_BIG_ENDIAN=y+kselftest on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299231849c4b8723079b6

## defconfig+arm64-chromebook+kcidebug+kcidebug-arm64+lab-setup on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22991b1849c4b8723079a5

## defconfig+arm64-chromebook+kselftest on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22991f1849c4b8723079a8

## defconfig+aws-ec2+aws-ec2-arch-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299061849c4b872307980

## defconfig+lab-setup on (arm64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299021849c4b872307973

## defconfig+lab-setup+arm64-chromebook+CONFIG_MODULE_COMPRESS=n+CONFIG_MODULE_COMPRESS_NONE=y on (arm64):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-arm64-chromebook-6b2298af1849c4b872307834/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2298af1849c4b872307834

## defconfig+lab-setup+kselftest on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298fa1849c4b872307961

## defconfig+lab-setup+kselftest on (arm64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298fe1849c4b872307965

## defconfig+netdev+nfs-root-boot on (arm64):
- compiler: gcc-14
- config: https://files.kernelci.org/kbuild-gcc-14-arm64-nfsboot-6b22990f1849c4b87230798b/.config
- dashboard: https://d.kernelci.org/build/maestro:6b22990f1849c4b87230798b

## defconfig+netdev+nfs-root-boot+kselftest on (arm64):
- compiler: gcc-15
- config: https://files.kernelci.org/kbuild-gcc-15-arm64-nfsboot-6b2299131849c4b87230799a/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2299131849c4b87230799a

## defconfig+netdev+nfs-root-boot+ltp+crypto+ima on (arm64):
- compiler: gcc-15
- config: https://files.kernelci.org/kbuild-gcc-15-arm64-nfsboot-ltp-6b2299171849c4b8723079a0/.config
- dashboard: https://d.kernelci.org/build/maestro:6b2299171849c4b8723079a0

## multi_v7_defconfig on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298f21849c4b872307957

## multi_v7_defconfig on (arm):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298dd1849c4b872307936

## multi_v7_defconfig+kselftest on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298ea1849c4b87230794b

#kernelci issue maestro:1ee71a3e2da6680cef89b0606db33f232216aa6c

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
