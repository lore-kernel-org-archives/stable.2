Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851274;
	b=EyIPPymB/ta8e1++MqTG1vJqCcgm4ybecKEZO/fo4JgTVUsp0Lx8vgoxr/MK0r0Z04+a
	 4wkYrp8PhuFzZLs7K0vD3rcR95z5rDQOw2UpumRH6ch2jBw9S+YLxPy9Cd5Dd+wjEiTgP
	 th2wvBLNgchgyas06Yfw2Q+t7G/FdOidrWf2SYbyuT/epjNK52P9M73g3DgBNs5w1Ehzp
	 YsJXkuUaCrKeCLo90C/mxAayxcl7vJRWOUoz2DCjfzitA4BTT+EBSYC7Y+9fBcZZJJhc+
	 T4pAXoV1tM9MOTJBNz00Q5OOrCCIbCkXsVhU74GdPHDXEDiI7pk4dvnIMhrQ93MUv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ytvsiSi0Emi0pF7l5L4jSW20FElyB56ed+YY2JEfqwU=;
	b=xeR5klRd9M33v6Vv9/yDbxXhjwTUtdt5rq/xPlPNGBtkzyqanoauNxY9VmUvxvDBKYuW
	 ppHrwHmX63Vfr/sjRm3krgwncz3hMVWTJdPh125RyT8AJPb3faw9LCxY+9jThraEOq9hJ
	 jlfbB9uV7yTaNv/ppGHb4tEGeHaeFBIKb5B67On1g5fH0QhOEU4xgSDZStHbqC3xPSHrn
	 3RtybpQcWTOCMKbzfZdVXbylowVcKFu1YnhZsfDluYKMpdPZZPyPhX5ZA+QGCG69PVywt
	 lTDTbgyxZDg92CIoKeDCiLnesrCa2SMAM2YxagaMatqTvXADrFZ/r3lQE5mEEjFlUAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC78Se5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B200606A323;
	Wed,  9 Dec 2026 21:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC78Se5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A1D1F0092B;
	Wed,  9 Dec 2026 21:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851273;
	bh=ytvsiSi0Emi0pF7l5L4jSW20FElyB56ed+YY2JEfqwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OC78Se5WqUKuU0iHWGFG/xh05bkYaYNRjsmxfGtdWlP5XwgHOtYUxDEzGTPi2kcUP
	 28P8roqOwaRrAy3K1psFd//Jl3a+Rw0KvyefgRZfJDOoQILFR3NLaOfZEuJ1H/DDrz
	 kh8iKpx1VaKmvDOaClykwsfc+/Lj0rRU3Fajh/o8LfG73NlDzhDqP3TDFe3wjDSbet
	 ZXVKzByek9VGtz7S1D970vjnLZTIxw4yn5fedPhPYCXui3/Sbs09i3amF3OSfIRdLv
	 qzKgNhTOYrVVTSqAuee1/nSRWAF4kTwJ67eWB8DI42DuP063JMg1sujs3lz3TWxs1J
	 +lqWt5qKQHPsA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Yue Yang <xkeyc@qq.com>
Subject: Re: [PATCH 7.3.y v2] ntfs: don't let a fatal signal interrupt metadata reads
Date: Wed,  9 Dec 2026 16:20:56 -0500
Message-ID: <2026-12-09-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_C48D682830D164C618B2A03985D0B3EF2709@qq.com>
References: <tencent_C48D682830D164C618B2A03985D0B3EF2709@qq.com>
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

> [ Yue Yang: 7.3.y has no named streams, so call ntfs_read_metadata_folio()
>   unconditionally in ntfs_inode_attr_pread() and
>   __ntfs_inode_non_resident_attr_pwrite(), whose 7.3.y callers only read
>   metadata. ]

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
