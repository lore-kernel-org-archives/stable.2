Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761613;
	b=wikZd5vWSXXCIg4SrRi5OkVwztLRCZhzgyY27EvD1FS8XhVylfG1oYYYLlvF92H8eSsq
	 u4oSfo47mi3WQ7/XCVhCejnbCdQX6iN4LJRpgA3HRdJhUeoVRK2ujf8ki1NkXxtz1xRcy
	 YK/KiiAejkNAFO5tTWdjqL4CuP+TQYiOSb4zp+TPRapf+B5jusCH1kk1yZBhWER4OkiVi
	 PnccAgx8hK4dkGGbi+kNtUJ2TqNzmHRYkC0TIwOh0b+6QZyfneuFpCYx8+VKWYgAwjfks
	 nymFSFJxFtDMxOUPm1wojfkuqkgpNLU/5kF3h4j92wjYJLgvAHTQFvdgkGdGD1GeVfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	b=o4siVKHpNdsWRaFNKsLhRXnif49Tn5e001+Pczd5VOkQSE4TDmLA+eBK5sIyPeDbRQ9D
	 /I/epf8bizqFrchrPxbXA+bdmJRMmhI8XaJhDIOp86Ho+K5PIKR8EF6iqhMSA2X7Ge5sn
	 shD9qV9P8xBpAyilmjkJKFLfJkSrBhrNcrB/lonVhrCX/R8ARWNSlSHYLC9ZmOW5rcEEn
	 QzeKjxh92LJHWIClFy2Pifu9BXBj6maJs8NsijoJmfteNOL/Rousr/D6ikLpEvpTQ9Ss4
	 FrcDX22We3sq2X8lG22WN8w+p0ckQFAUCYIeuDvY33vwlDIy2uHY6zQY1RI5Oq8nFYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gOI9LKg/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BAA606A334;
	Tue,  8 Dec 2026 20:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOI9LKg/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761613;
	b=HsMV9pFwzxaX16w5U5vDsN19nipgOlDvuxDFbTgn5GdtXeKlIMNGkZZ8obnuKEIovx2w
	 A2uDBk7+QOVWcS0pMbhT1rneEI+wnGxUmE560Gxf+79K6xWe0loKPRhtNYzidNs4P6h5E
	 UzC9BeVf/rfXp0utNFYTXi9rwXsmnMPGoS0qSBGtGCAU3SD+8tMUZ680Hwpia4mxowBcZ
	 ys7Ynoz7bzBbA/t6xNehCyW1NXXainWQJLJOBi/u5eOZdjuTVI5+KmepVGkodJltQQfHL
	 R8HnCrv/kM3LwJKA3M28j+TA1N2Gdg33o+Z5Qsky5yJH6Q6vUOHazt2q99VGFFgi20Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	b=Uh4rBNkCTEF4WmNt6GDeA6xTF2qwHBo8J2dj654cmM8S6v/WOr8C+pDmkSOxcxFeeIud
	 YRhvl3srcO3p7kSS+OeqIin0gFu0p7cj0gJKCXlWlYyq3jKjAriHYFswwyMfoSG2e3z2Z
	 vXlLOXHhB3PmIxBE5EFThlBLQC6e6RgUB51P2hK3yZus3ZlDfiimWH/i5RU8OPNDDHGnX
	 9lwjdkQkVn1yJSpo4QilsCmHd7VazS0H3VhSxv8k4WwI4nWpJhtGNNs+sAbqZg9xIUVAF
	 21ZwK8HEOSIBi4dfjSqMp7nBFt1lZQATVfrmxq2/eG56Odg0IDWHDHhmJelqvXU8tXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0EDE1F00A06;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761613;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gOI9LKg/VihjTaVjKsoJJuwMHjg1/7o/Zs0ak08Os5Y2RrRYcgrOxKZC3INFPMBn/
	 jwlhIU1K94/o4zckX+ixt/0Uei9gDe8YNc1vH9eMW9a+n/II5TjYXo/bOBhZoUDAje
	 HSPKkuS79j/0wq/00itL8peENKy5B4hBO3asVPHPNKfN5IiHbxtkXhqdEFDzT0Fx1+
	 3vwy8pV6xTmS+8l7+wM0uyaIoyhYRs14TZlDRfwsrCMaYntWNb6qPBRXicAmaQnePO
	 +0JnAgEQ119UzghyVKp0UVahcV/EwATJ2/Se5TRGy/P3bg2gYUJdN+qNtv4QPJvpMp
	 wunz4ibrXO2nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71D9851567;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:26:53 -0500
Subject: [PATCH RESEND 2/2] hwmon: (scmi) Keep sensors the platform cannot
 configure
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
Message-Id: <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
In-Reply-To: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Buck <jbuck2005+linux@gmail.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761611; l=1954;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=aZcFKkElt+sFzbigFyTRwo3ZkiF+i0FWE1U0hppUZRY=;
 b=i09W7IKS57Lz+whuqNGTnUDY3Eeh5FVbxioRhZhbtNgQGND3hy+dunAfREo4IKch434PM8p0j
 ANycRSAQHPQCyG2biR6bIawj0pKFSOFPJYXJxk7RfECUqMghGPqEsZL
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
Reply-To: jbuck2005@gmail.com

From: James Buck <jbuck2005+linux@gmail.com>

Since commit 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
can be read") the driver enables every sensor with SENSOR_CONFIG_SET
and leaves out the ones where that fails. Since commit 68af85b730f9
("hwmon: (scmi) Configure sensors before exposing channels") that
covers the hwmon channels too, not only the thermal zones.

Platforms that do not implement SENSOR_CONFIG_SET fail the request for
every sensor, so they lose all of their hwmon channels and thermal
zones, although the sensors read fine. The CIX Sky1 firmware on my
Orange Pi 6 is one of them: every sensor logs "Error enabling sensor
... err=-2" and no scmi_sensors channel or thermal zone is left.

The SCMI sensor protocol now reports a missing SENSOR_CONFIG_SET as
-EOPNOTSUPP. Keep the sensor in that case: the agent cannot change its
state, so it stays as the platform set it up, as it did before the
driver started to enable sensors.

Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
Cc: Marek Vasut <marek.vasut@mailbox.org>
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
---
 drivers/hwmon/scmi-hwmon.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/scmi-hwmon.c b/drivers/hwmon/scmi-hwmon.c
index 91a63e92c..9762b296e 100644
--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -325,8 +325,13 @@ static int scmi_hwmon_probe(struct scmi_device *sdev)
 		case ENERGY:
 			type = scmi_types[sensor->type];
 			idx = --nr_count[type];
+			/*
+			 * Without SENSOR_CONFIG_SET the agent cannot change
+			 * the state of a sensor: keep it as the platform set
+			 * it up.
+			 */
 			ret = sensor_ops->config_set(ph, sensor->id, sensor_config);
-			if (ret) {
+			if (ret && ret != -EOPNOTSUPP) {
 				dev_err(dev, "Error enabling sensor %s. err=%d\n",
 					sensor->name, ret);
 				continue;

-- 
2.53.0


