Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413371;
	b=ZsyJ95Mfut2LSdiW4jeSc28cc3lCVn25iFFqj16pfCEY7EETDKBpLAQ+m0fnM2J8yk+m
	 JpCJAOMBMZVQzjnziNIz0orAEcfRguilfId4+Usvfsr74p2VVVZYBBj04czVsRwwfPyNe
	 kuzRBEiK6J3WEhIMsbSABeEQj5Ob3Naf/TOkctOuRUUOzhMRD2mrpwqBIfq9sPaRN+Ogn
	 ZdRb1Hb8dKu1AgsJiUJxAS3L8Agv0HmVG5bjuyKTVqru9qDjzjBcMf8W2pjki+pabSfYg
	 3ArcwUAOfr+25JsiD83IcYLr9xXGVCZ4VUnVDhWSq9tJoGfV3ukKjW6hFk8sOP8Qndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=K6GvKJPtrV0ukqD+TfKCkTUSspt3U8D483+3IgB0M94=;
	b=Jv4EMHt/hz0MftvvMXSdMXL2OT08l27SO4TyAiRgAm3v0bWg/Ukeqq6L5MK1omF+07AU
	 yjQrEmjdqiYek2HcSgwOVgROEQPJLJgXcgAPlXflQfWEr5Kq6i9zqGa/usWjQ8704AcYR
	 cNlfvazVOwRTNb+hNaMAla01HjVZWTriOlYW8hOccUEO7w42tRX3u6IQWrae2Igd81zzq
	 KcW51D6S5Acg5midygS31nbFw/o3CpRQdb65dI1Uc8i+FsGs6NV1F3MaQrr7NI6mvqPJq
	 49PhMnOzicir46MV5QZWWvfeB8YLOWvJU7JiOP7lA9UcI+SShgAO+4ATXNajfrXhJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3TYemCp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D08360A6F6C;
	Fri,  4 Dec 2026 19:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3TYemCp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43CB81F00A1B;
	Fri,  4 Dec 2026 19:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413370;
	bh=K6GvKJPtrV0ukqD+TfKCkTUSspt3U8D483+3IgB0M94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k3TYemCp6nzeGOsWyzNyG0Y+N2gkbomcyl89GIAsmPJwj18UUI4LlJwvQh3lgyWvw
	 3tPZunH59ixG6KmJ3K+PSIDGJLljD9NIdRvnXiQFBK/ljMgzJbmiN/GMjbdFoO+wvB
	 nz48VLSCUUVoIE7YjYxa9WEvy/Ohjnl6Mg7890mDtHYSD/3vwrrgZK3ZDmXtOIONV7
	 87PHoTYYSMYMzpIUKBPf/9eqF926tyoiHAk4oe5LWuc0vNQOqhcJIuE76/dhSbJykl
	 dH5K2k0WMtc9PyiMuNuH393HG/VhXMmF82bTWBPalpDfxZbyXqIim6nsfLRasw1559
	 qQyfp0YS9cQxA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: mukesh.savaliya@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: geni-se: Leave resource management to protocol drivers
Date: Fri,  4 Dec 2026 13:42:24 -0600
Message-ID: <179641334368.1124094.12998306248058620191.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261025-gen-se-remove-resources-handling-v1-1-e81da6707b5f@oss.qualcomm.com>
References: <20261025-gen-se-remove-resources-handling-v1-1-e81da6707b5f@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Sun, 25 Oct 2026 22:31:49 +0530, Viken Dadhaniya wrote:
> Protocol drivers power the Serial Engine (SE) up and down from their
> runtime PM callbacks. Firmware loading runs with a runtime PM reference
> held, so the resources and interconnect paths are already enabled.
> 
> geni_load_se_fw() redundantly enables these resources and unconditionally
> disables them after programming the firmware. This drops the protocol
> driver's ICC vote while the device remains active.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: geni-se: Leave resource management to protocol drivers
      commit: 154677066dfbaa852e9e22745fb848932e40bd52

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
