Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761362;
	b=iziguKkE5AH1d+fiX/v2DCHJV9wAeyCXSqRdKZ1fhfV4xn2+uY3BKiVUHXr6rDbA4oyT
	 wYP2XhpENqOMR+U54OGDyze3EdcpI2WPt8fwA/54WWfD4oQWbtSAE+649/TZsgbeY90x5
	 +6v1aE/1tGJ7wN21o+M6jv55geiKMBSr3jP5iHdQobi9hTBOtolLDx+lVwhJsVS6Lno4P
	 XGKE4Mm2ZRWAoubidhJdJmhFTeB0j4BZv8pmHDXkQeApBZL0j/pvR6nW2NW1Lt0ekUDYU
	 SIDGyFDwxcUCsaixwCOL+AU6UFnT1QvRlaSmQU99vTzjt8Sx6gPYOiEpNUy/O7yvP/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761362;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DE10ytacMweHyzx5qmLIVHUEo3p/Uo2zfEiwsd8oLRM=;
	b=Zqa82Y71uCI7H8GVc737XNxFHdPkhEXNaWS02ZFq3niW3hnHVvIe0O108/T5XkYgIVIa
	 fv+UbK3uYkxm0N64CwDVRGi7HA5N9bZQMrDX3Y6WUWbDpjA6BCRsdIrpZ6XAimS5VVADf
	 gS2kBU8KeNkneJ2L63LeOvCjA4/kuWDUuDqU2/3B76aFdGHbGZXWoQMLxOFsf5IigV0QA
	 rE+YqwzT5lIOBKXDrKEWQT9x4Z8wDMQesrX4OYRseQqviGIPYF2T5j0WVx6U0M2DORfui
	 pwkp9nrCmVAcPQcDUwWCKEO0ecZXwY6qbnA0ymimT1rMky9VTAKst7xvlVp72kqJ3og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i7fcJE/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5922A606A31D;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7fcJE/J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761362;
	b=1ieSEhAcES5Lr755mZXf35f57f5IuyiSlqrDpq3flX8nZqgPVqhOL7HzhqlGGlUZD6Vq
	 2/sGmY/4LVN2tk1NBOmtGTlI6vwOEcAN+4+0tkH0AbFQoF15knUKWN2XjJlXWPY9Slvlo
	 3D7QRYAVCIO54J9IDwhrOjR1Gywa+S8WhpZp6VeQpX1ksTSlih0gZKUurn0ye8ry40T8T
	 5Rc+ONgZKeixkqVYQytyMRyLYLdYdY7eEd8MULlLB5q5dMRCVDZCxidUQn4II6St4IR5U
	 3X7P65M9XfYwxHwt9NAkWByGPfjNiU8ZNx6jy0HWA4jnx92W6o9GZJCXq1RGRaYSj0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761362;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DE10ytacMweHyzx5qmLIVHUEo3p/Uo2zfEiwsd8oLRM=;
	b=dWSbLxbazQ5EwfDkQh1gPaeN/NOv5RpWe3OA62G4uNus5mf0/PZKys8veveykrsdoBZe
	 dy8YDed6rze/l25FeqNwOuY1Nv0j+FV9KhjPWb1eW3oIsKh8lDl+bZmPCA0hU+81Fbvt1
	 Z2O8U9tJq5EM/CehzFe/6kjL//KaKGj/VsLNEs/9JYPLnx3D6NdTZS/ukB9p1EaT2FI+7
	 4MGX5ZfGxrVCNr/YfzPb7WNYmmqlbsraN0oEeoAgKwVH35JLqa3F3DW1DDZ7RtMVgpHh4
	 +Tq7F3j4qpvp0XIatUovcW4GObnwd5FODO5vlA6+oxaHuGSQ0h2VPvfIpedoJbJki8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF0ED1F0092B;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761362;
	bh=DE10ytacMweHyzx5qmLIVHUEo3p/Uo2zfEiwsd8oLRM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=i7fcJE/JRtPBYqbhhRecErz2c1n8LnvQ+MC2IXBN22bMgU334CCy6r+eDOCF8yEOt
	 ZLGd3n2jEpUGaM+2ibz3R2qKNS1yVlT2HPSFnKTkYKxh6aoiWBsFiqxKTHCrFwQL49
	 UXn1Zl23M0VNQNeqwRqScPbPV4DO7ivHtJYmrECwxkF+31ZRbmvyMVLx1irDPXLUqR
	 OBzM6ihafbiHzI6ecNctDj5eCrTHCBHOPdkbeO3y0No14HuDc9IHIgKCJYmaOfCfRP
	 NqEsfqABXy6f+aVn4WBkK3+Md+8wy0Q2q+viuB0YDavvyJphRcB4y11aeJSibhH1zZ
	 Kij/G/L59ul/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 410A051533;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Subject: [PATCH 0/2] hwmon: (scmi) Keep sensors on platforms without
 SENSOR_CONFIG_SET
Date: Tue, 08 Dec 2026 15:22:39 -0500
Message-Id: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3eLk3Ezd5LR03bTEpBSLJKNEw9RESyWg8oKi1LTMCrBR0bG1tQB
 3SIZ0WgAAAA==
X-Change-ID: 20261208-scmi-cfg-fabd8b2a1ea9
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.or, linux-kernel@vger.kernel.orgg, 
 James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org, 
 Marek Vasut <marek.vasut@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761360; l=1939;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=wibCjZKFlSy67kQYJXa/JtbhzsXx+2C6dDfZBWXm+bg=;
 b=jBQhqJcQqe1nybww8Pwp1FfZv1I/XNOqGRGkKa9D4BqGHWqlHCk53FNECkBp5280Rs1dWXqoT
 apsGIpyKGPQA8vNSRx8IMuK2ctOEux9WvmGOKzaz6CES4V/GLIMo3oj
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
Reply-To: jbuck2005@gmail.com

Since v7.4-rc3 (and 7.3.7 in stable), scmi-hwmon enables every sensor
with SENSOR_CONFIG_SET before it exposes the channel, and leaves the
sensor out when that fails. Platforms whose firmware does not
implement SENSOR_CONFIG_SET (it only exists from version 2.0 of the
sensor protocol) fail it for every sensor, so they lose all of their
SCMI hwmon channels and thermal zones. The thermal zones have been
lost since 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
can be read"); 68af85b730f9 extended that to the hwmon channels.

The CIX Sky1 firmware on my Orange Pi 6 is such a platform.

Patch 1 makes the sensor protocol ask the platform once, with
PROTOCOL_MESSAGE_ATTRIBUTES, whether SENSOR_CONFIG_SET is there, and
return -EOPNOTSUPP instead of sending it when it is not. Patch 2 keeps
the sensor in scmi-hwmon in that case.

Patch 2 needs patch 1, so it may be simplest to take both through one
tree.

Tested on an Orange Pi 6 (CIX Sky1, sensor protocol 1.0) with 7.3.8:
all 20 SCMI sensors and 13 thermal zones are registered and follow the
load.

Based on v7.4-rc6, as fixes for the current cycle; both patches also
apply to hwmon-next. On Sudeep's for-next/arm_fw/updates, where SCMI
moves to drivers/firmware/arm/scmi/, patch 1 conflicts in one context
line only (devm_kcalloc() vs devm_kzalloc_objs()). I can send a version
on that branch if that is preferred.

---
James Buck (2):
      firmware: arm_scmi: sensors: Report a missing SENSOR_CONFIG_SET
      hwmon: (scmi) Keep sensors the platform cannot configure

 drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
 drivers/hwmon/scmi-hwmon.c          |  7 ++++++-
 include/linux/scmi_protocol.h       |  3 ++-
 3 files changed, 20 insertions(+), 2 deletions(-)
---
base-commit: a881f0a88e12fc971c84ea699875540ecc3681e0
change-id: 20261208-scmi-cfg-fabd8b2a1ea9

Best regards,
-- 
James Buck <jbuck2005@gmail.com>


