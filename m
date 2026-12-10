Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928042;
	b=DFwWeKypUFMQYi8jFH0NwQu8sdJoECvScJ+DMxzgDSaJOHgz2KXkFxa/rsMKTMMS7/3w
	 tkGtYxCb5kvx7xtHmQ2qCz92AILcRM4aQwbSISqltjRY+0cFoMyeE4ixT9rzkD0Z0MDam
	 z/NZb7o2tRLg9oFGi8rqubntrehnNEPhox2B8h15K37IYXOM9r1lcc4z2yr1awjHdKbNU
	 t7NtlA4KIMwuo0zWI0FknVU6QIkDcGPNTRqxvkIDEMeDAeKHcbfTeQr08/iVZ672iAeC5
	 nhdFhBOEhxDkBN1eJl74uxHBC6PVznds5FGtkwu/NSkUqtJljXUlCXgrtD2MwWaH9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XTLuxdWOGFX08qLMJzTQ8znON+6mZi5uP34+ut6OHsY=;
	b=Z+wo8KtAuA2gC2xWr8tdhfjI/a5d62FklbLIoLomCbmCJvjb+PEACKt/AUgAOvVEpdB1
	 UtxE+VAlz2caR/aM8s1+pSmM+DC0+9XJuDL7vawf3zhyn+mFA+7BlyF5LPKdov6aPHzzN
	 UzQmX5BUF9GUDIciwD67XsF36GIor14nINCVe6NYmCsDT3DZYMjzHhaon0M0fdlT84PAU
	 NrRRrxUS/8LT4ZNKGzKvSEkakdoVWgHMgVVYa75OAbxRfC8uQEQhVw1lT6zbuVHQujd+0
	 h7LfatYXTqUrCnK8TGpEtq4tk476vYEFPFN0zYKWBjUBKhpSBURVDmpNY01DmVC/gPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MilV1krO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB032606A32F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MilV1krO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F8E1F00A07;
	Thu, 10 Dec 2026 18:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928042;
	bh=XTLuxdWOGFX08qLMJzTQ8znON+6mZi5uP34+ut6OHsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MilV1krOrfCRqux/AOBzgYN7KhRPtVhRJVYWGubwmTK80e61/ppLvte5+YwXkFJO4
	 hDR6ilipjzoiRljgLLeRlCMMohcHigg12EO01j6iOJTnH2BeHyVw+7gxjLA9gGGZk9
	 JGA9BfDSknyFdZClQenrlMurl3bkbw72Yhg/rPxxG5OxekiuPVdP0n5P/JvaoU8xWm
	 Iv5Scdfa3ZvSgwvBEHm3VGtpNAv0KzFD/dDGS3f3dvHFeHbWJuonTyOT5BuAkBCMh6
	 Il/apEg7540A0Pk4pt890mKVPWIZKKG/gCvg/okDBfytYpRvook0GqEq/DTAjqFJkF
	 j33hlhK/H2JMw==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: Re: [PATCH 6.18 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Thu, 10 Dec 2026 13:40:28 -0500
Message-ID: <2026-12-10-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210044320.639565-1-nathan@kernel.org>
References: <20261210044320.639565-1-nathan@kernel.org>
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

> [nathan: Completely rework for older stable branches, as the
>          lib/raid/xor consolidation does not exist yet.

Queued both patches for 6.18, thanks.

6.12, 6.6 and 6.1 need a v2. There 1/2 turns xor_arm64_eor3_3/4/5
from static functions, used only under IS_ENABLED(CONFIG_AS_HAS_SHA3),
into always-built external functions, so their eor3 inline asm
(.arch_extension sha3) always reaches the assembler. Those trees still
have AS_HAS_SHA3 and document binutils 2.25 (2.23 on 6.1) as the
minimum; 6.18 only gets away with it because
2555d4c68720 ("arm64: drop binutils version checks") is there.

Could you send a v2 for 6.12, 6.6 and 6.1 that keeps eor3() and the
xor_arm64_eor3_* routines in arch/arm64/lib/xor-neon.c under
#ifdef CONFIG_AS_HAS_SHA3?

-- 
Thanks,
Sasha
