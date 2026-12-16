Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433150;
	b=5FkxzP9CVUXxhMoe5TSKZIqtTsEr9n4u0iyRb0r1U+VgmYMDYjtKvjLxyvJoFGysWQlu
	 sEI+7kiYY9LeoP9ptQolF0RAWeN7TCkyuUtENpF2sKI0V4lhSOPDyTDaMzblGKJ1vk2cK
	 40Br+R7/9Eavslgq01ji/mK1oQGSDiBn9SfrIBFF7IcxGkE3VDgurrwB82hFvWhWckDdo
	 VVUfzX0MfDPVtuErSyfolyPKQkwEUdkYhvJLtjENtUW5yDScueqJbAInZIhP9B11F8myf
	 7e03eMKwVq3EAPZENqzpPmu0tAMJjEwy1kw76fK0wuFzcPcdT0mHnUm19vj1q36pTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=IbafZmGTAUWJxLwcpcXE55QcGaMfIBqwrD+AhVgUa/Y=;
	b=BiaSBNwZrlPlrj8IP68+Q+VdwwxQl2A0Z2XvPmmMSfbQU7NHe/9wz/PuK7o+E9c4jgKD
	 FKld94mZrP3DG/BAZFlRddf32ZPwzu/Q8RpD7fSJOmuKg/XdJR9tjFUMpPH625ctI62Bj
	 YjIKPDB5fqAfA+Ny6ot7phq2lnIFzGoAq0ftNJQmcm7KIyaqOxrH3JpkSowlUoNY3L4ks
	 XsCPh3urFuLXdkUlAGUHlvYMFOuMNcLFIz9T7NxIVvXbRfHjB7PJNIMqiXHDxDgN/EXOA
	 NRkql+HiANTkSvDvwAwvhXDh+dYz2wI8YWm9/mFNCzmoQH6b2QID+LFhTc753tBViDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=aoajExOw;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7752606A32E
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7752606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=aoajExOw
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1401044b3a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433149; x=1798037949; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IbafZmGTAUWJxLwcpcXE55QcGaMfIBqwrD+AhVgUa/Y=;
        b=aoajExOwDac6KP8PeZYWDfd3oQzrIC26+Olo7GXhYAGmQXAm2kmesQyHHwJEhlXSpR
         uB8BY/bxacHiFWYUH5+Fsdfs3u/IyO5Sp2SIm139HcCj+EriMV/kPZE+Lj3Tyf5+Ke/P
         3xbOzsiYFcddBYYOKkhMOtgXIjMmiaddDr1mjeSYWjjBldeibGyXqmFICPDi91ZTSVnJ
         hxFDupEO3HzCWtyRpSwMm8N6gJbvqmuwXnmFJODgkleTFz1XxgLZLPdeGM53d2V+MXbY
         43/CMPkuMbEWT7Kh3VD7HJYF2PkOxTPWxLe557xro+Y8NadB2AgH+B2rn0uqgc9cwcGl
         yKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433149; x=1798037949;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbafZmGTAUWJxLwcpcXE55QcGaMfIBqwrD+AhVgUa/Y=;
        b=N4Yu5T0iNY1Kst8aOCwM5l6vg/4tE7EyksowcGSdKrEgjM9xqS7seuJidl7fJeGNoA
         uygUVle4U33v6mubMlGaLgbsSSo716xiNw5kIMBBSd/Hf4Cc04yoH8PIxPczSkE2ALo3
         qQcaSZK1JyLYLQ9M0+2kSsKOHEptQXK55vUlnN+rAueTHl4eGgyMVj+u86kzm8aUkwBH
         iBl2UaBzMB4wzj20cBkqzFd6s+ZyDzvj3jpNXeg3wuPDT7jSEBXc1FQKkZNt9RgxRihr
         HhgPtUDbtOX8vAJ9bF29ZG15rCdRdRpfyO6ZO3gBWwma9eoJ8Ad8AWp2t6XHbQ5UvRM4
         MBYg==
X-Gm-Message-State: AB4q+uEb2shQkF5CsWPQLWcCoDn1ivR3zyKx5w6Ph2qCWh2D4qqMue2F
	7jmx6aokn1nlwDo3v6sKRidEyE6zz68bUtTe8nPd8H9BJTIMRJkyfbFWzJ05bZ66fxZHCpLS8UA
	d5WvT
X-Gm-Gg: AZFdTZfS30Ex4yIOvDof4Vpa11Myjbg/QaNs6fiAubaI/Jp/qmgDHdp5m+2776BV6oB
	mb+1GFRMNJczA40beXBR/4LhVuBYELElYkzPHaPXWw4I5IQtQEHfGWW2qckG4eI/n6RG9/AG3+O
	HEq0ydbi1IgI/L8d0ANs7zxfdC+CSHO28j8aHPuAfN1njaP8ChCeZsESWtzZlOTRzXBnJhAe/hl
	OD6P/Fjz01V3r09tR0xrhlAguIZOM+XD7HsDtyVRN/sbWtJTwAhGxU4/+TJuIdyE1QQ27uYa6Hr
	9Q8uMemgRhQVXYjcqtEEUR/rCx31IEPsTRUZvL9/mfmM1qTGCo3l2FwQLyEcoqwBGY7rr23/Kyg
	ygMU00wNM487kAMfxZ+6d45mQXbs2jKkAPgBPA8x+3wFIKzox6jtvJVO1twVPvtkzUdkBP6bowM
	kzCHd2E/eE1o4E4ltmkt+BfWID1/IwFN0a5pl10nPmiR2De+kB4KmZ43cZgAPbD8HnuOr+RBJ6y
	WwCE+2ljN1MRzjYQ7pvmb08WSijApvQVKbJhVt142HYFUufYILOFHn+K5NYIPey/5W1SrGHq9Vy
	rtvAcFPmQH/fFbXjP3KBG6JEjv07I8ruW+DdZOvHKP8=
X-Received: by 2002:a05:6a00:4106:b0:8e3:beab:f56d with SMTP id d2e1a72fcca58-8f08da9d1f1mr2229904b3a.41.1797433149074;
        Wed, 16 Dec 2026 06:59:09 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm5464562b3a.5.2026.12.16.06.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:08 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] stable-rc/linux-6.1.y: (build)shift count >= width of
 type
 [-Wshift-count-overflow] in drivers/mm...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:08 -0000
Message-ID: <179743314778.312299.17100742417136841053@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
shift count >= width of type [-Wshift-count-overflow] in drivers/mmc/core/mmc.o (drivers/mmc/core/mmc.c) [logspec:kbuild,kbuild.compiler.warning]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/mmc/core/mmc.c:115:22: warning: shift count >= width of type [-Wshift-count-overflow]
  115 |                 card->cid.serial        = UNSTUFF_BITS(resp, 16, 32);
      |                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/core/mmc.c:57:39: note: expanded from macro 'UNSTUFF_BITS'
   57 |                 const u32 __mask = (__size < 32 ? 1 << __size : 0) - 1; \
      |                                                     ^  ~~~~~~
1 warning and 1 error generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:0df083aacc2d36af6fb97c1f621b01e706869d36
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b864fa88a6c5397e2eb4bd565dc9f0f98385a57f

# Builds where the incident occurred:

## defconfig+arm64-chromebook+kselftest on (arm64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22980f1849c4b872304a5b

## multi_v7_defconfig on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298061849c4b872304a4d

#kernelci issue maestro:0df083aacc2d36af6fb97c1f621b01e706869d36

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
