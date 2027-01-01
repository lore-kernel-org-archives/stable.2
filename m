Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826787;
	b=iN21jg0DfK2QwSzWJomSh2Whc2I5WuPRuD6C52nZUph4ubobr0XVhx2Ak9f6JK0tV7bQ
	 /ejk6J1DfSx5wxDGv/1wYwUkoX8uEPD2uPng+t00ZkGZa8NOmrB0IfKug9yPVBh0YaJe5
	 EGy7WvKCtXFLurGEQyH+/DxyxPz6t9aROfqWxGmttZdMfWnW1Sf07wbXr7CZOU4zo1vzu
	 RriDMAWJ0Shgq+uYQUTR9TbdfgNyw9Fqaeqg/S9VkYhrRqDc1lIm15Dc0Z7SOUpcLiTfG
	 bhUUtNboTBZCcMEQ0Q9zTkdql+ZVqsfdjJE3Cf/Y4hgpdxPdWNXfIy0z9U0RvsaUOtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
	b=a7u00YcZp0xoMj1fzPK33cTqJgeX9Za/p71myAaGkEFUR3Eg/fl/YJM88QRcRAZGc+Dj
	 x3OxZTaXD0C88RiGNL/cqdti6pzqTwGSbkRlbCU3PHRk88CehT62OmNGTqHejzwno5JVv
	 nLgzDlBOdtzi742EVIIZC0Bf7se2DvCSxsgOmk8f80cv5zA10fbfT0r0XdjP4rVWlC/n6
	 Fh36YXnpFUuBWTKgeadY+gAgDuuH6zGHnYLzo87EE78B6Qvt+lurrNu93n0z39w8+D8LB
	 OpnIY2PdIHm432dvr7dpfaQdJ2dnyNYu6mNSMZdInCvJacRYXJzv+Y0dgOdyHxnV1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF87F606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 18:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF87F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-721abbc688fso2838485eaf.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 10:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826786; x=1799431586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=qf9P7HdQAvRpXB4a8jihlij4ywIKDz3pLvqSwI4zf7epUps47ovNhc9qqUEjCG3IBb
         1F9PfGJDLmFXeRCAuE3mUrPskxnTEZZJcLpSyxgYyEBPAWbDV2jNPDmtCAQ20H4zY4hO
         kdvu64xwmvSo6xz+AfBOsZ3g1Zk91ERtOMhkJMZrHtRckdpLY/U1rZtOGd2ak2372LVI
         kRjM8Cb/vFcCtBQJjRlS5BT4ZoB9S1BHsKkbuxACoA/J14zoxbRskDdqGjk2SzB7pE0j
         RaYTeyYVi5GPRsULPpVDPVu8bNygS5HBAg+X/FkscL8gwI4waU69F0txC8X9+z4TnuHd
         0Few==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826786; x=1799431586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=B2N0y9Yi9Ty4q60xagRgN7ohgdGyRgF5aD9WodgpT8wB+JPg81RODEsJDEfYMUFjRa
         Xj/IExdifYYrgzSkgD/GfykeLZMdD+tATljyqrNuNA2dZ1trditYwsCDb1s9Er02AHgI
         At0exIfwW3aNeLMzoqY8ujA4h9vWXx7jgb5P0Qn6IRUM5zE2W9ajwIOG7110DDkTIAAj
         c/82tR6OIHAQtQWswVoJcqp/DHK8RS4epeqdnOZsKGdaVj6NM/Hs1/dFKt0Rdy+Jmxwm
         MJW07RGQC88htjKL0lRJ7xUSxSZnQq3J3zIcFpft3f7wFUp4SAydHBHgrn3h6euwEjVp
         l4JA==
X-Forwarded-Encrypted: i=1; AL+hErEnP0ww6pgDN7til2CwAD+cOiURrz3RrWFM6cEek7Dz7fcz1Q31Vkok19MB6EFoMBRoaqZJlhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmg9WNWGQMvKuYv7HW6pfuLmx5jPP3ORm/tFqYz2maUX44vOcj
	yvXhZQ4TCadKYFtZvhnwe1ZaxZOG8HDQskIFzE/da83j/+WLIT7+ciwp
X-Gm-Gg: AZFdTZeEXe66zRpvba0uPabv8SHjYMQjrNbBl8N+VT5ZP15rgcOU1T/YHW16CMBXNrR
	pYytQcm1Bjk2sVGhHjr4nNEZR+A0xOdQteGOt2tCxZispbOCoV/3NMKxElaTekWzJRiAFhHyrFo
	X/hjdz9Cj6QjRY70hKpqDZVj6LEk89+qGH4h76zjMJ7+A1m5kZ6fBmyTm1ArKt7Q08gilqjLObc
	MhSSWn8fpAAeHnaUBSoldRmdE6DZePWqIka/Qzz1OIjbHdOeaEpGS0PrfAMrJcljVxgcRUdgqcO
	I0Rcfx1EdNs2WxyBdJVSfjLmUPm0AfGICfkuR54fvMkRCl+JuLhY0Vud71io2oRu4JNP1Fkt1Sd
	RvjcrmbLLGtK0vMP0I0vSpJ+YAwDXqFMyN6OtfKzJp8dLLZT177pUBUmV0k8NYoHvI8l+rQnrw0
	jzJZq+PxgkeSCEC6Q5/DdOQReccyiBdpJL1WuCGFSTGv4kUa/28WuCEO8qFSg5bMg3dc73Hldu3
	AfDx2MxsYLsws2tKddCIy22TMFPYAPLjBkx1kEVO6nhOSLTnDiaXYkAOSqX0zmwvaXYuzOFAxkB
	sX6pvZ1AnrFmBvtrRRYPLg3nTqno31rweZa6mHZZglj4p5DB/JBT6vSLI0zRVMjbBfsUOlV6tkI
	lcMvsVAkUJFR9KQ/voVzHsbsKD3jdarTwi+apHMXClQ==
X-Received: by 2002:a4a:ee0b:0:b0:765:f458:5030 with SMTP id 006d021491bc7-765f45853b0mr1886049eaf.12.1798826785709;
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
Received: from 348f239e03f6.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5142ce364c3sm31160753fac.14.2027.01.01.10.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-clk@vger.kernel.org,
	bryan.odonoghue@linaro.org,
	wenmeng.liu@oss.qualcomm.com,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Fri,  1 Jan 2027 18:06:23 +0000
Message-ID: <20270101180623.20-1-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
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

camcc_camnoc_axi_clk_src uses clk_rcg2_ops, so it keeps its source
selected while it is disabled. Since commit e7b59e1d06fb ("media: qcom:
camss: Add support for VFE 690") the VFE code also scales "camnoc_axi"
on SC8280XP, which moves the RCG from XO to a PLL.

On a ThinkPad X13s running 7.3.11 the camera then works only once per
boot. CFG_RCGR (0xc174) reads 0x207, a PLL0 output, after the camera is
closed, and every later attempt to open it fails:

  titan_top_gdsc status stuck at 'off'
  qcom-camss ac5a000.camss: Failed to power up pipeline: -110

Use clk_rcg2_shared_ops to park the RCG on XO when it is disabled. The
register then reads 0 and the camera can be opened repeatedly.

Since commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources
by the highest rate") the VFE lowers the clock before powering off, which
hides the problem in current mainline. v7.4 and older do not have that
commit.

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
Changes in v2:
- Drop the second Fixes tag, for the camss commit (Sashiko).
- Move the AI assistant note out of the commit message.
Link to v1: https://lore.kernel.org/r/20261229192318.19-1-jreilly1821@gmail.com

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

 drivers/clk/qcom/camcc-sc8280xp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/camcc-sc8280xp.c b/drivers/clk/qcom/camcc-sc8280xp.c
index e260b2983e4d..f3aa7a6b13ed 100644
--- a/drivers/clk/qcom/camcc-sc8280xp.c
+++ b/drivers/clk/qcom/camcc-sc8280xp.c
@@ -664,7 +664,7 @@ static struct clk_rcg2 camcc_camnoc_axi_clk_src = {
 		.name = "camcc_camnoc_axi_clk_src",
 		.parent_data = camcc_parent_data_2,
 		.num_parents = ARRAY_SIZE(camcc_parent_data_2),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.1

