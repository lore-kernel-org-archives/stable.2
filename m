Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786884;
	b=I+lDKCTQImAzB0p6Evx8rocqWA0lkyh0MLCNa/eTE18Ewm5PkaXDLKfrKUVeju+ld8vk
	 u/4F1K+mHB/y6gPQSIf6BCOD3RF6Ohkvj5GSA1P+IZ12OoRszsd4I/DjaKplVYl5rA8z1
	 qNqvfVSu7tOR/UXMrM5Ra1dsbm+vMeHLWaGLqcsyY6EaoohrR8TTF9tLOZJ8dW8SIT7k5
	 va22osZqeaJ9VxAvEL1j1XBbYKzhYc6C7epTnB5bvfJUgs6bnz9QxdcT9HVHKwA67YpJw
	 s3mzyR8b/sgDObmE5Smv57QEEr73z7atP7cvbf1oqQeKrYXBTouJW0ss2IPL7+gzqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786884;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WDX1p2SrKAlk8h/qAiNVXwaD0A+TOT7XIO4rZ1JOaGk=;
	b=MRrrxXb+IqPWY+29iOG+H/TtAqw5E88MDPKZFbSDldS56fy1IRs6iGXOBPN1411zSlnf
	 bq4vTcSCVkOa4lWIVE/9TRfP7YAu4F5y0nXj3GMBR1m95EbZ/SdkdZPf2MSZYE3gErR9n
	 WFBfgZuAVbeiDRz2oXyB9cvCYOxM70nwFsqAPRm9YpNbLCMMkMS4vH0foVCD/gszlmgUv
	 qFs06KrTKISa1ufDNsJ3/QjVE/kM5q1ozkGDGWz6KcVnPM/KFrOtnxxw07jglWnzVM6tc
	 XQM2q1ZQBIKpG03/uQQNl/2zAju3l1KcDZzxk4y2ZHotCCECyImVv5mX5S4QDJNXYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hb49MuA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BD5606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hb49MuA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE601F000D9;
	Sun, 20 Dec 2026 17:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786884;
	bh=WDX1p2SrKAlk8h/qAiNVXwaD0A+TOT7XIO4rZ1JOaGk=;
	h=Subject:To:Cc:From:Date;
	b=hb49MuA6wzqYjOHe4SUqfhgSVxX7gklyEQ0EHd+rkhSAtCmfwWHH/+J4QGR8F5udw
	 s+5z1Yt3Fdy0a4d/fgkLLQqjLuTTWC2xdvijq9mRDXRxkyTNj06toCf6Y0glmT3bSk
	 rs3tV1z+n0kvDirMMIV6gIN/72xGmYxZaMiE/lh4=
Subject: FAILED: patch "[PATCH] drm/amd/display: Offset the DSC fairness vars by link in the" failed to apply to 6.1-stable tree
To: chiahsuan.chung@amd.com,alex.hung@amd.com,alexander.deucher@amd.com,daniel.wheeler@amd.com,ivan.lipski@amd.com,ray.wu@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:10:48 +0100
Message-ID: <2026122048-barbell-lustiness-56af@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ba46ec1a74acdaea693b210c768660558f7fc1e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122048-barbell-lustiness-56af@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ba46ec1a74acdaea693b210c768660558f7fc1e2 Mon Sep 17 00:00:00 2001
From: Tom Chung <chiahsuan.chung@amd.com>
Date: Tue, 17 Nov 2026 01:19:53 +0800
Subject: [PATCH] drm/amd/display: Offset the DSC fairness vars by link in the
 MST loops

[why]
compute_mst_dsc_configs_for_link() shares one vars array across MST
links, with each link's streams starting at index k. increase_dsc_bpp()
and try_disable_dsc() read vars[i + k] but update the picked stream
through vars[next_index], without the offset. For any link after the
first, the loops change the PBN, bpp and DSC state of the first link's
streams, which then get payloads computed for another link.

[how]
Index the picked stream as vars[next_index + k], as the rest of both
functions already does.

Found by CodeQL (CERT-C INT32-C and INT31-C).

Fixes: a550bb165b3f ("drm/amd/display: dsc engine not disabled after unplug dsc mst hub")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4d3b5bdaf0a02bd15e9bf7064fed45e217ee2e77)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index f803ee6cb31c..d17437d574b4 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1100,44 +1100,47 @@ static int increase_dsc_bpp(struct drm_atomic_commit *state,
 			remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
 
 		if (initial_slack[next_index] > fair_pbn_alloc) {
-			vars[next_index].pbn += fair_pbn_alloc;
+			vars[next_index + k].pbn += fair_pbn_alloc;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = bpp_x16_from_pbn(params[next_index], vars[next_index].pbn);
+				vars[next_index + k].bpp_x16 =
+					bpp_x16_from_pbn(params[next_index],
+							 vars[next_index + k].pbn);
 			} else {
-				vars[next_index].pbn -= fair_pbn_alloc;
+				vars[next_index + k].pbn -= fair_pbn_alloc;
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
 		} else {
-			vars[next_index].pbn += initial_slack[next_index];
+			vars[next_index + k].pbn += initial_slack[next_index];
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = params[next_index].bw_range.max_target_bpp_x16;
+				vars[next_index + k].bpp_x16 =
+					params[next_index].bw_range.max_target_bpp_x16;
 			} else {
-				vars[next_index].pbn -= initial_slack[next_index];
+				vars[next_index + k].pbn -= initial_slack[next_index];
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
@@ -1195,31 +1198,32 @@ static int try_disable_dsc(struct drm_atomic_commit *state,
 			break;
 
 		DRM_DEBUG_DRIVER("MST_DSC index #%d, try no compression\n", next_index);
-		var_pbn = vars[next_index].pbn;
-		vars[next_index].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps, fec_overhead_multiplier_x1000);
+		var_pbn = vars[next_index + k].pbn;
+		vars[next_index + k].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps,
+							    fec_overhead_multiplier_x1000);
 		ret = drm_dp_atomic_find_time_slots(state,
 						    params[next_index].port->mgr,
 						    params[next_index].port,
-						    vars[next_index].pbn);
+						    vars[next_index + k].pbn);
 		if (ret < 0) {
 			DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 						__func__, __LINE__, next_index, ret);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			return ret;
 		}
 
 		ret = drm_dp_mst_atomic_check(state);
 		if (ret == 0) {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, greedily disable dsc\n", next_index);
-			vars[next_index].dsc_enabled = false;
-			vars[next_index].bpp_x16 = 0;
+			vars[next_index + k].dsc_enabled = false;
+			vars[next_index + k].bpp_x16 = 0;
 		} else {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, restore optimized pbn value\n", next_index);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0) {
 				DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 							__func__, __LINE__, next_index, ret);

