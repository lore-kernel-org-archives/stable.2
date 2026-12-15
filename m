Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375604;
	b=WGUZVIFpaFyZKEyxk/71anJmpzRJUOvpzAGEFo6ynK0+PbgHNbkSmlSRsqaNkUkC3sW+
	 HOz/Bo7CfpLh11/fGR34SSfhtumfsEnmrdl/ZY2u9bimAbwORxGgv4saceK6vo9Lkw7wU
	 slWifnl+Zg6sLkocg+czXa7bxrog9lflqlJSP4Ugo7JUARM4c6kt+wuUvPlhpQV0q3NWX
	 lNgUx7Z8QZbYeVDhA740jrRqnmeoZcR13Wc3Pnpt3cION+ZTCIhXuKsbX3UJtCjvRivs2
	 zU3UA058V2h38XUAZc26CKOwBZI9O+UuCTnmHiedDETVR3z5alUNGwZH12HCy+UMWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kh7txMo1ZQTztDtOPzdTVRaYlfJp+WsVzMd/PfgvV2E=;
	b=NYzNIWjCwBW1DqvFv/TBsJ7j21DWhJVI/12MGNAP8tlVgmCY5oZTbxhJdoEJbLUN9YLU
	 6MGjUVjxAAOveuobXHKFvmOnr+aU14u/bXG61AWjD2/P0K9X5C5UHMbCQ1c03KK/lYH5/
	 DFfzONkzBLFkqZIigYZLauzouYLwFwHOhQ1+6RyiBqaA+SnOwy38C+aPPcf5LYHhXDcc9
	 Ts1HChCgULqVclfIIit4r7LZ58XiOWp0Bbt68qemIb81KiUSeTqiowzD59zpBu2GcBsdI
	 hHpX0LCdEoZCE3uE9Qq2IihOFaKXwfjATfPHM50sxMFXA8A5wOlVou2xkErjFQ3CIzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drLlLMIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80807606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drLlLMIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D361F00936;
	Tue, 15 Dec 2026 23:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375604;
	bh=Kh7txMo1ZQTztDtOPzdTVRaYlfJp+WsVzMd/PfgvV2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=drLlLMIbPzOKaUNmQXXlqndOxqcFQwrTR4eD30thc19lOgXWOQO6pTqo/b2vmX93p
	 pepcQAyEbLb8EXuflzq4+lpZIImwC4Ku80/vp5QGcvpxX3wzbNlTcMVekjSz+Cnrif
	 aZPYWNfxOO+DQIXG4BeNr2xyiLZtD91OLB6S2bPTlGc3vTt9eH/2Zoyq8xCLDJ75lp
	 6ZO6iTyhS8/zMaZpGS6z9da2UnlLANb3qODweNJER6HPbI0qRg3n7nyvrujpS96SiL
	 9jIiH0cpYe06o5D+T2UrpFffBnEQBgAFrnEdKhArhMSX+kijqPfKH6BRXlmAzxuv/J
	 l2Q6lMtD0k4OA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Harry VanZyllDeJong <hvanzyll@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Leon Huang <leon.huang1@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	James Lin <pinglei.lin@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] drm/amd/display: Honor the Replay stream regeneration wait event
Date: Tue, 15 Dec 2026 18:00:01 -0500
Message-ID: <20261215225934.3877611-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121508-crewmate-triangle-29b1@gregkh>
References: <2026121508-crewmate-triangle-29b1@gregkh>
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

From: Harry VanZyllDeJong <hvanzyll@amd.com>

[ Upstream commit bdad2ec8a2cec24dd4c5ece8257c0bfcbb67f8b2 ]

[Why]
The shared FreeSync Replay inactive mask omits the stream regeneration
wait event. Replay can become eligible before the regeneration wait
period expires after stream enable.

[How]
Include the regeneration wait in the inactive mask. Exercise the
public event API to verify nominal coasting while waiting and
restoration of static-screen coasting after the event clears.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Leon Huang <leon.huang1@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Harry VanZyllDeJong <hvanzyll@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit db4fc9cdb52e678dea1c07676f16e3b6fa8a865a)
Cc: stable@vger.kernel.org
[ sashal: Added the missing replay_event_waiting_stream_regen enum entry with value 0x10000000. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/display/modules/inc/mod_power.h      | 1 +
 drivers/gpu/drm/amd/display/modules/power/power_replay.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/modules/inc/mod_power.h b/drivers/gpu/drm/amd/display/modules/inc/mod_power.h
index 02bee3b1956de..5d1275b7cd469 100644
--- a/drivers/gpu/drm/amd/display/modules/inc/mod_power.h
+++ b/drivers/gpu/drm/amd/display/modules/inc/mod_power.h
@@ -174,6 +174,7 @@ enum replay_event {
 	replay_event_os_request_force_ffu = 0x2000000,
 	replay_event_os_override_hold = 0x4000000,
 	replay_event_crc_window_active = 0x8000000,
+	replay_event_waiting_stream_regen = 0x10000000,
 };
 
 enum replay_enable_option {
diff --git a/drivers/gpu/drm/amd/display/modules/power/power_replay.c b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
index 31d9cb3a12bac..ec064646e1ea0 100644
--- a/drivers/gpu/drm/amd/display/modules/power/power_replay.c
+++ b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
@@ -232,6 +232,7 @@ static bool mod_power_update_replay_active_status(unsigned int active_replay_eve
 			replay_event_sleep_resume |
 			replay_event_disable_in_AC |
 			replay_event_disable_replay_while_detect_display |
+			replay_event_waiting_stream_regen |
 			replay_event_infopacket |
 			replay_event_crc_window_active))
 		return false;
-- 
2.53.0

