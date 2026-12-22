Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970804;
	b=eP/J40Rv5S/s1zxQtil4S2gLapw1E/krWXxofa5zqRAsuczzAF/MUQ1n145knJt4A5eG
	 KWejD7OxTEc3OwN+Sxp4pm9yMj5zFchD42NkR0wkjgsBoHo5i8ID38UeU5GgVofCfNKYB
	 xVk7aREC0mEpAhfl8ViBjBFKvX0kxSprQprumDoafyLdso9ldH42VBTQyrCR/HhO9lc4B
	 +2bCg/37pbhyzvIa2pBNP6jcr8DjvgxT3fHLyWNyv9WlrRCY2vDPRYJPWUSENNSac49wt
	 81AtR5SgNpscknIklpvTIfhs0FBTFVOiDjSy0Qud/lVjHtyWzkBN/IZ3sBOAaDGQTYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970804;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BxTMtNdj4zfmV8jSuwn1K4+aBVTn+epPLjXiPzzltOo=;
	b=Rz/zfQ5lSKjfg4dYF0cT2MQ5QHgNBeIAqrWAdROM3/leh0Og25p8UepcbY1U/QNuROsj
	 w3Oi7527/4WVgeS0pGv1miInk/SQ7EE6L5m46qrgYaqq9ETaRPgZE9wAG6/X58THLi6EP
	 geTI6f9OZ3TzJSvUTuUSxiBQS5gg2n5LZII5BFutfyczyU2Bm+Rbw12uIwQfPY70oseyz
	 ZzDg6K/u8auCitXjfW6Nsy22EJ/974egFukA7n0/QxccKu+wBR8/dA7UWY7idXDos45ww
	 AUHj2UfbKFyRtwFMFmIhWtfuyWZHlq4juzdCnZSSXjc1PYsK3Dkc9dJc2Ud+S1AnhKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNwZKw88;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663AB606A33F;
	Tue, 22 Dec 2026 20:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNwZKw88
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797970804;
	b=jo1vmnD7mNnso2ec1bnLarZu+IfGw0lzZhCazSf7Bo/tqgy9L/HNQQ2EYcTKeTW/yW09
	 Y0Nj0TGkucMqJ7NPr8CjSDKps+jtUnFPKuLu/aLCtZxU4WelcN+kwWaRUXdR8k5X6vk3V
	 /yIeUGitwk44sw4sbiaPiJBOkrEXxDujudrJYHWVJY2AAai+5DgVgHHeAhcLYbxI8Iz8d
	 3gqkNCryqFhWNA+8E9afokMFV5dkAPQloDEc2r87ncfxdwq+/5MNe814LLqC5c+nU4qKB
	 mWuiRlM3mkLiU84XcrISuPDD5yYTbjdWrREac8sOpUyfNcpei0OrMKs/cvLdhKhhlaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797970804;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BxTMtNdj4zfmV8jSuwn1K4+aBVTn+epPLjXiPzzltOo=;
	b=ZT6xUjMje80yGvYXXR2G0+YOHTfcujaMk6xqEp3Flvh0ydd8w3wJYD5/hmMQTw9wE/Sr
	 BqMPFnsnARCLY5yS/Be1TWj0DA//y34fHh25SsLDvs/gRyn6/lOT1Hhl3We0o6b9uKCzc
	 f2rz7GEUmpHj1zwB1czJXqXwiJQRTm9TGcKr98kSgUcumFK7G34ulewWeI/R8YeQKZdUf
	 GY118pjp4UT0PMP/8XN/eectEe8LaFa0ejb6itjgRIGMz4xlRfoZV0zYCOGma1nibphva
	 Cu35w/FinNTYR1Krr4SUy/YRDtCTnrwYMmPFSXhnEN4fHIwZT2/3iqHlv+BCc1GLyHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4E731F000DB;
	Tue, 22 Dec 2026 20:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970804;
	bh=BxTMtNdj4zfmV8jSuwn1K4+aBVTn+epPLjXiPzzltOo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dNwZKw88VfsePmPcwrfm3SU5lI4JWqmLAVjjGcl3ESwnO3kAXnBj6YlOLcS8KzjaZ
	 BaU86E9zJrDjsqM4OYawHvc3yxdAl+xX74V26EDpZ6ZJzXGsern29kWvKHAukSNpMq
	 W7RjfiZQLPn61nOtvvSUimJEswbfF/jqYU7D2vewDMUobuDpW1S0YizM7z1ZKipVTt
	 AJ2wLdwXIeFt8U1I1a9soko0uMId4tEf7yNUw5xtfGw9q2Q5wcfpCdOKgh2UYhNvUg
	 NaASCdSLiZmps1X0NuNxOExtw+yKmKTGPYzmUA8RJ6SJUakCvKYdVNX1scTpk0eesa
	 Gyi4mkuP5TqfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 122B156AB0;
	Tue, 22 Dec 2026 20:20:03 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Subject: [PATCH 0/2] drm/dp_mst: Bound the size of remote I2C sideband
 requests
Date: Tue, 22 Dec 2026 23:19:43 +0300
Message-Id: <20261222-dp-mst-i2c-len-v1-0-1566eb2224e5@protonmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQpAQBAG4KtM/7MpO+JhryIPrMEUS7uSkrsr3
 wG+B1mTaYanB0kvy7ZHeHIFISx9nJVthCdIKY0TER4P3vLJJoFXjSxDqGqZXBmqBgXhSDrZ/Yd
 t974fC7zHFmAAAAA=
X-Change-ID: 20261222-dp-mst-i2c-len-2bc352f10c36
To: Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Sam McNally <sammc@chromium.org>, Imre Deak <imre.deak@intel.com>, 
 Wayne Lin <Wayne.Lin@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797970802; l=1467;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=vmja/YqXqXUvN45MbG3d47X8j01gIbrJDf+HR8/CMXY=;
 b=RjtQMrk7G0AVfBE5aS51C+TZVhMtLm1oB6vXe61LVAvm1B8BDXIyOWf1V3jUnGKww9q0L8mip
 WZZpLJ0snO2DwzeLIYy4r3w7NG0TG8YGw/vjFGhvQN/OkrH6fh1MNGO
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com

drm_dp_mst_i2c_xfer() accepts remote I2C requests that don't fit in the
256 byte sideband message buffer, and drm_dp_encode_sideband_req() then
writes past the end of it. Patch 1 adds the missing size checks and
patch 2 adds KUnit tests for them.

This doesn't depend on my series "drm/dp: Reject 10-bit addresses and
SMBus block reads on DP I2C adapters" from earlier today and applies
with or without it.

Not tested on MST hardware, I have none. Tested with the drm KUnit tests
on UML (639/639), also under KASAN. With the checks from patch 1
reverted, both new tests fail. A reproducer is available on request.

The series is based on amd-staging-drm-next and applies to
drm-misc-next and mainline.

AI note: prepared with help from Claude (claude-opus-5-5); reviewed
and tested by me.

---
Eren Özen (2):
      drm/dp_mst: Bound the size of remote I2C sideband requests
      drm/tests: Add KUnit tests for the MST remote I2C request limits

 drivers/gpu/drm/display/drm_dp_mst_topology.c      | 29 +++++++++---
 .../gpu/drm/display/drm_dp_mst_topology_internal.h |  5 ++
 drivers/gpu/drm/tests/drm_dp_mst_helper_test.c     | 55 ++++++++++++++++++++++
 include/drm/display/drm_dp_mst_helper.h            |  3 +-
 4 files changed, 85 insertions(+), 7 deletions(-)
---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261222-dp-mst-i2c-len-2bc352f10c36

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


