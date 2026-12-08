Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761613;
	b=eMXMOQJDuzz5V3chs8K5iHDD02Gu1NIGyC56MDdxyKwe2ukcP3dOEdpQWY3A7dCCFkHv
	 xNz8vbx70VSi6tTu5VpCj1yVqNY1qPualjq1+OTZwPRq6VQGcL3Z4NF6iuJ2dHa/btDSM
	 KGpYl1XQC3NFh1APvy7o5XoIbcCR5sFpLNsQZ4Cqh8CSVQB7QDRkXSw9AGt3WV9C4v2W5
	 Sa8kCN0fHWGwYo9puF1qBUqpd+95DXElyWFJzeyO5+4+ftEi3U4jn9QPjkks+vnTrANIA
	 3WtLiBEijti8bZUp3+qWDEL791hiLODhCodrJzEfznLxyTNA8Pjus0edAWeaVAenpwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=C6XemyFXh6LXroWzH31OcV3VquQzn9Lzcpy6Yz1pejU=;
	b=wJa8Hg71X6S8xOzcm8S66l1RGzq2JR78SnTZOGlTjDLoGATrPJsEbFGWqUatajZVo1Ja
	 rqzRlwSlitZj1i4R1ehToQ8PVxySEtRLWk+VwWP6FmH/kyaBcX91KLBfmQc6OCrRbCfu7
	 iUNNNfNK9n5Yff1ZAG7tJdcRVnDPBF0wnNTrdFqXlc1x1npH0a+4EPKvnz/EIYB24JP/r
	 TM1JbhEImXhfm9qOEzv7WgRnrchTMISFXbmw8pbfkeKhIMhF6c48ccA0KNRkwIqO4Z1lu
	 LTNpF3D8DSHHTJKJ4D05x6PX6KvjNAvniVGiYppG43YB9iW6YEUGjZSj9CS21K/efFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcKdIpP3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B721F606A335;
	Tue,  8 Dec 2026 20:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcKdIpP3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761613;
	b=Uncz7/rm3pIm5xGL90j6rzUM4KsLExHZK+DpcKB8CXt07JAg8an1Z0f8fPFd1UDdWUj5
	 8WrfV4tz9Wm/wEtDz6C9Vc4MrTYL+U8sWrZ1Jv0VEF1Htwzm4E9Yir+GmNvfC+Ff3iD6K
	 QwarwhB3UtPnTBJUdHnuhTnCAWrFxycczTi9w4E620G/eeVcxOcDxMKhekEHOw9ZxhEJq
	 3mw7fa9sgvAN0TsX3FEDQB9VXNy+Ktf3+jWx6Bbe3LsaBiuEOI7hhwTC2BF3AuHaodp3Z
	 IViofYoFeOg03m6HKsRx5L6XyrSV4sqdw96RQY+hzmuxB7bJeDQ0MyPQVzg4x38Z5sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C6XemyFXh6LXroWzH31OcV3VquQzn9Lzcpy6Yz1pejU=;
	b=TYzjofRhJGClGpL5iuULTE0OFuFHZThF5U2TbLc7ji4QFlne4tKCsqtzxCX3GIMclhTu
	 zZW5dDgskL6qLeAQS/G8KGLc7goOBU3P27ed8GiMcPbIKPN76/cvhK5HfeRXYr58kgspq
	 iKKMCOJZNxGpiGfrVEdUjZzB08ODUVma78I5AyHxhjcIqwJAek4x+bQj5ihE1l+8RvVKc
	 +zcBLktLyO7oh9IaZsOw79Cu+8dB0Dya49q4OimfS+zaRVmQHdvCdtY/Wm7NAVG/hPN1L
	 DHCfIAQObJF3PBPXNICD7sF+TBJVEXLPVOrqJL424MMkmHsoVhSrnJ9iH7ex9dqy6uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB1641F00936;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761613;
	bh=C6XemyFXh6LXroWzH31OcV3VquQzn9Lzcpy6Yz1pejU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TcKdIpP39UcxHSgdHvbvilIgtG0/lEVeor8sb+ALR4CO2XViyxEKOX4lts+kB2sQi
	 qucvaBXrIAYjbtSMNuDg8A9TH+/JdU3XlYZMqVOn6lh17ohuuIYEDYbyEOotkSbNZT
	 Ff0Y4C2GBVoNAM4Jf2StcySrDH5ZPeJMnmHlpHViKCTdET+Df2stZZ3To108GaQbxU
	 ChOPLo7tr3ECh6lDFs/ClqYnyDoVndA2p6w1pf7zFSbtSQ9Tt+qNgH3YNuyplmur6a
	 TJWtoI+cwspLCmAv9VC/woYJH0JMbKXpqxgbffsMPaqhSTRnXCxBGbndFFSTe7gGZl
	 CL3rU3awP1uYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49B055156B;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:26:52 -0500
Subject: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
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
Message-Id: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
In-Reply-To: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761611; l=3023;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=KIXRPVgcJovmS0Qnhl9cgwA3AyGVJYZDoqJ7Y8BHZJQ=;
 b=N8LMC1aqi1gZLXHA981JerFUxx5XjFdDmhl0TYfbZMHYtRt7MZ6bztjV8R3hmEyeOoiwMRC/R
 B/84O1A2sioCkF5OX1biDbomm4ybOePyTLyeDGZk9ht7aL4NnbP9rLk
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
Reply-To: jbuck2005@gmail.com

From: James Buck <jbuck2005+linux@gmail.com>

SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
protocol. Platforms that implement an older version of the protocol,
or leave the command out, still get the request from
scmi_sensor_config_set() and fail it with whatever error their
firmware picks. Callers cannot tell that apart from a real failure to
configure a sensor.

That matters since scmi-hwmon started to enable every sensor with
SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
such a platform it now drops all of them.

Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
scmi_sensor_config_set() without sending anything when it does not.

Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
---
 drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
 include/linux/scmi_protocol.h       |  3 ++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm_scmi/sensors.c
index 8cc78393c..6ff377e35 100644
--- a/drivers/firmware/arm_scmi/sensors.c
+++ b/drivers/firmware/arm_scmi/sensors.c
@@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
 struct sensors_info {
 	bool notify_trip_point_cmd;
 	bool notify_continuos_update_cmd;
+	bool config_set_cmd;
 	int num_sensors;
 	int max_requests;
 	u64 reg_addr;
@@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi_protocol_handle *ph,
 	if (sensor_id >= si->num_sensors)
 		return -EINVAL;
 
+	if (!si->config_set_cmd)
+		return -EOPNOTSUPP;
+
 	ret = ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
 				      sizeof(*msg), 0, &t);
 	if (ret)
@@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const struct scmi_protocol_handle *ph)
 	ret = scmi_sensor_attributes_get(ph, sinfo);
 	if (ret)
 		return ret;
+
+	/*
+	 * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol,
+	 * so ask the platform whether it implements it.
+	 */
+	sinfo->config_set_cmd =
+		!ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL);
+
 	sinfo->sensors = devm_kzalloc_objs(ph->dev, *sinfo->sensors,
 					   sinfo->num_sensors);
 	if (!sinfo->sensors)
diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
index 3f7cc35eb..c64803863 100644
--- a/include/linux/scmi_protocol.h
+++ b/include/linux/scmi_protocol.h
@@ -510,7 +510,8 @@ enum scmi_sensor_class {
  *			     supports it and if the @reading array size of
  *			     @count entry equals the sensor num_axis
  * @config_get: Get sensor current configuration
- * @config_set: Set sensor current configuration
+ * @config_set: Set sensor current configuration; returns -EOPNOTSUPP if the
+ *		platform does not implement SENSOR_CONFIG_SET
  */
 struct scmi_sensor_proto_ops {
 	int (*count_get)(const struct scmi_protocol_handle *ph);

-- 
2.53.0


