Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433147;
	b=sWyWpveFaOdHz2DbFX0dimACQ3PmltOoUegyyuph8X2fyxNN8aGurPBNnrkb10Ma7bMl
	 xfdMht20zv4ESxyZ2JLbk06HrOU9mWldpsjJtKt5xz4Cqg9XowwSYHMsxBnKqzHoTCo54
	 1i4N79WECAL4RKxapciQ4et9xQEMCSPjFQsZUE2ZVEsmYmQp11hYFICYSwO0orllEjFnI
	 HJt5pO4SJ1VheB5LSLdX5xh3crSxeyCRW9LlyrkBlGTKQJJ11zqkEQ2CN7tpShlGgJg+j
	 zxpffTOLPgtKF3fFtSzSJ3QoSLcKWox6LrIhK3d5PGOhESM+g9deU1FIL+ankAhUAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=Xo7wltGOdjUGyIbMmrRG8qM4tlkrahpTDEGKpDfvsRo=;
	b=y3uGK7KYkyitR73wkPVcLMLt2XZfWYKEuOWqvA3ugFXfqUFHX7OYlJ7gN+FeaxhlUfNq
	 LN7WctC+Ed0PCeYN0CzvknX4ofKNqhWxAVyr9Et+NXTuEHa0r6I4IdzEutR7u6MzZDrhT
	 ydTUoQAsL0wdFwcCF9O2D3PV06EVOkl0BVBedqnfHem6F48PTc12+zGcCvIQUyQLD9eZK
	 bKcQIpMfX6PoSs6KQ+8Dfzq7vDNNwFhp8A97ZnL6Qk2PZC5Cetw9YwNTVoJKCRACGCLbl
	 GMmsBAx4j3+ytFcNCtB4dK7CxgJeL+nv8ozG0wYWMP7HNtmkeKBTub+f4oZCERA059Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="gGvu4/CE";
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C66606A334
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C66606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=gGvu4/CE
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57e45405af6so854286b6e.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433145; x=1798037945; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xo7wltGOdjUGyIbMmrRG8qM4tlkrahpTDEGKpDfvsRo=;
        b=gGvu4/CEb2ybXc389wqIuuEEXBqfFVUMxTw35+KtfIMMIuEBcBJx8LvHfNuu0BEdsc
         7HgzPIQopHPgF9WNLnf9puiX3ByiVFQVpAmmS0sgCoMmIIugOhgCZbL/pytf2PWEUUS0
         oW4Rr6AIICyhyTpk/PMK71jzuXLY9UexMtpd9igGPl6cOP8i5S2FFFigrIZs6vXENNrI
         656PR7zhonXYKPdHcCqzt/T1W3lHR+TgYM+lxuyjx7B/Irw0w/YdzWThP3EyWa6nRNB8
         ojQCye0NOp8iUa9KlKl96V7lsgABtvNj5awFcc93P79p2W1WN7Sgskw80lQp6lu/cpQy
         abcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433145; x=1798037945;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xo7wltGOdjUGyIbMmrRG8qM4tlkrahpTDEGKpDfvsRo=;
        b=g0MW4xRb4oOE4WEkf88islNG+kkQGk8tCUZRntOtxYwf7RM0LqrIgCk5hZeVefQfsU
         lKL5zV2DXLEeWLFbH2f3IMO5edE7apkWdFQporY6AkFucCl/9uWGvD39OfFFdULUtTrQ
         QoVLN+TnQKFu6hK4+fG+/dvL+io2PBzOcEg761hj+GYFxw1YW7PBqTuevKAK4OYIjAGH
         TeOTA4sTYKl9bdqNdJTafeEUUWDtbrBplRILiFSxVHcboV9d2IZNVGVTvP84LFJQXzER
         fvUZ4TgVy9abtwcc0acxK+tuFc3XMWmsbROIbi7VcfLYFZdzzDyLedrhUYPogmDwGx/h
         8BgA==
X-Gm-Message-State: AB4q+uFftXv27OS+1YWh/JFYK1uKTPlNx36Of5IMPzw/nMNtHtS3dTSN
	srH+RLEnbuI66H/mBaU08rZ0cUf2nq88Z1M41hO+4xQtNqDR8f74gAOKtUHiylrbsCfo5Y0SNaa
	L5uAh
X-Gm-Gg: AZFdTZcZUuRdcrMMeeLaC5t6r4UT00DS0WCyWY7e4BQM3MTWKCM7w9vQ3Gvu0oVA5ll
	Xk1UjW2gNoAF7E+RyZS0jN/oq8eNFPpHxInYaODF5XCIQtgJDbxcw7PMRqzVQCvQSv1bN+ABeyA
	rH7yGafZ/WrgxVz0onhjRwuuLTnRJ9GXM/SbK32H5xBBHL5P5cMNX0zFeq1XS4uP8ayo3bwAZdr
	Z3Qi4P5YlHF3CyydlDpTBujFhTvQDJYjUiyH83Bs4NyAgpvIq6zlyh7aGXqavPy345EVLUhZWgL
	V780wl9lgOwBegmdfYZ99RlUx3Z5ueGQFHNbmjT9vW04XlV0Cerpm21LXhm7yrGVw1ymvHGA8zN
	oFQvsMJsa58wGw57bWzqZCcEDld1rIJpW/wpep4yIhK1/dwYzEcMUuqW0SK0i5roPR6vBeboq5c
	m17Ou54JG5StthQ7iOzbo/E9KJP3oWOkzz6ukobcZH7i9+3Nxbafe88HXKzTGSy+ivW0NvGj0Kn
	JMNtAhcoDkEHR4GyTC2UKE6jC5vOAoojbOH6PHAEzCXyoWREBKACx+cLnA9tPRjVtGiIAGbg+/+
	AdfrEB0fJu5w+Xq/YmwIknwl0sqfOYB8YVvch3KqW9E=
X-Received: by 2002:a05:6808:199b:b0:57e:911b:93eb with SMTP id 5614622812f47-581e55fa446mr2883996b6e.11.1797433145373;
        Wed, 16 Dec 2026 06:59:05 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb50e71esm4826487fac.7.2026.12.16.06.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:04 -0800 (PST)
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
Subject: [REGRESSION] stable-rc/linux-6.12.y: (build)use of undeclared
 identifier
 'SG_MITER_LOCAL' in drivers/mmc/host/s...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:04 -0000
Message-ID: <179743314344.312299.1419872031098966005@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.12.y:

---
use of undeclared identifier 'SG_MITER_LOCAL' in drivers/mmc/host/sh_mmcif.o (drivers/mmc/host/sh_mmcif.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:610:10: error: use of undeclared identifier 'SG_MITER_LOCAL'
  610 |                        SG_MITER_LOCAL | SG_MITER_TO_SG);
      |                        ^~~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:665:10: error: use of undeclared identifier 'SG_MITER_LOCAL'
  665 |                        SG_MITER_LOCAL | SG_MITER_TO_SG);
      |                        ^~~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:712:10: error: use of undeclared identifier 'SG_MITER_LOCAL'
  712 |                        SG_MITER_LOCAL | SG_MITER_FROM_SG);
      |                        ^~~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:767:10: error: use of undeclared identifier 'SG_MITER_LOCAL'
  767 |                        SG_MITER_LOCAL | SG_MITER_FROM_SG);
      |                        ^~~~~~~~~~~~~~
4 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:3a3f29b86847192ec89d6b2dc0f48a8fad0d0d61
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  89c943dd706ca35092ce4a270915c6f9da74d7bb

# Builds where the incident occurred:

## multi_v7_defconfig on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22998f1849c4b872307c8f

#kernelci issue maestro:3a3f29b86847192ec89d6b2dc0f48a8fad0d0d61

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
