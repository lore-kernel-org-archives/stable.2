Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366068;
	b=awpsjiqUPTwtNe5x69eLYAYEPBeRpWFYd/p+u5QY6yMkOeozju4viIBGBT6Pec2SvWLh
	 moob5CRiq0O0I6pAvOrfnpVfPmv9byQidM40C7nlIR50W8cRCfYzqwEBIkSAWo5qDbMml
	 q1BG93tJJhRyOqIq3r4qtHowhATm6aGz/Xx/Xg3ue+lZHHPjxbSD38HW70PFMNRp8NQ1p
	 mbvbb2WDDiUUSLZOdKFPLjqDaIWcj1gI1L2EN/JHgiaUtPpnB7SgeUqbBqBD/Oe5X3ttm
	 S7wVWKrR2P6bUNBUrpDFW5jn7u+nT30Aj0Gv98NHCdLJCMzQEIC58APBfH+lWtIVxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uWmxVJMYLNoeyR3bSKyfHkFdASge/gEFM69ZhGFEWLI=;
	b=DXIJWnvulGTqb801s6hK2bMeLpFt5awxc/NBHrtJY3kkrvk11wyR3pDIfh5vdu3qV8LH
	 l2Lhv9fUSElO9xl2NU31K2bl8s8XvrSYZc6i8zIr4g1CBMxQrv903Zn+fuM7zynq47WE7
	 +BtCQjYyTaFSKSWNZIlG+luS0OEwQ5TQpn293kghbdPyIY4KSOGAKDpDHF01CN5ZXzKiW
	 c+GJWave2NuLD0UY2AyqpLd6FsOVbr+LPbIoJVn+TRSikuDMRdQJ7ePYywL2lcqLxYR+V
	 fIiizu8DJrvIAzUXFzy/bkY3//yZJ3MFH211P80u4UtR+dRmoh2+CvrhBPPpPZsWGgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwmURSG0;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97B3606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwmURSG0
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-475920b9ca2so418830fac.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366067; x=1797970867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uWmxVJMYLNoeyR3bSKyfHkFdASge/gEFM69ZhGFEWLI=;
        b=QwmURSG0Z7Qw/0snAiltIX9UlNbVpVKAdkVKLRcB6YkSIiLnXCjV+Z7mu2/hIODDqi
         Gi/1ptZ0nkvVBpdj/UHoPszA71BV4zqw3q0aXe55Ted7fU2qkr/L1RekwCRgPRa3USJ0
         dhVW/QRkCW8MM5/3dqhh6LyQgCF6DzwKUFls43ZFixDMCFtlS896U8/nQQOJ5A5m6QNX
         uB3VYVL0pN1b4HMy8dbxa/R9Fi4lecY3OD4bfqD966BC5ZTKlzRzVhm/mJW7g9VMponR
         vRQ/NHcAD10MiJb22WPFPPfAUmy78uEIyHFmyprnaURoONOuw41pIi9RQL71T7U0S7Gm
         Azeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366067; x=1797970867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uWmxVJMYLNoeyR3bSKyfHkFdASge/gEFM69ZhGFEWLI=;
        b=a4ohX01DrE/uZT6x91c1s3oEuKfFlaI0Pj/prjTAR2vJB8JBn9RAEOlPgKZ0AVA1/k
         aYtC05B+wWdZtd54Yf7MsRVWPF5lXgFOItoo5sjX7kgv5SoMMm24+9v+hyjH3n6rAN4k
         3EiebXJDQrvk5AV1DB7BI1QTfPs7ZVvR+kArDowa3DlTtrcQUJes0Tv4IBi4knDcBTIm
         mLSW8BiVceYlqoasO7/BbQkYbZuWrRwM/WaCxHe3FV3Zh6g2MR0NYDT8uqsz+M2lYu8S
         bXInVwjCVjh9/Bi8dZWipSERkRzMoXR7uaZLUZpC14Ilz7l4zztqeyfQlxKUENkutlwl
         tLzQ==
X-Gm-Message-State: AB4q+uGURbQnKPqms2ppQYOQ2ygwAvZRO94Hh0r9rPmpbhPtZSXQjoOv
	nDKyM+nXhP/+a8C0ShDN4iRI6iWes89IJth4GvqvrHJbe59Bs3d8OZGm
X-Gm-Gg: AZFdTZcojKkNVyhQ+Nm0gnn2MnQ9/s0/RvQ5XLcjeR2GY64y7TIwBcnWlm4VGjWJ4Ut
	CXr/YP3rHCCEXLr86f1Pc0RJutfxrkM3mpP/tvrPbuRejzf9wbGPoflQYtYrYRWsss/5Nc7wlot
	cb0TvYouIAjNqOeWa2CGv6g6Xdh4WzL984O5cZCDTByLYRMEtX4eQ0w++1Vds4RgSDphPwDom0a
	AqgNgsVZ0J7JoDL4YdS59wIDThVzLs61xb30444c2fY9kUlWFPokTTXZIUFRNediX3oqFaR7y2M
	3QM68myhBp5M/dFtIa3g21TR+ryCfW3JnDdEP1kHQ8wQRK7WbxHr39n1q/pFRv7cnkVjnVkZ+iq
	tnL7f0qcDdmkmH7ZANOvbojxqR/LagO0oLuwPWaWTyxp6603by3F+4Te+Hq0/e1JiEJM1IL7drC
	jVkYV4g4ZmDELw8RBPoJzh2xgTHuDbpQs+hpWYWcb6Q+0HV3PjGhO2MUhwzuVTERp69FC/W0Ooj
	UXZapeUgcZbb34atPuFJMe+fTKidrmPIIiYN5SbMK/Jo58ZCj63AZbhmUDK1V+gzLI/5AYspW1s
	f8a6/T2KIbH41UiadHvXXeAqUWxNeyKOoJ9u4gR4d6Zxw24c4uuqCmxlf7rRV2FwIBmyfj5xq2l
	z7Y0=
X-Received: by 2002:a05:687c:4291:10b0:448:908d:27e0 with SMTP id 586e51a60fabf-5090c5f6244mr230057fac.4.1797366066632;
        Tue, 15 Dec 2026 12:21:06 -0800 (PST)
Received: from [192.168.1.149] (174-20-121-108.mpls.qwest.net. [174.20.121.108])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm2381637fac.5.2026.12.15.12.21.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:21:06 -0800 (PST)
Message-ID: <11a4bfa8-5895-42f4-9a20-1e408d6cc0bc@gmail.com>
Date: Tue, 15 Dec 2026 14:21:04 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, =?UTF-8?Q?Mateusz_Jo=C5=84czyk?=
 <mat.jonczyk@o2.pl>, "Barry K. Nathan" <barryn@pobox.com>,
 Holger Raschke <hraschke@freenet.de>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Language: es-ES
From: Tim Schoenheider <timrs2998@gmail.com>
In-Reply-To: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

v2 also fixes the warning on a Google Pixelbook Go (Amber Lake-Y,
8086:591c) with MrChromebox coreboot 2609.3, the machine the commit in
Fixes: was written for [1].

On stable 7.3.8 (Fedora 7.3.8-300.fc45) the WARN fires on every S3
resume here, 9 of 9 today. With i915.ko rebuilt from the same source
plus this patch and loaded in place of the distro module: 6 resumes,
no WARN, one "DPLL0 override bit not set" debug line per resume, no
i915 errors in the log. Back on the unpatched module the WARN returns.

So it is not only vendor firmware that resumes without the override
bit; coreboot does too.

The module build and the suspend loop were scripted with an AI coding
assistant (Claude Code).

[1] https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16595

Tested-by: Tim Helgeson <timrs2998@gmail.com>
