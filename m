Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346682;
	b=wz3d9iARSkWF9Tek07sC0UyWa7A/u6bMS8N1RQrgiIOvZsFMebm4Do9QfWrG8RVux+W8
	 ceHLeDSv8Uzw9El6dmYu6DiCWT9AGDmwzqrr2A2U95uU4xIRfZo4mBE+AXzifENJbRKqj
	 bfF8AV6xX746amRN1sut7xcCC2qfQLKBuP2PMrJIs2Ua33RT+z8ZPsCQdz3SVQZIXcLtw
	 ZOSb1Kskuj7i4+27rqR3KSpFGwID3RFq6DNX2Izb1XD72M88dWyjk8jh67y8yfYnkSw53
	 6zRbqgEnsgm+omn+bqyJUgqavzLSxm9pDTduOjYwQae3XqTZlDXD068dWTWnOta+10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iYtNk5sJgXP/H5h+PCkbTYEjR4U7n3SIWXeLhArncrQ=;
	b=mAmacr+9e5ayA60+qhBlqJlAq4qVIfUYli6RrXiqcz6UERG5OJbnTbuARvcxc0hjd4dJ
	 NliP2c5fR0AuRtBd3PR/e12843QJhWQS1jheoKRLI2tanXKm6CYXIksS4xaoo5WH9uj2t
	 GAO6b3MupaFqpy0v/nyEgLm67z6Ze6/eGR8LCWBPTHISzHMf32mRyRV3wNolCPglTvLjU
	 qV10+Q4GxhAXQTgB2J+hR+W1zLdtWcPLbJbC8AAT1BW3f3G2z0TQ/slzQHCxfV4K+3GHc
	 ZEn4lA3IVWoOaARNmZrU3lr3f8ygYSNXUUgb2xtoDqES2XNtlSMLqZgfobi+Qs5xrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laF8XYgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E7B606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laF8XYgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256171F000C2;
	Fri,  4 Dec 2026 01:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346682;
	bh=iYtNk5sJgXP/H5h+PCkbTYEjR4U7n3SIWXeLhArncrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=laF8XYgoJMrRrK5zPtyq6nP6BKyQ6NPcJeKxU2kqtE7n6f6FKshht7TIk1tXMx3W1
	 S8Mbz5hRxAjWDT439or1yLS0sftsOIG+dJ3iA1/SWJfj/I0HigpidT+oSiG1L5YUp3
	 HJST11AwAGpHKIs5zcC9ejGkPWOPRvUzPYGK3uraJBdayekkHxUG2ggUl0Ly5KvHYt
	 W/rYVOrEy+ycVUf4WdSiYAw3MsXllYuz8n6m5VOw475yxwho6aoFF2+UBqqyLkBFY3
	 AA1FZ8iHJ/8oURpJBTQvX9ZjpGybtHic5y+gdID1kpzft5Q6X6nEQguD44m+AKdqx2
	 h5E8cJnTjPDBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jing Zhou <Jing.Zhou@amd.com>,
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
	Charlene Liu <charlene.liu@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	ChiaHsuan Chung <chiahsuan.chung@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] drm/amd/display: Seed boot clocks to avoid lowering pre-OS display clocks
Date: Thu,  3 Dec 2026 20:11:19 -0500
Message-ID: <20261204010951.1593055-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120251-strength-outrank-ea4c@gregkh>
References: <2026120251-strength-outrank-ea4c@gregkh>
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

From: Jing Zhou <Jing.Zhou@amd.com>

[ Upstream commit eaf4ff850d97eb608482fa3497f1b89b2e628781 ]

[WHY]
USB4 DPIA HPD can arrive early in boot, before the first stream commit.
Its link detection runs prepare_phy_clocks(), which goes through
clk_mgr_exit_optimized_pwr_state() and clk_mgr_optimize_pwr_state()
and calls update_clocks(dc->current_state).

At that point both dc->current_state->bw_ctx.bw.dcn.clk and
clk_mgr->clks are still zero, because init_clocks() memsets them. On the
safe_to_lower path, dcn42_update_clocks() clamps the requested DPPCLK to
the 100MHz floor and programs it. This drops DPPCLK below what the
GOP-lit eDP pipe needs, and the panel flashes white.

[HOW]
1. In dcn42_init_clocks() and dcn42b_init_clocks(), seed clk_mgr->clks
   dispclk/dppclk from the boot snapshot(10kHz units, x10).
2. Add a DC core helper, sync_current_state_clocks_from_clk_mgr().
   After every hwss.init_hw() call (legacy_hardware_init, D0 entry in
   dc_set_power_state, and dc_reinitialize_hardware), it copies
   clk_mgr->clks into dc->current_state->bw_ctx.bw.dcn.clk for DCN.
   A later update_clocks() before the first commit then sees the real
   pre-OS clocks and does not lower them. Raising clocks is still
   allowed and does not cause a flash.

Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Cc: Charlene Liu <charlene.liu@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Reviewed-by: ChiaHsuan Chung <chiahsuan.chung@amd.com>
Signed-off-by: Jing Zhou <Jing.Zhou@amd.com>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2f289740a04f08a5ce4b5e3c69af6e32ab4a540e)
Cc: stable@vger.kernel.org
[ sashal: Renamed legacy_hardware_init() to dc_hardware_init() in the dc.c hunk context and function header, since this tree already uses the new name. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c |  3 +++
 .../display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c   |  4 ++++
 drivers/gpu/drm/amd/display/dc/core/dc.c         | 16 +++++++++++++++-
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c
index 19ef0b92e8e60..bb44501a9ed2e 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c
@@ -632,6 +632,9 @@ void dcn42_init_clocks(struct clk_mgr *clk_mgr_base)
 	DC_LOG_SMU("dp_dto_source_clock %d, dprefclk %d\n", clk_mgr_base->dp_dto_source_clock_in_khz, clk_mgr_base->dprefclk_khz);
 	dcn42_dump_clk_registers(&clk_mgr_base->boot_snapshot, clk_mgr);
 
+	/* Snapshot is in 10kHz units; seed clks so update_clocks() does not lower the pre-OS clocks */
+	clk_mgr_base->clks.dispclk_khz = clk_mgr_base->boot_snapshot.dispclk * 10;
+	clk_mgr_base->clks.dppclk_khz = clk_mgr_base->boot_snapshot.dppclk * 10;
 	clk_mgr_base->clks.ref_dtbclk_khz =  clk_mgr_base->boot_snapshot.dtbclk * 10;
 	clk_mgr_base->clks.dtbclk_en = clk_mgr_base->boot_snapshot.dtbclk > 59000;
 }
diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c
index 2c2ba09221e4d..5b391cea12f02 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c
@@ -240,6 +240,10 @@ void dcn42b_init_clocks(struct clk_mgr *clk_mgr_base)
 
 	DC_LOG_SMU("dp_dto_source_clock %d, dprefclk %d\n", clk_mgr_base->dp_dto_source_clock_in_khz, clk_mgr_base->dprefclk_khz);
 	dcn42b_dump_clk_registers(&clk_mgr_base->boot_snapshot, clk_mgr);
+
+	/* Snapshot is in 10kHz units; seed clks so update_clocks() does not lower the pre-OS clocks */
+	clk_mgr_base->clks.dispclk_khz = clk_mgr_base->boot_snapshot.dispclk * 10;
+	clk_mgr_base->clks.dppclk_khz = clk_mgr_base->boot_snapshot.dppclk * 10;
 }
 
 static struct clk_bw_params dcn42b_bw_params = {
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc.c b/drivers/gpu/drm/amd/display/dc/core/dc.c
index 58d9a4378dbf0..95110dd65ae32 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc.c
@@ -1640,12 +1640,25 @@ static void detect_edp_presence(struct dc *dc)
 	}
 }
 
+static void sync_current_state_clocks_from_clk_mgr(struct dc *dc)
+{
+	if (!dc->current_state || !dc->clk_mgr)
+		return;
+
+	if (!(dc->ctx->dce_version == DCN_VERSION_4_2 || dc->ctx->dce_version == DCN_VERSION_4_2B))
+		return;
+
+	dc->current_state->bw_ctx.bw.dcn.clk = dc->clk_mgr->clks;
+}
+
 void dc_hardware_init(struct dc *dc)
 {
 
 	detect_edp_presence(dc);
-	if (dc->ctx->dce_environment != DCE_ENV_VIRTUAL_HW)
+	if (dc->ctx->dce_environment != DCE_ENV_VIRTUAL_HW) {
 		dc->hwss.init_hw(dc);
+		sync_current_state_clocks_from_clk_mgr(dc);
+	}
 	dc_dmub_srv_notify_fw_dc_power_state(dc->ctx->dmub_srv, DC_ACPI_CM_POWER_STATE_D0);
 }
 
@@ -6521,6 +6534,7 @@ void dc_set_power_state(struct dc *dc, enum dc_acpi_cm_power_state power_state)
 		dc_dmub_srv_notify_fw_dc_power_state(dc->ctx->dmub_srv, power_state);
 
 		dc->hwss.init_hw(dc);
+		sync_current_state_clocks_from_clk_mgr(dc);
 
 		if (dc->hwss.init_sys_ctx != NULL &&
 			dc->vm_pa_config.valid) {
-- 
2.53.0

