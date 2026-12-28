Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478138;
	b=dSVT4yrHDZjueK4jI810WotlRwKD1EAMHgvER/b8vrVFlCp43Gj9Xecdu1oc6jVNegsr
	 F3Vs6kONSi/gyJcO151u/zCAAAvFfHSwDqISe76Y0DtHcVceYmMtaR3918s865GGT7WRz
	 JtCnuDSjRIdI2LmMfIoDlRo1dOkSaSIlXNp+9gTCAsSKuSz5ljU2q4jEmNMv37fsLXlIW
	 tDHhkYl79On8JQpQRaxM1V4PDGHziadmDvCpA43U9sGelrfpDLMGoopKXH2M8olq2tuYj
	 nJRpRMVqS0JjS8QlhLjnB+YS5Y5L5gIz6CtIttTFCz/TaQRN/EHaQqQ4/SVFQORpgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a5tyevFOhN5KSNIp4IQvacuUVo+H23zsQy36lC9rTGc=;
	b=G3iK2equBfhDgfVE6/5PzfHNWISYm2bg0jcJPH9QEbnG/kVmtvwsO39QarJAg8P0PAvT
	 nnwTunO8OYRfYkwF+jNqNARgRVbH6s/wmo2WRBOhOcPSl7m2MeJZLh8yCzUNUIIaATb6m
	 u8marfc87byAQBqCCxXbnF818q/XZmPmJ19yyxI4/Qw5OOnkGVj3ecyOnKgQYxN/CwnTE
	 32NW++jtCP1Ntop+LLzqbOxygFV5WQ+Gn4gQKRcSlBfUsuNJP2vhdj0yGUjMhjWK9cRku
	 DM2P032+78IIdM0HP1OgvVSLaknPQA0LWfDv8ThhGtoA2pQqcg3xvBQnxmg8z21Witw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTrUbOq2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8841606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8841606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTrUbOq2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1540b4945so1450461f8f.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478136; x=1799082936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a5tyevFOhN5KSNIp4IQvacuUVo+H23zsQy36lC9rTGc=;
        b=UTrUbOq2PI331RDdEmi9AJrt/khMc7Chjas8GKQ0QYVUGmlzGvj+P3x7HcrqR33E1Q
         i19zbYVhUnqbS6IyNSSQeXQNtBKxLqHqwF5+JJRE223BjXNdQlA9bnLOejPjqMQ2RNge
         R9LxEgPU0ArnmHgUt6JW9wP97oPkw+AMALv9GpOp6D5/UO8H5Zqpht9dEdUeu45ASE89
         RlZiDvFuvS4AM/hDRYEuChqGC8nwkajAk/OyYba5B8lx9xfPyR2pWYL3PidiGGAZtztC
         vsC691pp+bX/MlIvoctujFIdGF+iqNbiGl1/5Go3fqqNs6ra111yqAyHVzn7DMLSNjrd
         t8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478136; x=1799082936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a5tyevFOhN5KSNIp4IQvacuUVo+H23zsQy36lC9rTGc=;
        b=shrY837iTfxFi8szBsJ4FtLoPYNNVE5rT0lBtYpjVG5aotDTumo+/QAq2IiSPKbiym
         W8rnfBBwgnUS0m3mcZAK1PtTMGuSanchDPW2ysX3p7QXVx6Bt4IwvQbuRjysB73pOtr1
         XNy/5+VUpw22+j3sVweMpic75hvgftLZUwik3Ac0Ta+sYg2qytCihaDggYuTURYavcO+
         0vQnPlnGAZQAw86rCskfwTpmifBqSK+PKIRG4KXGmvnJsFHEpXemJl2kEvDOY8HswywZ
         Wpy9O7FPXoFHetavfmsTjRb9eriyUELqPpfHS+RXWHoeSBp+HV9f+sAyXyQfc83cPnIZ
         b0wA==
X-Gm-Message-State: AB4q+uG89oU4WgBzJ8jhnhOQfS1iUEbxvEbf2KbmrwS7o+xNyRUTKMwe
	QOwIeDPmYJmM7jf2fQ8BchxXr4sD+MZg3GlEoB7LzrBtduFrvRwg//40X8AN6QPUXVs=
X-Gm-Gg: AZFdTZfnf3QhU8QrzIPpA4cFtZSrhRil8tDWs5KEPAri/GB9WbNjjo6HQVm/LSqdTQZ
	WdrxkQFB7LtWoFGiV7ROBafw5Td8WYPgACbterMbQpf0zfLfY8oNif8JEA+tDIunqFFRXt351Y1
	a+WvVTk28fbDZEpHE7L5SnDWBckvvhK8beqV+chOMKLhNbInKp0HMJ36I0B9CnBjniQRe03Nul2
	MKmTnkbmqZ5Z01nZvOPsoUSCZNG4y4zoIYnzXWWjtNQ5Kb1Oq5qLjc5XEeEe0GbHlWV9KDMmLtt
	IlnyI+Fc0rHSWcETrRGWjoXvkKQmDIn6+cO7+4QkN05Uxgqz0XutZlNt0/TdnnpVlRGtKOHCyDt
	2RB2+9ExJNhHB6TJaK2BBoPMn2CfgPPb4mCYlvHqjRdM7uw1DZWbWNvWAn7SUGCj+Sxj6cfvw7v
	/Nc4zDy3TVEz5ved0jOk/HAEt7edNo9js1LVOktXMJ4kGdmvDqyMmvV3RcDHmUL+C8PxrJm4p/+
	1iH6FqVkkvQQ3D5WQ9SRyKjL79FqvR9/HL9WDe4ksf0PYztQdGAC95QZiwdDRGBWyLCqO3512jY
	imD0NxdTjfeY+4vOPgLiziE51PYYJ6k+F6SA27145m1waTKQ2sRPg1Axkb5autrltRQO
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr32426587f8f.53.1798478136066;
        Mon, 28 Dec 2026 09:15:36 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm9423105f8f.0.2026.12.28.09.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:35 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
Date: Mon, 28 Dec 2026 18:15:33 +0100
Message-ID: <20261228171533.195304-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026122002-coastal-fringe-e37f@gregkh>
References: <2026122002-coastal-fringe-e37f@gregkh>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 9b3137eb3d70b01eb1d8c75d26515232620d12dc ]

The D1 PPU driver leaves its provider and power domains registered on
module unload. Delete the provider and remove each domain that was
initialized. Also unwind these domains if provider registration fails.

This issue was found by our static analysis tool under development.

Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

Backport note: In 6.6.y the platform_driver remove callback still returns int, so
sun20i_ppu_remove() returns 0 after removing the provider and domains.
The rest of the fix is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 drivers/pmdomain/sunxi/sun20i-ppu.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi/sun20i-ppu.c
index 8700f9dd5..68f1f715e 100644
--- a/drivers/pmdomain/sunxi/sun20i-ppu.c
+++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
@@ -99,6 +99,20 @@ static int sun20i_ppu_pd_power_off(struct generic_pm_domain *genpd)
 	return sun20i_ppu_pd_set_power(pd, false);
 }
 
+static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
+{
+	for (unsigned int i = 0; i < ppu->num_domains; i++)
+		if (ppu->domains[i])
+			pm_genpd_remove(ppu->domains[i]);
+}
+
+static int sun20i_ppu_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+	sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
+	return 0;
+}
+
 static int sun20i_ppu_probe(struct platform_device *pdev)
 {
 	const struct sun20i_ppu_desc *desc;
@@ -165,10 +179,12 @@ static int sun20i_ppu_probe(struct platform_device *pdev)
 	}
 
 	ret = of_genpd_add_provider_onecell(dev->of_node, ppu);
-	if (ret)
+	if (ret) {
 		dev_warn(dev, "Failed to add provider: %d\n", ret);
+		sun20i_ppu_remove_domains(ppu);
+	}
 
-	return 0;
+	return ret;
 }
 
 static const char *const sun20i_d1_ppu_pd_names[] = {
@@ -193,6 +209,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
 
 static struct platform_driver sun20i_ppu_driver = {
 	.probe	= sun20i_ppu_probe,
+	.remove	= sun20i_ppu_remove,
 	.driver	= {
 		.name			= "sun20i-ppu",
 		.of_match_table		= sun20i_ppu_of_match,
-- 
2.43.0

