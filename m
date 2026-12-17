Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537496;
	b=rfgeY6EOvfiT2NK740Wy4OUh+9eztYU/Tw9Jm4JywTKgL34L4gppiuRdDnELrOAOA987
	 9bGJK4gb1h4skSeH0ViPMaTgVSZi3MGV+l6dsyQLCF+i7UZuXX2j4PUj+fy4Vhf1sKSLy
	 e2dZAVOlMyJKe7ULD5iB4/HFbuITebQcX42B0XR2lnTWdxp2y3Q23LHhRyMwAihLJKg9U
	 OyaCfxyUrAoR8eq4CdgjODY1/rxtztI6gQiHcVPkVYoJAoz6afUeDkB0CUHV9O4u/tcpu
	 Bzp95XLmNAEy8aCGMNb9STkCpbNpV+cx+od32efTm0DxYBEgLLEcSJT1LuVUQCGl5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4oA5jfG3XydhC6B9FAxuc/J9DN89jxfXuMTYmAjRs8A=;
	b=mHE5zedA6gPNQV+HaI3mVrV2lSCQNbOBTKNIkQ+GQyurwtrlKtbCrleeK27BpqMlDJNY
	 8mpoedGFK9g6+qLsThrzlIUQGEP9tPGY5wK85F5tjNDYDKIvPl+cH7VEhi4vhiHvawtdh
	 U8m0Nx1a69FjMEst/LDIdIpG5vn5mJuczi9umDaQcXjpQhjEAotAiKsiFqDGGXrGop+EJ
	 NiX4vVv0phABDGPAKq//W/jiGqd3q4Tr5Sxg9sCYjyQkEEtBzt3uwB+C550PGKiFGmyUO
	 Up6f+43M+v4QPOxSkFb0Gkd9UopKw7dGWhH8F3g7upqFzKd06mTHmZFdSiHrsGRjDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeCiFzbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73F9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeCiFzbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00AE71F000DB;
	Thu, 17 Dec 2026 19:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537496;
	bh=4oA5jfG3XydhC6B9FAxuc/J9DN89jxfXuMTYmAjRs8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TeCiFzbhKyAh0NZwii59U6gl3nXmTocRkh1E+cLBAlNCie6wudkpfwRcowe9Dfvb0
	 0gPBzbby03+gtOewjjBZzJHPA/Ix2uf5/BmH6iS7zXsYEUDtlMnN8ABPpgDqXG3QaN
	 MkuKuH6XEPXaNY66AkTlziWCLim5Hl3nvKOP3sBDZS/4dAol5exd3avH8HHVO6TJwK
	 fNoQfHKx6gsOGiOBMjU6hUy86lP/HmW8YsYFeYU5tNi7cCg1QFYEisEJGCU2ZeAN6M
	 rhbI+DEu+qLBQKuonAhjhJ9MEq9aZ608NlrT6/pQtz/2MVyZMazXXPzZtv6AvNZok2
	 nYeg9/EFKd5IA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] pmdomain: imx: gpcv2: Take a reference to each PGC node
Date: Thu, 17 Dec 2026 14:58:13 -0500
Message-ID: <20261217193756.3704487-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217193756.3704487-1-sashal@kernel.org>
References: <2026121632-manned-swipe-6ccc@gregkh>
 <20261217193756.3704487-1-sashal@kernel.org>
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

From: Yige Jiang <yigejiang86@gmail.com>

[ Upstream commit 42b59cfdc681c5a55a974809c61f00ac708d36e1 ]

The child-node iterator owns the reference to each PGC node, but
imx_gpcv2_probe() assigns the node to a newly allocated platform device
without taking another reference. If platform_device_add() fails,
platform_device_put() releases the node through platform_device_release(),
and the iterator then drops the same reference again.

Use platform_device_set_of_node() to give the child device its own node
reference, paired with the put in platform_device_release().

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260530004541.E04701F00898@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/imx/gpcv2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index cff738e4d5462..6ba833dc30d12 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1521,7 +1521,7 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 		domain->genpd.power_off = imx_pgc_power_down;
 
 		pd_pdev->dev.parent = dev;
-		device_set_node(&pd_pdev->dev, of_fwnode_handle(np));
+		platform_device_set_of_node(pd_pdev, np);
 
 		ret = platform_device_add(pd_pdev);
 		if (ret) {
-- 
2.53.0

