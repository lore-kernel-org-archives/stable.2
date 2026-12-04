Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354028;
	b=lqSPmiBJcFRgLI20gnebPxOLPLtWmoB0VF8r789jJhJ2URhXyY+evRTF/rlJnzujyNDN
	 XeSZt1SB1WH7ex6HdCzQAAm1HzRowLOH9rIkUo74tAcChswDI56w52o+Fzpd0hwibwiNT
	 N03XKNEATYV02odeVNcHjVSubHMWMVHxsSp2x4a1SuCKnQcFNZks4+w4NXrJLH2Xli4Q+
	 JJH529HCsSUsozxk+mM0tlgnQVtjpIJSjh0meiGSZU+jKOHy1j3FC9JKtes0kURxFMB27
	 klU6EVFyZuK3WVz1yi5bw0wL/dXfI3dwji5fvkoK6Sjs53MuuLCMgZtAgxMN6heL4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4HoEGXdkqYddAMfZPthl3TPIRKWHnv+8RC9V6pqD0/8=;
	b=hU+bCy9Vz1rWEEmtBmkkUewzU4n+DahpwQKVxXPXUxHs+LB3Ldua2Mhy6sYD9j5cC52E
	 hmcxIuauGrkvslxn8XQ4AWnNZvWyXxtR/KoLGPLCGrwUz2Fsbibh5Emwvakis0pJhyRtv
	 pdy0axlUEvUXQ6KKhHlV4/MvwIPIN26wdY8mcN11uqsWWeLhJIITt4vGUUECvyTzeRHFF
	 WHqevLRsLCm14oQ3X7nxZ5IDhFVEikvsbc3oB0mG+6DhMWGeijdWlu/2AOU1xjNkZGWJX
	 dFC71Nr50JySeYRVtYh39iug69fHp1vCKUg0blpNstHHvqBS5zDETTjpt+qT+HI5mzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgvQRKmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF5C606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgvQRKmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A171F000C2;
	Fri,  4 Dec 2026 03:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354027;
	bh=4HoEGXdkqYddAMfZPthl3TPIRKWHnv+8RC9V6pqD0/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JgvQRKmEh/ow/qiXJPt9wI12KBrdxGFv9meWxVyVWynxE32Vxi+nI4NEdLxpCdWfS
	 v3uzm7s5Njmmnx9Yq8ENHHL4j+46dWbfzxQ+pfibsOl7W5ScHd/Jdc186CGIx/Olgp
	 n13GGdjNlpoQl5kYS6+NvhzvrduZ/xQoQqkwTZUns1snTcXMJzIjpbXtOzCMyHqt2E
	 QrH8rsjhd/f2EWIfU0oDql/lmUMMPwzOLpKcg5PGJBrty3ohYhJIX+VR1fvMktBHVU
	 ajqX1sZljvNxcUc8L/VxrukVJ+Z5aardfWeNcwRGHfchKHqF0tlRIDlplzms+aJdFG
	 8bUa6jJ9SuRXA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu,  3 Dec 2026 22:13:45 -0500
Message-ID: <20261204031312.2316478-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120240-citrus-penpal-283b@gregkh>
References: <2026120240-citrus-penpal-283b@gregkh>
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
[ sashal: Applied the three target_temp/tolerance assignments to the nct6106 and nct6116 cases only, dropping the nct6126 hunk because this tree has no nct6126 support. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 8d1dfad675bb4..9acd532b05113 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3534,6 +3534,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3610,6 +3613,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
-- 
2.53.0

