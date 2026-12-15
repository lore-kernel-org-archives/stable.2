Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364945;
	b=JzlTo1zOQgmYlMlDim62q1UzVwgHnJm+u/4Yl555Jis5vb55tsn9C8X/cv+Jmr9xtBB/
	 257voWec5mg2xnBMEajmqjv3nrLc0xoPo8Gqje6VFTeAWssN4h1PKnh4G9qxaYh75xlo+
	 1SaIsFVoBdqu0/kAvQCJL9SSOjd6NwtT2HFuVT/loXW95qTxti2QXEm44kCYSj2pUGSJh
	 KDLp0aNByIUKkfDxY9u/6q8U1w3eUg23skZ+K5+D83hRQeChdSEiZsldehM21I+AGin5B
	 gffp86b6TedaRKWGvc73rCa+TNgMyGRJZrXxViYNPX/lWreVkvcYwDH6YiDaZFh7mJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eaUHdUh9koz8U6MCwKixaIvV7vk5iREh1XoiA2zv2+c=;
	b=m9NaAqG1MSIqZCL31qaMhAYUBZZDxBDVhwjSkWSUSq+DygSkIoGgc5ONhRfFqE5YKu62
	 aLaCnNbF4YAMuSW667TyOfNRMcnaiVyAHlkMtBUftC/G6xZEi/D1wFe90Y5F1C6HqPUMh
	 iA/28sut8e0/2rvxue1aa9rJj5d/uKSYICiG6Ib5+95SRDQg+oRkZ9P3FYA6Y46WQCkBG
	 bhX8HLQRBWvxkuUIxbfn65YLuyCrFFiIKuJwDyphQLBPU/tV3YfIToc5cGWCnl0PbSWBi
	 ipzpdqMVQrVODbQ9YlJTQGzgNLzG/I2skkuo/tLSMlNO6wx5q68Bb+1CRVXaKrj8D2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFcCBr91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FBB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFcCBr91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893081F00936;
	Tue, 15 Dec 2026 20:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364945;
	bh=eaUHdUh9koz8U6MCwKixaIvV7vk5iREh1XoiA2zv2+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFcCBr91QsZOcT9MSMaC+hWEg8U/UBVfaDvcKIqVSy50jxR1fSVeosRmwswqUKa53
	 Kubojd8D/dcHGST3Nfa83G3F0C08I+CiqukN6CmtLspFIVXjAnJaHcyxfdysdmjhan
	 53mYTaPcGNhbX4rv9hph43Q6Ibb4q1NHwDYf4a7bq/2coRKB0zpw78wxevZI7zsnSP
	 ObGyan7AC9glbxx8eSy7sTmm8ayqK7NsLs1okmvnzffqvEdvM+dWgIqRI8Mb1IetQi
	 7adXIwYJJAC9McdqYf5uX58kEOGF8xZ0lprq5LbpLkMRYIW7yv1A8EyeoIvtAGFgd7
	 CK+txuWwuat1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Cryolitia PukNgae <cryolitia@uniontech.com>,
	Dom Rodriguez <shymega@shymega.org.uk>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] hwmon: (gpd-fan) Allow forcing the Duo board quirk
Date: Tue, 15 Dec 2026 15:02:23 -0500
Message-ID: <20261215200208.1663041-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-raffle-maternity-b761@gregkh>
References: <2026121539-raffle-maternity-b761@gregkh>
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

From: Cryolitia PukNgae <cryolitia@uniontech.com>

[ Upstream commit 9f86f7570d6ea8c493b01521cb75e509972eb3a3 ]

The GPD Duo board data is not listed in gpd_module_drvdata, so the
gpd_fan_board parameter cannot select its quirk explicitly.

Add the missing entry.

Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
Fixes: 0ab88e239439 ("hwmon: add GPD devices sensor driver")
Cc: stable@vger.kernel.org
Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
Link: https://patch.msgid.link/20261210-gpd-v1-1-299f1027eeec@uniontech.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adjusted the patch context for the missing Micro PC 2 entry in gpd_module_drvdata. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/gpd-fan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/gpd-fan.c b/drivers/hwmon/gpd-fan.c
index 310f461e1d633..c4bf7872183d0 100644
--- a/drivers/hwmon/gpd-fan.c
+++ b/drivers/hwmon/gpd-fan.c
@@ -219,7 +219,8 @@ static const struct dmi_system_id dmi_table[] = {
 };
 
 static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
-	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, NULL
+	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
+	&gpd_duo_drvdata, NULL
 };
 
 // Helper functions to handle EC read/write
-- 
2.53.0

