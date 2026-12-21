Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819199;
	b=dRze28Ij2m7JygJlplppj+sCgSZa4INbqg7epRNCwKNy+jurRd1KR4BT1QcZW+SvW2dO
	 wq2rxkdEKoF5gnQkVoxY6zg5rMLEzX0JdsJAkXZ0I/zbUa6v+n5zl7WWJDPOOdVBFNKLL
	 98ib7fZatHEXy3jSeP+W+2Y1MZYssrc5di3LU1X65CXlWJbgFqu7yNoCl4Et7r8IuEme6
	 Uo7Dn3XW5dfgL1NleHpUVhBW+ddXCBDWq9oz626HR7XUPN7VPvwdZA1tjfeqngRhKcxuy
	 Yv0tRNvcnk/bNVtnyy5QQpHWSy8qf5jIjzAhgGYuqvTd+AiYWj0ZnJmlHtXJ4/qZfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KqjzxZaNTeirJh/og5HA5MQAwJQM6X3tLs1ZUV9la/w=;
	b=eY3TzI0AOHIzw6ra0Rtsn32dOKwqJqBzghNfiv1p3Jk2ToInTZjH54HV7TN/dnZuO7nN
	 1x1GlWqs7tlrl+GGJw3jtIMyy9mAAH1gtW6cebon+A6QzgqonDwaROyACN8XMnQVuOXjL
	 bBH0Mm1CJbkAUYQ3vhxcAH2S5G+78zUUjwudd53tPXh7ybGdlWac2/R3HsYXv+PnAG2lz
	 0CpF5OKtcUWIG8OSGj+7yZzVL10vLkisAB1bjZmcKwyxnkjwfBY8TWeKER5jXwClcqkqL
	 5udzpRUsHWAv58HmSAE3iJCMwI3i7CP3+Dgv3FOum+lCiT2qdknOq+L1G5m/ccJcHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIYhxLYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB530606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIYhxLYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA53E1F000D9;
	Mon, 21 Dec 2026 02:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797819199;
	bh=KqjzxZaNTeirJh/og5HA5MQAwJQM6X3tLs1ZUV9la/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aIYhxLYF/lAs7RLxoZx7iHKk9ydshYHUwaSDoqGMj+sUnV8DTOOg1M3NnxXSZXdej
	 svV8DbKgldxF0qWdMgQH38130FCx5RV8x9gSqh8e/IjNvdFTqVxdDFgwPKCNV6OaKb
	 gf2APoQZW0aCChGJXZpzw9JqDg1qMAg3oxWoOWFv3UYzTDS8yAXsl+hfjJNO8j14yb
	 kwHchMBZtRVf8Qmw2zeF8plZ9mgSwZHFR9hCcXAmq8haOaHgnfBbHuGt6JvikJMcGp
	 vVxaIAi8CNmmZyNOJ20URoc5RbI6rAAyHs5ZXRfHMrR7qkpwywejkb01R1IxAeMk80
	 O6283HWxf/tiQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Asad Kamal <asad.kamal@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/amd/pm: fix hwmon power1_input above 2147 W
Date: Sun, 20 Dec 2026 21:13:17 -0500
Message-ID: <20261221021256.1130926-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122007-headset-upchuck-c78d@gregkh>
References: <2026122007-headset-upchuck-c78d@gregkh>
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
[ sashal: Retained power_2_mwatt() to convert sensor readings that aren't already in milliwatts. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 31 ++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 6cdb8dda97e0f..e03f721487fdb 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3259,44 +3259,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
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
 	r = amdgpu_pm_get_sensor_generic(adev, sensor, (void *)&query);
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

