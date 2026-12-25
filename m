Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171488;
	b=Lrd5XWmzp/S7xAWT38gEtH4PHAdOm1k8vZa4Bsqy60ydOYWdgMivKMRU5N8wFuw2fdLR
	 PubiJ+E7sidPhTUaM2eryqeJfgZNiLYjdsSzgUwUaFTZj9imr6D2Wl0raMNpi6ZpWW0NX
	 XvsgbKKX9TLekMhF0RAqWKCqOgo0OX6YgOOrb6yJhaeHWcz7tHkWSwGavV/E/pg/1drQ1
	 rsO15/oIKYkrG+2AeTwQfhouvzsg8voMMumQmRBiTrEPHoh+0rv88L7aORybISIceZ6Rv
	 oFJslHN5zM3Uo/R7Ju33GdYa2HZlNbkt0mTwtJlKNYrUYqX6xPQyMZQxYZlsXlAZosg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
	b=2PA08231k5Q3m8Ilt1HX4ETJOAIUof0yNeSuGMRVsBM5jNJ8Fz3HVHNkMRiHYfbol8at
	 h3XB95Qe1lYWJjkdJFZVDjFSnJhQiK8P3CuJO7GXLTi3mvihmClW6YLbYRIrrIX98mPM1
	 37iC3JWw1/8jQdSkjt/enKq4rJQH1+81TsgKdjTRr0YNnbQWb6T8shaykaMpDmkqAOHUd
	 xAn+D2siE2cUdgr9RJarHWlpzvuflDrOhPnGDsjTmVbkSmZEe8VGIFWYOYps1Otp6JuB4
	 PKdcJeigzioruyrIi7gw1DW6EvEVymCn44J54ReQNxrWILVtCq8iDDDYuxcR/jh4FEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkfLgOOC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B06606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 04:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkfLgOOC
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b9149a795dso29511067b3.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171486; cv=none;
        d=google.com; s=arc-20260327;
        b=pMqmFZt26gDB+FcZ6bVqWsKv0LvHO1ePKrCavqUBHejus5Wgo+lEWNX7bN8PjZEP58
         6PEf3g5Gz9gLc+w/2Shlohq8WYCdwXszRoErwAdjsTreEbXzpB0Cr/Ra4uxATrQcjzeo
         QBYID/759F0xyI2GdStxdZ9LwulwRBATy7XZu/7wd3PVXnG2UBjeL5XDXMGRxQMRac3m
         QHnzPp3Suwh5KfgsS/4mJ3SRSj+q4PSHejC2ass2vETxUqY3ABUuj8Ag/rUZLYHTwWfB
         PNqIoreCliHfMZHxNGAqBm5hn9qIPEuP6AYF/hsXsuhoKACnAqJZBiTATvWvHiKiNN3Z
         /xLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        fh=56jSFUaB5o1xEo2bBeVKE3dMv9UabJb02HOKYGgT0ZM=;
        b=YGewbzQgYFICNEfVrqeBQchsYWgQOnMvaDNDH27zTdRQSRfpR38F4JJos/oP85992u
         ZjmOxjFIIbeeWQgpJJgBdBy8K1PtgeCyORNd2Jg7W1VyknQxfOmno0l7e5LF6cqMafZr
         IrPrYJSfyH7hR/t0ET5VLamhyTtRD7PPYggcEc9i/7krgqDI86OAReMQhA9R597McC6d
         1wwOq4UDbWcWLX2ki6CtiwMgJddRfw+rR52HvOeHilh0aXNAaG/xEJjIaouCm+FjfdYF
         7Sli+5ij3PTgt+CYwBsRwqjs6GVuNyLKGWw+aANLx5e5F/90LSKQz1zrHkpECDJdW6Ae
         gbVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171486; x=1798776286; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        b=nkfLgOOCNo/CXWR5hMvDit0D6XawFMZpKivzxbNQoXFP3yrOg2ocblpM2HsylxoIlQ
         tdvC3EX/+sTvoIpXDRxFw9YkDQmb6L3fmuC/9Yy2u0WqXajvNzqIlKUIbqKmgnbwy5ZT
         9dPQ7PjUxQru2zy/LbgjuquUQFL9i86TFsbqiFNppha6arbzZ72vdCz1GJRwZUQmfyuy
         xZXyMUl0gt3nkR0sZL5Mek99+kLMVSJC2U3v+5lowhgE+6qckNUUSJ/b6hMJu4DR9Fyh
         YWNr6kYW/dYm8LPg+76YwZo9jpMmzoxYjivCkVbIQopVVRAvxd6uMWQfpU8/BMZeCjCx
         MNCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171486; x=1798776286;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        b=x8uGC4woyna2TVxqZ4taBujLMR7v1HR/nfFc9kRIwMoYuJkferDVK5/R9hqkFDWBj1
         SFHR4j01a1fls7xZob1covNA3psD0ReV98g8PfgYPMv31bp7R1HkT5FMDLgyBpZ+B7cZ
         amvSJsKK4x/Ba7ba5qlsleGvFF5kCWqjGluXv31bH20M6DtBhADz4QsIwhhZsfpTmJQe
         FLxcJeCJV9YQjJSypBtiyGut3lO+x8tsm6pyWHAG993gf/S0KkgP/MrykwwKWs9febMY
         e62EkaXrgLE/ULtpUFHf4TMGMK09kChXlm2H9ehuIV2ejFergJGRAF4I0l8DyPHl0KaU
         sjIw==
X-Gm-Message-State: AB4q+uH2JYzUqbn+9wTpfJutf7uCY8+tkQ5HV6BK2cE28+14w75SygLO
	CFL1e61oSiETx4lq5Isb/ETxrfdWU7r9JAoObLwQjVH3vqEVLT+Q42PJmFGJwsUoQ+gvADEpirN
	Q6GnfFiG/95D1TODsgFvFdxRz+PPWppLV+Re37BI=
X-Gm-Gg: AZFdTZda2WZ5rcUgdEVyges+QCqHYoWeoPTEAasbEUPLkQjj+kks4WGW4eBk9HVZjFI
	GT653FNY6mO6WmdGaXbzAqsZK3reQD78aXLwlFwGrCOE6fkNaQYL9poyMo3L8DeNuzo9euW1kXZ
	/xsGImHtm6rWosuDXd+2aLXliDp95M1OrLvAQdRsE6rx13T4U6CrznU/qmCe9vFAZVTW2m/unM6
	4qcDfqaxnYhfWG+KQ14PPXf7qzB71cIzOP315BPBxqYOM3T40Gd8/KAM7X9soX01pKoEglhXIli
	yTYiEjPH87kgGXhenIJQf/YnLB7PNK00x2+ytMUsz99Ezltq2wUpci/RAyRPkFSoWkxUGFB6mI3
	7H52JXEEY4xTaHtMC6GUbCcKaW/FlocMOrHbYw7bE99gc+HxJl8E5Mv6NhtUMSL/Y0Dzi5YSkHg
	+GXhIoJphCk2J05UfR
X-Received: by 2002:a05:690e:1209:b0:680:b486:e980 with SMTP id
 956f58d0204a3-6820eb52172mr3481280d50.74.1798171486619; Thu, 24 Dec 2026
 20:04:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:04:36 -0500
X-Gm-Features: Aa3M54qLscPMEvpfqtpgodUK-gTz0S2psHS0XKLlhngTdQ8VMra39F_YD0Qzs0Q
Message-ID: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>
Subject: [REGRESSION] media: adv7180: progressive mode no longer programmed in
 6.1.y, 6.6.y and 6.12.y
To: stable@vger.kernel.org
Cc: regressions@lists.linux.dev, linux-media@vger.kernel.org, 
	sashal@kernel.org, gregkh@linuxfoundation.org, 
	niklas.soderlund+renesas@ragnatech.se, hverkuil+cisco@kernel.org, 
	laurent.pinchart+renesas@ideasonboard.com, lars@metafoo.de, 
	mchehab@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

In 6.1.y, 6.6.y and 6.12.y, setting the adv7180 subdev field to
V4L2_FIELD_NONE no longer switches an I2P-capable chip (ADV7280,
ADV7282 and their -M variants) to progressive output. The driver
reports progressive, but the chip keeps sending interlaced video until
the next suspend/resume. Mainline and 6.18.y are not affected.

Cause: the backport of 46c1e7814d1c ("media: adv7180: Do not write
format to device in set_fmt"). It removes the register write from
.set_fmt because ".s_stream callback already calls
adv7180_set_field_mode()". That is true in mainline, where
f55cd3798af8 ("media: adv7180: Power down decoder when configuring the
device") and the patches around it come first. They were not
backported, so in these branches .s_stream only sets a flag.

91c5d7c84927 ("media: adv7180: Only validate format in querystd") has
the same problem: after VIDIOC_SUBDEV_QUERYSTD the chip stays in
autodetect, because nothing programs the selected standard again at
stream start.

              set_fmt     querystd    first release
  6.1.y    b24f9769693d  a19feb139702  v6.1.159
  6.6.y    20e3fe278b2f  98dfcb4c287b  v6.6.117
  6.12.y   115a068cd28c  f6405d5ea261  v6.12.58

I do not have the hardware. I reproduced this in QEMU with the real
driver bound to i2c-stub, reading back the registers it wrote. So this
shows what the driver writes, not what a real chip outputs. ADV7282-M,
VPP registers 0x55/0x5b/0xa3 after S_FMT with field=none, then stream
on:

  v6.1.196, v6.6.166, v6.12.123        00 80 70  (interlaced)
  the same with both commits reverted  80 00 00  (progressive)
  mainline a79543c10b20                80 00 00  (progressive)

VID_SEL (0x02) after QUERYSTD, then stream on: 0x04 (autodetect) on
the three releases, 0x54 (NTSC, as selected) with the reverts and on
mainline.

Reverting both commits, querystd first, is clean on all three releases
and builds without warnings. The alternative is to backport the
patches that 46c1e7814d1c relies on, which is a larger change. I can
send the reverts or the test setup if that helps.

#regzbot introduced: 20e3fe278b2f

I found this while working on a tool that merges stable updates into
vendor kernels. Claude Opus 5.6 (an AI model) assisted with finding
and testing it.

If this leads to a fix, I would appreciate being credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
