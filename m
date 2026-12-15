Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376755;
	b=Oo5sBGFMb0NznKn9ktuhxgl6/+vRVKoHsX79Bed787C7kkPl+n0flWBdZsqfo2CD5T/J
	 wU+rSTc7ROQrIyIZTEusgUGnYcEjWPGjALmF/Eyy6do7+orVIuT1o3v6y4JIxkTsbVb7z
	 tlNmmobpaVapOZg4dF+Sm9tyion1fCxQS1h4gXOjg2JtxV1AvJqFJiIGxSGclFW2iw9WE
	 u3YgcSweTUulQPS8Ve82IZiJTckRcXfbYkBCa7e4U+L3t93IUMMjKnvC11C0zmtq3BP5t
	 ZixeIfMvuShT7JHEwVXsSbua/BhPBOS00pjdOaEUZXozwGyBIgflJng3QIwMdwQsVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vpqIguq+p+9Wy0R/q47yaQq5BqWSH/gPfWt6rGzKpmc=;
	b=jbTxWi1qO6Sqv07J7T6VZqzErHSkScwC2Cq+sqFV+fe5MVPyaxsZYQj0/JtkYT6ESYbe
	 SRet8/VazjJoKDi1Dx0NWIxjSBlkUfD2qXwAKkN4BSwLcsZPEXRDI/OdrYKcHg78vCIUr
	 FWbrT/AuPvCP1gGi3uoOZtLD+rH1WoE+bY0AeBDw70FIl8tUpiK8V1q/aA7gmqStgPsJ3
	 CwtD9MkusOvTRokS1KoTnzC85COLMuuv0BP4170z2dxACPsSDNqcxaNvyTfr6UCKddptj
	 1e1JJvr0HBxJ6Q3uHpfFLxB0eX2BJtOvI99A2Pcm4CKw61ccB6O2nwAPmQEWhAqni+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOsJz5V2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CF5606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOsJz5V2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9A71F00936;
	Tue, 15 Dec 2026 23:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376755;
	bh=vpqIguq+p+9Wy0R/q47yaQq5BqWSH/gPfWt6rGzKpmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mOsJz5V2j7jeXkYkD6Sl0KDCzH3bTQ8EFBPZ/tXHmokLH9QwzAak9WXuYCGDajsM1
	 MmsP5Irw80hTrGyPaamuQdQ+9yc/J9/EDBtsUn7yrcwU3mZecUjfhvc+4OhD2oNr4E
	 e3IEtYtmyP5fTrmn0fIWrGmiF+Cf+rSbMMqokWhEYAl8oVudYo5SlQeG00z+1Kwgeu
	 ft2PqUTF37u1vy6MxDA+lGM/Ew9wSYwSkU/Ui/2xVrS0Ad6tiv4imFQXhkrRr7eBDJ
	 1NfDrAXUUKYikoxHmWYe/plvurE0sdWmydXYmnoKMepgJI0DIoV6cf18NF5nr2RVcN
	 hrdabmI582TXg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Forain <claudioforain@gmail.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] drm/amd/display: Disallow idle on cursor update during ISM hysteresis
Date: Tue, 15 Dec 2026 18:19:13 -0500
Message-ID: <20261215231715.13255-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121534-graded-postnasal-46db@gregkh>
References: <2026121534-graded-postnasal-46db@gregkh>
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

From: Claudio Forain <claudioforain@gmail.com>

[ Upstream commit 7b7139e470ec9e4d9901ba252c2e2bee22f5dbcb ]

[Why]
Idle optimizations are HW-wide, but the Idle State Manager (ISM) runs per
CRTC. With two displays, a static CRTC's ISM reaches OPTIMIZED_IDLE and
allows idle optimizations while another CRTC is receiving legacy cursor
updates, which hold no vblank reference. The cursor CRTC's ISM then sits in
HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to
HYSTERESIS_BUSY without touching idle.

Every cursor update then calls dc_stream_program_cursor_attributes(),
which exits and re-enters idle through synchronous DMUB commands. On DCNs
that set debug.exit_idle_opt_for_cursor_updates,
dc_stream_program_cursor_position() does the same, for up to four DMUB
commands per cursor update under dc_lock. On Xorg with an RX 9070 XT
(DCN401) the cursor visibly speeds up and slows down.

ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor updates that
started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of the 866
that started in FULL_POWER_RUNNING did, as vblank was enabled there.

[How]
When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to
HYSTERESIS_BUSY, disallow idle. The CRTC's hysteresis timer, re-armed on
END_CURSOR_UPDATE, allows idle again once the cursor stops. Only idle is
touched; static screen optimizations are left alone. FULL_POWER states
are not changed: no timer is pending there that would allow idle again.
The change is not DCN specific, as the cursor attributes path exits idle
on every DCN.

With this change, the same trace shows none of 22732 cursor updates
running with idle allowed, and idle is allowed again once the cursor
stops. Static desktop GPU power is unchanged (25.9 W average over 40 s,
with and without the change).

Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idle
untouched.

Fixes: 754003486c3c ("drm/amd/display: Add Idle state manager(ISM)")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6115
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/4906
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Claudio Forain <claudioforain@gmail.com>
Reviewed-by: Leo Li <sunpeng.li@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 712a9f853a44510de019e784e8ef272fabe9a46a)
Cc: stable@vger.kernel.org
[ sashal: Omitted KUnit tests because the required test infrastructure is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
index 4e57572e12b60..53b6103afb85f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
@@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event dm_ism_dispatch_power_state(
 			mod_delayed_work(system_dfl_wq, &ism->delayed_work,
 					 nsecs_to_jiffies(delay_ns));
 		break;
+	case DM_ISM_STATE_HYSTERESIS_BUSY:
+		/*
+		 * Idle optimizations are HW-wide, so another CRTC's ISM may have
+		 * allowed them while this CRTC was still in hysteresis. Every
+		 * cursor update would then exit and re-enter idle through DMUB.
+		 * Disallow idle when a cursor update starts here; this CRTC's
+		 * hysteresis timer, re-armed on END_CURSOR_UPDATE, allows it
+		 * again once the cursor stops. Only idle is touched, not static
+		 * screen optimizations.
+		 */
+		if (ism->previous_state == DM_ISM_STATE_HYSTERESIS_WAITING) {
+			struct amdgpu_crtc *acrtc = ism_to_amdgpu_crtc(ism);
+			struct dc *dc = drm_to_adev(acrtc->base.dev)->dm.dc;
+
+			dc_allow_idle_optimizations(dc, false);
+		}
+		break;
 	case DM_ISM_STATE_OPTIMIZED_IDLE:
 		sso_delay_ns = dm_ism_get_sso_delay(ism, acrtc_state->stream);
 		if (sso_delay_ns > 0) {
-- 
2.53.0

