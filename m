Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355743;
	b=f6SaAFAyvXt3tdTFjInKkrabTCy6ORa1bkle6iZ/zdNX8v3jeg8+BM5oofD5o0YvyHYs
	 +v+Ee6JBSjf27h+nq2aiNOxNUMo/F8x+nCPk9gA8i5BSLbQJ3RHOJfnA2WGRVdnQRtr2h
	 qy4bFa+wkw/Ogfmi3qlyzlPrwLWxTpFWOz1sGRLQCXbLdNoqr3sPdwu43QnLT8qRAJH+P
	 BqVTY1hqEQbBDaydZdw7Cfj+vjEJ2IWP9F8ItWwTRX0IthPBzyAunR+r5/CZrCdIsR6aD
	 nR8pYVib4dNefhYL/nGPpHNEDdthSZAgMkh+TRAnlKMwVGmOW5IDc73Tgp6sX7auX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GwUWPBZAXoUUoTlFE90JKpbTbCETUIN4FORBBUToBjE=;
	b=fltwPFCCyHo6488HPt9PavuGOsMX8PYZMvMvczfhkeW6GoOf21OK9ZvnK1PcJgInKQxX
	 3zSCOh4nNPH/gAjc1zH5qBsznljX1OmFn7NNAXsuw1OKx4aC/x2rwXYxix4rqotJy2G6Q
	 KMWQW6z/A2hy5bnu165Vb2mp998/QfQDOPW+xx9NvL/UD4lJgNJMZwmP0HUOJBBpsJ+KS
	 C2ZZdg+ql/0sTGGZOHXeahkTt/S1qVb6gHku1Ae1m/aFGxjNkAEG1bsYv/EOgQJVme9hE
	 ZzintVnPI685jgECLu7TlYXzwEZly2rU6fe4ZZzS+z20ZATvwiLHAFtZuVBA9a4F1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9TLJL0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420F8606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9TLJL0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE121F0092C;
	Fri,  4 Dec 2026 03:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355743;
	bh=GwUWPBZAXoUUoTlFE90JKpbTbCETUIN4FORBBUToBjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L9TLJL0qvO5ie/+ZOevxZwysK6pEMRrzmVteS0sHmiV+PIav2J9v3oXsp2reYX8Id
	 391rii5+GuCDhHOy6kf3amlRFtV3TtFi8l9TGzFD0IMqhUkRU/OHuHXZpNNLpJLdYS
	 vT2zdj4ghfE9qfSqm8nrevbKxjUGgoujJvQKBxADuisLyR+euPV+sYqnIe8mI9WPLO
	 zNoRqUNjb1i4Fe98/Vl1xWN8sZP5FvZIg1pasysHWqkAszMp96KmxjwhIzEicK3UaE
	 +K5mMre7W5g7iUODDvkliuJc+ZFhxRQt00QuUUzMk3XECNLq4V6XczHnoIjyGRBqYd
	 gZoTbPwlVinCQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 4/4] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu,  3 Dec 2026 22:42:18 -0500
Message-ID: <20261204034157.2461916-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204034157.2461916-1-sashal@kernel.org>
References: <2026120242-flick-armful-dbb4@gregkh>
 <20261204034157.2461916-1-sashal@kernel.org>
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
[ sashal: Dropped the duplicate hunk that upstream applied to a second chip case, since that block doesn't exist in this tree, so the mask and tolerance assignments land only in the one remaining case. ]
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

