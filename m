Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798575666;
	b=CwQmWIJOets5nGiIjaJfqB4M+cujq5UynL1R0EpkxaRPCj+Z0sv/kBz8GTpkbR5PR57+
	 Z8iPHVW/Tnum8Drg+awF11kCeI0Qqorxjda3b+4ZAcKsw+q2EQOdgO2iIHqPRTGypSxl4
	 Cy3cdyyi+5p9pBpAt/jGoeywN/Wd4ksH1aDhzwCI4K9lN6y1M9zm6tgSB/AMszlMHMohO
	 eoYQcJPpNhyrRfONZErbqcl5a7QLURF3gEsJ9wqJNK9xscU8ptn1kw0VB5+YIYHZcdKFF
	 t0x7lsK+x0fCub9xcgL+zDe1MrceT/Q65UDDRP1MQzlP4ly84fpJyG1QpEPJT/Yhm9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575666;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PHSZjVMYt+hTODoGn23i0CH/oPUQ8fERrM2ROMt2QxQ=;
	b=ndrvH9q5BAgSLWrd5dO54DUNPV47INlNi1upMQ7Ka9pgwE57hokfnApzM2f+f6STg/Qb
	 MfLXpiwI8STcaTapAywBmPlbYD+/eDtmXLnfJvmNYoepyY8kz5favuLrlQm0gzcSxNTCN
	 KcfNS8x4KTvrjhSpYaUubDxtBwhI2yhuOY845H+XGob0gnO0rWzu7Tg+KGK7EPxeC3Lo4
	 urYnI41ED0LLOV9QXNg2s1PDs7v7kJxevxV+Ua2J2BHhWC39OeeqfdRjQBYe9qXCPFOfS
	 f1gPBZK3NXIdqVA68pYMTI+UlSiHSGWSpN7UltwX8+8PSeNNijBPIV+XTj0YJ33C3LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+8t0vle;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53697606A682;
	Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+8t0vle
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798575666;
	b=I3xXt8Uq+ZEW0AvnleUqXubR8Jn3MNcEKT+qM4CYDD1wvdBtItuyAHfNbiI0yaDcWj6t
	 OAcAogfxeCsTnXgIp/IMoZEIqsGVlC+VJAO7xE5cEiP2Sd2r5PN9eEpNNiSm/CajR3OUN
	 14JzZD/0xkFtVQD3MPALcrBFiodKTVxywxjGQw4rlOlZXFMfGeu0cHiOTwsq/ToOUc2PB
	 eFo2AB5ufbXtCc5V1zS6whMdaPbg0GyVLMOYbWlQdWmXyYh6yS1ek07225tZiJXJf8Y4i
	 QAN+HKxTl+UJqGo0GFEdQEVaKwXWkU6SzfYhRqnM6yipmY7SJh0rkxA1j7ONQtf2B3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PHSZjVMYt+hTODoGn23i0CH/oPUQ8fERrM2ROMt2QxQ=;
	b=0xC2O1LN9ITyUtAuaS/PniJT7hiNvvgzVl5QYS7nNI339FgZcwrU2f1Lrb1x0NfRJxHF
	 JgFjoFi+/8txkN80GH7rQECoWijgrofp6UftnpQb9yN93iX9pifzTCPwvySg1SuWBJ/BP
	 0/DBkGmdr1qLEeqoa48VfF2h4vuxpi4w4kSPMzg183qkpbqqX3G/R32wAxk8dCcTSePWt
	 4CewbxcPOlakLe1gMjRpg5hVEBZ8nCR/P1kzhcPHsHmJO7TZSt0FbJh4JWs6WA3NxvYb0
	 3Sk+Z6/d77irM+/62Cx1xyrlVERMr4Mo9TB5TnIhsuVOUmVzIctLie9ryF2DEpCYZVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 757051F000DD;
	Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575666;
	bh=PHSZjVMYt+hTODoGn23i0CH/oPUQ8fERrM2ROMt2QxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P+8t0vle0rxGUdQ1qK+QIbd26ktZCuGshnhK3h4o4yqddg3SlVE4X8B6bEVdAZDB/
	 6kyjCx2P0ZBHpgT2P3wt35mAke6njk8MTWFaJtIbYzLuEZ+UN3MiG7BhDA4D1sUuw0
	 6gl7yQEYG9d5y7u7qn4dJNujNUdi7hY6mOVsXpdkoDruhw1YC5LlxASGxB8hlxK9Q3
	 LombMOTTehtP+O5QkC0WO90zX8Oe9Ze5Ttxt2pITyuCpgweCycizjoHgEeAj4JOyNA
	 i/DNTwgKxdbMX/J0x5IsgejmBYyNGqxwMIhi4tKxLyDzxalHtNRv6OFcPFYJpDvEEh
	 3FHJt/8hoUOZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F019D5889C;
	Tue, 29 Dec 2026 20:21:04 +0000 (UTC)
From: "David R. Hedges via B4 Relay" <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:12 -0600
Subject: [PATCH v2 3/6] drm/nouveau/gsp: don't dereference a failed DP_CTRL
 reply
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
Message-Id: <20261229-nouveau-dp-fixes-v2-3-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=2102;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=76YjLe0j9LfmeP/bsRhAYiwgHd2u7UQHWHR0dyrZOS8=;
 b=m8Fcu/OqBkLNrddX1FqXLSj6dG/+p6S1eFLwFNcxro5NYqwZ/ImqQgx2eDrEZuTFU795jHY0m
 nyY+NFO2TyzBMQwDhqofTQbEaaI57TJo8bcKc2vGv2GTqh0/WvZ+aSB
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Reply-To: linuxdev844@thelittleman.net
Content-Transfer-Encoding: 7bit

From: "David R. Hedges" <linuxdev844@thelittleman.net>

Commit eb284f4b3781 ("drm/nouveau/dp: Honor GSP link training retry
timeouts") put the NV0073_CTRL_CMD_DP_CTRL call in
r535_dp_train_target() in a retry loop and dropped the check for the
call failing.  The reply's err field is now read whatever
nvkm_gsp_rm_ctrl_push() returned, but when the GSP RPC itself fails,
a timeout for instance, the reply is NULL.

On a GA102 with GSP-RM 570.144 this turned a display hang into an
oops.  A modeset hit "core notifier timeout", and releasing the output
afterwards timed out waiting for GSP:

  WARNING: nvkm/subdev/gsp/rm/r535/rpc.c:164 at r535_gsp_msgq_wait+0xb1/0xc0 [nouveau]
  ...
  BUG: kernel NULL pointer dereference, address: 0000000000000010
  RIP: 0010:r535_dp_train_target+0x1db/0x220 [nouveau]
  Call Trace:
   r535_dp_release+0x73/0xe0 [nouveau]
   nvkm_uoutp_mthd+0xaf0/0xc70 [nouveau]
   ...
   nvif_outp_release+0x1b/0xb0 [nouveau]
   nv50_disp_atomic_commit_core+0x5ba/0x6b0 [nouveau]

0x10 is the offset of err in NV0073_CTRL_DP_CTRL_PARAMS.  Only look at
err if the control call succeeded.

Fixes: eb284f4b3781 ("drm/nouveau/dp: Honor GSP link training retry timeouts")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index 953392504413..028f342e020b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1006,7 +1006,7 @@ r535_dp_train_target(struct nvkm_outp *outp, u8 target, bool mst, u8 link_nr, u8
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 		} else {
 			/* GSP didn't say to retry, or we were successful */
-			if (ctrl->err)
+			if (ret == 0 && ctrl->err)
 				ret = -EIO;
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 			break;

-- 
2.55.0


