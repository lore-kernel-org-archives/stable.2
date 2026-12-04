Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391793;
	b=yezNEmoKWvyITExbQ/ngqPjXEZlGgJbqorOIe4i1MwGbomstOFpKooTbjXNVv3DlFCnP
	 DASils6xn6moLyhlgPbgEOQZHeB0XcwRNB9wX4Wda1FX1FohuG34TqHfS0C0DGAPFw9Av
	 yNoMLD+MI36XoTGyXlULmyQej2NSwTDPL6tkjO2et+LsE15TZ+K1umOOUHshZWE+8X3z/
	 IqD4MXMTcioZH+ArXiYlCh503HCVPG/HnhxFDX2Jj1Y7e5mEJmdNDkFIcapbHd5IDtWlZ
	 vSnHKiF8Obqkhk+eaQdh0F3wGxIWhQwqggIBCZClfpI/YZDxxyMehbgqOd1gnRsI8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UcIPTZ6xsajKnh2QUE/QKw+q/EymdIVXfw+zLkndGKg=;
	b=mXEHiMEmoVltRcZhSWDpK5smSLDa65HnpgIf6nmPcH/7652wntbxZJU4WEe+Ljy7of6F
	 6XO6uH8dx2adlFo3v8f6aLdPK+iHS2YzSOAVKHzWVZ4FOvn/iGG93XuNfVwkWXf84wqBX
	 ZnAcRpejTscDnT2H4zIqZMtDQmEucr/4Km4h8HqNdGxrk4wnimA+BjJnQMvvWDM0WwXim
	 z07UsGfhp58BMyqZKbPOkHodfqUDQ5dqyaG7BRwAdPa3EF38WECg+Vz5d586rYOorX/s9
	 lfN5k8weRfUBKyAxcyHLXjVDfoi5v0Zd7A94zgwjXDrzXeEkKNjYGkMovRTq706HAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4Qw0uRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FC3606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4Qw0uRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6031A1F000CE;
	Fri,  4 Dec 2026 13:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391793;
	bh=UcIPTZ6xsajKnh2QUE/QKw+q/EymdIVXfw+zLkndGKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4Qw0uRYmdIebXVxL61yZCw4LPZRHEp7XP1xf1+oQ1yWyZXQS6rwRUB4ZzbfdWgpQ
	 gx/4yCw/mqMfyREd30RmEhq3H4jlWp9EnVH5KF/oYlwsFaMH0OAXcPqwXIV5HtkTU0
	 cEf2lMpDKiVd0kj0n8Z0ahYMv1Q+75ACEjA4nA/EjiirSdwilEAO0sJSwOAoPly7vj
	 ANlKaJ8pjnjbi9UrgixYOLXtf/C0LORP340nJiWSfCbgNkbqB89/J5kyX2vX+WQLmW
	 tdT5sB3UwydYiUujGObhGIAycV8SamGuNFZKHZft62gM6PI5YjRVRm5CmyHt0OsjCO
	 zkqETuIRm4PkQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take
Date: Fri,  4 Dec 2026 08:43:11 -0500
Message-ID: <20261204134231.3124614-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120338-primal-sublevel-2691@gregkh>
References: <2026120338-primal-sublevel-2691@gregkh>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 69624d7d821ec7d3f9801e86acf555a8edc82f99 ]

The fan_max module parameter is used without any range check, unlike
fan_mult. dell_smm_init_hwmon() allocates the nominal speed table with

	devm_kmalloc_array(dev, data->i8k_fan_max + 1, ...)

and fan_max=4294967295 wraps the count to 0. devm_kmalloc() then
returns ZERO_SIZE_PTR, which the first successful nominal speed call
writes through.

Values above 255 are also meaningless: the fan state is passed to the
BIOS as fan | (speed << 8), so the higher bits end up in other parts of
the request. Large values that do not wrap still cost one SMM call per
state and fan while probing.

Fail probing if the maximum fan state does not fit in a byte, like the
existing check for fan_mult.

Fixes: 81474fc2fae9 ("i8k: Add support for configurable maximum fan speed value")
cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/6d3b86acf6713e9286e60ecf788582e840946238.1794633179.git.rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Placed the fan_max range check in dell_smm_probe() after the i8k_fan_max assignment, since dell_smm_init_data() doesn't exist here, and used dev_err(&pdev->dev, ...) instead of dev_err(dev, ...). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/dell-smm-hwmon.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 39a5a7deabe46..d1ef93afb6a04 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1408,6 +1408,12 @@ static int __init dell_smm_probe(struct platform_device *pdev)
 	/* All options must not be 0 */
 	data->i8k_fan_mult = fan_mult ? : I8K_FAN_MULT;
 	data->i8k_fan_max = fan_max ? : I8K_FAN_HIGH;
+	/* The BIOS takes the fan state in a single byte */
+	if (data->i8k_fan_max > U8_MAX) {
+		dev_err(&pdev->dev, "maximum fan state %u is too large (max %u)\n",
+			data->i8k_fan_max, U8_MAX);
+		return -EINVAL;
+	}
 	data->i8k_pwm_mult = DIV_ROUND_UP(255, data->i8k_fan_max);
 
 	fan_control = dmi_first_match(i8k_whitelist_fan_control);
-- 
2.53.0

