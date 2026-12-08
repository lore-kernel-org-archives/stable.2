Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761363;
	b=w/nx/jRRCu9cBvlmlqLXx12iozD9l8n90JB+7+mHJNd/dpXtaaKe+q2cqXlBBRdf8pK3
	 WshoPI1w1E7iOuNcsgXIj/HvnzsiBYzYNlS6gVHdyjNdWDoDSCfkLfRddA+XgR0S0lgFL
	 EFYLUAVfP/sPc52vLj12RRjJRHxHi4r2+IXdRih+rrgIuFiCR2AKU8OacHUiZu8L+GbMN
	 mB46+5WJyfsJNdNu23fiYr/iee9FfepmChXfLvmvaz8mHOR4ciJKLMpcz76U+TYNfQeqo
	 cmaC1epZfJVl45bEXZExWS1I++FJ7L9HByLokoABFGwj8GRiId0A/dA0De8m87ANorA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761363;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	b=0AVYcDCaOtyjhnZJWV5cISdx/PmT6KZcJ918aaDRlD+Ls/XczVxxGpxBewo/6/A4tUt1
	 JsAQwCACI3/AVJUq3lnAkScrxnSV4eXsz2OPHdUQrCmhfmApLI1V8BlrBfIVTmtFFAVj9
	 DELjiWSoWkUpRmooWO+kCgAaAL9Ps9R2sJ3qfbojxCbcAxu4b/oSZJlsiGZv7k4I04VMa
	 cgZujZF2hHcFT2i74p5YbVFnwan3XDKvCLy+1XtA9S3npQNCSSu1/R3z1bTTIJ+ua8R7y
	 BSdMmUeusgF4olov8rzNvYiaJNGjnKFI3PQ3C0Md0k/mT0julrfH7ZwMZKkeGivXdOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8y7fxzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0887606A333;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8y7fxzV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761362;
	b=218GTFLTKWeUsI3fgnuO/0YJKdFsoeu/XNdQsUZBW2YkNzYlhnfn9j+ZLPa2SH7O+EE3
	 TNPOXa1DQEHJuhZHIz/ayIZW3ej5VFbNItXWkIDVteOzMxFhJ0bxybzFmVdPh9b9ER4DU
	 s/+CSjiV5gV9IsEOQkxIqVnFfDC6hUUwJGNF4j3O857XdoF+0jQfGQRQ8PEAaXPBLSiJB
	 RTmiFGxmpV7ARhg46IBTIFoLJlnjw7T6149qwrY20oXSQ4IJIKmg4T9JhBaOpycvx92A7
	 X9tmxw4eJc+tzyfTrq0aJyrfHzhRpS3naO4NwEDB/SY+6P1VIL3eLTRpBj4v7NogbAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	b=03XMegJRI9hIZNg1//lGAwxYX/ErIFjZj4Nuc9GTBJxz/uPXxVIjsq4IBz3u1BYuUTL8
	 vuGXXhsbhX5mUT/DhgU0fiAKaABBZ4UU26PPL4uD+nV2wiJ5h6sy3WbOTzQDi8N4ECi2d
	 n6TDjFKnzHpfFiB+2leHla/JnlemSsHdLJwO8hnyOhQCeNpiT1Lg4SmoBpeOj1avFRTBV
	 UiyLhKKE728SwayF1QG8/Zoo1m8KFXpARaHXDIVOsIykQwfohhZSI8E8WA8SItVOVKZSS
	 wS+Il8Eu6KiA0yTmPcNwhb6AFxOcipTdgkPiCxJo/szs9M1J1dKlvrs0vS/6di50C3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F7701F00A04;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761362;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K8y7fxzVHCcXu4kdbM6wKb6wqsvW2r5xn96pAyf1vS1UIfDmjfGoQPIMYAKxdYJXO
	 YtdRvh+IH1Kpq2rEuiEpteZvnrc4G2zdQ0xBqkui3Nv3aekdALKA9U8EJGBlB6Gnyv
	 juToL3Ds0tzuAHOS0S6O60xN3vrRQq83/KlVvHnIJSa9eTJXTNt/Fck9nN9PfJi1aO
	 aZ671mNoikAZ8qjuUZ7FiXWpj9WX6wi+lrACRZ19bShf3AGbHOEJH6bIrlBPR6TW/8
	 TX2pt+PQUnQZNlT23H5Iq4TcxQMEE27+DyPpPEPi4CL10r3MVgJMwr7kt9gPYQ6MfV
	 j3op4y6dDMNdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C668051543;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:22:41 -0500
Subject: [PATCH 2/2] hwmon: (scmi) Keep sensors the platform cannot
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
Message-Id: <20261208-scmi-cfg-v1-2-05705bc92b5b@gmail.com>
References: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
In-Reply-To: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.or, linux-kernel@vger.kernel.orgg, 
 James Buck <jbuck2005+linux@gmail.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761360; l=1954;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=aZcFKkElt+sFzbigFyTRwo3ZkiF+i0FWE1U0hppUZRY=;
 b=f3/GrvdN/XIvxa+qM3tfpUvdofyGafLLLXS5SCCmRLkcFHLZI4Avt/Y8UMsUF8ZZi79/rhHlx
 XPRChyZdzvvBddqc5xwGCu3hZxShzfXeItiRn9EzbBnYZqPwhKVg8Ag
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


