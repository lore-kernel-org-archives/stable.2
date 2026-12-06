Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568137;
	b=vYn/GaTksVrs9Gu872eHMxBMgGbFyPnyfeaAxTVG35GqBqmhfgYtK4yMH3rNiQ4nye6u
	 lTxTXYKujJWdiFCWjacUgfWGV46HG//hpKZ825WVIoG3GYXEuMpG4oXeDdz8qfSq2RUEQ
	 wefKXlBfXP+9jO0CRJmD7F4fYvtTxc7XWHXzr6P7cUjAOfH2j8pTqqNSZVbhz6TRI1C4a
	 Y4H2UorPAg/vqVi4etHSgbPmhCUfIRBgP9AejROeHfjtLz+pR06FG2ewQmHt83odGNQtR
	 bOmlmJlHYO0zBiSKEAVsoNZlJMLhETygxqhyqBdxmRLhTTxNy5omn5m7zGxuLqLu76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568137;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=jSnd4SKjfpiAufpNi2F9PswTY068UpBY1DA8Fs0AZuw=;
	b=kpGiL717GP3gSklviRSevWE5ND/wG1CQr4jToC8QJK7sYYLfp+lbwR/QmdtEfFmy+3oH
	 bfF7IJF4xaNQlOfli+P3c4qX4D3ZqyvLg1PtXK3BaMB4ffrWJ1+iKXJrPCaYORqw2bQXq
	 yy2wOdnfgei3g0VvIh4KGLHaIYO9VrsbbDwkIvwwxm7vhuGD8kcW/pQ14wSF8UMXfDd/i
	 XQEbedr4PVukj6fM8qM4/Sbdzxb+tGroBmcL2eYxtk3GEjkD7xEWja8D4D6QIV/Q0kx6W
	 MY7BxH26iopaHV8FVo0qKmH4oIqVZFg89p6rteRZ5f1u5gJO8qjySpUjT5qWbsSeBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SQ+hlZ6C;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858F3606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 14:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SQ+hlZ6C
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jSnd4SKjfpiAufpNi2F9PswTY068UpBY1DA8Fs0AZuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796568134; v=1; x=1797172934;
 b=SQ+hlZ6CmohGsJtUdiaxkyato/Kwhy3tKWqpKLBLcjA3rBZoX3/z3wRB4ibt3Tfxj34wBndS
 ljZ7BWmXNwGW3PB9KDEtFOeteZZ5REDL8Fr/WQOoV9LowjxdhNqVO3p+QJK7+saJm9x9pMf+9M5
 8yNMRSbSi98f3cS3wnnxLEQI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fcd14aa57465c50;
	Sun, 06 Dec 2026 14:42:14 +0000
X-Mizu-Trace-ID: 4fcd14aa57465c50
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7613e87.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 06:42:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGz4rl+OO0rkHJG8vAQ0+Jehz6lj6640+UnRwquRgEAC+/9UYktGgJFQ2gSbN9fUBVZpBbKqXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uELR7M/B9op3zfcEJT87s1qaoKHtNsMZ5Fojd0sLrke9Ch9Zoko
	aCXh2rHhqz0AiMDV0QP5b6o/hl51UDoEAOUKyCSSOWU2dfeV4kZMTBdrjsfSRbsNVXes70zZUIk
	WxdZrQ8EKxQvF0romKOpjaMMLJkYNM1eG+32EPTFu
X-Received: by 2002:a05:6512:15a2:b0:5c3:9e8a:9619 with SMTP id
 2adb3069b0e04-5c39e8a9918mr4489e87.33.1796568131038; Sun, 06 Dec 2026
 06:42:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204091225.775137-1-sesame_h@qq.com> <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
In-Reply-To: <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Sun, 6 Dec 2026 14:41:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
X-Gm-Features: Aa3M54qVv2_ww_UW3VkmlDf3fq40yZSaUk94TdV3EjMyRenu7exDcO1CobNwEDc
Message-ID: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: Trap RAS error records whenever the host
 has RAS
To: Minhang Zhang <sesame_h@qq.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Cornelia Huck <cohuck@redhat.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Dongjiu Geng <gengdongjiu@huawei.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Minhang,

On Fri, 04 Dec 2026 09:12:24 +0000, Minhang Zhang <sesame_h@qq.com> wrote:
[...]
> That capability is only registered when CONFIG_ARM64_RAS_EXTN is enabled.
> On a RAS-capable host built without this option, accesses can reach the
> physical error record registers instead of KVM's emulation.

Can you please fix the VDISR_EL2 save and restore as well, in a separate
patch? It's also keyed on ARM64_HAS_RAS_EXTN. With HCR_EL2.AMO set,
guest accesses to DISR_EL1 are redirected to VDISR_EL2, so a vCPU can
read what a vCPU of another VM wrote.

Cheers,
/fuad
