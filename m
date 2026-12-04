Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354615;
	b=y3ZyhbsSgEDx7kDwRi+/lZD+F0TmKDt0mxAGZFvNOLf2ZOw6hpN6DpSTcNE7pYgJveQn
	 JFphih706eVrujEp2eEdsRXbag4/0a+glhK8bjNuxikp27IQFutHp5E0AlDeKSadBOHY2
	 tyk6pS56BV98JpOpi09TzlHAhilVmjCPmkGAcbh0KvC6AhBnxQrUvnhhHb+V3tX/BqDIK
	 zGXMV9JjmXy57yPOi7voB93rK/iizpA/HcGMft3LxE2L65lzO8o7PIGrzOCQAh4JRCY6x
	 mlTzPYWZUCUyMGUErAQD3S73bYyWwhsRT8eeG8/ay1nlcdw84hbdO3/QYdO42OmToZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qJ7qu7XsEiwGJTvrquGc6mPP+QAB/01sfwyKe8twd/g=;
	b=YL88HUYoQCohCIXUu8Wge0ac6rFXAG28DOZae7KnXDSFQMtNDVSvC2gqRm+NKvEYRuK0
	 htiBxPQ3ol3lvAb0bm8QfZ7ThjcV3ITK8jyrOwH5MjEQGl580D5iHReZJVrIdTXbFMQLG
	 Wy32xCNKzee1wtZX/t8bI2gDb53bOhya0XopaPW3DaYrbW2UHSQ3oLr5lF4JQSgcodGaR
	 /t2NSiorvpe2QFSeW52FoyTjc5n6hb4IAo6TIm37uUIau61AYHfcH+uAc1ajJF4EPo7nz
	 ZIDZkV1Krm9jqHthdXP+4qdcXQveprh6nxoO2jvgzSCpH6r3F9KbHe0Sedi5fMSwPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAJq5HpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220F3606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAJq5HpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406021F000C2;
	Fri,  4 Dec 2026 03:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354614;
	bh=qJ7qu7XsEiwGJTvrquGc6mPP+QAB/01sfwyKe8twd/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LAJq5HpHFpIYDbDGaeHWb0f45EWtQdPEsc2hz5evx9m/0uvwg1Q58VvH13OtIbhMa
	 KXmwrjSfqu4HbFnzJGHtT+1e/vc9c/XpHqa6/31VKhNaH0y53r/AljNbELjPe3LN3d
	 sDQbWjiXjqapwHe6gTEZDQXkCGQQcEP8S+6Uc3ARPdz/4gmBxp+5HkpEca90r5+uXO
	 RN/86sc7AGev+xJbEcb377sTz/3fnWHDCOlh0Cq0FHeBNVX09Ho7r09XsbGgV2Tj1k
	 JUc56FMm7pDGroEWAkJJ97j+/JFoqXDAWZgBtwV2iwqnVlzry6uEQF6SpA3hLjOC7d
	 PKQhTbOF9Jmqg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu,  3 Dec 2026 22:23:32 -0500
Message-ID: <20261204032316.2411507-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120241-halt-blouse-82a4@gregkh>
References: <2026120241-halt-blouse-82a4@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit 73d857b33cdfaf35f8d3f833b36745d91c18db13 ]

In nct6775_probe(), the nct6106, nct6116, and nct6126 chip cases leave
target_temp_mask, tolerance_mask, and speed_tolerance_limit
zero-initialized.

As a result, reading pwm*_target_temp from sysfs always returns 0,
writing to pwm*_target_temp, pwm*_temp_tolerance,
pwm*_crit_temp_tolerance, or fan*_tolerance clamps user-supplied values
to 0, and pwm_update_registers() fails to clear existing tolerance bits
in REG_FAN_MODE when updating fan control modes.

Initialize target_temp_mask to 0xff, tolerance_mask to 0x07, and
speed_tolerance_limit to 63 for NCT6106, NCT6116, and NCT6126, matching
the hardware register layout shared with NCT5525 and NCT6776+.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-76f191d0-4c79-4982-887e-e5c9a2ed7136
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Moved the NCT6106/6116/6126 target_temp_mask, tolerance_mask and speed_tolerance_limit assignments into their chip case only, since the extra hunk in the later case does not apply to this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 8d3eff1efe105..3a873a73b2171 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3531,6 +3531,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3607,6 +3610,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
-- 
2.53.0

