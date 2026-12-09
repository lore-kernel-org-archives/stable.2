Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824240;
	b=ERJofpwck40wLI1Eov6CbtGWtJ6cMtapYRr/EdFPE0w7pzcSbRwHq9A5yrmMQ+5f1ra4
	 Y/LI8GcywZucot/lLX9Qvr0GY1OVGFOoT4sZoeNG4CQEGLx14li2t5odBAoN2C/QY6XvN
	 uq+IZsaNjVPes3u7S0sjJw5Fh2MY6G9W/aW98+HXvZge4ZesZfTVh7Bu2UQdUc2ohi77Z
	 TwSy27W6XLUt27UU4qJFeyCdLxwSWdA1Gm7QygHobWbofCx6JWi75dIhUODqnnsBMZcoo
	 bKnwUtPTBmUFqJpaPuVpCGShn6+s0qRNNUoratmCS5rgizt/ByDKsA/SfREW04BPE+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824240;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vRJkeqOGkrFevAcCxnRiEIERZrXEhRn5HeS2D497wX0=;
	b=Pu7OEmPV9ZEkBwTykMxZpNGeN2tNFbEX3tCuIFJpnMihmFGKva7wyELMd58xotrQVthu
	 eiaFn/LLsWla960YrWT3f0WjLTUwwZRBeD7UCF6M0DLhaCq2+MWlzxuZ9753ghat3BeIR
	 56WzVeTZTyfSkfshjNl4MV+NJaBvqPSv4rUeqtS8Zgmzgh9/CuxxE4H0ZmhHwsHy+MO3R
	 LiRSAGhcHEJJFU7AFDBYpSi95t2CcDLnZWQcNkyII4lrnIBVRsMTLYO1kyBaOTY/ZiRZZ
	 jjpMS2FV2hVBRdiOikOt0hmpaISu+ZvKR2sxSAkhc7aAPGUAO1ZKWvtmB18EZ7W9q9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR3nmivo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37B5606A32F;
	Wed,  9 Dec 2026 13:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR3nmivo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796824240;
	b=glZCt5QQRNHHZkImzdJwTsVrHSiHsQztDh3Z4AJVI2FYUM0+zgqDldv8/rM3PFwEhWNQ
	 pFP/b3KYBQ3rVs1IdxA/cbU084RrI2qUzWjR26PNlHuZ/JfXy8N9fr8g4lIlLFw49RH3J
	 t5UL5VZQ6AdUxUELjw0bXDUOS9W/NezJAj/THVoO+t7GdGwy9vsiPU1YumD10GJQNK/AR
	 zrijqXQEQgATh7sxb9OvVxcuSzCexi10G/MwSjbKi5v6NjOcpTqBOCg463z5gUbNMo/Ib
	 DUYY9bg2AiqxMops5sJZ7ncCSN9HRqSJygOM+IYm2cYW98bwBzszPE3hjWtmCtMdR+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824240;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vRJkeqOGkrFevAcCxnRiEIERZrXEhRn5HeS2D497wX0=;
	b=1GeWRW5pofsaOA44l7XhRYVNlHW9wai5WHOeUp51qejOvjsUfuveh71izkMaxjtJyg18
	 40ysTlUWezkx678HWtoC+0SRH5SBPmlULKv/11swixCIfx2VzAchlQmeTL7VQ/UCaGy4a
	 CZPFnewHweCctyyWpZGYJ24YfXgWOG03IPh36YahfKDm3Dsr7DuycDH6fiBgg529g3vbS
	 CP8PPachKINp3Od5Zgw5eTyw4GVrCRfb/Z47KZTjCyA2IpLDEi5GvLKeqFzlnuNBpRJXM
	 mObgnOiF5FySoysg8G9ZaNijoDIlX02LHGMj/Rz9GvQW1+9ohzi4I+LJipBjOjiQ3pQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBF881F0092B;
	Wed,  9 Dec 2026 13:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824240;
	bh=vRJkeqOGkrFevAcCxnRiEIERZrXEhRn5HeS2D497wX0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VR3nmivoU3VPRdjU+akb5PzESWwILrh587RjETS/WGEsIFHKcHIfq3YisTteevLxW
	 n8NZf0VbvacbQCu5hwPyEaxHi+Cl9wCVsW4zST73qzfcq8ktMgCtycJifqLLhtfPPM
	 1J6u10MDrWbLk8AZQdR4mVyq3vRRP4Pl/lD6tXsSEcw/fKymJaGolvrD9bP9QEmmLM
	 17gRl+7bWs9jFgDUI7LNDvW/mOoKrSeD1MpZVqWQvY3Qj2EPxfSUk+2bmVIfUn/ynq
	 AJ/yAV1ZmC7yNSWwWOW7zp07MNWAoaW3RIuUKBqLluNuhOLXq8BgfAR6aq1nOfprus
	 /gsiueoTNNMLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F7235196A;
	Wed,  9 Dec 2026 13:50:39 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 08:50:38 -0500
Subject: [PATCH v2] firmware: arm_scmi: sensors: Reject SENSOR_CONFIG_SET
 before protocol v2.0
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
Message-Id: <20261209-scmi-cfg-v2-v2-1-f753098854c3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eLk3Ezd5LR03TIjXUvDZFODNFMzs2SLZCWgjoKi1LTMCrBp0bG
 1tQBk+dGpXQAAAA==
X-Change-ID: 20261209-scmi-cfg-v2-91c50f566c8c
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, James Buck <jbuck2005+linux@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796824238; l=2327;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=0HArSo2MJ4hcH5/9w/UqA8EEyCPfFvmKuO+dUVOBOM4=;
 b=17Lg82wNeiRI8JiV7Km7CHAtvwf1FDkgbLRyyEtTCH0mnoWMZOfjmWPf09SveBAG9E9Tz8+Vf
 xUGEvYEAhUyAeMeePzuoYR+TQjPKqYRz6fb6r7wEhO6ylSmDGDGH8Yc
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
Reply-To: jbuck2005@gmail.com

From: James Buck <jbuck2005+linux@gmail.com>

SENSOR_CONFIG_SET was introduced in version 2.0 of the SCMI sensor
protocol, but scmi_sensor_config_set() sends it whatever version the
platform reports. A platform that implements an older version fails
the request with whatever error its firmware picks, and callers cannot
tell that apart from a real failure to configure a sensor.

That matters since scmi-hwmon started to enable every sensor with
SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
such a platform it now drops all of them. The CIX Sky1 firmware
reports version 1.0 of the sensor protocol and is one of them.

Return -EOPNOTSUPP without sending anything when the platform reports
a sensor protocol version older than 2.0. From version 2.0 on the
command is mandatory, so a failure there is still reported as one.

Tested on an Orange Pi 6 (CIX Sky1, sensor protocol 1.0): all hwmon
channels and thermal zones of scmi-hwmon are kept again.

Fixes: 7b83c5f41088 ("firmware: arm_scmi: Add SCMI v3.0 sensor configuration support")
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
---
Changes in v2:
- Check the protocol version instead of asking the platform (Cristian).
- Fixes the sensor config commit instead of the hwmon one.
- Drop the scmi_protocol.h comment change.
- Patch 2/2 of v1 was applied by Guenter and is not resent.
- Link to v1: https://lore.kernel.org/r/20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com
---
 drivers/firmware/arm_scmi/sensors.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm_scmi/sensors.c
index 8cc78393c..91810ac5a 100644
--- a/drivers/firmware/arm_scmi/sensors.c
+++ b/drivers/firmware/arm_scmi/sensors.c
@@ -809,6 +809,10 @@ static int scmi_sensor_config_set(const struct scmi_protocol_handle *ph,
 	if (sensor_id >= si->num_sensors)
 		return -EINVAL;
 
+	/* SENSOR_CONFIG_SET was introduced in version 2.0 of the protocol */
+	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
+		return -EOPNOTSUPP;
+
 	ret = ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
 				      sizeof(*msg), 0, &t);
 	if (ret)

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-scmi-cfg-v2-91c50f566c8c

Best regards,
-- 
James Buck <jbuck2005@gmail.com>


