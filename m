Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382789;
	b=oQhkak0hxLzq09s0ubbbTxmAR/6H/NR+Ay7C93XplOt5hWUWd48gJTzaZrFpChCNiHXf
	 N7VwBA/8aNgfu+yKyG+iFpvN7Vjymoh3dIzimcYCEjKeWZCzH/A2rp0Xc1cKL6KvwrcWE
	 YiEWtgJS3ptrtE/kz9W1omCFF4z3uf/Ps4mKzr7NSqSuuJRajYnfcqRakyhQ3miuEk4cZ
	 LV2MpEayJh1uf4ucndgjngWWF2KMs+7G+LBJ/3lckYHPf8c8Snq2Ikufrb93rqCUppRP1
	 NHbmC1iNCKCLwaXr72hrzULaoTZ5RlTwNBt2vExczOv6+Qa8vNKY1Fx3FH6PT8Iw73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SZNz3qxfqef9rmrVIG+AySnCU3QDyCOmfFXtm0bc/1M=;
	b=YCzJvYEyXiDJ6DkuTp+cy6FLQ3/BhmnTvPpxLjR0Jo1HDCeoTQCUMAPn14+2GEa/KYxS
	 icbgcK61I5mS7xzvgQVCzFiz9Gi0Y6Vl+etEDIsJ7VwIvVw5znhrD4I/bLUPliGojc5lL
	 gPyuwmymn2F3sAbEZEJr2pthchbEVvMtrum4xqU6WSusOAfO5zguFVnCluvIX3vrpI63g
	 s/MTYGSFXhxU6RYMpWxCvSvRC9NgWUs3M5Si9xSz1iuLkPESjzZ5uPHEkI2dYlqe0FtBb
	 5khE1zJJByS+hW4bakiQUBOX9BfkA7tdug1mVcr7Y7s2MEoE1OCW55anKzoJiKK5Ugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhMMCGpm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35FF606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhMMCGpm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292D41F01562;
	Wed, 16 Dec 2026 00:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382789;
	bh=SZNz3qxfqef9rmrVIG+AySnCU3QDyCOmfFXtm0bc/1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HhMMCGpmZFKYaMNmb8S9qDRhUPGnAbG0Ml06zBD4/coFPAXrqjDsfJuagIfy2hqpz
	 jMb/+/G3ZDykbuv+O3bXoPFOQyd9PuL4Bd2pcpwIg8PIb2KUo9CNxNb4iFGPaosmLu
	 7h5yifGPDz8qWXsZPdw8s7sJg5+avYq/mpUjZipGmSS/uYkPVLWIqO+EokFQnpMMdi
	 86WR/NOuFZw4TZUbh6bh5Z/upSM0IEHBkmoSUA4lPvdzwcdShGdah7HnRQ8MYCGvkL
	 PjFnLPw9D8oaaZc07/X2DBjWK2OgrFpV0H8uBRscaZctneYQRXJ2XZFTL2q6fmbQby
	 Z7SOobZp0JJkQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Thorsten Blum <blum@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] thermal: sysfs: Fix indentation in create_s32_tzp_attr()
Date: Tue, 15 Dec 2026 19:59:46 -0500
Message-ID: <20261216005939.1235785-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216005939.1235785-1-sashal@kernel.org>
References: <2026121527-gathering-cultural-9256@gregkh>
 <20261216005939.1235785-1-sashal@kernel.org>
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

From: Thorsten Blum <blum@kernel.org>

[ Upstream commit 361da59d7909a63b978fa1cd19cde65c34c86ffd ]

Indent the show callback consistently with the store callback and use an
early return if the thermal zone parameters are not available.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261003000011.58045-3-blum@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: 52424a7805a0 ("thermal: sysfs: take the zone lock in the tzp attribute handlers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/thermal_sysfs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/thermal_sysfs.c b/drivers/thermal/thermal_sysfs.c
index 07ada68d4bf9d..456def8b32dea 100644
--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -288,12 +288,12 @@ sustainable_power_store(struct device *dev, struct device_attribute *devattr,
 	name##_show(struct device *dev, struct device_attribute *devattr, \
 		char *buf)						\
 	{								\
-	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
+		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
+									\
+		if (!tz->tzp)						\
+			return -EIO;					\
 									\
-	if (tz->tzp)							\
 		return sysfs_emit(buf, "%d\n", tz->tzp->name);		\
-	else								\
-		return -EIO;						\
 	}								\
 									\
 	static ssize_t							\
-- 
2.53.0

