Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819439;
	b=3c0MYnUwGZwaow73jCppGf7Z9t3I/U+1RaCNFI8PtriIoDAD0cN/Y7ZtOpPIw7f2RIdr
	 crmuXa2CIT31cSyyE1utvY0bxBKo5mh1EmUJRX9MoIfUsdHTV4yLPitkYPOiZt2hEy+cn
	 ihQ9+5xmuloozTUYyTVStiXMRSXk/tG6eWAMq06o1JTR1FemO8PkzQSuwBpr4Ltsu531P
	 nDNfGyU3eb0D6f/vV4Kak+jxZhVeE2kEuP4xBkMRwBpcaW5yFtfbo1FoXgTYqLWGPUSS+
	 vxYynAhK5reR4rNCdQ1rPpMGSbYIvAgGDjOjaMyPNHN6F3aUkzcOUsRqt0wne23+S7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/m9QrkzDCpGl5unr52Gkog2F2p/ICgYJeX43E+yzuwI=;
	b=x/if2ZLvh3qbqIGPswUuFw3KXRY2vkAP5SW3aQg0pNabqFx5cwS+eWNpFgAjVQNhJaPk
	 Tz2QhBPUKojUm5/kzslfHT/yy1W+wdpmu3XTPCZRZU7BJIcOE67+awtyY2CmB6moZb4Ce
	 uqHNou8M7BFKOktYTHeQSIxBTs9JMOuVCeBlp8EMGge9uLMzcaIobA/7Y281OhPOZxmLg
	 jSbwk79SMlIy1u9cZz+5bCAGGEUUygXw0ZN3W0AaDsU6Kvc0RA9D++fHUcbc0Cda63qY3
	 HZDMMRBEqjmD29RDOj8sBhTuMza8iY/89syGzfikQFr1I81+mwD+oUAV+I8pqtMGg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4I6O0HI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402E7606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4I6O0HI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9F21F000D9;
	Mon, 21 Dec 2026 02:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797819439;
	bh=/m9QrkzDCpGl5unr52Gkog2F2p/ICgYJeX43E+yzuwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X4I6O0HIfItQmyTYNUcqPgC5ZNZV2J1FESxO9uLL6dsWycY09GzvxmrcE9YAav9gX
	 jSZ6umBUppIkR8ODhOZPb6zn1Mch6G29X7OLHTUk6sEANbG+wW3nRFHrFZfvdi4PVH
	 srNJR+fYdw4VZhVsC0xsiIyay5fslupeMTWcbJEJUw4V7pt+c13PNX8LzTsq9FYSUM
	 6PLTr2IOGAT+l/gCjGd26tH5Pz58lzL+cVWH/wW1289b0rPa6Z3gcQFIMk6SCVLvON
	 JUdnq9vMSEQ7IjN6gPmaq4uOSmx5U2L/4t0wb3QVQ8o7sQI1Cz8znVgqC0qO0KLu1n
	 H6hk/z7q1t0Bg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Asad Kamal <asad.kamal@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/amd/pm: fix hwmon power1_input above 2147 W
Date: Sun, 20 Dec 2026 21:17:17 -0500
Message-ID: <20261221021645.1206532-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122008-boaster-arrival-792b@gregkh>
References: <2026122008-boaster-arrival-792b@gregkh>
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

From: Asad Kamal <asad.kamal@amd.com>

[ Upstream commit 8960ebedbee908a08dc1bf4484447423bc96e745 ]

hwmon power1_input and power1_average return microwatts through an int,
so values above 2147.48 W look like errors. Return the status separately
and pass the value back through a u32.

Fixes: a5600853167a ("drm/amd/pm: fix error flow in sensor fetching")
Signed-off-by: Asad Kamal <asad.kamal@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 29d00aa47c46771fdbc2f4b970ea3eda830ef625)
Cc: stable@vger.kernel.org
[ sashal: Kept power_2_mwatt(query) * 1000 to convert packed readings from amdgpu_hwmon_get_sensor_generic(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 31 ++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 1e6818a859c56..2dc89164da823 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3200,44 +3200,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
 }
 
 static int amdgpu_hwmon_get_power(struct device *dev,
-				  enum amd_pp_sensors sensor)
+				  enum amd_pp_sensors sensor, u32 *val)
 {
 	struct amdgpu_device *adev = dev_get_drvdata(dev);
 	u32 query = 0;
 	int r;
 
+	if (!val)
+		return -EINVAL;
+
 	r = amdgpu_hwmon_get_sensor_generic(adev, sensor, (void *)&query);
 	if (r)
 		return r;
 
 	/* convert to microwatts */
-	return power_2_mwatt(query) * 1000;
+	*val = power_2_mwatt(query) * 1000;
+
+	return 0;
 }
 
 static ssize_t amdgpu_hwmon_show_power_avg(struct device *dev,
 					   struct device_attribute *attr,
 					   char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_input(struct device *dev,
 					     struct device_attribute *attr,
 					     char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_cap_generic(struct device *dev,
-- 
2.53.0

