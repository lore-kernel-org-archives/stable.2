Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355742;
	b=krDmmYCNrkYEBQdQAc1sF5+u0GBzEo8Bj7dlBmyZPO+9t2iaHuSagX7qltu/XacBmQae
	 2gpnYmGASr/x/WnGkfKWK0TKQHySZVB2li6aAfglqwaIMM9i1vnrKBVbMBgqYBttopRll
	 fkLGEWP6vJ8Omigp0amU8Vck2R5N3u37USBHiJmTn7S7kDcaFqP44S7LRK2eu13ZjOn7o
	 r7yOapAN3ZK2m1+9G9efhAAmnp+jg5hHcvMDKG7WTKjelHiCjOGdcjC6XBoS3WlDcGbYH
	 T+nCPmdJtMGAslWaqg2iulOgdTAEs25nZCg5uMcL5doe7KvfMVueqiK9K/GNd8b5MfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D5D9nu7uQ+qCpVJgVLgPj17FEXcRLam4shUjtb1raAQ=;
	b=XiHawg2oL/BYvrDS3WN9C6uJ1iyMCGKt5bi3HxEyR9yJZDfxr2nFeb6vAIY1p+maXVwS
	 ekTSC3nEPzP3khP9Tu/BC6WqnqVpv83dCdPM9cxwreggyeFAV+5SNgkZ6T0fhK9mLonvH
	 Ww/ZRb6SKtHFVMZw7uqZdN2gD+YVLYnN8+Zzeofs3Hqw6OEB0EO5NFrwmVqDwjvalJPi/
	 7F3NeDXhfQnO8NIcu4Qa+bHtUNbN+68HKZQ9J9xD8QwrG/wyEM1G1xlhJUHNfI0+oyaXv
	 vYeljTm+blzJK5hrdVLtAvLGnwrvkPVozfO2hbpPbAYSCtQNubFNtFcvhcz0L015++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT5oAWCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770A3606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT5oAWCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782521F000C2;
	Fri,  4 Dec 2026 03:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355742;
	bh=D5D9nu7uQ+qCpVJgVLgPj17FEXcRLam4shUjtb1raAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jT5oAWCVokg7zcy6QZgp4b99rKB9pL+KFkp2mBfc3Bw/3E+MsXhMVeFKFTZH80pnM
	 GsJkbJj/rKfWfWy2z33UYF4NV1bksh36XTvi1E8dV/sAptQUJB4cdmZfE3dbKKfq5e
	 SSLn/lP3A6XKtXSPHjDc7Wkz1cN09w4mM9nXZg0rmV38CDIZJCjklo/tSEbZ1HddE5
	 3FUR2kq1ov6GyXkb0mOBSXXzH2pIAVVqkotWkhINZWyvXKYQwaUN26nuYpNEcM9wLO
	 N+2+TKqRm7C02d14yD0WS4toHreLvQIGdae77zGM2xq/XTHSduqGQ/raaU1DOveuTn
	 aVjkPnRNlKYyg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Kees Cook <keescook@chromium.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/4] hwmon: (nct6775-core) Explicitly initialize nct6775_device_names indexes
Date: Thu,  3 Dec 2026 22:42:17 -0500
Message-ID: <20261204034157.2461916-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204034157.2461916-1-sashal@kernel.org>
References: <2026120242-flick-armful-dbb4@gregkh>
 <20261204034157.2461916-1-sashal@kernel.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit 2792fc8f8c834e035b09be42d445085bd8bcac7e ]

Changing the "kinds" enum start value to be 1-indexed instead of
0-indexed caused look-ups in nct6775_device_names[] to be misaligned or
off the end.

Initialize the string list with explicit indexes.

Cc: Rob Herring <robh@kernel.org>
Cc: Kees Cook <keescook@chromium.org>
Fixes: 10a0575ea09d ("hwmon: nct6775-i2c: Use i2c_get_match_data()")
Reviewed-by: Rob Herring <robh@kernel.org>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: 73d857b33cdf ("hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 62545e1867977..5f335a2046ad2 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -63,19 +63,19 @@
 
 /* used to set data->name = nct6775_device_names[data->sio_kind] */
 static const char * const nct6775_device_names[] = {
-	"nct6106",
-	"nct6116",
-	"nct6775",
-	"nct6776",
-	"nct6779",
-	"nct6791",
-	"nct6792",
-	"nct6793",
-	"nct6795",
-	"nct6796",
-	"nct6797",
-	"nct6798",
-	"nct6799",
+	[nct6106] = "nct6106",
+	[nct6116] = "nct6116",
+	[nct6775] = "nct6775",
+	[nct6776] = "nct6776",
+	[nct6779] = "nct6779",
+	[nct6791] = "nct6791",
+	[nct6792] = "nct6792",
+	[nct6793] = "nct6793",
+	[nct6795] = "nct6795",
+	[nct6796] = "nct6796",
+	[nct6797] = "nct6797",
+	[nct6798] = "nct6798",
+	[nct6799] = "nct6799",
 };
 
 /* Common and NCT6775 specific data */
-- 
2.53.0

