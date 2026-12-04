Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355301;
	b=YJAWFFCu8G/vMgYXe+u6TAMGyHoMjPpdWQjeZ0b6eUozll5LumB4ZJC/7yujiiuYo/Ht
	 DV0jb1WmkwmKOIX/joKnOIkUNU0UJOaY8jilShtgVBzyBVW6BC38QRX/1wN/yCfxtF4z9
	 UATfZr/xL6TznE+AFv2sVYTxnVAD0ogGRt6XfjQN6tuX1Tm9XdNcNuPC+UYLosLkWvFlF
	 dsc6Ihpu1VNuGd8cDZj5VmKaaXD20CyZE8Hzb17WaSuvaHfUax0q4kdm3cHjrw4FgCzSf
	 ZqD7+9lRgLg+nECp/aaR0yjOfTydmuMft7jEkE9h3eyVgJBKQP4rgCruQiWGZWiBkdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iK6fGvLD8/p+kXo1VhgzoWWKuup+k1w6oHreFdYo8Cg=;
	b=ciTj14LQT7bZ7gH0lFfHd9aao/bPyI7loPY9D+4A6p7PKtAcTOFh9zgyYGydeoM/IOiH
	 PsAbw8/2wVxEvBzcBFFQwnmBK6fZp93UBlm4dV4UqyY4E/HGBOu0FM9ybnjEnrQkpLYbI
	 tBd3OprOgoXL2/QORrK8C0CKxCfpmR83uqBZZrUjpxNumk/kjt4e+Oedl4IMI/bglg1+n
	 nPlbDzIAArAGLw/HrUc+4Vj02wuxrlLU3KXr0rZXjyacOzNBFUSngvcxqcLdA5RTg1rp9
	 Uw8hIbEOb7ec5AzFl3qVrn3/uiOhkJ15eNVuPv5ecbM5ayF06SNceWQp7yfujPecxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xo89UUh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896DF606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xo89UUh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696F51F00933;
	Fri,  4 Dec 2026 03:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355301;
	bh=iK6fGvLD8/p+kXo1VhgzoWWKuup+k1w6oHreFdYo8Cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xo89UUh1f9WLdLgWIAFJ6ci1mxIZvWGjq7M8BYqGtVkIhgMgHYrSY3/h6wVcFrkk0
	 WwwKDVdJjHL0uYys1KKZ5xR6EHr0w1t+dZDivSYGZ9em1VMA/Dv90ZX96j9MV5Dj84
	 eROvx5QJNSoO05skzyUOyjlyzFP+aLjegMHMEKWcZ/heRHsktxzpCgHlF/myG88agJ
	 32CoK8leOVHO5ZbhJg8YqMru6abSBPrfzsVwCfOxmUUA/lErsaBgCaJTOD3vR20LHh
	 yMaL4VEiGWkzWFZ8I92nsvl/+H99obFHKqH+9u840CUbUDcSIAClZnsdeU644JRlbo
	 dmj76P9TNXwxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/3] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu,  3 Dec 2026 22:34:56 -0500
Message-ID: <20261204033437.2433648-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204033437.2433648-1-sashal@kernel.org>
References: <2026120242-pacifism-dropper-efea@gregkh>
 <20261204033437.2433648-1-sashal@kernel.org>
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
[ sashal: adjusted context: the target_temp_mask, tolerance_mask and speed_tolerance_limit assignments were applied only to the NCT6106/6116/6126 case, as the second hunk in the range-diff was dropped. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 5f335a2046ad2..3f7f6c8923e07 100644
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

