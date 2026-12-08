Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749306;
	b=g/GPhPCyLz5V0SKYM6GZw52Kua9y5bZHAfG3V2aITSmltruKbcsudxq6Ptj6W54IwL+2
	 ErUi4w8r3x8cpUKTlCDl0zPA0BPRl+zLc6q3QlfgarlQTrCyAyr5et/nZ8XW8wtN+7K2s
	 fKV/nXMSl0TIAkaVKgjtgmMyYsRc66MaU6EftrC9HmVkrwZ/eLr6/iLvVGk85D9sSu9B/
	 HNvC8kXnv3Vs/2m0YxnKNRfrM04px49msa34M6eVqAx3Mggb/NdUo+iQbvqSXNXyieibE
	 CHxRy0JlkugwkNI1m5sGZgLZAb2eIvfyhu1adJc0o3FJ846L2/xzPP9xr5o640toXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WwqJbRhvTlwl1cmjCs4Pjp5ukZC1FRwOAGP0Nim8S/w=;
	b=iIE6vC6+JupU0y2/QraEKGjgwjDMvKiKN1ov6KcbKgdYLuOUF6qBCSAY1EswZuOTFp4/
	 ajKYM7V2B0uLN7Ifg8FjVF4t7Y0FfQYYoNEZH4Io5IywbksIXvuSMptu9QO7rBUL8UezC
	 hmqgtMEV2PlhbMeV/UIg+v0VOdJ56XygdlHw0xuQfr0x65LnTFxkIwyibfAOrQKVSr5QN
	 tU636YsAIs5RTbkaJrMOQ03hUplcKZsRCMy1+r9ou2Tx/KIk/ApbcjmmM4yv5S4S4MO0j
	 cPHfINb/zDu+oMLQxNU97wbsrueUX364KeXu8/fGDeno2nz7DPkMtT9sBeUdC2BI2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y895ia5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17720606A336
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y895ia5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BCE31F00A10;
	Tue,  8 Dec 2026 17:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749305;
	bh=WwqJbRhvTlwl1cmjCs4Pjp5ukZC1FRwOAGP0Nim8S/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y895ia5Glsbx9vSiZTwvDyyC8H8/Cx9CjebXms9+CDZDzHz1HMYr43h0uo7+AoUkf
	 bVsuiz5j5+ziKt+BUe/dGQvBlhxzy/7rPyi77KyhBu0MsqfA7dzU+yTRhbpp/oIxo4
	 P4r+2oyclZCpzQ4Q9SAfBMWkpuBfglzH94KHmO12Euz5RGHQHaIvKT2ryDWiFiUEqB
	 5xoIJ6XUKHSSUxcetIcg2pn3ue51uzzmfHtOQCHxtu5PmnEbGCg8OSy0o6RgFWPEWs
	 42gj+gl4WlRbU3Jtvf5DthpMPRBUN4Lt5uJxtRiQcG7BYR9kxM+6O1ZPGR8qcn0vTR
	 76SMFy1DH3zvA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Mahe Tardy <mahe.tardy@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Subject: Re: [PATCH stable 6.12] selftests/bpf: add cgroup skb direct packet access test
Date: Tue,  8 Dec 2026 12:01:17 -0500
Message-ID: <2026-12-08-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208062148.63971-1-shung-hsi.yu@suse.com>
References: <20261208062148.63971-1-shung-hsi.yu@suse.com>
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

> Commmit 9aef3aaa7059c4dd0cc875107e05bb3198a7fc33 upstream.

Queued for 6.12, with the "Commmit" typo in that line fixed, thanks.

-- 
Thanks,
Sasha
