Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548959;
	b=XEuE/P51QCrpxnhy4oeoTi0ATsbzpzyBSmqgSKydgxTMw8BbADdWFe+HDR2RzIjvx3xt
	 +uI7bhVGFIfF+Es5wi5+URqePo1ne7B1Q0lwW1sf3a9DhM8ntJbl1TIHxKoqCWh3Kre8k
	 63f/wwcdHmO8+vN2fxo9TqXG7KfWle1VuqHANdOBFvUMlTau2MdzWLFxVwLV+Z4YBltwH
	 /28kMgT4DYDHCBvmHZ4DRx71HDldMkzMpo/iuEyIWTG1xEAkORK8s86aTSOt6q+E3iqsc
	 VASmidw5GrfJDOsOyOOS4t4P/DRhM7fjMDHbdLxGeF5dAPkx+4LgtmizDzLDxHDzlWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ah5UHwZ99Yw4/D67BsFw1L8Ih5P+6NPKRLMzaQa7BMw=;
	b=V7ol8nECDFItecD23uAavkLqd6IZhnN5oAg4khCMEhP8uksz/lHhi8Q9I3326Sly3kJ8
	 wgFYSVdSvFd7ZHfiXhQGhn533rJLGZ0lKxTtbyPx1BNYyAHNR78GWmcHjOiafFBZ/sXlp
	 Bi7vzzHR3H3AJNwvaFmtrpnsgE28oHi8epZhc/VUBiqpc+LtvzF2yytWqWvPGuENecr06
	 zonqQCOpYNpeQNNAcO/O/fOG0TbfqAGMFXtMnaiOpYvHvhAHrBRBLk+/sAlMo3WAJ8Wd4
	 f8zlChbiPuWufQUnRtRPkfEYx5z/LDFgaSxvtPXw7bHXF1CQlCnXQ+WW+urNfOb9DAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1J08+HB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36A3606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1J08+HB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548959;
	b=umcV2kW8CPTqPE7EgVJ4m5d6GpwCyrvf+lh0bsH8EjMrv2h+Ott0lUYmXttnCs/aIE06
	 zbGT5lMjYd4bFYHzcMSq9BAjkxjVwlwf5X0bKhMbVFuiKLXAcfrfuMQcElDkP6H1SGcY2
	 FfV5eokjyB0MOm3XvMM/BzmuHUNr/uUnK/qfYao9/CzwoWCa/RX9wpDt7KfMnhua+S/WW
	 Y4VdIBTIpgtyzVIAIFwQs5MQ5QeKWBXwrfZxCXyESmi9HlnfRVV6Bc0BesrAuInHHqcVq
	 JJsL3UUiKvORr6Zs5fFy4FsRv/69GJgURP5EHH8QSUn5xnRTAr6IXzRyma3gE7yzDtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ah5UHwZ99Yw4/D67BsFw1L8Ih5P+6NPKRLMzaQa7BMw=;
	b=1NMEa+XnhKG6A0r62ixpsSB05wEL48EGNS2w1oxJQ9BSX1izzc8cPfL/9PSYAHkfCvPz
	 0jmqNYFA64rtyr/SHO/ROFMQ3j37EKnS6v4Ft1IJe83SHJUWlizfc3NFyCb7THg4ZcPDY
	 gPTYTs16bAa8pVf66f7D0gCE8plyRTEd3WIlU/jWlubf1WrP5V3mFJJmZtPWEcGGCpcaw
	 gpFnMtOeM5DXTG3p0Ini8P9WpwYGC82eLmqT5nWt7/drqABWnRfq96UW7+izEgYf0NcIC
	 rElnb07GJev2VYLFy44w/fJVFc4Ah2cWKFRFWbfAHgosITrWSnGo6kB9IH0L0/rqPIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E943E1F000DA;
	Tue, 29 Dec 2026 12:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548959;
	bh=ah5UHwZ99Yw4/D67BsFw1L8Ih5P+6NPKRLMzaQa7BMw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R1J08+HBoOIyi4RbzVUe2sq2InJPthJyUjeXEs+A/A9GC/PUkz3fzngA1IjnX7g0Z
	 SgJ4G86pzOpuQRyUh0Ljn96Cp6WZF4GTPoGemVcqfvZwzu1tRTGBykMPZoj7F3a1kM
	 k4pa+iraUrolqQbhu22eLS9CjEXodvsaX9reQeW+7FsiVtmQRsclReRvB3/lyb5hoe
	 6miidW6rtTVCp7hBr6XqKUCtAr82WpbfoybaWgF49SRF1hoUbu6vO1g08Ajlwg24Sd
	 7B2X2x44hI3s8LRJVKyhfl1vFNYRvNQ543X4IO9+RcjLbA/q4aluBHVwuKYAhKERl1
	 tX+5wAFmkcFpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 790515865C;
	Tue, 29 Dec 2026 12:55:58 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:55:58 +0200
Subject: [PATCH] drm/nouveau: check push buffer range before writing the
 return jump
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
Message-Id: <20261229-p-16-v1-1-b2867d778b6c@akamai.com>
X-B4-Tracking: v=1; b=H4sIAN2tM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQzNdw2STVONEE1MDUwtjJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAGFu9vRoAAAA
X-Change-ID: 20261228-p-16-1c4e3a450583
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ben Skeggs <bskeggs@redhat.com>, Francisco Jerez <currojerez@riseup.net>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548957; l=2377;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=jwJ2C3XXNGGZqcj95pDXn05EJmXV8/7VQgobx3PYQtk=;
 b=mhGNfkK6xO9EZXJyiQJDV34YO1HjUfBCWZEq8Rg5q5gAbqGrh8Eb5+9PT6Jr85ZEv50Aq3ctG
 Rdn1k60F2ndB154jMcaCGV1JklawSU5mau0WpjaEuy4z1LhSAECKnz4
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

On chipsets below 0x25 without a GPFIFO channel,
nouveau_gem_ioctl_pushbuf() writes the return jump into the user's push
buffer with nouveau_bo_wr32() at (push[i].offset + push[i].length - 8) / 4.
Offset and length are u64 values from userspace and are never checked
against the size of the buffer object, and nouveau_bo_wr32() does no
bounds check, so the write can land outside the kernel mapping of the
buffer object.

Commit 2fc87d37be1b ("drm/nouveau: fix u32 overflow in pushbuf reloc
bounds check") fixed the bounds check of the relocations in the same
ioctl, but the push entries are not checked at all.

Before emitting anything on this path, reject push entries whose
offset + length overflows, is below 8 or is beyond the end of the
buffer object.

Found with an AI-assisted code review (Claude Code).
Compile-tested only; not tested on pre-NV25 hardware.

Fixes: a1606a9596e5 ("drm/nouveau: new gem pushbuf interface, bump to 0.0.16")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/gpu/drm/nouveau/nouveau_gem.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouveau/nouveau_gem.c
index 51188be57221..5648da5c3c55 100644
--- a/drivers/gpu/drm/nouveau/nouveau_gem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
@@ -895,6 +895,21 @@ nouveau_gem_ioctl_pushbuf(struct drm_device *dev, void *data,
 			PUSH_DATA(&chan->chan.push, 0);
 		}
 	} else {
+		/* The return jump is written at the end of each push buffer. */
+		for (i = 0; i < req->nr_push; i++) {
+			struct nouveau_bo *nvbo = (void *)(unsigned long)
+				bo[push[i].bo_index].user_priv;
+			u64 end;
+
+			if (unlikely(check_add_overflow(push[i].offset,
+							push[i].length, &end) ||
+				     end < 8 || end > nvbo->bo.base.size)) {
+				NV_PRINTK(err, cli, "push %d outside of bo\n", i);
+				ret = -EINVAL;
+				goto out;
+			}
+		}
+
 		ret = PUSH_WAIT(&chan->chan.push, req->nr_push * (2 + NOUVEAU_DMA_SKIPS));
 		if (ret) {
 			NV_PRINTK(err, cli, "jmp_space: %d\n", ret);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-16-1c4e3a450583

Best regards,
--  
Shahak Morag <smorag@akamai.com>


