Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786630;
	b=F+WEhrUVQ7LOYf9RNbWaRC6nQQfZIKmgiuBGhgnTQq3SHeE7emExxUjFi5LcAhm4jz7F
	 ACJBNak/01V9dG9b74gkI29kv/poALl/f09wAyaRzacJNKiEYNRhTwZLTF03/m0KXWXlE
	 aHE8w4AjovLx5x0IGSy9WZBY18vDCcQtlzrVeFpMzDHSg0purIhQFUqm0bNxlQm3wJzdP
	 3MgqVg8FKYcEWwUEzlnnMG0Gdz1PUMBF5H+U25e822aZe/0QNVLDdubBle8Q8cIl8W20h
	 e/iDcrEDnR/yYGvyEt5zBlbA8DiAJ+9rhARh3fIZb9CQNySo1M4mbCmOioVpTmPbPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786630;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FcTtbvNuM7hwNvd2mOAEpP6MUNN1QS+Q+dNKDqUwpwU=;
	b=fnXGzOdQgzMveD5tRKFePwuB3k+6MUNGPqj06tQXy1b9JxwlzmD4iK/uBlWskfjbW6QQ
	 CdVWXJUs70cg+opmqzrlVcPgDp7KhK+8ngdwAbeSm2YLeGPIplpWaLlj3xN5+5ybPrmyP
	 IiB/5szs1cAzs8I81ugtI7wopyuJYF3FAI3SqJj5ZU/5ytKJ/jCJNCqyEnV05PAGB18RY
	 6zNUUgNgRYT80ha095A8E9lrScjBc5MzW0UPQn5wfF9lmTU0NG2pyIbFhVE/1thn6lvOk
	 s2kVjqtSx57AsfzdAWldJA7SzGxZXf97jwMVvYvcClXYwmsPKtYZM7mIo7gUehs6Tcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oh+Mm2dF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681A1606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oh+Mm2dF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEF41F000D9;
	Sun, 20 Dec 2026 17:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786630;
	bh=FcTtbvNuM7hwNvd2mOAEpP6MUNN1QS+Q+dNKDqUwpwU=;
	h=Subject:To:Cc:From:Date;
	b=Oh+Mm2dFFJRAQAdfGYbS08Z6mcfLkO931RQw5vWuvjyMaKwJZ/pD1y6n+TbMzacEn
	 7si/28kzoEkaTbpDRZ6yF/x2/M40vNqaybhj9dGacdHiClrbq+VCpeFWs7gwSbWcQ8
	 5hzHbXLBK07mCpOgCqNrMTUIq+ux0B2ifENJEL6I=
Subject: FAILED: patch "[PATCH] drm/amd/pm: fix hwmon power1_input above 2147 W" failed to apply to 6.12-stable tree
To: asad.kamal@amd.com,alexander.deucher@amd.com,lijo.lazar@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:08:08 +0100
Message-ID: <2026122008-boaster-arrival-792b@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 8960ebedbee908a08dc1bf4484447423bc96e745
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122008-boaster-arrival-792b@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8960ebedbee908a08dc1bf4484447423bc96e745 Mon Sep 17 00:00:00 2001
From: Asad Kamal <asad.kamal@amd.com>
Date: Wed, 9 Dec 2026 23:03:52 +0800
Subject: [PATCH] drm/amd/pm: fix hwmon power1_input above 2147 W

hwmon power1_input and power1_average return microwatts through an int,
so values above 2147.48 W look like errors. Return the status separately
and pass the value back through a u32.

Fixes: a5600853167a ("drm/amd/pm: fix error flow in sensor fetching")
Signed-off-by: Asad Kamal <asad.kamal@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 29d00aa47c46771fdbc2f4b970ea3eda830ef625)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 9780afbf1d9e..bf5d393a95b2 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3374,44 +3374,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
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
-	return query * 1000;
+	*val = query * 1000;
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

