Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786627;
	b=FDfpN7zzIu31jaCYygN50RiPrMyGeA58Rehe0PNxw/gclheLBS31WekQli/MBfSRHPOD
	 +j0vHr/23XJT0F+SgRWFtP4IZvOl+Fb5ydwZEZ7MpdPR9YgZYEMBqH2/2ZMXWiTb5R3gU
	 vxLzCqidCtd9n5NalX7eB+P+mEIxHX04I7Bp7t5YmiuCpnjx8DRcaKTC2J578SEXz2Hyp
	 BHN0Q4Mv8i3qQ5OhujXk/ARe/1XxxeYMdIfpRllsZKvAYdXkTny8VLb4OafEo9BXdG3+v
	 xwoiysAqcIVcM9b1Lx55fPyFo20Do4utc0o0qw6cdLGLu8BmmsOYRArvrTC3Ql2gxqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786627;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LCa7YxrG1dgxfX6ld5JV9/lm7OrqqpzwTP6GonM8u5w=;
	b=L0kJp4NxDXC7HmTKiwEdMcIYIMTFlPJCH9an1XYWjfRDo/rE0zV2fYumf7nGBO8ViDLi
	 sMWRTnQENAM131EJ319Mw95mxuWa7251zLPGgBrNvsgv8N9P5JLBGU1wa2nIoH/AHj9YF
	 Pf2wTfberk4lPqUXTyb9eqhEXUhdOy3K2H1nKmKqjKlZ4MUXzmdFUMVDLjWb6xRjaxJYr
	 20nUVPiXKbgrxf4SshoauEgQDa3DdA5zBnIAwsHjGhWfahAZv3aD3mWdpeAoICLHPg4FA
	 o3HN0IKCUJYDKGZcdkJPVyXW5CzkKdSlC3Qaw4q9tVnaDWzJYZ4MvztC4zyL6kuvYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kyUqqrIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACAF606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kyUqqrIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1331F000D9;
	Sun, 20 Dec 2026 17:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786627;
	bh=LCa7YxrG1dgxfX6ld5JV9/lm7OrqqpzwTP6GonM8u5w=;
	h=Subject:To:Cc:From:Date;
	b=kyUqqrIWfLUR9SrXz/hS+4FiGnqBKgna5eWI14ZSOxDmFxqwxwtSlOFKvvmUrkhgC
	 /YkJGvhf2kmmCSq+Nfv+gyXG7LrTBiGqRnQ54a9sOfr2zbgFXkE1aXHVlsXbkp5lXY
	 ml0+AdBkcKUYlCjQhvKGwqyxUomiaWUF+kONZRRY=
Subject: FAILED: patch "[PATCH] drm/amd/pm: fix hwmon power1_input above 2147 W" failed to apply to 6.6-stable tree
To: asad.kamal@amd.com,alexander.deucher@amd.com,lijo.lazar@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:08:08 +0100
Message-ID: <2026122008-unshaved-relight-77d9@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 8960ebedbee908a08dc1bf4484447423bc96e745
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122008-unshaved-relight-77d9@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

