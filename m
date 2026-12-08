Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761362;
	b=lkeCeM5S8pJzu96IwHjpIU+d+Wohv8Mlz0Dgh3r4z1gesAOdVAMgad4TLc/cQB4+L0LV
	 4Yj921BEWaojXaQd+2UAW0ezDMBz9pLl5ccT1btwgXIwQkv0HYjIC7nJddlQ86umrGRy/
	 t57nYZIbHEgygh1/rEAtfu0waKl9UmoqNlCtu9CN3DmikmbeWUkVMYaaADnUjm+aL0qyk
	 esGaPmH62JWm2zrH5z/bs2zrSrlZVF60xXHDidpM+1Yjsu0LjB4CVIZ0H3fx+7NDWnQD9
	 3Q+Q9S2pVzEyH0pJo0pM25fyDXy/kdYb+RrgCKLtxOMRJAkOfpdKtV56aMqTCBDg6DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761362;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=C6XemyFXh6LXroWzH31OcV3VquQzn9Lzcpy6Yz1pejU=;
	b=0SuY+5DbU8ntsN5+jTv/I/uZmqetjviqSAqpBLZ0n/AJRN1ojrMyhssl8/4OuDFBzdI7
	 tUQTHiMiojx+A4xuPVNDqtMvUQOUJXRMMFYxKq8XcqVSL1MiTqLG2tDxMWwXzVXPd00L7
	 kjoMmkJPRa3ibplg/yBbxYv6H6Lr1ZUblK7Xv/sp4VuXCjKKXm7kOkV/1s0cUOcliroV+
	 G9kdsRlUFz9wwKoGVmfYHI+BtZvh7g3tmIhouHwdXahi0iRLDTJerCqUkCF7dibVPv8DQ
	 b+0RjVXdj9FllQD0aMYGntiqvxeJKrXfqYFWr57SUAmufmla04MYABe6GYNCA2wGczA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgVVg56a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC404606A31D;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgVVg56a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761362;
	b=D+o0stXB1kbfevQqDUO8yUHWQN0SF9aVniS0XN9+KmJjjhPR6nJuzKdKaFmAQHSHNKRr
	 tw7T1/AUPs9OC9CZ2YsIqbmOOTegaOMvK1Z4AYEfR2haiK5IEJgFXvK+s4wmY+bCM5ztF
	 9zdm8cuwS5NJwOpNin21q8H8SVrHWksxy+2UDqEtYo3wBp3Z7cn+YWGWTj9gj6CifzEb2
	 LJtH31vPHLTBfIOlLCaE8kjXG7EAm43K+zBHX17Rno7aS5p00vNyCbGFNMHo2NTBImUuW
	 Wg08MpyDY4zwrai2yoTR4luLZtLfHIYNJqOOBtq2/zJYYraceYYPY9baPTfb4Ng6RbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C6XemyFXh6LXroWzH31OcV3VquQzn9Lzcpy6Yz1pejU=;
	b=nYfm6zT9MlqQcEfO1pIA1aD7Rl4pD+L+h3Bnm3ki9PmbK+7mfKE4F7AmUkLMziyzc6Qf
	 LU1v0kUSu46FcOe1AbusY6VNwO8uUWX0t6f/1ca49i3eoBLrn/hUKIFNLy3CAhVBPARYR
	 FiNjYsp1uCKdyNlQnVQ9bOcaOctxM8EyRdmf7ro1SJW3LsZ4s1uYoRxjNX0ZS9gXSDiLk
	 OwyPwfvwIHn5JC1ZYljVetvnPrzYarkbKBj2vjC4seG2frpZslSnvv4qbgO2vaudX4JKV
	 9ogvY5AGE7FnpiXApFr/UDCx92b+YNCSCuuOO+wBynVzEGFAIumBH8BSCqFHgGy/zbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1192E1F00936;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761362;
	bh=C6XemyFXh6LXroWzH31OcV3VquQzn9Lzcpy6Yz1pejU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kgVVg56af3NYrd+9JkwveuZrmttAzW6RkWxSp5/YMrEspmRsl5/8e2roItDnQGB8X
	 b3z3ZHYoNIUTAgnsrQLmNpFkC5qv3NFVpE2t8AXy5kF3BTUBSqEqDqcGMCe62gf6YV
	 +duh2+/Dtvg4qyBS44+q6/3TEnQtGXrW69SGnySzcl3qHuU57Yn9NoZlD5K7SITcSa
	 h06+rC1+2FUX/doIC9lcwzFxGZDgZIMNgXMG+3ec1eBWRBw3IOfebgTb36d/xT7BRo
	 0j8iaafP5B6ozssqooDeSp3wjRld2rMFxR74kwzjmb5bv01LZLij4y+8zCzLwUJv9m
	 ce8/w/NBNgWyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99FEA51547;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:22:40 -0500
Subject: [PATCH 1/2] firmware: arm_scmi: sensors: Report a missing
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
Message-Id: <20261208-scmi-cfg-v1-1-05705bc92b5b@gmail.com>
References: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
In-Reply-To: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.or, linux-kernel@vger.kernel.orgg, 
 James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761360; l=3023;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=KIXRPVgcJovmS0Qnhl9cgwA3AyGVJYZDoqJ7Y8BHZJQ=;
 b=PNSAFS1W1E2qupWeMwuYyFYf1P5/gtjaOVQAc6DkFRx+kqTxgLcKEpgm7eFjoGcgsjLH4YPK+
 QpS48QhXc19B+oe7ckSDR4iohOr6XbQuTJQfLifnITgGMspzApq5F0W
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


