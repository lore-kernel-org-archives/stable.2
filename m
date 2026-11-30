Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022519;
	b=GPrzXxMTXzYszBxHWAbnjnmao40sk2G8Zt4lh0P4+cwmWtDwqBof8Du7juJE3iN5UPC5
	 DDVLGC5nVRJLG/1nWQfS88ty1Z5lBHc4AyBpuiCyPs2RZkPkJrw3QETGBj5oSc8o2ef8B
	 4uF2umiXIXANzwbEXZmJwxdm8BqLOYx/52u1hCMqOHqxMWZ/4kiXGtbdVayQDeV72Qqc7
	 ommAWP0QwgQjZ00akcGuWc84Yj7RRkPbFNhS2oD+hTXuniFbCI9ae6C37d/mMcLHvURMt
	 hxpKEXY3JUOAU9uDBHNDGIfDxCuGD8t7MeZcktyLSiFGYiaZvZPeufhVdYJeqiIi1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022519;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=hItllrAXQEE0X+jJE63Rz98v5ZZXQ69yj58rtm1RYIs=;
	b=LgzuMnm+GhcGINrAIh3/l4Bhw7BvBIZoBaD5/tY7CR57YwqAerjjBSDfknYNj9nxRj0q
	 pFwG6YBPjzM2WK3eyYnmVcfsBOp3RR7hKg2Y+H7X5bE9YIpt21NO0w0mbk3CjLvsSUCBm
	 HcuSXCSxV8gMbEXKoZRIshe1L2Vj9psP+BcelckiHKR7O8gonMVBJLzfBGAJuKwKEqcD5
	 U0vbzzjwuIjmrsviqienB9m+ZlMS+B/eZ6FoIuo0y+wr4eI9nZbVTYluuHs5ZXNwR8I/C
	 4SvuuaFq9D6cxcN6pjs/PSRnAH1jsgklaa4QP4CXfAujJV2/0ua6OilCOhNRLzv19Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wV3y2Eqp;
	arc=none smtp.remote-ip=95.215.58.73
Received: from mta1.migadu.com (out-73.mta1.migadu.com [95.215.58.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD4A606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD4A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wV3y2Eqp
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xdKyZ9pYV782iiPfY71WYhGPcS5GVLkxhCWBAt6r3aI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796022516; v=1; x=1796627316;
 b=wV3y2EqpL3eP0tEOp7JG/Q0ayLuLxYsclqD9TD+V4i5zSHREQjfxkNZgh1ASLgbUya/uSoq4
 mkb+oI3AqKW1HhI2KqrJiUeWeeM0Bw2xrY6IpYLPODFg3We5jUClSOFgWnxt49eX111xu/8LNix
 aANXkXAGSae+LUbV41DZA05c=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ba005225658391d3;
	Mon, 30 Nov 2026 07:08:35 +0000
X-Mizu-Trace-ID: ba005225658391d3
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7435e87.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 23:08:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwRWThJbA18Ed4ZYQ/bH1yj3bLmjG15DucLjOMAYKVsKeECvSkbQ6MsGaImsHqmSghO/1Ah78=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xTw0T8/KD3gIQBqDisgJmmj7FEJ93ZbozixQMrRwCNJGo1oR1
	ymHxAesvdqci1E5oBzRCT817ur2S4aQEPSyAcZA9xH8vLmuyFipfKptoWac0oiVmt0TxohXrzcl
	4NcCLP9O2vha7Rzc9WN7soR2G00rAvCbSsYYxIsDf
X-Received: by 2002:a05:6512:1193:b0:5bf:c3e1:532b with SMTP id
 2adb3069b0e04-5c21a1cf468mr954597e87.5.1796022512922; Sun, 29 Nov 2026
 23:08:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
In-Reply-To: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 07:07:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzx_3Mn3KFpfcQp+qW5D3JbO=wYBFEQYuVMs=m_Ycamvw@mail.gmail.com>
X-Gm-Features: Aa3M54ryx91WOXquUeKLGvZKV0g9NYUQ3ImgT8IQK3MXcM8rhJyzxnO3_y6OtlE
Message-ID: <CA+EHjTzx_3Mn3KFpfcQp+qW5D3JbO=wYBFEQYuVMs=m_Ycamvw@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
To: Mark Brown <broonie@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 21:38, Mark Brown <broonie@kernel.org> wrote:
>
> A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
> local emulation.  The descriptor for it uses access_vm_reg(), which
> is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
> for a read.
>
> Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
> a straightforward read path.  For the write path this drops the use of
> kvm_toggle_cache() which checks if cache flushes or disabling of
> HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
> so a write to it cannot trigger a flush.  If the caches were already on
> we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
> present on systems with FEAT_S2FWB this should not occur, but in any
> case it would be a performance rather than correctness issue.
>
> Fixes: 81fbef164766 ("KVM: arm64: Wire up SCTLR2_ELx sysreg descriptors")
> Signed-off-by: Mark Brown <broonie@kernel.org>
> Cc: stable@vger.kernel.org


Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
