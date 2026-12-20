Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733151;
	b=O76vuUDYZg3FKnxtk3tJIGw3YDRntPyeGS8wxmMoZaeNEY//srvSsu/CSkn25R8Oh8hy
	 +OiBnQWL4EiDHplT9StBDGlVHcbEfaANGExUuRJOnh+vCtklWYYv0dLAPuZIfIuV66vrE
	 sRPjvDnYrL5UOLV2CrbSItHGn4YZ7cCCnvVrwfeLXivQOvjKHUNIqIdPRN2zHe2i8QdS2
	 qVK5uih0uasTndhn8Rp/SD2rbkWpLaCqFUEbfbtfHU/sh9fnsQZiSWEbfYGEGPhMLSIXA
	 aRKfvDOQgIK0UBecGY2lC/zk5kd6j2etjveNpy4HpCR0QkHasPQodfiwoY76K3Gf1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BP5WffrjJBtJF+qH81OgWDF5S0A5Qn9wG+rnMiNE9Zs=;
	b=24KabKe8ZSeN56rMoIPeVYEPrilFBdN+sKYZxO1wCJ1mBFSVZ8C/FPgw4nRM9CJegjCi
	 IbSo3kj551rQZKHYdyfO9vwgMBTccWckZUvHQ7yCHIX0ur+eG1bD/+qzSv447hH0UCD3F
	 uboxruH77ZSicGyY67oUQHXUcRzzTvxW4caW2qUhnY7Dfm8IBWFo5fiAEj7dmWy4CAaE8
	 Wlv+1eMzpvhYLfFVG9uNVC7mKdBCeaDmkxAxNXBTAjHgdogX1ZZynuYluP6W60tii0lRk
	 V3JuhrkP8cyMzND2voVhS5b0F6nR2RT9733iXyqdqkgdJPAmWxZeW3F4YpfwXHKg16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WMp/9sb2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6A8606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMp/9sb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314961F000D9;
	Sun, 20 Dec 2026 02:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733151;
	bh=BP5WffrjJBtJF+qH81OgWDF5S0A5Qn9wG+rnMiNE9Zs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WMp/9sb2aKbkM/BvfwY501P8wGV2HswNhKy+h1GEcu1LKr7D4Mc/SrCJmfciZGcgu
	 XBTdgVHpZ4Ani/PUuO8MuAOJijFmqIxe+d32DcaSyjqhh2D5dQXouQx5SAB4XitYZF
	 mKGayPSPY1v8IrhTHSfe9De1WiT/wDeXecmQY9xfo1Ar+n40yXs/Qy+f3zqQipfw5W
	 jcOKtbURC6fp3r2DSiDz7fYm9sNTDcMEMbAEO0g6hYmt2k9XEppilFp9n4mQ3Uoc8p
	 ZvJ4Z6mVUMBKZSV/gU6+3BK5RdWWYoDZkkU2+qi1ZQyuCYUPVizcH0HSUeIFCzHxGJ
	 FWVHR2JcmmOew==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	werdy27 <werdy77@gmail.com>
Subject: Re: [PATCH 6.18 0/2] drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
Date: Sat, 19 Dec 2026 21:18:38 -0500
Message-ID: <2026-12-19-1-daily-reply-0025@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <74A69D12-A084-4A32-AF0C-016610E07884@gmail.com>
References: <74A69D12-A084-4A32-AF0C-016610E07884@gmail.com>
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

On Sat, Dec 19, 2026 at 11:03:39AM +0000, werdy27 wrote:
> These two commits are in mainline but not in any stable tree, and gfx9
> APUs (tested on an Aoostar WTR Pro with AMD Ryzen 7 5825U, Barcelo, pci
> id 1002:15E7, gfx_v9_0) keep wedging KFD after a MODE2 GPU reset without
> them:
>
>   851fb23c38be drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
>   6aa8bc0cd6f3 drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Queued both for 6.18, thanks. I took them from mainline, so there is no
need to resend. 7.3 already has them queued.

-- 
Thanks,
Sasha
