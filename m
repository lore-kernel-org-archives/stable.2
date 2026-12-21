Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819983;
	b=w+z3cD6+ZNoU09baEn1YKU4ZvTtzWuxEzFW58SRlJkOKmAW+tCXCXPou+f6Z87o04rIa
	 VkS2MC8eLI0/W46U6pOZlI8kLOwhAcy0EqPHdqBY8c5ueYto6u+cPKoNpF8ixhe+rzaU5
	 ++Jd39FHma1oAre9iHBaO6kMRUBwEzdzgGENGy+lSxJMwg4pRvvqn5BXAv1ezIT48eq8Q
	 Fyx8Q10H37Sh7ajCg2Qp1nJZOGGPWszWcD0WVmzMujGUYTVNArYPrOH3zODCqJXYin+AP
	 B+qINVsEW/MHyNJk4CDHHP8jHAY+pSIJCgJiKcWaayT73a7S5APMdy8wrhq5KS3BXww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WLPv5MjCkQT0GCkrBLojJGJO4Z60QqWRJVwx9YL5fNc=;
	b=rXWphGZMOZFxV69z6MOQHdKwLPPyISHSbU2iPxU0Bcjs07R6GAgh7v5r7Ozq9oDu9vpZ
	 u2H9m4NB828LW7/ISxt+TFkp9Vi6SDWpby4L0Hwz/ao+nKflvXXgWC+3+fnnbIkJskKdK
	 sYEi8Ofxq8GcpncTfX/amr7YAX9QAS4M1hwbn0PlIAY7IJrtaF23/vLwDO7lsNfm9qEAo
	 +bOR2iFf2RQTikLtNr5sLjXwlDuqt9UL0j9JrfJex4kH1/hJvrbNeZGqtFoagKqJgPwpf
	 yF1fZH8qm09CGeznbFVDYANItNBMVdjpjchAvV8s0rroAw6of5BzLB42vVOWDQB19mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJD0eSZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC34E606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJD0eSZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF17D1F000DA;
	Mon, 21 Dec 2026 02:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797819983;
	bh=WLPv5MjCkQT0GCkrBLojJGJO4Z60QqWRJVwx9YL5fNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HJD0eSZt7D/PaWmTUXIfWRI03pJwa2cfhDs/hcWZiDS82CYTY3vol0we1GW4G0EDE
	 fzq9QccqsXbaSNsXGLgJDUokHIZFrm9rioXsXV5WmJUaYrLlnazEHAYacmKXYP4AZ0
	 BQ2y6KxDreK2v87+Bt+dg8cUrWi3cN2L8tENlcA7EexEJdFe5+/tunLqsqnVGslj46
	 PtH6azXDDWdD5zYLmCB9sMpAs5kCYJmCY3isoY6OW/udwbCXwyPB4LPeMrUz/HEdmv
	 pvnZ/gKlZwJdTvFLFdtSqM7c+wHoMa71DJrPsBAa/Q5ivNnFphV+V0mdDBXbGl8Uds
	 56xNcwQGZQ+lw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tom Chung <chiahsuan.chung@amd.com>,
	Ray Wu <ray.wu@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/amd/display: Offset the DSC fairness vars by link in the MST loops
Date: Sun, 20 Dec 2026 21:26:21 -0500
Message-ID: <20261221022603.1381319-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122047-elm-attentive-9f81@gregkh>
References: <2026122047-elm-attentive-9f81@gregkh>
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
[ sashal: Kept the existing PBN recalculation in try_disable_dsc() instead of restoring the saved value from var_pbn. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 2b5556892ce98..f98f68550feb9 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -978,44 +978,47 @@ static int increase_dsc_bpp(struct drm_atomic_state *state,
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
@@ -1071,24 +1074,26 @@ static int try_disable_dsc(struct drm_atomic_state *state,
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

