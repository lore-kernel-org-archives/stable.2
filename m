Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001869;
	b=Z0vXPNkp1mvuJuU//ew+BGLDEYNVC+xufhY76QstHErbH/cvaetxWewm9DD/vHADC8Lu
	 r+48wsBbd59Dx2b+U3kJJpMj+PKeuaYwOX9RNjJ/Be8wn7foC6TNnokqbxMoO2UkpoUpU
	 hDyZrzO4U9CtLKkFlnnVPxaz/ppip+uh3Xx6+lDIFsVAosYL/4k1ZV1TYzPi1gfWvVr5B
	 Xq43Ae1Qt8Rn9NUx/Rycrw9TRgDiafLFVh2DmILbzto8itw8ieB696gZwOcUS/NtTfs36
	 e/QYa0H6I+ZtTrcmJlTP6NIg7KmWe3NUC38W/Rl59uJcn6D/Gd8Bb/woBxIPw5ImIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001869;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8F2+gLe9zy+QebINUwuQy//TQFPJqYp3vnd5V6eJFGY=;
	b=LSdg6NJZC5GJF//Ptrss+KZkLRRxFVCQkNAd14ccNHmJ4+Vah8ULanU+if1PRyNGg21D
	 eB+R8KYxzfsaVPJMe9Nevx+3KowSYlBpMLs4853ZWhRdaZAT930bckjMi+/ll3LXg25SE
	 e4ottpBIQ/DyLTazPTKx8i02EUiQYg8AYIZalSduOe2OvSes9ilIWdHiGXmY9XZSbq+rH
	 fZLWVCHpv1VrKgllxmtqyJJmGPl++jeh2Lb6Dd2PYzO8uOj2ptNjqbizaLcURgchFfijZ
	 ovdWMZwbWu+4k9e3eiVgMD/kQ2bMLKoYG8Zv6GtnevtzG05jTq7RJy2vCSzyUlepgXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=luWGets4;
	arc=none smtp.remote-ip=91.218.175.217
Received: from mta0.migadu.com (out-217.mta0.migadu.com [91.218.175.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D74606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=luWGets4
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8F2+gLe9zy+QebINUwuQy//TQFPJqYp3vnd5V6eJFGY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797001864; v=1; x=1797606664;
 b=luWGets4HEToMRO/VzL2J06za6ti8zARso6UhOQnTqXJVUbQHoOfdbNLlgv2Af9wYnre8IAq
 m+FLiavT08cVRYu5ZI9FXrUDK55Uq2Q2Gk9pW9nkCl6WnpqiV2k4ME7wWqrP6/jRsE1qsdgX4et
 ZTCn9K+rJEO1I+irFSssZRco=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5061be68a8a5890a;
	Fri, 11 Dec 2026 15:11:04 +0000
X-Mizu-Trace-ID: 5061be68a8a5890a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10781e87.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:11:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFh9DM3zbe02i3xzp04S7TBzimCWoBgocpoJf4MrORxNFnvtbUi1DJyqh+C0rLbXnQer1iCmAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMTClqzBkJDZa8DqTXsF4KxmnhWN+KIuRh4zYd6jdEzhEVYTHR
	FjxVCvrSBsFmlPHPqhCQzIuRNyODP+lV1PIh5WRWJhrN/5zXkfFrevVD/APKPyrI6IcnJVj+bcV
	d7DtX4v5urqFvh0Gztdfu8ULiBvHDEr8p7xRXLQE7
X-Received: by 2002:a05:6512:2313:b0:5c0:7c6e:4559 with SMTP id
 2adb3069b0e04-5c50dbc1e74mr48601e87.9.1797001859440; Fri, 11 Dec 2026
 07:10:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 11 Dec 2026 15:10:23 +0000
X-Gmail-Original-Message-ID: <CA+EHjTycw=0y6vkOCpDVJe94DgH866MBBp13TmHcFn=VzDoKfA@mail.gmail.com>
X-Gm-Features: Aa3M54rysfK5cTNT3aUslPSMGGWtO9F5ds5IxqJ7c17kq1NUFfFLgCey4p2-YnQ
Message-ID: <CA+EHjTycw=0y6vkOCpDVJe94DgH866MBBp13TmHcFn=VzDoKfA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] KVM: arm64: Require RAS support and fix guest
 RAS/MTE state
To: sesame_h@qq.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Cornelia Huck <cohuck@redhat.com>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, stable@vger.kernel.org, 
	Minhang Zhang <zhangminhang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

Hi Minhang,

On Fri, 11 Dec 2026 at 06:32, Minhang Zhang via B4 Relay
<devnull+sesame_h.qq.com@kernel.org> wrote:
>
> This revision retains Marc Zyngier's Kconfig replacement for the two
> RAS patches from v3, and adds a separate guest-only VDISR_EL2 discard
> fix. Marc's authorship and original commit message are preserved in
> patch 1.
>
> Patch 2 discards deferred error state when FEAT_RAS is hidden from the
> VM: it skips saving VDISR_EL2 on exit and explicitly writes zero on the
> next entry. The condition is limited to guest contexts because nVHE
> uses the same helpers for the host. The userspace register interface
> and vSError injection are unchanged.
>
> Patch 3 is the existing MTE_frac fix, unchanged, with Fuad Tabba's
> Reviewed-by retained. The three patches address separate changes.

Tested on QEMU VHE, nVHE and pKVM, with a test that reads DISR_EL1
back after an exit, on FVP with MTE but without asynchronous tag
faults, by restoring ID_AA64PFR1_EL1 on a VM without MTE , and by
disabling ARM64_RAS_EXTN in a config with KVM enabled.

For the series:
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
