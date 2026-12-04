Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413805;
	b=ouhzg2Hrmfi16eM4HR/9ruO5awwLwbTiln0z6+73Qcr1/RRT5WUJbkSC6v8vONFjd1e+
	 3n9N+XiMsxkCiygoByNKmYi0x+RqfJDq2oFKE6ZzH8pKWSPhh2F+wIaRuxeBW1TK7TCN9
	 UMfNxGeJV142ONAyuzE6Oiy29uXZAIOZHqCttkMeemAdcD7SqOF9Yp6WdfNjGcNx5+1LW
	 8SHASH1yWkBn8Ipaj1NZcEAEq+0MhG/x76oE6xIiu+TwV8sQaZLgo3j5LraeSDtP+XV1r
	 nNzIsce1G4cssAR2Zaps3yUuNPUmEHedcMAtbjOKRiOuBDUSn46J51BGCADw+e8iemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fH5uan0qfTZWcRe85i1jiuqVQyidrwTwDXWr/twMrCE=;
	b=PfiBMRf+obguCQKU4zu3oiXaXHUYl98rpOnGu6/p1VFOF3u67m64zkSed4v6rpD9/Cqm
	 jgw4NTcPq+wW5+rcV0sAZClXGAmnNZzKR9e6douLSpRwrz49sbGG3nX0CuB7fuE/NtKmz
	 ziKnrhmB6KC8stnazh4jSFtG222SMJQyNDgO5HgaDgPPfHqrqsVD+3z3sdNh0S2XQRZ9J
	 3Fw+n3Uj53jjp+VsgFySVu8G30Rp0/a5xO3/nSKwSbFTWek2R7lPl8eCJRvteBvhz3dM2
	 63SUTjlLDyez/cuF8Kiy5oaqihSJq6/NSdGItWBV8VoECPBcO5Z7AOMT8z4zk0BON+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF+Of7cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A79D606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF+Of7cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0351F00936;
	Fri,  4 Dec 2026 19:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413805;
	bh=fH5uan0qfTZWcRe85i1jiuqVQyidrwTwDXWr/twMrCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GF+Of7ccoGsYA/RWlJWGm8QGBJz8dT5cRXPVWKmgO+/HHcdY/IYmcb067diFp9aSt
	 +w8pN28XY0rbyWr/1PQXRAID3AeyFzhdnZ4x0mn2FFu/sHlYeGNBnmhpm4c2QfrI8A
	 HrqkEFq+xpujWza4n9vFuZKQWSv4o2G3piC7qvcqdP2omfAQM24deCWH23ofTLQh+d
	 mTeTF8nzSdAb8OrN/8S7fi9cWDl8CRSxLgeaFb5CTmhXSmfqw9Sf6WLzXV6g/EzgEQ
	 SNWJMYOoZV8G5Xz17UIoRpnT56YZ2+Fq7Ydg2zeBiELTQrWq/y3m+Y7svY5OB6pEdI
	 z6DdZYqc8iXLQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hugo Sales <hugo@hsal.es>
Subject: Re: [PATCH 7.3.y v2] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Fri,  4 Dec 2026 14:49:46 -0500
Message-ID: <2026-12-04-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203145638.4169746-1-hugo@hsal.es>
References: <20261203145638.4169746-1-hugo@hsal.es>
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

> [ Hugo: dropped the KUnit changes, since this tree doesn't export
>   amdgpu_dm_handle_vrr_transition() to the test module ]

Queued for 7.3, together with your 6.18, 6.12, 6.6 and 6.1 backports,
thanks.

-- 
Thanks,
Sasha
