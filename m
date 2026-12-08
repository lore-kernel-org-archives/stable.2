Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761613;
	b=N9j0XpSPVpmJyABT8SUPtWxJnjUKSn5BBpNkdkT0o/TMS6yASTmmy063TTuZ2vZdK46Y
	 ED2MxeXmYTHHHTpTH9+Y0ahv+QSTdYeQmWSOVxSR1KdJML1XsTuqq3mLBicNFYrowK5hx
	 iWEVetISVdLnMMNQ3VFikroSuJb0ge+Zjazb45+VojogkJ8dIOj98aKuE9XmMJozLsQGU
	 l2MGfgX2XFWn4FpbyzS0vOMbgLp8feF80gdHrDL2ffB8fFBHVLaoBFjIJCxysI8qfCEKd
	 pOFB+WOVV9p33mhi73vam6OIFfODupy7i9kxx2VawDq59AtehhqBuXDmGP+5oDfUoKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761613;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wIG+w3fjBUcv4O5jM5DXye4aat9at2MkBwX6DlDy0q4=;
	b=mC/UrqT8y9uRa0MDOZAW6KFQD5oPT4GMe2k/tbzD7tp4vOfljdS272Q1//a7Iseqyx/E
	 oi1g3WGK89tztb4ByAM40Sa705JtuLs3TRo3G0acPweAg3VFcpBVpBaRGCOtILB/QwKlK
	 H1bApK90GyiL7vjLYADlcLDlSzbFACm2eV/U2fqMb6yj/syXHT71vxsxlXV7Md1rtGcY5
	 8uwW5EbIwxbPlH3Np0L0n6MwerhKaSB2Hmqb3+U/36t6deyPBHPj08r6DlV3XSE2ZbCTj
	 wZgc3woEpOTOpj69205X3au0KavU0VXqVtlOxC5kw0pKauiERQURx+rT30fb3ehFkxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3ywcp5n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DCF606A31D;
	Tue,  8 Dec 2026 20:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3ywcp5n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761613;
	b=sZ/wysDmir/UglXM76cfI9sK25KcB5HI7y3Mpx5XQ1kX3HaztBZ5W5UTAk7ZDsPiTx+b
	 fQfbRsd7zBuBG6QN8fKHXiV38zTYoqkTcT9TKRHmNbZJIYZUM4O/8PZ7fD2CWBy0+Q9H9
	 iINFSm9zhTpXzqCN0oNui6JZMfDWNlOD4ZGk47YSiIKuFfCBJulHtd6iOeSS5RNRs0RXP
	 oVQ1A2cG9/TOH9CfkY3Xi4T8IChrCMqmWvRDa5mDSYsg9xG71fxanp2lMvRPA9ZEdjF8g
	 C70V4ZuJJET4prjHR5WCWsWHPiVdc7HZxQbGa9g12IMc9e4fyksBALWXPGEX78u+L5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761613;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wIG+w3fjBUcv4O5jM5DXye4aat9at2MkBwX6DlDy0q4=;
	b=1pJ1i/21GucBV071nbmjtFq/Te24IOre0IQHrFCHBE+14rzHieG5HALyNY5j3eLHd5NS
	 UwmF+Eo+1GoCDhZ+JcfaVTsuNbp/mtdQpJRrrYgnbkEphkaHRHTVNp2MJNyNf7OoQPa9c
	 BC4JDLIWN/wSpV73nyO0Amy27eiwXVVWX7hmC8FxuJp2pTpixXs2xjYQJdXmPJZnVt71X
	 MnBXV8szwxzG0Sqzt7qkuNzcsZnf/7BBO/Pjx5TBV08EhoOnNxOAlAevC5g9S0ETnqbzG
	 p1tF6Rg8Ox71hhlpqLkHODeVWYmbNeEP3tatZnvaaCpOo1OyJP7DFZu7bEUc/GHumag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81BB31F0092B;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761613;
	bh=wIG+w3fjBUcv4O5jM5DXye4aat9at2MkBwX6DlDy0q4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=H3ywcp5nHEaaUqVD7HBWD0/4/K4olKIOj97e4AcEQZT3Ez9Vethsla+cKqLyyXoL7
	 z+cnqJ1WWcaik67992toYI0785ULqkOyx0WrhXSKbKEL3P9F/Qfxz8ShAXo8UhFJA2
	 qQzrF68R7NF4fSLowOsgsobazVn14vqTawySVndouO/IASpzVBgDZg2OXhOY7Nd6Ru
	 41TTjvLcWQPgwg8UqW9e6w4Du6Crxrl0QJ5vd6+dUC65fKUdSoi5Uz00K+2q2C46NN
	 bczJkihSRGGFo6DfM744X9Y3qnfUFnsnMxDQOeEEniwV+HPyqSTTcR33C2b9HBYiZ1
	 dC3A//tsPQjrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CC0E51558;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Subject: [PATCH RESEND 0/2] hwmon: (scmi) Keep sensors on platforms without
 SENSOR_CONFIG_SET
Date: Tue, 08 Dec 2026 15:26:51 -0500
Message-Id: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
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
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org, 
 Marek Vasut <marek.vasut@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761611; l=2074;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=sr2M7JS7+X9eg5JhlprHMo5DLe1Cw9ALhN4y//fVW0o=;
 b=6fh9vFexbgiHEZwjtHUREfdUgEA/G4RC7Iv69lbs/HmLdby6ljWU9YGEICnIvGu9nr+1O2xAn
 ZnRXQ4ahGvWAr7J6rNVmmpnE6p7hYouy9q70f1rgjXV/pmBS1DmQLoc
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
Reply-To: jbuck2005@gmail.com

Resending: the first posting misspelled the linux-hwmon and linux-kernel
addresses, so neither list received it. No other changes.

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


