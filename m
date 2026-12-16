Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433157;
	b=wQQnkVaath5X4V389RpvZBPOvql0Jt5QnC2v/bwuwPOTXHhgG6ifs1V7wkfebCoLjvC6
	 NLxSYh+bmr6CJ+GX71pN8LFuX1E7qL9CPK4e/wmFPeU0ge0uAIMRUdVT8IUt9mU4MB2V7
	 HaRkcWD300DKYptcaJh0YfG2RsSae3fzLkSBzePBOeFW2wxVCVz7TIPT4Z+bJ3BVDFyO6
	 DKKXxyVv9ytyVhARquG9fsgXjPuK4bZY5+oodDYHUP6/v0qjB8HUhlJZ1eVFYYJLkgS2Y
	 OXGRn14HE6aTx2VTEtvS7ohEgWkWlp2qQTE79zoLZujMSiZCqUJ2umTLmDDqMgntODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=0tmL/8zMbHtbnRJFLlK7RhKGqIWmB9x2wsbExsna+JM=;
	b=efHRiDMVEFu2SiVE4HGKYGF5JpkXzDlFgVWu7BjSz+t+SC44L0ZTVKZFm9G8R9Z1xgxy
	 gxfFJkEZiWYxiXSEu3Mg3SXQ7g7quB9co/vUO5lBM9vRGbh4mzzIJUiDdgoaj5aH6vj0r
	 r7As8knJBtUiUsbMmes9Dd8nL9fOJgFVvnFDlG2nNw1LUueh2hzOzKd6Y0jBY+9JwJ94R
	 kHSgFWLyHhvvjqIHQzlzA4o1fu2J2J+Qmb4usoJYaO1UGjcwAup0A8DBPCKNkKvxQG+Zh
	 oxnz4dFFmnaiFVyu3RE7HSABmdduuD+hdm19cuehIqGJ0tpQNoC8sjHircprw5LxFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="MI/NwWGD";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB974606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB974606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=MI/NwWGD
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8650c6922d4so894030a34.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433155; x=1798037955; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0tmL/8zMbHtbnRJFLlK7RhKGqIWmB9x2wsbExsna+JM=;
        b=MI/NwWGDGlDQzeDIajGnRLNEYdlZKrSPBhqPjZgz6PI55GmLdjjyCHxTgBLp4Cq5HR
         bFqBDUjLDaQgfp/m5mwTjdgJENzORNs2sOxuA8dp7gAhYXArAgtN34wwE1bGEW/rabJo
         nAVdkRu22ulI+r5Y83I8vmREHyQNQXUOSUZjXgD6dVqjkoNaQwP9A4SoFWxrRc1aXfY9
         TsDfMhdvVf8NJhKtBFOPxfSWiud+Odx2E+1pnkjRe6+JQiiqRPGtvUxk3SaPT5o8M8Ad
         sISeuVL+kQgffpcCgbQ3/dKy3q75hIqzmG77Smpp8nLe4jACsQZvqrsVoO7bfJ2WUjoM
         qkjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433155; x=1798037955;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tmL/8zMbHtbnRJFLlK7RhKGqIWmB9x2wsbExsna+JM=;
        b=IRjqXHdZUfSR6kU9EARTzBmGGMO2e0OKK4HFzMoknmC/4PySm/1v3LyJNOp1dpk5fb
         TuMGRvamH1xS7EoShK2//U6aQkRAXgyEBLEPFf7V0o+ISbZFfQtR4iPODjESEzYHDsX3
         sx7wp9xsOTikWG3FSjzhEuswdYEeGqu+yxrMWRFdrzGVJqxd7Nz5cGjca6X53SP7p7yI
         d8twwafefAxhM1h9mMfKKdXWSm5BQ6B68vSyG0/8qbNg6WMVdgNPF0/+EZcTFYdxmcW6
         SQutwVCTqAXqLY6QRkSvKTiB3dpycv9HnBaTv1iFhJ5Bm7XTtHgpEXorPy7w/VDj6gyA
         9tFA==
X-Gm-Message-State: AB4q+uH89fMEoecZHY7UWzRFxyD9t88tUmOgdhTl7nOwrT5ZiCdKTBdL
	j5Wkr+My5DYq0USWbEe8J1fjAMYNHesNc3Zn0mpnhRZbqeQitbTME85UxHUFQskOIZHs8QiM1Vg
	M2x/2
X-Gm-Gg: AZFdTZebKcTwXg64tKTiV2h54wzwKYOZQJBgjYtYNAWHxlhjCcHnHeXXalsnxFpdumf
	cRUVpkE6Nxez+WTTYPQckIyHto0F1SP4DuBxSZ6JqtjhTNM7h4cEgvrgPWVC+KAkJDNmM3k2gcq
	pP7xr7zr88x8Qp83yYP6Y26+sI2ZvxrIXZJTmVb0iBmvyCzXm9BqZ4onD/S7yZNsVFOYB8k9kDQ
	HkQF3rtgtgyRswkz6GVsVHxZMoOA4Z8eHtcSgDnTfwHMHXyeoiI90+VHFtJNExs2rOxSKUU9HKm
	mABvJYVZ6M7wLzIRc+VzPkDksCGMk/SrZ1tf5kN0ziJ22sBtbJEEHEAJdZvP3B/8GbHGuSCmkn3
	UfyHfoVXz562ZO4nanVKcU5Ky+m/2J8X7eyXcgPmKMnpf+taCYGU9R25ae5jYMzptuNAkteiNzx
	y3bz3Vg3vQ1wYZT6/rbZ9Zvp18ImOe501BYaIsuBjcIS5KL26tGU/INZdFG+Q+Voom7SZpfc69z
	uosTiCVkInv68MiPtgThxqeU66y9ptzSxdvtaMlFoZv8kX4L9eQSsv9Wofv7E177cmvkxh6ZUG/
	a8ZcLM0yuEthZN2rwmB0fLUpHanZt50VE2iDeTh5sAY=
X-Received: by 2002:a05:6820:4502:b0:71a:fcbf:2476 with SMTP id 006d021491bc7-71f65c656aemr1810169eaf.14.1797433155491;
        Wed, 16 Dec 2026 06:59:15 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa29b71esm5032128eaf.8.2026.12.16.06.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:14 -0800 (PST)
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
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E1=2Ey=3A_=28build=29/tmp/kci/?=
 =?utf-8?q?linux/drivers/mmc/core/quirks=2Eh=3A180=3A19=3A_error=3A_?=
 =?utf-8?q?=E2=80=98MMC=5FQUIRK=5F=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:14 -0000
Message-ID: <179743315388.312299.2687508971229953789@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
/tmp/kci/linux/drivers/mmc/core/quirks.h:180:19: error: ‘MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME’ undeclared here (not in a function) in drivers/mmc/core/mmc.o (drivers/mmc/core/mmc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
In file included from /tmp/kci/linux/drivers/mmc/core/mmc.c:23:
/tmp/kci/linux/drivers/mmc/core/quirks.h:180:19: error: ‘MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME’ undeclared here (not in a function)
  180 |                   MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/core/card.h:113:26: note: in definition of macro ‘_FIXUP_EXT’
  113 |                 .data = (_data),                        \
      |                          ^~~~~
/tmp/kci/linux/drivers/mmc/core/card.h:125:9: note: in expansion of macro ‘MMC_FIXUP_REV’
  125 |         MMC_FIXUP_REV(_name, _manfid, _oemid, 0, -1ull, _fixup, _data,  \
      |         ^~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/core/quirks.h:179:9: note: in expansion of macro ‘MMC_FIXUP’
  179 |         MMC_FIXUP("IS128G", CID_MANFID_ISSI, CID_OEMID_ANY, add_quirk_mmc,
      |         ^~~~~~~~~

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:4d35d2015b51c280531cd30e1e1678cce451dda5
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b864fa88a6c5397e2eb4bd565dc9f0f98385a57f

# Builds where the incident occurred:

## defconfig on (riscv):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298831849c4b8723076d3

## defconfig on (riscv):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298871849c4b8723076d7

## defconfig+arm64-chromebook+CONFIG_CPU_BIG_ENDIAN=y+kselftest on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22985f1849c4b8723076a2

## defconfig+arm64-chromebook+kcidebug+kcidebug-arm64+lab-setup on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298571849c4b872307697

## defconfig+arm64-chromebook+kselftest on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22985b1849c4b87230769c

## defconfig+lab-setup on (arm64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298471849c4b87230767b

## defconfig+lab-setup+kselftest on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22983f1849c4b8723075da

## imx_v6_v7_defconfig on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22982b1849c4b872306a18

## multi_v5_defconfig on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298331849c4b8723075c6

## multi_v7_defconfig on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22981f1849c4b872304a9c

## multi_v7_defconfig on (arm):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298231849c4b87230527a

## multi_v7_defconfig+kselftest on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22982f1849c4b8723075c2

## multi_v7_defconfig+netdev+nfs-root-boot+ltp+crypto+ima on (arm):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298271849c4b872305e42

## vexpress_defconfig on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22983b1849c4b8723075d6

## x86_64_defconfig+kselftest+x86-board on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298a31849c4b872307821

## x86_64_defconfig+lab-setup+x86-board+kselftest on (x86_64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298971849c4b87230778d

## x86_64_defconfig+lab-setup+x86-board+kselftest on (x86_64):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22989b1849c4b872307794

#kernelci issue maestro:4d35d2015b51c280531cd30e1e1678cce451dda5

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
