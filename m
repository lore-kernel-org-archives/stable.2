Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387847;
	b=cTbMi11B2gzXXY/C4wlB7zUsZYnZgXfluw4aYypVLuWNFXa4OS523Gdmj8byvK9SGndK
	 UEookJz0arMkxPXW38PH5TAQMBQkZfk6PYQYo4B/p9HLboazArpg3xz3QpkgC3VWiedGY
	 yJQR99C9N4KCUnLy087hqOK8/o6NvCJo+KCQ1iyEnLRXfRHue/SAKzfbT1XK71BFpnmQO
	 hdI6UWMd10ZZPwbdGStGXPj3VwBHft5OnP6rkxc+z7tQAI8wR+M5CbwSoe+wDjbc2R4Ci
	 OT2HMNQf1P78ybKifnZmL7Nv2N6f2TLGtg0eFlww4DJYzaKHv3SEeJ0vbGUfjF23tWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387847;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cQtu6y/3dqQ93T8SmVe3nIWTG4UvxRsoFtb9qV3KnTU=;
	b=C2bWPbbFCn1DjhLwjSa2dI7FMjhDEiT6PK4/XHsNmmtiFrM4Q5tuwSXkIhDZheS/5CwX
	 3tD6ky4Uq+9VgMjU5Zm5efHoOEalRGLshj30gcUlM3mImy89lQ38F8363zXmBsxHbJOk3
	 5ux0FQm8dd31hOyL+/5RTIvVb4ioRisZTkZRwVWRXljFmpKsnVhHPscmkEGYHXK3BTygN
	 d12mZbMLT6eOzrTRDSUWVnWSXXGKH+16oDuBLBjV7Ysu1NPYN4LIev9VlCKvxt1m2bw2T
	 sKJ/Q8FVTsTDmDOLJai+E1Dh2PfKO3KTvLr8Ifqz2znbaVwwTjLEcPeBuR5qFiWZpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FahILbsi;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF2A606A322;
	Fri,  4 Dec 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FahILbsi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387846; x=1827923846;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=cQtu6y/3dqQ93T8SmVe3nIWTG4UvxRsoFtb9qV3KnTU=;
  b=FahILbsi20MHjU90D0986+PWY/98VvqNBLDX7+OOue8e54YvbHctMPXZ
   SzXSVAMCrX9Jvq94E8sz4CRlktB9erQSUlnT5f4xw5I14UHF099O2OMM3
   TTSKPsHpSM+C44SO8B92pbNtsmlhzZIUnjdKW2jRMuYyfZCpgjUIw4t86
   LsoDcQhtAege9Ib94XpnAIG86chX66vKELyqW2zJl1HimTCeWapDlykoZ
   hu5+8jE8Ul5xZiusH/2WG0i42pBtDaxPyaqfzTVa0LVZNYhyh1QGActmF
   NrV+zpLPkOhHyyTPRWvaYcvU3Cee26ufr9Sg852kqKi26NzsVNuGt8ST7
   Q==;
X-CSE-ConnectionGUID: 0ok+qpn3QaS2XXCb4gEQKA==
X-CSE-MsgGUID: yAaFezllS8GZdLtZMLewFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5251253"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5251253"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:13:50 -0800
X-CSE-ConnectionGUID: x0u22qdsQAihvxI7EqppBQ==
X-CSE-MsgGUID: sZ0KAonsRUeaJeRDZVxRhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15821944"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:13:48 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Cc: Jaroslav Kysela <perex@perex.cz>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ALSA: hda/hdmi: intelhdmi: Skip ELD notification during hibernation freeze
Date: Fri,  4 Dec 2026 17:43:29 +0530
Message-ID: <20261204121330.785676-1-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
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

intel_pin_eld_notify() skips ELD notifications in PM_EVENT_SUSPEND but
not in PM_EVENT_FREEZE. On hibernation restore, i915 resumes before the
codec, so the notification enables the silent stream on a codec whose
controller is not restored yet. The verbs time out and resume takes
about 35 seconds longer on Meteor Lake.

Skip the notification in FREEZE too, as is done for SUSPEND.

Fixes: 0c37e2eb6b83 ("ALSA: hda/hdmi: fix race in handling acomp ELD notification at resume")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222335
Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
 sound/hda/codecs/hdmi/intelhdmi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/hdmi/intelhdmi.c b/sound/hda/codecs/hdmi/intelhdmi.c
index 73141046d502..46dcc3e50fb3 100644
--- a/sound/hda/codecs/hdmi/intelhdmi.c
+++ b/sound/hda/codecs/hdmi/intelhdmi.c
@@ -166,7 +166,8 @@ static void intel_pin_eld_notify(void *audio_ptr, int port, int pipe)
 	/* skip notification during system suspend (but not in runtime PM);
 	 * the state will be updated at resume
 	 */
-	if (codec->core.dev.power.power_state.event == PM_EVENT_SUSPEND)
+	if (codec->core.dev.power.power_state.event == PM_EVENT_SUSPEND ||
+	    codec->core.dev.power.power_state.event == PM_EVENT_FREEZE)
 		return;
 
 	snd_hdac_i915_set_bclk(&codec->bus->core);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

