Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820217;
	b=GPkvG24/+JJGBVHNiDlbmhJtm1M4rmTrXnciAmHbeQZVTobcH2ZEiZbFjF9MBc09S6Tr
	 9reEN/wFFoqoNUFlXOt8SrNrZOG1qgng7RY+D/Vl5n2KRJPMgJOvSOIKO1EXCLl9lVNEn
	 cJqF4iT4BIhXWztGg7IS78kwgjHhIO6nqMZtcPbbUGyhGt/nYnDTPnR87KxkBaWWvgisT
	 +7q6pFkWnRNLVHLeuu8BHen4ywYM3qsQsjVNaiGVCa6vHORhqp2rKKU+32Eu8yMFc/5P/
	 bqreR82hsR4k8uj4RBJmc9rDW14EHc+lgwqhWVzOlxpDKAokk9IijApFJ1ssqULMrBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wU+jrl5ahNrqElz4kRcznRi7zQ7guif5XTgU7Xy+6L8=;
	b=e9TXNLYWONRIwxbxOsI02CyaclyORxb+Y6Gw8DdDELCSiW0EkfX8RG2QZx8kyD7sQJ1m
	 +nAdEK6hMLdFma3hZlP2QMKScPCO9dKEK6r5iwGfeV2WO9b0D9tHeMeQvG3BQfzTGcMpi
	 9mIHszezcMStOV3Ie99RyehkzCjEZl7Y5CBAWyT5tAC8BO0ZZRVv2HUjLEtlPkekmP9y8
	 EPv2bSHvSy0mPDdHMwE1xabfQwWLaUKbVFv6iAmRcOr9/gCDxNMStaN2leZMMoF0A/R2p
	 RW0xH4F7SUb10/WZV1cgcjyVMYuDtW5e+AJgBG8+ncHYOUa0FF4KAAkK0c3oocub1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZATzguKI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7234606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZATzguKI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89D51F000D9;
	Mon, 21 Dec 2026 02:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797820216;
	bh=wU+jrl5ahNrqElz4kRcznRi7zQ7guif5XTgU7Xy+6L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZATzguKIrWhZ5ntEdVrDEYhd2M7Qrr4JVFoHvQuHmm9ykZwJvDe14NjaoRbrjPc4n
	 Vnx3FnKbr88nqsRToRz7/FXYEfBMvt58kvHPRwPYH83kfC4AuirlTG7TZlMSLybrIe
	 oMZte5ozHVWdwKmxSBhWws10P09hrznJuYHOmfvbvDB2/+y0+LrlpE1OshYTRHbFTA
	 gTqHSHyuz7KDKNe6GCCxQ52Kl17xXyEFC9o/86WBlyBsVjOC5+C1a/nFgHFg631uKl
	 QsCs12qJPqv7KwOUKVrM7wT9LNmDEX8uOsoiGxdqcJJS2BQ18dg1cbfdFBvojOBwhx
	 sccQ9jTgW8e2g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tom Chung <chiahsuan.chung@amd.com>,
	Ray Wu <ray.wu@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/amd/display: Offset the DSC fairness vars by link in the MST loops
Date: Sun, 20 Dec 2026 21:30:14 -0500
Message-ID: <20261221022929.1467101-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122048-barbell-lustiness-56af@gregkh>
References: <2026122048-barbell-lustiness-56af@gregkh>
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

From: Tom Chung <chiahsuan.chung@amd.com>

[ Upstream commit ba46ec1a74acdaea693b210c768660558f7fc1e2 ]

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
[ sashal: Adapted try_disable_dsc() to recalculate PBN from max_kbps instead of restoring a saved var_pbn. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 76e07897d2896..8618c5131301a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -960,44 +960,47 @@ static int increase_dsc_bpp(struct drm_atomic_state *state,
 			(63 - link_timeslots_used) / remaining_to_increase * mst_state->pbn_div;
 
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
@@ -1053,24 +1056,26 @@ static int try_disable_dsc(struct drm_atomic_state *state,
 		if (next_index == -1)
 			break;
 
-		vars[next_index].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps, fec_overhead_multiplier_x1000);
+		vars[next_index + k].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps,
+							    fec_overhead_multiplier_x1000);
 		ret = drm_dp_atomic_find_time_slots(state,
 						    params[next_index].port->mgr,
 						    params[next_index].port,
-						    vars[next_index].pbn);
+						    vars[next_index + k].pbn);
 		if (ret < 0)
 			return ret;
 
 		ret = drm_dp_mst_atomic_check(state);
 		if (ret == 0) {
-			vars[next_index].dsc_enabled = false;
-			vars[next_index].bpp_x16 = 0;
+			vars[next_index + k].dsc_enabled = false;
+			vars[next_index + k].bpp_x16 = 0;
 		} else {
-			vars[next_index].pbn = kbps_to_peak_pbn(params[next_index].bw_range.max_kbps, fec_overhead_multiplier_x1000);
+			vars[next_index + k].pbn = kbps_to_peak_pbn(params[next_index].bw_range.max_kbps,
+								    fec_overhead_multiplier_x1000);
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 		}
-- 
2.53.0

