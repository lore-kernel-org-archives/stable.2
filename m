Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343992;
	b=BD420Uy30HVeTUgEGTI1pJc3iMuAz6gQSvutDziubGmxkHxwIZRfIqT4Az91uexmBHHo
	 RLCyNn4FFFZhY8e4umDi+O+w3pu4OeH8VmDB4oUTHscwkR0/wPMCJ9bsbKqHQhQlcqvXb
	 TFOIoRR6r7WpWBvY8Fu/dV4kkiBg1GxZwyNSZ18kP6X6ncpOO/JyyMaARgV5oofaweD8m
	 Gxjs1IYcy0bBfAIHAr8XRUYoMhkSDyz3brmhIDbyYl9j66UwxmtyxuvpENzSsi6KTBd5n
	 MyrjD4vcHaKgON6Os9NjinHRfbZRgFlI+NTJDnesz0sEhX7+oVgYLuSIV3vnO6TwbQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
	b=xdGu/LPJ4lMYcbMeKJS2HxgMY+y85bdjewBM/5YXrBJEIjLFtWDqcUchc4i9Y/oXLlqB
	 R7SbiEw0KixWv0+0FAFI+iaWyqGNn+Xohj8hytQYQIBvG74BFypQJKp+tkqhfAcgwwC1A
	 cZ8XBw20T83ccnjEa6KmD5L/v/8ZhzNbpmPYIoZaDyQmShKpSRpDuFCWmpDlkZdnSbyg6
	 MIvrVfbqIEGiThZ06nd3rGYTOc2Ky1DqvYIDitVRbyX8JCVkcujZhM4sDdY0yort47npx
	 K44En09quQw53TDrcieAKvlajgpqoTvbirAVp8f4Y/uqLTN4ZP2XJWDG7v+rce0Y4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9834A606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9834A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso464170a91.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343991; x=1797948791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=oettCebm7l6rgWJeMdTulWuk0FEFrmz3WdNxodE9y2at2S2z8+FAYX0ybRQaByvJRH
         See+brFsfkHcrUrYiaJZn9il6kNawiPdVKXFBKb1XJx6xM6xxkDhzmT9yRifBHemq6q9
         JEjB9LfGKF9OKkt1IELMPExZaLGGiKfYu+Mm2EtKi94hL7I9XFn5TTAfl84eOI/pG24o
         4ap1VgsPu7g6uf5KcBFkNWVwhNQeu+Y7GTMh2IoCw6uGQOZyE3fZGYwsqCK9CGvGX9fm
         pyxGKKTROuukEzD9l0Rc0DCZjNPEy53ZOCsqK8MhpHPzuyRvyErqIQM7ztlBNBEoHhYy
         tmuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343991; x=1797948791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=EqVTDwLSOCP/YUA15gNwnRtqfvFaMPhKkxXJJRoqNA47S8zoIIW3uECaj/9mZR7k8p
         gTAEyPli56nVCdUzcaYWRk3w8HLy8RGMY1FHfyLiW9mX0maUg5diMZioh5iSAJbr8kmk
         uvEo9g/qL1wx0lqVNyVkQLzQcB7QddCff8quv+xETuG+dzwn34CWaZliNXNemmdm7F+V
         uVzHvTtACrLLxrX5H54dd68VyTzy1+/POsCc8pU71o7AaJrNar248cG5WfxPZuZhAuYn
         e3Qt/Ee/YFgwiWX81ifr09JiJb765c+BeQO7JDwYDUbEw9lgBAo1xPd63XRT0Cpt0hQy
         eHvw==
X-Forwarded-Encrypted: i=1; AL+hErHc47+WuJ3qzsTPKypmKF3zQS6C/Cv4/wjzbKvzMeID7crDnnuZu6TiQsvUbTzK/im1ME+RgoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWDUiZpx9ZRe3L8Boy9m3bZSbCmERSFmRF0ff2pajmmJkm5n73
	Q9U86KNmugkAR35SxMHezLENFtgexjj3R6O/OzfMYK4kwPBxxw/pi2tA
X-Gm-Gg: AZFdTZfM6U4c4PHTY3SQK5qfC/fzWkHCktmb4ioZrVC82U8b7bHvi3gmf7fCqwiPn/p
	5woExwoorhSrOo56p7gge1dtpE9m2sejLL0eUElV5LknJiXaz43+Yz0Mr7s0OXyoDSl8daiB6W/
	T1Vt2gsEtiI/If3PJBNk6Q7mnRQOucghauOzztZhkHLx1Ft+6FEx8WRDkQiDTP1uZYCm/lsos3s
	LO7tDNh1NRKvm5Rox+rwBnResbeJtO3x+zSGZsGZyB7TeLHo9YXy82mG4O8LnpnahcfcdcaaX0w
	CuI/XhNL9N7UsZqMvbeXpQNumheNEWskHXTo91U74mDFE0Rs1+Hj8MOEsoBt9zDRmHm/LlxaKYs
	cYmnGN74+3gNUoQWqZ6upky4BnKPevGO5YuQu9usOHGbN46G9nHf6Hl3PltIXazPLhS0jkqHDaF
	LrXlQE3dQWUSQeNVxQUSTrTOpNT80Da/BnlpwJQReF0vQJn6Vdsw+b4/ZsU+lMKI/uSsjovm4Dt
	rhqZu9HsMUrKOTs4zE7/Df9NvWpPI8/CFtzYSeQv+oXm9dkGntzLc1l+O5ahVK9l3WSCHgmoefm
	D0SAGbuf8mlmbtGwGBhhP8vmm6fXJ6kii4PqncnlfK6qvsVJBeJuX6QEbhBVgL6dqLTSCRo2xtR
	DCA==
X-Received: by 2002:a17:90b:1c12:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ea01a38fmr8525893a91.50.1797343991039;
        Tue, 15 Dec 2026 06:13:11 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:10 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:09 +0800
Message-ID: <20261215141210.617139-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index f45c14970332..8a0477244789 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -372,11 +372,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
