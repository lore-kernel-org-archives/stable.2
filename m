Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598401;
	b=Bxju31QXs0+CnX1FMutQcppj9yDH1W1n7jkYXmEsgR6jMQ6UnEwW/dWAmOoryilKEQ+t
	 xWGs/srCzVnLeipvG0uoaiSXQm/ux6E3bUc5woDNXB+hMzXXvokh5vr7Q/P/s3MDMosJn
	 QNavtSwoVBNUIvPRkiqaPVsEgyxK2iO5xRj2FAvtit/C2SiGEuES9kXE8BP4V+nK01hT8
	 5Dab8ED/iyRQq6fhSXdHr2HpM6jXUyuzIN3qE5HwR9RQKS77JziG+Znd4Enc2tCQxYbDx
	 FjHe4DzGG6PeB77TWycaQygkY5H8nWs3MgtnsPLdu5VidFWRbamgeyAX9HSQGxaw2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Xu9Lm3dHDcStY5YAlI7/MeXevgk+LDNVxOJbm5a0Kzo=;
	b=Q7fkVUHBPaKryQIP/gJGxQolJJvCmR/hEd7vIAJRrsSiDhLP+uQaeUtOsoFayGWKVWjL
	 4KSZXAjiELXYSCuwh6+s2MgwTf+4RVUCOkbo4FP8scxxvlnLCDRW0bsPHlNNTA3Ut6GwZ
	 bjF7kVhDegIjGbjEtzu3IToqIhFuqKoWU1Zay5K3b9MgLWE0bwg8kVWpe3Q7zdFwV1m+x
	 687GGc8gUBtsBk0rlyKrh/RdEFUkL6IqoFbc/aFs+cEwHjnqRRKB3F2cw/lBrydTpIkKi
	 RsNVhl4YZpSGrxdsRSjRFBHjNwzKdUt/7u380zdJh+F4EgF8cnS4IfyAd/a4AECLShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVLuB1PO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF59606A68B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVLuB1PO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9B61F000DD;
	Fri, 18 Dec 2026 12:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598401;
	bh=Xu9Lm3dHDcStY5YAlI7/MeXevgk+LDNVxOJbm5a0Kzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVLuB1POxvyIne9aEQ2+EcXzbdpE2x1W59oWmXc+QVy8tuvE3dW4eDN4FQ2ooEYUj
	 JEYUlyKAhtFHov5pZrOGTP569hYINGg/eUxUBL/pqXRhAqL0LZv/qF8xSi+JAJYGUO
	 5IzGUZ+pBxzqRQ0KHH1j9iQajCn8kl8L2lv7dh5H2IxJ56GKcIj0t5v9fjSJTkfRVH
	 5x+8IE0G4X+G/mlNP2eHvmMNZBfc66beMDMjWPAY+XPfduoaJ4jVbxCMCmw3z2CC8i
	 GnxnQ4kwsJLKft1EuvJHCjehqjlcMEXDLdC8Cyl6J157ZOowoAsTeRVnX51O8TlcWN
	 s7XjXBy5IpHVQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	Fil Dunsky <filipp.dunsky@gmail.com>
Subject: Re: [PATCH 6.6.y] Input: sx8654 - check SX8650 status read errors
Date: Fri, 18 Dec 2026 07:52:36 -0500
Message-ID: <2026-12-17-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179741540342.39.8376614965293082292.sx8650-6-6-stable@gmail.com>
References: <179741540342.39.8376614965293082292.sx8650-6-6-stable@gmail.com>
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

> [PATCH 6.6.y] Input: sx8654 - check SX8650 status read errors

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
