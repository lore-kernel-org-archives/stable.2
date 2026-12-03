Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305684;
	b=bfB2pEjs1CnvWRQmXpkbtyI5ejCE/rUn01P1kVTm/HhBwIKVZBMiv8bBwY4TRjpxky0x
	 OEu+iz6ogiKnjSjYMB1CMrIqRIzL8qb8SfWXe1haInyGcR3NqdH8XzyP13m9YJAdjovom
	 lN5+Hbsgd9gP1XgH4faHhfeIa8l6sjFNpUboXPYxCJPeN1abNUi1s1MV4WMm6p0AYhqRL
	 UWj+Mbf0Kbjb6vsWDtooMt3UziRr9sz+WdCUXHYzeOCsCdduinXX0u4NsIv+7a5wycQYV
	 /XgII8dwUYYpDKpFpvIBCEV4TvySNDwZENVG12HsQpz7TCUzgHNe8F8NdU7SnXZ1ZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/bRdnEB0qepC8OVhg5f7y+w+ddUbVg6eSVB9QK2ajBI=;
	b=MV9U+NWiqDF+bO8Pl38D6O4oViPysj5Id01xkJMTlCY9dptlK+cXSbe6/LmuCqxbSKfM
	 KBuEJBzjexpyExEO2+Y6uxJRTGV/yO3HSjFQKPrr3q6JlUUzFQgu6LwpYiYWha76nNDj1
	 TTERmlM3imQoPnmeWhfVryXZmAfxFeiXPBoSzOOM52hbD5WXPwT9LwFKkWgHZZXFgLB+/
	 GeZow4NHe3GXXst6CB1b+rv2jkZ/AMUU1MKacFHT5n9cvg6o6zCFoh4RO6u3OyXdr+dU8
	 atAl2lGFYOBglRHwZa1FlpyIrSvh1tttG+2ExghTvddNAAzwnr+PygY3S3Myn6WU+6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1y+GuNX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DBA606A322;
	Thu,  3 Dec 2026 13:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1y+GuNX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF621F000C1;
	Thu,  3 Dec 2026 13:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305683;
	bh=/bRdnEB0qepC8OVhg5f7y+w+ddUbVg6eSVB9QK2ajBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g1y+GuNXegijOt0VG+gVHwtRvb2WoNqnt/V1KP4WezjiMBcs+C3ufKCjDI5cv/spZ
	 vfQqMNruEn17X7VgKheU5L88M9OMMIXPV/T2pvXLLX2DatajYihMyziwuhUbhfyuP1
	 OIXo/UjupOnwmFo66ADUP9TLj5T4fHZgU1qCbNfH/zhN4w9FPgRt6oGslMUIL0RQpu
	 EsJg1ZLT5zm1pjj2AZddg2ylQqc7ZtfoEigUlvIQM+xRsZUx8UiBgKeswC7FkHa09D
	 1KtdHiiaO2C205akMWtx9rbRyX/pbiA+Jwh3Rqk6NzcvoD0jAUDtcEGVqAQonx4NOs
	 wk5r+VgjsF9iw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Mark H Weaver <mhw@netris.org>
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling acpi_bus_init_power() early"
Date: Thu,  3 Dec 2026 08:47:36 -0500
Message-ID: <2026-12-03-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <874icvjqzl.fsf@netris.org>
References: <874icvjqzl.fsf@netris.org>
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

> Git bisect between v6.12.118 and v6.12.119 indicates commit 4c20b872f666
> "ACPI: scan: Stop calling acpi_bus_init_power() early" as the first bad
> commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
> the problem.

b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
devices") fixes that commit and is queued for the next 6.12.y release.
Could you test v6.12.120 with that fix applied, and current mainline as
well?

Rafael, does this need anything beyond that fix?

-- 
Thanks,
Sasha
