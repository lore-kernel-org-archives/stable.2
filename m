Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354393;
	b=apCOnu/JENKItervRXi23G13Sw82Xr0S+DgUnY1DW10O4w59oov7bnL5QrwDLyjhjgT3
	 YEBoHwNYL9iApEz/L4vJhFHpeeurXrmto+JYVX/OrFcqpQeBPlhf5KVp0TjrfuuGpbjRY
	 uDhfe8JMI4cwEKoh0HtpyesANiZ7eoHClZN0FViJ1FYuW8PB+7PunA2d/mEuN+4bBojF3
	 qtyq8OaS59ezSZBWNjjoe44MLGf7RvXqnz2yf1tYD62wx5QUgRbQT/q3mNm40j4U1Rw8K
	 oHz62UcKEYw2LLAXJalupJhN94WVvTpK01MgfFuhut8gyZjcg6mG/BzVbdhyKmIa9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z6yJR1dry4ivCXS/ZA0Cfw8VTjptiUEobVB4Nd9GZW4=;
	b=bYEcqjX3tETHor/QlRhXTDB302epOpEJVHhmrfg9XSlfaUUkBfQr71xVFSFM8x1FhCci
	 rLFc82IQulJ7YS/ATvbc+HOTQGTcCNSlMCLlmbxEH6ZapwHt/ycq618W8SzA+ScShSQeU
	 /9417uze0j0QBN76ZcY5BM86GRhVLCXVY4DTSptKAzw/U6+HbM4WRBBiKvl4aXJYM6O6s
	 BcH3taKPg2zg0tsgUKq/tWcE7w5mScAGGZYO4t/AXBlcxYxdGJ3H70Ep+GjrWSbWWP0LW
	 wtLHmYaI6PBSAWRPeWSlEpurzzjNnU05dodjBzpm7KK3AxSBjpbsFcQvF5blazJAvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpIQR0Jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A144606A334
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpIQR0Jv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41EB51F00897;
	Fri,  4 Dec 2026 03:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354392;
	bh=Z6yJR1dry4ivCXS/ZA0Cfw8VTjptiUEobVB4Nd9GZW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DpIQR0JvgihR7Vt39XAUwQmUDvpEy/XKQQ7tlK9H3fnGG+3WrE6/64xjyeJSqa2yJ
	 i4ax44z/pCqqsuLtia++bukyG5qJjCZhPhJHrkfRpN2TEMttl5BP164pB5fYJsGlCe
	 IuDHiPzddN8cU2TTejHD4pH2TPKgtq2IGh0psh3HWZTuhVtNOgTH0De11HWxGB+9Tb
	 AGgrJ7wz/Ra5sf0MtkU1mlTwstms9DTorYNY1nlo0ZAq3K2UIJYWk7Zy9K3eQGDPev
	 eGpfE/6t0DL/IScJtdDH7kpXDETK7ty/YE8TPEdURxXdUv2OcYRLdQ3Vq35yhP/kSM
	 cftqGHvz+24lg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu,  3 Dec 2026 22:19:50 -0500
Message-ID: <20261204031908.2334222-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120241-important-happiness-8dac@gregkh>
References: <2026120241-important-happiness-8dac@gregkh>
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
[ sashal: Dropped the extra copy of the fan_from_reg13 case hunk (target/tolerance init) that the upstream patch applied to a second chip case, since that context doesn't exist here. ]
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

