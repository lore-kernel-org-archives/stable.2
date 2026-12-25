Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237568;
	b=HtiouAfOjNacRdW5Zbjc/QlDcjdzX5s1UwrYSOk4vfbnIv2PaldoO4dWumjLq7eFEU4Z
	 aCE+If2OiUf6eULs3nI0VoQw+IE8LkE6PFWXYcOLxmsBnAzrFXE9a7nE2l4TLA3wyG94j
	 nqe2R0sHhAN0BpncOEmU+RDwN0tcypVnZd+ezrrVHNTomg1VA+RSWdthZGFgp/KRfCl07
	 r7HMZu3/Yh3gLkpDkP4gWetVfYSjDnVzhJoyr13X5pZ0FbS9lk9CNhYPRxjwNakgqxt9B
	 cvdVgybdzuX6ejRvAXCLgI80m2B2ascNzszM6E/pQVNenJT3zPvHs3RjhxFPFWlbGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Swv1aTgIbO2yG3dRNqEoBZmlODgpb1nuM5e6w/cOpMM=;
	b=btTyJOI4FjhEixKyyU/d4TGdx9VuwPE85Yr/LWd7lrHCGisV2OzC+AXalCNu/gF6Een8
	 3PqJ6UKMYwWMWCS5zrnl43ajVguFgmvsc++YMQcLLhrwSaEog38iavQY4GlWsaS9wYJL+
	 atkOMPJL2eeSXwTWjy2ZR85+yoL32sOOqhb58PNbB58a2s5pJZCCCQLEkmGbpp2GCzwOr
	 6icYQAGQTdjvpBfMMjlYVylfsIz4xP5/DLdDk0vbGWIZcHVjmVlZavcYKtZsoc9ZaTjHj
	 GPTs4GGgGlZS//GeLni0qXdwRNEIakHshgPO4FGgTjTyfnfrOKG2pueXP1esm3J8c4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaC2dfKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2290C606A32A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 22:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaC2dfKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D381F000DA;
	Fri, 25 Dec 2026 22:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237568;
	bh=Swv1aTgIbO2yG3dRNqEoBZmlODgpb1nuM5e6w/cOpMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jaC2dfKAKOB/QmckuS/lFiaBfWR5agcss/gbf8GzXfd6hbdHmDk3H/bCT1l1RyA59
	 QC5td6R8/It0IMCU6jGuj6Oj0PMSUBlNJM4Wgvw64iIAlZCtYM6HZ7jEf6mBP9Asp4
	 uY2qrd2Os1wVnBRQebH2gIxDwJehoL03cVBPVUoSsMRNsP4hzMJT/14StUmoyFeYGb
	 izMUuVOiLJlY3Zs1HlSbvJT2q9BG26CS7B1g+MxMNFiJT/z8a6p502PS24cCfBgLK+
	 RUTR4G0cS5k04cSfFxxQgfa2svtIwjJ73MakoJG9DtxXeyFnBSNMkEEtL3lvypdO1b
	 R+NPfH+5MEkDg==
From: Sasha Levin <sashal@kernel.org>
To: Gunnar Peiter Batschauer <gunnarpb@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Fangzhi Zuo <jerry.zuo@amd.com>,
	Roman Li <roman.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	amd-gfx@lists.freedesktop.org
Subject: Re: Please apply d19964f7f912 ("drm/amd/display: reject invalid per-mode FreeSync timing") to 7.4.y and 7.3.y
Date: Fri, 25 Dec 2026 17:25:54 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225134418.7632-1-gunnarpb@gmail.com>
References: <20261225134418.7632-1-gunnarpb@gmail.com>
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

On Fri, Dec 25, 2026 at 10:44:18AM -0300, Gunnar Peiter Batschauer wrote:
> Please consider this mainline commit for 7.4.y and 7.3.y:
>
>   d19964f7f9128c3df499c8ce603991ee23163468
>   ("drm/amd/display: reject invalid per-mode FreeSync timing")

Queued for 7.4 and 7.3, thanks. I took its follow-up fix "drm/amd/display:
align VRR timing gate with FreeSync module" along with it: without that
one the new check turns VRR off in every mode below the sink's maximum
refresh.

-- 
Thanks,
Sasha
