Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798311807;
	b=d7gxTAvdguYwnJPbIATSlXiOpCHuk1HFzRrWHR9sv/DKHYsTb1U1VOUHlkUjirNNjAKs
	 Y+p7x7NIodDjumdlIFsAGnLFJU8mRhpNr5KWSrX9XSl7K4psEOfW7S9bcpO3Fqtbqm8WW
	 iGDsv9ELKcAvmYONsLBEeqpau833++FCWgUHAE9E4dsaMY9SNxfJFHOb8Gnsr+WarCf8K
	 b7Foqi+iz3MQ2nTujFDJKOebpW4tH97/vsOXX21+KHSY5/DwYxsYTgHYe3v+V6o9xpJg7
	 scbjcBMrBenM2m+nvPa7pOcOu0oCNQCnMFqo/zx7mjjS8a3d0AYNApb3iWsP5UMnWOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311807;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=wOo1wEm+rBbAkgyFKNefzuXnjKjuu95+2gJplGDGjjctTHtvWOQyLoupjSrEyxiqDi8o
	 AiQsTETpeC51Wz/m+kE5sq4s/2fGyrGbQsTwE2CHoqF+rA5j/udSgPBZxCINHKcRd6NZ6
	 kuMbTESDosTR0plPA29O4oiWOo70l/8CWWc/ietPNrtk/nXUs2JhfIN9dcev+tNCH+6Kf
	 WCMPAfvquIz4iz7v2BjFCvxrJqdz3u+1yFWG91tiObFLudTCLY/hoQRmHYHkk7ahoo+rE
	 UEvYv1Z98BsvMAIG8M+u5K0UKwMiobaxnfqZ5rf68cGOOasy2pxT5yBvQD+vl7aeE9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICo8Dr6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C882606A322;
	Sat, 26 Dec 2026 19:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICo8Dr6G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798311807;
	b=s/iPcWHgvWtHscwJkt5F+Z0f+HJtaX3YKSVnd/p2fgKU3WwIkGsVU9lS0UkFG3WTMUBg
	 9a750T9nUAe/uWbKe1DrJfzh2Q7IypfRWi1v6Nf2UdGa9C5qiCoSfFqjfimnepMd10GQ/
	 pkDpyKGhToEWPsaz49UXNrsqonsoo66eOdTS7stU2L4PAF1Z4+XKKnS5xkxKeCldySNAJ
	 tsRZdIl8H5mU5opPJVvligSRh0usc5SHSWjjBFvwmsLRLcmIHrmM5Mk0wTNtCAVfrOf80
	 3kMhPIYk5i2eNSwE+LtP1Zw7698YDnCqwb14PxnFfAikns0xHBXzrhV7BKaeDRViDaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=bT3rAPyx5xBZ58VRlXYcZxYup9QzEVOh561V4zvtoYpKVMKWvq4+k8jeROUmzks1rJBg
	 gTZPqDOJ+NjERfSPP+wm0+VUDPMHIXSE096p7iS0EyReuavEF0SCew+DY/Ej6TQl147xW
	 nYmLziK68DzX13lXlvA0wm6clTVzVOrwTWS5Y7JYz2QYroGS/mSJebWVD0+U+8LSxyPYi
	 LMpwZyLTKF6N8pqZLfP1/ID/aHLF+0catoZYFk2H7hASCAq7lxo08F6euyaCDlS4QBFP+
	 p/cTqYg9LGZr97UfmcFAKjOF2l1yfNi9CdhkpgtFbzCOlTSc8qgc9q1B4HNRCYSUo9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9D3371F000DB;
	Sat, 26 Dec 2026 19:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311807;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ICo8Dr6GepW0U9KVuYtWGQC29sY42JmvxxAndKesbbFCSHsuPEVa53QAradgoDeiE
	 7Why30gf+SaM6waIbKKBXCDVxPFxq+G/QTd6OvXmsZyIokIntExXEsRLEYoOcysgXE
	 gS54Zs6h3DMnA3ZbzlgmRkHo+xgA9psc6KxWBycIpJ9cBeiUZIj6u/udpuo0vJzmui
	 L4yB227iczqSzoU+IjGFBs5K4iaqAu7Z91WeFBYMNuGTQXGgQelqYCfiSbzKdg4TRc
	 c1+LUYe87aqymx4UwjXGy+4J95qU4rpI8HU0zs/7VjPQGgPTLv4Pb0xukFiRClR83/
	 B45sNu/zEoIuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29BBD57E2A;
	Sat, 26 Dec 2026 19:03:26 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 03:03:16 +0800
Subject: [PATCH v3 1/2] soc: qcom: spm: Remove bogus DIV_ROUND_UP() with
 zero uV_step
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
Message-Id: <20261227-lumia-07-qcom-spm-fixes-v3-1-7a8086458dbb@gmail.com>
References: <20261227-lumia-07-qcom-spm-fixes-v3-0-7a8086458dbb@gmail.com>
In-Reply-To: <20261227-lumia-07-qcom-spm-fixes-v3-0-7a8086458dbb@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798311798; l=1332;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=21jm3NZAno1rTUZtA1kSj8tT6uLYCAuh6yMnog9YqOc=;
 b=m5WaSWr3sZuiH/23QgOqraBykNTQjwcEPjeaFwcByG3E/iW63dzmpP8jTmhZC7MgUvjlfatRi
 SIxUi70DC7ZCGGnTcbUi+enh04bdgFbYqNpUkRiE8aFtIWq5NwKuXOM
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

spm_register_regulator() describes its voltage table via
rdesc->linear_ranges and leaves rdesc->min_uV and rdesc->uV_step at 0.
Executing DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
rdesc->uV_step) immediately triggers a division-by-zero before the next
statement overwrites drv->volt_sel using
linear_range_get_selector_high().

Drop the stale DIV_ROUND_UP() calculation.

Tested on Nokia Lumia 1020 (MSM8960 SAW2 v1.1 CPU regulator bring-up).

Fixes: 6496dba142f4 ("soc: qcom: spm: add support for voltage regulator")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/soc/qcom/spm.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
index 9da52c255..8247ccc33 100644
--- a/drivers/soc/qcom/spm.c
+++ b/drivers/soc/qcom/spm.c
@@ -451,8 +451,6 @@ static int spm_register_regulator(struct device *dev, struct spm_driver_data *dr
 	 * Program initial voltage, otherwise registration will also try
 	 * setting the voltage, which might result in undervolting the CPU.
 	 */
-	drv->volt_sel = DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
-				     rdesc->uV_step);
 	ret = linear_range_get_selector_high(drv->reg_data->range,
 					     drv->reg_data->init_uV,
 					     &drv->volt_sel,

-- 
2.52.1


