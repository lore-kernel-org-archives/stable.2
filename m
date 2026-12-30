Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629864;
	b=LCSN/OtXamXq+soSwgkUE2rWr3YaL+skd7j1M70dBGekplTWkQ3ou5wbdWbdBYFsRkvr
	 ZVzrsmvXK0lJemT8CIN+S0spWxQwd5nviBf+vQLtB5huTAwNgnAVL0gTh5AK5lWqNjJY/
	 ahVEKpI6ZEN5RlDcJQlb59ROGqKVRuPl/SUa8GpmyvJYjNwLlpbQXxMr3fjfHhMOkD9Xf
	 vcV0sr0e+BUzhakMk617JT9Aam9ECBO+TXM8bxJoUqR7a62oJUGRtPYO3dUlrq5CvXW+M
	 siTfy6JZBgg3U0DwgEM9K3llxCflx+NDsDOQVDmtrvSXAbrXr/laSo4gHIfPs7nSRCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629864;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gnYtSyGz0pUzPpNbwiPxFYaizpxpPMeT90QUpsx4cvE=;
	b=xpko5CDZHVfxRQPSeoVo903Sah1C2KyHJ3IxD5PRUvaEgY6qNIXO4ml1U7HcbmWBHfY3
	 X3zfcB3sD9tVkFWF2hfjy7XsdmDxIwxbQNqM6glHmAu7qqby+Ztn75Cc5q8ADVu4izKSu
	 IbSVL3BxBi55wcRKu+7vqWkrvuT9FChjgYI7EgzyvcreA/0MLe/f0YH0cOMSG+WKdu3kC
	 PdRQNO0PQGPvdLKvYPoPj08rcF/jRPXSPbbuJcE9/wTRhS96N6hNyQMBM2Ygoy1wKhQ6j
	 93coS7nEyvDLz3Y8mLLs5NhQp94KyhdA5tDY/uIdDrMLEU6MTuh+h7aU9p70e94pctg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiABSM1j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71166606A31F;
	Wed, 30 Dec 2026 11:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiABSM1j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798629864;
	b=LzhBzlk6SYbyl/CU4dWr12bP1k8WfNtSnT0pakXzXr3o71ejhUMk/kKBz3mJkppWKWFG
	 UmKgU1s+MLRAa1zhFqckEelS44IuvCS6VsqhpcYzCB+yDDTIVOkNj9/hMzXyUGKGcYsil
	 gwULn01jueZ5sT6oY/w3AeZ5O5OXpEjLEX/WM66NLK7o/ynS4Huai+YQJRkj68bPOZd34
	 oEeDhueAx7Mals2/2Q7Qas4CVfdiEDNH/HZ9k1t6/sX+9Gf83Z7CBgZdSwqq9msn8wJaE
	 nFlFTLJEyqxurIVIKmxqUbgjHFxgMM/GSArmzrz8e9Tv09X7o1EsZeeE6D2jMiTkk+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629864;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gnYtSyGz0pUzPpNbwiPxFYaizpxpPMeT90QUpsx4cvE=;
	b=HToPLpK0K2zZzPBF7hQJUomIrLkzOqjgxZN5vAFt8yU+SQrU6olk9A7TWPa9449lM6X8
	 XUiCr6zJMeaUvpUSj+aQ5eCq9/U7hgN5rDeBI96CXhISumDIfK3e5MKrFHmv8IudPuID4
	 so+MLMQG8v73kKFaO3FgVtge6StWdr1YQZwq1AGH2HwLAeQGog6Z5VFWV4D9DsGpdvAas
	 Owjtga/cuo/jFxL3snaVCgX1kl74STA7s5o0PzhY9jRJjfJkzsavTMXSssDWNm7MvM9r3
	 V/BaBByKH7Hrw113VUQDIXGMdao2fafRVo8c2JWIxPoyKkRUzlQpkeW2XAUPg3gg2nQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93DCA1F000D9;
	Wed, 30 Dec 2026 11:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629864;
	bh=gnYtSyGz0pUzPpNbwiPxFYaizpxpPMeT90QUpsx4cvE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SiABSM1jciijx3Bd6cdOJ7v/3sYqopxK7VlVp3sh/iYHlQy6aoATJEv1HDSd5qJlP
	 PW4OLTSmL/3sd7hRraRbvdmfSxipcy3zSeMoP9PM6qzDIlCotS1su5L6QE5jEWUg1B
	 oV0XSA8SxDkJUZvIRy5TrekKEGgwKqA/zkcahbiEDn7HTQWouRqexLIirNQD9lRN7T
	 YrtJDGOjQfV3RZGvy9MP2PLyJSelwmPQRIEq8Z35A7r4wpX0LE37Kc4ZBfD4jVAZ6z
	 uZ+j/m76EjjM3jUWuUWSUvxekIipIwz7+XdDjCApxzqFsrf6Md+Yt+F/BmiTEOufam
	 dfICtyooRNiVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E412D58AC7;
	Wed, 30 Dec 2026 11:24:22 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Subject: [PATCH v3 0/5] media: iris: fix Gen1 decoder drains and unneeded
 restarts
Date: Wed, 30 Dec 2026 12:24:21 +0100
Message-Id: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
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
X-B4-Tracking: v=1; b=H4sIAOXpNGsC/4WOSw7CMAxEr4KyxqhxKL8V90As3MQtRigtCa1Aq
 HcnKRuEhFjOaPz8nipyEI5qN3uqwINEaX0KZj5T9kS+YRCXssICVxrRgASJ0LDXEPkKvX+vHBD
 bdYl2WZoVqnTdBa7lPpEPx3eOfXVme8u4vKgoMlSBEiJXvW+vMHXpj86Dk8RbGx6T26Az6L/Go
 EGDcURG1/W61LwP1JFcLrxoQ6OyyYCfqOVvFEIBG7RUc7EtnXNfqHEcX13wA6Y/AQAA
X-Change-ID: 20261223-iris-gen1-seq-unchanged-aec752c45362
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Alexandre Rapaille <alexandre@rapaille.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798629862; l=3919;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=2ZP6LClg3Hf3r3t4nmCHZ0cw+XarnsslSljVNlDUQrg=;
 b=PzN/8KoGbgItg92uVc9NXmw1rrTHK/zuMhG+K2j3pVGLtDLy98rwm+C8QnK0ZY3L8ZFyGcxQl
 AzXnKSBYqv2AJuNtVxEILtLzDzf9pGt0Exw1bJWeVb/D6y/pDwqd8G/
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org

Two problems with the Gen1 decoder, found on the Arduino UNO Q.

Videos played back to back (STOP, START, next video) stall:
- the second drain never gets a LAST buffer (patch 1)
- the flush at the end of a drain takes the DPBs from the firmware and
  nobody gives them back (patch 2)
- input queued before START is decoded too early (patch 3)
- after a session error, STOP returns 0 but LAST never comes (patch 4)

A 1280x720 VP9 video crashes the firmware after 3 frames, because the
driver restarts capture when nothing changed (patch 5).

Tested on the UNO Q only, on next-20261221, with Gen1 and Gen2 firmware.
SM8250 and SC7280 use the same Gen1 code, I don't have these boards.

River Zhou reported that SM8250 firmware can end a drain without a capture
buffer [2]. Agatti does the same when the EOS address is 0, so patch 2
still flushes in that case. Could someone with an SM8250 test it?

Still broken, as before:
- resuming a drain by restarting the OUTPUT queue, or the capture queue
  for VP9
- after a drain in the middle of a GOP, pictures are damaged until the
  next keyframe

V4L2_DEC_CMD_START doesn't work after a drain that ended without a capture
buffer. It didn't before either, but the client now waits instead of
getting an error.

Patch 1 makes the same change as part of 05/11 of Neil's series [3], which
I had missed. Patch 4 is the same change as 13/26 of Dmitry's series [1].
The tests also pass on top of Dmitry's series, with a separate encoder fix
added.

[1] https://lore.kernel.org/r/20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com
[2] https://lore.kernel.org/r/179861919574.6276.15289203165597266442@163.com
[3] https://lore.kernel.org/r/20261125-topic-iris-decoder-drc-fixes-v1-0-58b9f6b3fe86@linaro.org

Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
Assisted by Claude to find the bugs and write these patches.

Changes in v3:
- Patch 2: only flush when no client buffer ends the drain, instead of
  requeuing the DPBs after every flush
- Patch 3: wake up waiting clients on a session error, send held input
  before the capture buffers, serialise STOP and START with STREAMOFF
- Patch 4: new
- Patch 5 (was 4): only the Agatti commit in Fixes
- Link to v2: https://patch.msgid.link/20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org

Changes in v2:
- Split the unreadable comparison into a helper with one memcmp() per
  struct and early returns (Bryan)
- Drop the vb2_get_num_buffers() check, which could race with
  VIDIOC_REMOVE_BUFS and VIDIOC_CREATE_BUFS (Sashiko)
  https://sashiko.dev/#/patchset/20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org?part=1
- New patches 1-3
- Link to v1: https://patch.msgid.link/20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org

---
Alexandre Rapaille (5):
      media: iris: return a LAST buffer for every decoder drain
      media: iris: don't flush the Gen1 firmware after every drain
      media: iris: hold back input queued during a Gen1 decoder drain
      media: iris: refuse decoder and encoder commands after a session error
      media: iris: don't restart Gen1 decoding when the sequence is unchanged

 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 97 ++++++++++++++++++----
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 +
 drivers/media/platform/qcom/iris/iris_state.c      |  7 ++
 drivers/media/platform/qcom/iris/iris_vb2.c        |  8 +-
 drivers/media/platform/qcom/iris/iris_vdec.c       | 31 ++++++-
 drivers/media/platform/qcom/iris/iris_vdec.h       |  1 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |  3 +
 7 files changed, 129 insertions(+), 20 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-iris-gen1-seq-unchanged-aec752c45362

Best regards,
--  
Alexandre Rapaille <alexandre@rapaille.org>


