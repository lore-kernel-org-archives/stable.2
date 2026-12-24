Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109530;
	b=bNlGVd/ZAB9QCfaWU+sUaLxenwJSsbDcih/d2iduXgFr/szXdfoJ3iL8PmNEq9RICQnB
	 yZL4liRAVaSXJU7XEgKZEfiGhNIgCIxjniTtu8Ern1K4ImxiXDHjVo/Yo6aib+QVZ/QoB
	 PfZANYcrWcamoN3c2X83v6yPlbVSwgT+O0x5pF+K2NICENxR7btVG1x2eVCroRyr3cUIP
	 7pBHXD5PrIHE1mB1QiSgqogiJ4Gv4O/1pDsmxPdoYPJ6knrPDsPZ27hD6bG+cWSBgdHi5
	 LcCUJl7Kf4rbJDY+G1Kr6LXWpgcSpozf3ByRA6Fgc1OPs73qLO7VIdeDcSa0Iuxvxzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109530;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wUXwYtUx2e6LroTn0Pc19kRNCFqLjDepnpbMKfqB+r8=;
	b=SwDAmKNDDb2wkf1C1M9dBaNHoRdxYKceyUN7rqWUtFBwDOuVT6gVTJb4hFKj491z/Oax
	 NX0KuNxkzIxlDCwv7lAaG7U9qor1V4kslZ93njKyeDQLZ0MS436LWkXKGvqmF+stCgzFy
	 xu5GtXGlvwZGuR7OaWvMfeTP4H6QgsVomsVcV2BaJaS9xCqHCEQU2K+JErD4vkPimF+tK
	 IyjZ92D2cYX+yncXgRoMx+VP+khXasBJeRdH/xQPIEp1dfh9V+ak85D26P8g9dBpax7ut
	 SKmzg3Dkz0CRuYUPQqtyzdTAzBLejMjkuHDecDyjYQKP37/svdT0Pb3DtSlInM6aLzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8fny07r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE42F606A31A;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8fny07r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109530;
	b=BvwrvVVpTxbW5gfGZG3eNPWGhg547XNz9bPEw6eTBcNVViK4yt6eEUZfyGjHh//zn0WM
	 rzkBO5rB8bV6HaCVSxZlvMhL4P45LeNp8IhABaR8q2S/WeOZn8V20y0C8e9louRROZ2H7
	 nolyAdCgRy9euhXSrFwL4HwWULfBb7IvQKXdcMrH2BiiISdZz32nCF8bQ4gi+YgpsZ8TS
	 vaOjP7rjUioebiIWI8h9KebmvSoXu6iXNc1d2A5osF0ErNaMcoMyehDATuRMHJ0t5nEYt
	 huvFr3xTjne33GZ4RnXEa+FRq8YPtZSuj23CzgM6o7zU5lOgs4iMjhmHXGeHhbkhNOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109530;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wUXwYtUx2e6LroTn0Pc19kRNCFqLjDepnpbMKfqB+r8=;
	b=NIfEJyE5MFMq4bK6bX1/fWybh04F5cObN4gmpL83Wx6N1wpZJG6nZQBvefj1IdUHtOhs
	 roYzM+1OLsSeQoOxFmkBHrBwtvVuNX0G6t8upeBLFJX932sr6+68P4GWzCONOXN6dSUen
	 dp3ELFHv9QLWzhHV74DpR9wRWUgFBOaoFu7mCXzXl2tYFVo26H3IzGD+DhDbPVOZjsoMx
	 7iHW61JvUXbB61JvlC0AcqI8VD7xpLn7C5YXtwv0sM3izh7JfSRyWh8Pob9B0XJg4oZDB
	 oSh2IayxNfEVq66k9T+El7DeQmfpWYYIbZT+KzSBtAnyC1XEDb0zubzO/1jnK+Z1MsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A9051F000DA;
	Thu, 24 Dec 2026 10:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109530;
	bh=wUXwYtUx2e6LroTn0Pc19kRNCFqLjDepnpbMKfqB+r8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e8fny07rrgtWMT3jfXTvOap367SdQvbFXeDQbDldAbvGarR2YojyLvaOH2JFOnwiU
	 /D9z2ojxXMXVwyddCMB2Cd68NWNQ1Yb4HhH3+TU8oFBh9qJ0ZOkcLnVoYj56tE7STG
	 LPIbpyjEjtnOL3Lu0axEUYWWtqbyI7x+ymj/RgM71GOMgZaLC2T4yOF3MxxaaqcWlT
	 cf+dazAwhVaZzB9hrNVks9YmIKVUn8KUO9Lmhv/ecvLrw8IqQkU6Mtu+iCQdG+iYAm
	 xHqT5f+tcneGLHhZD0yik7/VKLd02zToY4I82SqXRLZx4P6U/40UwxfXsBlovEEpqd
	 qqYqFsDHz8bFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7D31574D9;
	Thu, 24 Dec 2026 10:52:08 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Subject: [PATCH v2 0/4] media: iris: fix Gen1 decoder drains and unneeded
 restarts
Date: Thu, 24 Dec 2026 11:52:09 +0100
Message-Id: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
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
X-B4-Tracking: v=1; b=H4sIAFn5LGsC/4WOQQ6CMBBFr0K6doxtBRJX3sOwKGWAMaSFDhAN4
 e62cACX7+fPm78JxkDI4pFtIuBKTN5FUJdM2N64DoGayELdVCGV0kCBGDp0EhgnWNzZasCgLXN
 l77kulIjXY8CWPof5VZ3MS/1GOyddatSGEepgoiJFi/MTHFn8I1OhJ559+B7bVplE/2esEiTox
 hgt27bMJT6DGQ0NA1596ES17/sPCtNnbfQAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109530; l=2832;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=frhUZpx1K/A2Pzo77rKWxjMdXomMG78mHzmxpbrJNzM=;
 b=TJKwjAcxoWrroDOh8mHcY8WaJHlOQVez4q1DVn6UCdH4NJAH3OzwpogPvK7cwSl0SMaLnknMK
 5S1VZOBErvlA5e3e5YbXiQLtcUs3Kbf2//8wM/yJLgGP4BLS2Ciel7W
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org

Patch 4 is v1. In the middle of a video the Gen1 firmware may report a new
sequence when nothing really changed. The driver now just sends CONTINUE,
without a flush. Before that, a 1280x720 VP9 video crashed the firmware
after 3 frames on the Arduino UNO Q.

While testing it, I found that videos played back to back (STOP, START,
next video) fail too:

- The firmware is done with the second video, but the driver doesn't send a
  LAST buffer, so the client waits forever (patch 1).
- The driver flushes and gets the DPBs back, but never sends them again, so
  the firmware can't decode the next video (patch 2).
- A video queued before START reaches the firmware during the flush, and
  frames get lost (patch 3).

Patch 4 needs the other three: on top of Dmitry's series [1], it alone
turned lost frames into a stall in that case.

Tested on the UNO Q only, on next-20261221. Videos played back to back
failed every time and now pass 28 out of 28. Some other drain cases still
fail as before, for example VP9 when the client ends the drain by
restarting the capture queue.

Dmitry, this overlaps with your series [1]. I can rebase on it if you
prefer.

[1] https://lore.kernel.org/r/20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com

Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
Assisted by Claude to find the bugs and write these patches.

Changes in v2:
- Split the unreadable comparison into a helper with one memcmp() per
  struct and early returns (Bryan)
- Drop the vb2_get_num_buffers() check, which could race with
  VIDIOC_REMOVE_BUFS and VIDIOC_CREATE_BUFS (Sashiko)
  https://sashiko.dev/#/patchset/20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org?part=1
- New patches 1-3
- Link to v1: https://patch.msgid.link/20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org

---
Alexandre Rapaille (4):
      media: iris: return a LAST buffer for every decoder drain
      media: iris: requeue the DPBs when V4L2_DEC_CMD_START ends a drain
      media: iris: hold back input queued during a Gen1 decoder drain
      media: iris: don't restart Gen1 decoding when the sequence is unchanged

 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 54 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 +
 drivers/media/platform/qcom/iris/iris_vb2.c        |  5 ++
 drivers/media/platform/qcom/iris/iris_vdec.c       | 37 ++++++++++++++-
 drivers/media/platform/qcom/iris/iris_vdec.h       |  1 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |  3 ++
 6 files changed, 100 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-iris-gen1-seq-unchanged-aec752c45362

Best regards,
--  
Alexandre Rapaille <alexandre@rapaille.org>


