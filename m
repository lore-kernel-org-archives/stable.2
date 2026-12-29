Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798575666;
	b=xGg0YKhtQfe3a4OJfapVAyDm1r9NobYukx/9VhM8ezGmIwpiSlBzCHgmW+AuAk9nKy7c
	 hQk2PhyFBH6gEEZNRWLXAn6ocDuiSxC2PXALn7PiF2pcur09bnUD9rtSzzUMJjBzXynZ7
	 e5njz7HDjVr87Jg7Vx/6qyB78dQa8pAhW1M8Z3Vyydl0PbgTaQacX7cnJotn8ovJQz+Ik
	 3hqbS2fhNMGajOvNfQTQPkDFOaSlbb5Pd+SNGr1nWc5rhQxCsKndv8e0AxiW5Lj2zlegF
	 1PcRwHcTZQZDbHUd7eIBYDanAUbxSFZ2iW+RWPyKouzVPr+N5RIYVxSejjeijRh+tlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575666;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdLcx2mJfB+DpQmWEuCVGRqaQfwm624GOClNqyPGZZg=;
	b=K7zMyX4cjUcdT6gEtFVqET5HFuOsrHeBsQSwa5gWey7VjwB7CJhBqCuwafQBWIqTdD7c
	 /QyS3wVrAx8wfVa3rYWmL1aIfucqlslxmho6zWtVZDzMBBdMkO3dN2uhKXtqQCoQgFyJj
	 /Yt9Z4OMWY3yNzn7oEnKjE1OR7gc/uIxCKkLntAZJohrs407gKEOntaJM0LnyiEkesL2e
	 YgVmvllI8aFRjntPv2242AavG/t+R1dF9AohuTMRGyc5K9Xp8uwmVrZWomfA57Ti7guvs
	 zkX/nsbbwqzTSoztIa100rKMVGArPHxGSk40epekl/SNnDtwXXT+OfJbJNU1I7CMReg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lPHUko6/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8D0606A69B;
	Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPHUko6/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798575665;
	b=VsLZuGnBUBikj3Q9zz+9CTvrZM5BUF1EgUQf1IMn6CQWeJxRiPfrEpuB9XuzPjRSE1iq
	 KlPlWGxHWl2fUcsij3aKZeQl+OK8kYi5HHkVVpB9s/dIwuny4r4ycJsGM/9BSBA2UqyUo
	 zYdK8xjZy3iwk0/+511U9oEWfbE3JrS5r1YsMy3ZGWQza9NstA7zOerKLdjjN5yFdLruY
	 QLvLcCGJlNBpA1ThxbYk9sFwWn0helZSGz2WcRDnEdTTai3IIPyzRYSSZQugA0DtqfWCZ
	 EblTefUMH5fNLYhaBL673D5b2clyiTACJ2Udr1V1NlBDPNqXUA03YoNrajYz093SXFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdLcx2mJfB+DpQmWEuCVGRqaQfwm624GOClNqyPGZZg=;
	b=ocTpWkaPAtkGvEFj9PI25ZKrQ/dA3Pt8uqzM1PI1HNHc7rZJt235+ThK/YwoLMYE+H9I
	 8Ar0AuyrA9jJbiysamnxOHTGAvKkJqjGv9PhUkHfBV15W/msdYY9lwmtX5PDxJhK4gEmx
	 7KSfG9mf7IPULKWgnsGe+zk2LynLRF6fatV1VGwj+OueOvtpBhZYjuv3/GmB4YMOaTd0i
	 GxCXMmoP0kcoVBb3YNmVyMuZGP85lUUmoJeHuHq0vrNHJSjKItyEX6O6maUvUh2ELtvlJ
	 /ZF7R8tU/XYBaWpvWQFfi2C178VldJH/e8NS6yc7cXOWlE2zbv84n+/zA9fGeIe/H2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32EA71F000DC;
	Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575665;
	bh=GdLcx2mJfB+DpQmWEuCVGRqaQfwm624GOClNqyPGZZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lPHUko6/K0ke2a5odKYo5/OCw7X12S1JoId8HhJEelqxUm7R9Hjx5L2MBWtu1J9fy
	 NR2CcbnncRZDGzqXD2NjtZKuWcIauIbdn5V9ClFtcFqY1tnXd1o0yNe4nNka5mnEDd
	 x2M82zKXD2OBdI1Y+SFXTnkoCTg6Z+xlZ7joAhqL3kIDpVxW3c0WfcvBCLH5o1p0nN
	 mXvl5JLZTo/vMWPpSxE1+ot5OIU8Nn/WKu4sW/pC/3/G5Kv3yNtBVtCq3EvtMljatT
	 o0qhtSGIvpIooW2lYxYzVs8f/TaVIB6jjdWVDy2UJXDDDYOPtMfxyu89e5Cqnw3Cvw
	 dzS1BlBofLTdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B035558898;
	Tue, 29 Dec 2026 20:21:04 +0000 (UTC)
From: "David R. Hedges via B4 Relay" <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:11 -0600
Subject: [PATCH v2 2/6] drm/nouveau/gsp: don't report failed DP AUX
 transfers as completed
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
Message-Id: <20261229-nouveau-dp-fixes-v2-2-bd8c7074ad9e@thelittleman.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=2326;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=SqzPAPKCuSoMa8NG7FXu+PlQzTScZspdH2iCldy7XaM=;
 b=HAS0oYroZIwQXp26aV1hGFT16e3Y9UtnDsEeaLvHM/K15TC6AuoNdSFX5J85uuqXV/y5ftqnw
 M7dm1jAo0nmDhhCWYWegu3AeqQgWUv6d/VN8AhrSYUUYi2C0cD9Hdn3
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Reply-To: linuxdev844@thelittleman.net
Content-Transfer-Encoding: 7bit

From: "David R. Hedges" <linuxdev844@thelittleman.net>

Commit 9776c0a75a1a ("nouveau/dp: handle retries for AUX CH transfers
with GSP.") put the NV0073_CTRL_CMD_DP_AUXCH_CTRL call in a retry loop
and dropped the check for the call failing.  When RM fails it with
anything other than a retry request, r535_dp_aux_xfer() ignores the
error and returns the reply fields as if a transaction had completed:
replyType becomes the AUX reply, and size and data are copied out.
NVIDIA's own DisplayPort library (EvoAuxBus::transaction() in
open-gpu-kernel-modules) treats a failed AUXCH_CTRL call as a NACK and
ignores the reply.

RM does fail these calls.  On a GA102 with GSP-RM 570.144, replugging
a DP monitor that hasn't come back from DPMS off produces bursts of

  gsp: cli:0xc1d00001 obj:0x00730000 ctrl cmd:0x00731341 failed: 0x0000ffff

(NV_ERR_GENERIC, occasionally NV_ERR_INVALID_DATA), one per AUX
transaction, and the DPCD and EDID reads made during a burst are
judged on whatever the reply fields happen to contain.

Return the error from the control call again, as r535_dp_aux_xfer()
did before the retry loop was added.

Fixes: 9776c0a75a1a ("nouveau/dp: handle retries for AUX CH transfers with GSP.")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c..953392504413 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1101,9 +1101,12 @@ r535_dp_aux_xfer(struct nvkm_outp *outp, u8 type, u32 addr, u8 *data, u8 *psize)
 			msleep(ctrl->retryTimeMs);
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 		} else {
-			memcpy(data, ctrl->data, size);
-			*psize = ctrl->size;
-			ret = ctrl->replyType;
+			/* The reply only describes a transaction if RM completed one. */
+			if (ret == 0) {
+				memcpy(data, ctrl->data, size);
+				*psize = ctrl->size;
+				ret = ctrl->replyType;
+			}
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 			break;
 		}

-- 
2.55.0


