Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664114;
	b=CW4rXGete+wHbGRUsrkcep0fCTEDBm9fNAol/FDHkv85dnT8nX1bxpDNuiWieKD0hY0D
	 y5EgTFx+3LyfjMol4Cz9nAJsLGDC6RGaT/5fpCQ4FIC+qogHzdRAPWSp9UT15F3RpXoSi
	 SJeBemoa0yhr5M0QWqR7oSQoHYcnCTFyvFrmwhjax/NaUJ4SQnjWtOLb3Pl5pr56ezCuQ
	 1QfLrrDOSmXnwdmm/D91RYx64+OokI1Bv/CmJm33eLyfPvTdH7RLdsL7GMcISyB4ocVHt
	 NX3cNBkAed43gK9ik26LAPzD3+pgxV8EZicYW3NCyEcuXLAfD618gwjI4AHmeLf/82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
	b=YWay8nR5+bUTUQXbCpARYATqjf3EJiVUop8nkYdnvjFhFYn+tMfH73l+fczv3JTNjKlq
	 CD6g8eCaBUkhjJT0up4ZAi+cYTjoDZuATjdB50l5q3fdq9oCb03K8oQcjYylbxJrz+LHC
	 Ym94avqMg74uecr96woo7JEFLGErMfGjzO3gZsZA0k8j+i/sjNgjB9JA1w2zt5FyXX0oF
	 D88JIteUa2qm+Mb/WqsbPadAkV5Wlkkjh1wdfpOiYLxr50YSIJ7RcazDCxpeyqHVorqM2
	 vjavVCITTD9wDVPVCzpXzEzVa7rVXLWYjZt6eV2w2/iz58UWzpWbC4sO8thl4Vscx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPWVGWOQ;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89470606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89470606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPWVGWOQ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59fa9b695aso1088117166b.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664113; x=1799268913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
        b=VPWVGWOQR87Yjs+ZqFx2xKVue1xdKyM7Amyfgh+k3KrCKuSg/PWA1hvGTdD7/ASxEA
         nFV38B9gbpM3aVtoumZwFK9UyYxZlcQqXZ0uJpRegZY8daZ26UN3UjOz12pLs55DMAxe
         KNN1E5+UW8Xf4dQDVjHXoHRluWNxwOpbxTJtPlPVHrO34bc+9+FzX+53dOpFnf2Mo8Nc
         I6VPZYPxgzPrQYxcTCcDxYMJt3NXQkK6syVNDUGxSth/9z/v6dFB6xrbELGkhFgL7TgM
         QOIeaEENPzaRu0Olw6TilZykr2WMmOA9jIs+JwNX2bfLEfE5tZ+wvj9U628WC4Kv9//l
         LpEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664113; x=1799268913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
        b=h8MNFaxgpy3PiaX4nNa9rAXGZS5iBpaKn4zwVtFMMg8bQ4HNDvNTPglZWBptkYIP/S
         XcQg7Oztd/BS6cLO1CCACKEwmZOllXu/ESDPjgmUIaCCm07MDwGUg/kLBkzlqSdldc/Y
         XcfEPCsu6hyshjXOa/nGx0fy4ivzrsUegYgkMMT1YKKYI0osfakv29sakgw18pdwu9cF
         6tzFFHQMVJ6i5/Bow+mq0hMdMdbZQXVJQ8/B8U/jrK+sVoc9hDFGVF7dA/zVXYewpZwC
         Dij8y7utyv/7l0igpbbRNH4k2El/9MZcBmj1f52NWWBpg/5HrcJSRewLW26ARKGiHI64
         TI2g==
X-Forwarded-Encrypted: i=1; AL+hErEC2Zo8t9EAI7QQvTHUpVmKVUCE1cuTH+pW83dtcnUzrPGBdqZISQna64YA6rGF20k2HKICvDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uECiHp6Q5w/e7IMWIXJbFd6N3ObR/EGLmqbC7WBInnHsTVwWYJi
	B5nLGkOd8BKQWQl4KSHdjJsDomWvckcuWrd8bFNN+PMS5TnDJe0k7bLB
X-Gm-Gg: AZFdTZcnADbptN21J+OFg81c5wSWc1ivP71oUE7FJWjEvjC+UtEhsLuLYoz12cUjL0y
	fasos1+u2jzesF6KCDIJ2AI+pfq+Hjc/xV+tQjZi+4RfLEjRAhAXyyI/uqvI3xbdF3Zb3L8v4v+
	oJQ02DJABjyI8bwYsUIwJ3s9nGLNMGAwM7nHyYXNYyiRJCts1S8QUdhrZqCaMZ4egoKQtgps0Xd
	zzznNTSWy+N0iLGke79gYlYDQmvNklQCL5ImgNmAQCY6uh8Ph9jW6gOJSFrmSi5ATKNtOlCHEc1
	KsAfxQyUyzc+Gag5bUQPplnaZ+I48/K2ajD3ytZxUV8pn1BtJ00zkqKpSssFMpuHhmgN4a/0ynq
	L1eHROLZg/bYYCi5FK8nYRwh/CAvlNKFqFXn3fU2Ex0Sy/0iymMkhcYb+k0nGwBRwt4A5TI7Tqd
	s7x9OZhkXM/jWBVvfkBntwUZ2fL06iuwwbCu2DSNf3N6iXcYuPQ3LOB6B4EHNYTIV4AwbnDAlz9
	sFcTADM+FtMiudOvFfITO1+g82FGk2dDRZxkJ1LN2pRFP9DOMYP+c+NZSN6vv2Sn1k+9vgG5rat
	LUyKZHn1yeFY6aiGIUISlktLFQCX49Q3gHEnY64xzJDPfgbKEBTtq/W5sU3ygHEXBfcdQ3cj
X-Received: by 2002:a17:907:d40e:b0:c51:f967:649c with SMTP id a640c23a62f3a-c59ea7be693mr1581809266b.8.1798664112646;
        Wed, 30 Dec 2026 12:55:12 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm1029712666b.3.2026.12.30.12.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:55:11 -0800 (PST)
Date: Wed, 30 Dec 2026 21:55:10 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: andersson@kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the
 OOB QUP clocks
Message-ID: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229225524.52753-1-burke.cates@gmail.com>

On Tue, Dec 29, 2026 at 17:55:24 -0500, Burke Cates wrote:
> TrustZone needs GCC_QUPV3_OOB_M_AHB_CLK and GCC_QUPV3_OOB_S0_CLK to write
> non-volatile EFI variables. The firmware leaves both running, but nothing
> in the device tree uses them, so clk_disable_unused() gates them during
> boot. After that, every non-volatile SetVariable call through uefisecapp
> stalls for about 3.4 seconds and fails with EFI_DEVICE_ERROR, which
> efivarfs reports as -EIO.
> 
> List the two clocks in protected-clocks, so that Linux doesn't register
> them and leaves them running. Writes then take about 0.6 seconds and the
> variables persist across a reboot.
> 
> The firmware TPM needs the same two clocks.
> 
> Fixes: e8fbbca94db7 ("arm64: dts: qcom: glymur: Add Asus Zenbook A16 (UX3607OA)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---
>
> Notes:
>     Tested on the A16 (BIOS 314) on mainline a79543c10b20 with no patches
>     except this one. Same kernel image, with and without the property:
>      - without (1 boot): 3 of 3 non-volatile writes fail with -EIO after 3.4 s
>      - with (2 boots): 6 of 6 writes work and read back, in about 0.6 s
>     
>     Tested earlier on 7.4-rc3 with out-of-tree Glymur patches and BIOS 312:
>     the same result, and a variable was read back after a reboot. With an
>     out-of-tree TPM driver, the firmware TPM's first command fails and the TPM
>     stays in failure mode in 5 of 5 boots without the two clocks.
>     
>     Another A16 owner reports the same EFI write failure, fixed by TPM patches
>     that include this change:
>     https://github.com/FixItFoundry/zenbook-a16-linux/pull/45
>     
>     I don't know what TrustZone has on this serial engine. The other Glymur
>     boards reserve the same "OOB UART" pins, so they may need this too, but I
>     can only test the A16. Would you rather have it in glymur.dtsi?
[...]

At the very least Asus' Zenbook A14 (ux3407na) needs the same change
as well.

I applied the same change to ux3407na's dts file.

Before: efibootmgr errors out with input/output error when trying
to change the boot order or when adding a new boot entry

After: efibootmgr could change the boot order and it sticks across
boots.

Regards,
Troels
