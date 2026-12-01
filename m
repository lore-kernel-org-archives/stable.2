Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167646;
	b=VSBTn7tt+GoQpRyZqbKO2QaXrrVrTVkNLr5WEROFT4Dn9trtcVNxZVPBdV290Z8DJ2BC
	 2vKn4WsgDGkpwEGt3D2RK8k36qpO5FHGpNA0I3mhrecQLSbwWboWUv0SBdJN1qhlUqfqE
	 tQ89K7skJsQ1FiDnJSutAe+1Nk5LmgScrtfrytvzoTBF/pOiBMrKuIwmo2N7k5H3+leqy
	 2FgIKT6ioVCFXEvisRjQb7ilVPlbkhWv3iZtQBvENpFKFWjkfJOVmSUi5ZI6gCc0ByfzG
	 RxopKEYhFw9qu8Ly85+Y6zrz/H21Z5Z33YGpow0d0Ne43x+KTO60nYgvh+9lKE1Bo/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gJ0nsiRoKyTulzPm1qSbaZao9B68dmGxyX+R5pL5Xag=;
	b=ho6AONmUymhS6TIVLa8oDCSe/c3SYlmkx0QmuqvtVNcBm/K/TnGeN/3y71hPiwMeQWPz
	 ZxTWZPzQYW1q3sV6nR/tpDqfkPwWwDrFQO5J7SUmpi3prs8gFQXNcFq/84G4wL2RJnvhw
	 YxDf9rjVpCFZlfZSw84xt94nR6AL9Ypz+a1GR5iGcEZNA1dS8sqxaZhbTcWjfdPu8xYzl
	 VRJG9dkB6cmmRk4NCEROYfAog0vbrrwt0dFiTf2kexANtJdVHlJSqLbcNZFokJBz7eRTy
	 yH7FTZQINBIVIWg0RTgdGRc/s8L09W5CCkwGo8cb09EkhmxmlkQcm1MDcl25AuBAV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoJhw3Ba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4996606A333;
	Tue,  1 Dec 2026 23:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoJhw3Ba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6B31F0089B;
	Tue,  1 Dec 2026 23:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167646;
	bh=gJ0nsiRoKyTulzPm1qSbaZao9B68dmGxyX+R5pL5Xag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FoJhw3BaHO1ug+mHT3I3676NM8CZC6PTainLtjbHSQ7bSH2//k4l0drziCGJqbKoG
	 CNa8slVWRjp7PSt1gf1YSlEArN02GMOaU5PPZvJA1xJtJ71ktghOkMzqZqTSlMuRUM
	 JxE/Flpuaz/he9AajmATJz4AjZ+Obz1kzMBsFrwCI8umauWyGYzQi50BOQi5eejiuu
	 2pqxow6hIbhJd//Hz98G82ulPasSuQi7vMCowyoev7ha7iAF/bgXvlLybU/XaQjMkl
	 ickt5YvhQutCfHbA4yIX0OqqEKb0H05C+rhtYVumlQgt1+c258+vwjyNPUA3ypI1R1
	 jyDPPetaDPgmw==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 09/10] nvmem: core: reject reads and writes beyond the device size
Date: Tue,  1 Dec 2026 23:26:56 +0000
Message-ID: <20261201232657.537736-10-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232657.537736-1-srini@kernel.org>
References: <20261201232657.537736-1-srini@kernel.org>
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

From: Sanman Pradhan <psanman@juniper.net>

The nvmem core passes the requested offset and length to the provider
callbacks without checking them against the device size. The sysfs
binary attribute is bounded by its size, but the in-kernel device and
cell APIs are not, so a caller can request a range that extends past
the end of the device.

Add a bounds check to nvmem_access_locked(), the common entry point for
device and cell reads and writes, so out-of-range requests are rejected
before keepout processing or provider access, rather than relying on
each provider to validate. The subtraction-based test avoids an
offset + bytes overflow.

Fixes: 69aba7948cbe ("nvmem: Add a simple NVMEM framework for consumers")
Suggested-by: Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index b334a64b85fc..fe9b8a3a5ea0 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -93,6 +93,9 @@ static int nvmem_access_locked(struct nvmem_device *nvmem,
 	const struct nvmem_keepout *keepoutend;
 	int rc;
 
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return nvmem_access_chunk(nvmem, ops, offset, val, bytes, write);
 
-- 
2.53.0

