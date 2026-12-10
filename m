Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928050;
	b=xowyTBrXnWAq5vcpuKhI/PrPHJUL/CxARCTXqWhSEVNxhpgwr2FNwL3UAdWl+jB/n5Oi
	 ICht74tLYM0Ou8lZyCQSMveV0f70GoBU3eAk2796V/BydzEGtmjqvQ+SL1+enY1vascup
	 bzXy9x6VoF++/KRc4ki3VpFmBnecJFbzUygA7YgcbPAHRq3phlkyWqo+RKD8RReW4i+J5
	 Ph27YZfSmS9hqn+AyrQN//OT3BSdj6y5lCHwgU/T9/8MJpqu6Flvr1zuIYk8AcA+3oGg5
	 An3BcrLborSnXpAE2NStQCq9HGH4Yrb7CL+giMKI2IFEVtBcmIyQp+YHNh2bsvhgh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XJ6+WcRISqOvHsYzUtWmYoU9YF2cBki8S5fiL7bOHrU=;
	b=kIS0+FfU+DG2kYcfszMbc9vnDs2mYEuc1yAUD+gOGPzVTyoimkJG5eAUHr/UwXbtazp5
	 LcIFJrPos/WOoJ3afwpniV8ac7C9KB9qdtgmMuVpZuLfGwJ2iQIdjHIztH30KT40goRO/
	 5Qm/4tKZfnDqF0khvKYiLWMH0dtTlpaTzu1eJ303TOXEftJXjC2gGYRVCXHbFRqpkv6Yn
	 r21+WmJyF8yK2bdSsWwMri0UAyUmiB1PyZ9l2Lp/DcMo2ylkHN/o0Gq5G8W6D6ZGThZRU
	 U42slqhlqDn0qXFGpsBuVNJFU18PeX851jSWgqUIOZUoOHFjfsyV7svEfTLMVj2+KMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTNO5Wi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AB7606A32E;
	Thu, 10 Dec 2026 18:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTNO5Wi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2F51F00A18;
	Thu, 10 Dec 2026 18:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928050;
	bh=XJ6+WcRISqOvHsYzUtWmYoU9YF2cBki8S5fiL7bOHrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTNO5Wi8UEWjrPcYxLbFFOcLTbOdaLq5gzQpe5cNH4Fr+qwW3F2QT6zqkEedRhcWz
	 f+6nBKJG1r8yf3oDXmymp2U/km53RmS9DjwDq/T1V3owHYaM4jNKQxVMdcFUTf51J2
	 n9mJAJmrt/0PnkhRrRLhyaslG+NJG240Zo0cYvPrivbRqvW0RIpCxe829kNA4ejOiJ
	 P0JqqbidlKY47G9iF9GANhJTVPjIHqvxGb+v2URxqdv6gvE+HSszKHP79QERsOsbHw
	 Xyo48he5xbQfOJXnssoTVRWzP91wKik00OjlIhxtlf84/w6brmlf8dCoA4JjV9dHid
	 Lpu7i9irDqg4g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Arnd Bergmann <arnd@arndb.de>,
	Michael Kelley <mhkelley58@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Radek=20Marci=C5=88a?= <github.unusual340@8alias.com>
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on x86-32 PAE
Date: Thu, 10 Dec 2026 13:40:34 -0500
Message-ID: <2026-12-10-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179685226611.7.829265824136840032.1847888462@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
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

> Both patches are stable-only.

> To preempt DCO concerns, this really is my public GitHub identity.

Two things are needed before these can go in. As a stable-only change,
the series needs an Acked-by from an x86/mm maintainer. And the
Signed-off-by has to be under an address that isn't a forwarding alias:
Greg declined v1 over the @8alias.com sign-off, and this resend carries
the same one.

-- 
Thanks,
Sasha
