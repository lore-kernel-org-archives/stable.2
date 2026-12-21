Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819735;
	b=Cpxpr3toaX72HBjR9G5bDR3B8O91UA10U1is3T+vYCTKXF6ZYwjTGAYfZrPoIfUdt0ci
	 f/TSHZHPRd+8Eu7gGcoCXWyYLna/b3rx4uDIwTTPwofL9jbTBuI7xqPJdLQrPepDi1ryR
	 4i56ocvnD+qhEfu/oqDjxTP9DqYdgeFRcdLWGFoMkbIhMmJZcKdVhlviw2oUC9Zn48145
	 68CBNejuJomR9SyuBRLzz25mhsosCE3CQt/sU2e915EWLcizxL4WMI/KOn4c6uhfzkPbj
	 Pa/siVIddh2m4oORZ6OHK2igGNqn2P7fF9n5/leznC3bMRshxn0iSOfFv8otZuvNC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=niVaWavpVvDStJad+HIJZGQ7cGC6jj/TQoUW+E3dlG4=;
	b=OskgarXZh3hSJwEFHKZaAN43TkUwWHuQlzKn0NCXP/gl+aCflW4DSi5cBZZgtSz9VPLF
	 HF7XO8I0gcl5Ujd9J53MGHlLIMFDpIpfrSit6RV3lMMguAaF4goJbS5LLiF/bqz57AVsG
	 X8VvmAo1RJFuiAfePF4+PWMh52+EE8bLMSpuGXzhMz3HsoKyOsnHzlrhdxUBixJd/d6TF
	 N1VI3fWKELi2ZiolEgR7z6KNmjQWkFbADRB6EWpzFrW53ZiKRn0BdHxg0owSmcGqSz9bW
	 r+FShMwLz9jqTr4QdFUAT4XA0x0ENjam5MjHpoXG+cZupOVnV5JMcr2U3aCFWGeH94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jd/fwlWV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F49E606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jd/fwlWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8164F1F000D9;
	Mon, 21 Dec 2026 02:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797819735;
	bh=niVaWavpVvDStJad+HIJZGQ7cGC6jj/TQoUW+E3dlG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jd/fwlWVePH5wOqhGnYHxntfER2BVbCTZSTYK2VNZ2o4sUzeSiil12JrezI5mp0YU
	 H+ucv8jxKz2unVUjD6bk9FQXclFPXXq7ifQsVFR3X4aJncMjvbjRCRxhhWAkJurQkq
	 pCl/oMCrltZpBXThf1Ll7APQleqvAWNixJDSFw7ujkzkzV7uWg4aIJRzx28g03L3vT
	 JAJ2bp5LX/hQhdsQKBh5RVG8VievowzEzDAHQN44/iYRcd0PAKelvjUfCPPAk6dBIn
	 KVI71qgsXbJOmShOUyQ0kXdCJAjh78aug2W0iM0zWPSmuhZ204DmekHOGFORbnFEVq
	 DSf0ADIw/eDhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Asad Kamal <asad.kamal@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/amd/pm: fix hwmon power1_input above 2147 W
Date: Sun, 20 Dec 2026 21:22:13 -0500
Message-ID: <20261221022142.1288675-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122008-unshaved-relight-77d9@gregkh>
References: <2026122008-unshaved-relight-77d9@gregkh>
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
[ sashal: Adapted the existing packed-power conversion to store microwatts directly in the u32 output parameter. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 470d5d5e21f04..55922d32bf607 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -2783,32 +2783,35 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
 }
 
 static int amdgpu_hwmon_get_power(struct device *dev,
-				  enum amd_pp_sensors sensor)
+				  enum amd_pp_sensors sensor, u32 *val)
 {
 	struct amdgpu_device *adev = dev_get_drvdata(dev);
-	unsigned int uw;
 	u32 query = 0;
 	int r;
 
+	if (!val)
+		return -EINVAL;
+
 	r = amdgpu_hwmon_get_sensor_generic(adev, sensor, (void *)&query);
 	if (r)
 		return r;
 
 	/* convert to microwatts */
-	uw = (query >> 8) * 1000000 + (query & 0xff) * 1000;
+	*val = (query >> 8) * 1000000 + (query & 0xff) * 1000;
 
-	return uw;
+	return 0;
 }
 
 static ssize_t amdgpu_hwmon_show_power_avg(struct device *dev,
 					   struct device_attribute *attr,
 					   char *buf)
 {
-	int val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER, &val);
+	if (r)
+		return r;
 
 	return sysfs_emit(buf, "%u\n", val);
 }
@@ -2817,11 +2820,12 @@ static ssize_t amdgpu_hwmon_show_power_input(struct device *dev,
 					     struct device_attribute *attr,
 					     char *buf)
 {
-	int val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER, &val);
+	if (r)
+		return r;
 
 	return sysfs_emit(buf, "%u\n", val);
 }
-- 
2.53.0

