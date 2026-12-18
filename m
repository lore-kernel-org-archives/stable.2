Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598399;
	b=VAQwBFXQNwmbX/tFSstqvbQdjAIhecyAInrWKMscJtq1koBzpDBoQMnRc7rB8oTOf+oh
	 gArK7m6QwDMybybrxfAjCxO4jSvlbIbRRP6xQbaLgV2xdsGgvEIfMYydaPUcd6x+FlUss
	 po6vHFb184FWhePe2gLFF1EmYucFi2kou2LEgRwNFEh86v8BRPSPgvMZHZoi3Uzjlkk1F
	 qtoiRqmLqXMizLG5Sz6k23XigrUm/amSeSR0sGiVhbz7I1QWXKwy7EP3AYhhhrlEzW8Kg
	 As3MzprKKq05NXNRwJf3SP6LxvTO+EoaarzJAHzgbFX5Enl6/gp6fWEgAnLS3pB40ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3bPxt5EmXZytV64Q7n7OR0LBEXMxy647aXXNcApv5uI=;
	b=4Awg5kcEMET7PIUh0mNvUSCnKVlnz3fg1x60SfxrI2tdNfOK2DiSc4aPwiKI+OCNbzHN
	 PJwZBTwnKuSyv2K1z1M5RUrM4MsIiYv2eup0UEkGKBmnd+5PIUWbWmnpFqShhE7AxewA5
	 tTasT8br4bcyee7HQ8kMfAgQjpJ1IJwZbBMjeQZ3UcBXRXN4h/qtN3EbiNrEiGVOdeUc1
	 HB+isJCOgYvFNdfiuRn8b+3SCjZL6zp3iA0e7VwDqoWZj9LD8rNc7N5QL5DAmrXKVeKb8
	 Mf//Q5aI5ba7Vz8hyx7MjJH+feWMeAYRdvGd+58jxJKCxeAo9bdGWZI5IASz3lttWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URCZjr8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3006B60A2623
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URCZjr8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF071F000E8;
	Fri, 18 Dec 2026 12:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598398;
	bh=3bPxt5EmXZytV64Q7n7OR0LBEXMxy647aXXNcApv5uI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=URCZjr8FDM0VZLxt8XKqPVYSiXgMpWwjKb4ZdEmWu0OQR7jw6vqT5vWDcAt5hPrz8
	 P6y2+EdGcGF/Wwsftw0sZzz7Bs78iPH9WfWOs3+Y2UUHptKlmT90GGdJdZYahaoZiE
	 oCWVBO8o0Y36CG8AIevjVS7VIATCBeah6Vg5pb9zoovyd+keygECniH98Hmg3467dG
	 GtHrXkk2BA3N+X5hh0lerRRg99VoHqMwGpXkEHi05dnXloXPdniNDvgfEFeXyuxdMc
	 CQWZKuL/B4cQO8e7GqcSsiNMZjjgTB4IU6VuXEPX19d19Ipt3+qtCyo+r2lcErOoRu
	 vqB0Xo/W5nMZg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Mike Christie <michael.christie@oracle.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Subject: Re: [PATCH 6.6.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer
Date: Fri, 18 Dec 2026 07:52:33 -0500
Message-ID: <2026-12-17-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216091542.248813-1-zakaria.belkadi@inria.fr>
References: <20261216091542.248813-1-zakaria.belkadi@inria.fr>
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

> [PATCH 6.6.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
