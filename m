Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693268;
	b=Fkd4Y889sfnJVPds6H56ZPGC5pzpCGFzR0K+4KUvi+/jHQow2tek7VRXfY3xblUj7NSG
	 h6lkAG2tDUsHR4WQ8/rstSdR+iUOR8bs9s7oT82uXFZP9CsqX/PzF8dL19uqX/M/VHXcQ
	 TZludr+1BH4Z7i6Yx0MQQWHm1y7DQVIv4NMO2AfR7qK7+Xm+I1hUOu1CXa/oiQo6AgTq4
	 X0QkbtPw1IPwX+2/w6bzx4IrCijkEPTehc0xnGCYKkn0vMkTeAq0JZCESnIZJ6INWUeAP
	 UZ8+ZPnP7h80uZONvrKa69bIRx4ny3xgsFpQ9j2hiVy8NnHtpCfUgIOFrtRrwIHZuBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693268;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BpJSDRDCQFTr2SAoOwrQOkCPAfzg6qOP+hv/SmKiI4k=;
	b=5opc7qv9Mn6yJSUNxKW3dNhEj3lK2UD7xsEMjXj+s7Q3rqJCZD16nQPxSrrEwRR4rHEq
	 FDfoZSOUS5jFdmskUPx04vR+ZzDNpWEJT/7YlcR6IYuxBWb6EHk/JBt+KNIE+RCtlWiIk
	 STOYlZYH6C36cd4rWTQqirjGIrDAe6kju0sE3ndJqzhI35y2Sb+BuJbiIqINhgSbgYCde
	 sgHghDJW+5IWy9HNFtSWAMkwlrUHKO4A4COHUb95PLDwNug/SMGnDPhYXZ/mlcIdwFdvL
	 IsYqk04kvS07CtRhFH0N990GzErPiHD2ayRtm8aWpkiqxqaZi0ePF2w6A12+ydchVcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=tdgu7AqO;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F4A606A332;
	Sat, 19 Dec 2026 15:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F4A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=tdgu7AqO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693265; x=1797952465;
	bh=BpJSDRDCQFTr2SAoOwrQOkCPAfzg6qOP+hv/SmKiI4k=;
	h=From:Subject:Date:Message-Id:To:Cc:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=tdgu7AqOx8l/+gdeat1cAX3WN3NwNRQQXB2WUcvKfoBiKykHFsYkKgETH4YvN6V4j
	 mJqfTL+PI5iYnC6bTKrhdxTy0B2pqyrSofgRovbTsW6yaowJ3VrTqFvcik0DTF+Mnd
	 lsXYmCZep0br+p7wfYBTRGReATj2YhQZIJJIWH4B5YYOmIPoiCcu2XAU/9wxom6bqy
	 zQFdLr2N0yjL/B2FTME6li5Q4N0lPk0Vz7hkxQif/BpSsJSk0RCb6EO3ekj4jKls53
	 ArXWB+LoNWe1b800o06yuAAUszpBNlAyvM4RPBxUzKuK42sHvC3B8uZPjk0oPy13TB
	 ew5/wPLi8VzJw==
X-Pm-Submission-Id: 4js7ND1tRjz2ScNX
From: "Beat M. Liechti" <beat@softbase.tech>
Subject: [PATCH v4 0/3] drm/msm: fix CTL/LM swap on color management
 changes
Date: Sat, 19 Dec 2026 16:14:18 +0100
Message-Id: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NQQ6CMBBFr0K6dggtLQIr72FYlGGQuqCkU1BDu
 LuAicuXvP/+KpiCIxZ1sopAi2Pnxx30JRE42PFB4LqdhcpUIZWU0E0zjB4CsZ8DEvDLTrDkcNX
 GYFUiVlSKfT0F6t37LN+bH/PcPgnjkTuMwXH04XNeL/nh/V+ywhQ6T6U2KgMJLdl4Y9/H1jKlk
 XAQzbZtXyzsYWu9AAAA
X-Change-ID: 20261211-dpu-no-resource-swap-v3-7455c98cc9e8
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 "Beat M. Liechti" <beat@softbase.tech>, stable@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0

Closing the lid of an X1E laptop under GNOME with an external display
attached moves the still active external CRTC to other CTL/LM blocks
without a modeset, which ends in SMMU faults and a hung display
pipeline. Zhongyuan Zhang hit the same bug on SM8550 with KWin, and
Vladislav Poplavskiy hit it on SM8250 with GNOME.

Patch 1 restores the clearing of the CRTC mixer state on resource
assignment, so that mixers[].hw_dspp no longer points to released
DSPPs. Patch 2 fixes the CTL/LM swap in DPU and only requires a modeset
when a CRTC without DSPPs needs them. Patch 3 removes the CTM-only
allow_modeset hack in msm_atomic_check(), which patch 2 makes
redundant.

Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
LG 4K60 monitor on the HDMI port (DP to HDMI bridge). Without the
series every lid close reproduces the corruption and hang. With v4 (on
the 7.0.0-48 Ubuntu kernel), lid close/open, Night Light toggled with
the lid open and closed, and switching the color profiles of both
outputs produced no SMMU faults, vblank timeouts or frame done timeouts,
and with drm.debug=0x16 no commit was rejected for requiring a modeset.
Two cold boots with the monitor attached, one of them closing the lid
right after login, were clean as well. A small libdrm test that clears
GAMMA_LUT and CTM and sets them again without allowing a modeset passed
on both outputs. On msm-next the series has been compile tested (W=1, no
new warnings).

Setting a LUT or CTM on a CRTC without reserved DSPPs still needs a
modeset. Zhongyuan saw KWin's TEST_ONLY commits for Night Light rejected
for this reason on v2 and v3; KWin then applies the color itself.

The root cause analysis, the fixes and the changelogs were developed
with an AI coding assistant (Claude by Anthropic). I reviewed the
changes and tested them on the hardware above.

Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
Changes in v4:
- New patch 1: clear stale mixer state in dpu_crtc_assign_resources(),
  which was lost when the code moved to dpu_crtc.c (Sashiko review)
- Patch 2: require a modeset when CTM or GAMMA_LUT is set on a CRTC
  without reserved DSPPs, instead of checking the old CTM/GAMMA_LUT
  values, so re-enabling them after clearing needs no modeset (Sashiko
  review)
- Patch 3: commit message adjusted to patch 2; picked up Tested-by
  (Vladislav)
- Patches 1 and 2: Tested-by tags given for v3 (Zhongyuan, Vladislav) not
  carried over, as patch 1 is new and the check in patch 2 changed
- Link to v3: https://patch.msgid.link/20261211065643.14520-1-beat@softbase.tech

Changes in v3:
- Patch 1: require a modeset only when CTM/GAMMA_LUT gets enabled, not
  when it gets disabled; drop the verbose comments (Dmitry)
- Patch 1: Zhongyuan's Tested-by not carried over, as the check changed
- Patch 2: commit message adjusted to the relaxed check in patch 1;
  picked up Reviewed-by (Dmitry) and Tested-by (Zhongyuan)
- Link to v2: https://lore.kernel.org/r/20261101122943.8155-2-beat@softbase.tech

Changes in v2:
- Patch 1: don't set allow_modeset on behalf of userspace (Dmitry)
- Patch 2: new, drops the legacy CTM check (Sashiko review)
- Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech

---
Beat M. Liechti (3):
      drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
      drm/msm/dpu: don't reassign resources on color management changes
      drm/msm: drop the CTM modeset hack from msm_atomic_check()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 10 ++++++++--
 drivers/gpu/drm/msm/msm_atomic.c         | 17 +----------------
 2 files changed, 9 insertions(+), 18 deletions(-)
---
base-commit: ba970587a0e1203b6a0934b5b9174886b4c4d24c
change-id: 20261211-dpu-no-resource-swap-v3-7455c98cc9e8

Kind regards,
-- 
Beat M. Liechti <beat@softbase.tech>

