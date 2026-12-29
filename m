Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572202;
	b=F5Ub6wK7JyE+Z4KP0uhTNexwt7qPJR3GMEUZVAqrRvYupc3YxlZvL6da6pxmdgPQDNvm
	 h8K6PTZlseBz2aY2jTH3N8qj1SkwIJ7RgoSr4og5XtQeIL+gTJhZp+POrQNn+U7cobJUM
	 S6AJtbKizaRKRiBF7bLm857c5tyIGNhJSSJP3xtlm+B1dJLlnBkzLHc9NsrqC/OpOLRju
	 FU+WqUmHURSopALT0y5EuQpubIRJakj2aBoVUaTrqARF10rHtiSHQ0ymjsqpRW1ApJ59R
	 Kk3LsW+sw23sXCosqK1YUicpIHQXRHViJQOfv6/qZhLwyP4LsWGgM8z/tGGGVQm1i3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
	b=M2BX+KdiX0YTiSBOO5I7Fh+n9s3Uw4iOWYMO3GRVy2Lltxw8TZ1AZmDH1hVRnkMTdvDa
	 393cC3xgCGcD67hvRxXG3JNPFder5ecNn+9s5H9hla+hQ+vgBYD+xs2Ha3Seyw4zknWjY
	 XEz8uyjhAO/n7rs3KWDGyBZCMs80WFZ2cyZ7w9zOnI8uaWrtWRvCRbpxiJAk7TywqxMip
	 Uv9ub+o7adDOSl4/CItL87pChUhVqqnJ1O3OVA/2IGZIpPQ4un+bHSoWl+bNRRBQksHqd
	 k2UUHKnhDfMWTnbnVuzQiKR5mp+pxaEgbrls5u957vuGzOpZ8Bwfqc0kl34lQ00Vvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CDC606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6XM1b1o
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-528ce8fbad4so1932973fac.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572201; x=1799177001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=b6XM1b1oCYV9QuN3mTPoYkalrJeS0M88L/xEku3y9g7lvB9WTH7RVh1pnVjo5c3Nwz
         g+q+qv/HGjzPvAQ6Sbp04COY6POgxxtQSacuRnyQWrOmqWXsQpFXO2mWHAxxY3aJQuF/
         w/BKGW+P04UgehzksghIrOD9QONjL/zklQBZ77HQgwtos8Se1CzE0r8L9gd18xSwn04N
         cNe0fy+lnGseofZ/8Y5B7PWc8SWan1/EHfRLda1KONZ7p9TUEllthLV608kXX1W2YKCg
         bS3Z3a6ZPTYwndB5obuodOh7bzxSatCNQx5iGQqOuCgQ7I4hKiAr921scyshHXfQsOLi
         Hshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572201; x=1799177001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wO+Vx/Ag9bwna9M91zWIGAtBOalJbus5KSrcLhYSj38=;
        b=lCQY4MNJV+DvlEgJhPAMIn/NsxWrJSjc13AQwzukeHEFP0VQSbp/9opf7zFozd2Ns9
         5pg2UChBzzwTIitCEw1gNLiippSPK3XwacvueQz/SxxWDv/2Qbng4HS56midrv7ylXyU
         R9stNpiNd8l3kvbeNxJGBSA8wuu4f3vlzLSxY41mlX05VOqge6OWdKHtOUAS5yf91Ywz
         PSgc8RC7ZdIqEyJtN0mRAr/cizG1Sgh64q/HgjbqbPJaCdN6JHEv2QPKY8sc0NB1JEz/
         swTBwAJorF7ZKzub+QGfhNjeypG4R6A+4QCjMw7OPo4wmdo0akCMriw8Ywmv/GqlA79w
         IRww==
X-Forwarded-Encrypted: i=1; AL+hErGz2MnN/YBcSrsfGzsPgaZlCC9XwBNXx22jD2jgVHvxbNIqiOgsWuCk9IjfiOj0HeHS2Yokm8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaz5jSTsUigMqZt3fUjGy5xmaz+5JueRy7g5TcRik4v0cAXOC+
	GSuM5SIPNppJ76W3gMT7PW8WIesmeFuHlt7NZw6t7ZN33ol9ZRKBluPk
X-Gm-Gg: AZFdTZfe34WXSjLVU3WPDqToH7DFAYVumd4jrjD9Yzgv7hjq4L+6ZMIYkK6k6PQyq4Z
	Cs0AcKCo2QeV84ToO0zpkitl/qlR1KkMpc7930w5l4PcfYPhh1mNOm0BVU6WeUbnT4X7mD5LwYE
	UdkN3HJqd/x+m7i41rnxVwjeAufvJ783QUW/PEsEGw+M9T+5/ojtxHHTcBTecEQhtMybM65aQoG
	cZoNA5A/bjkij/R3buplAjR6VCEQKzSVa6lhigxfkndivCPH6U6HHSxHu9w9MDsdonMtmxWoP0T
	H8929CmXGt4jOnjK8Bv7cL1GWbtvCO9/bpJc9U4ME8mEmBICCydFiGFMX1C5itys/oqO6YnJ752
	JiVTs85L/TA9PFQO4cltnwIwpknw4IimB3mJN86EfiNpUuY9x2p+GBi8GoHCcTmqvGUG6ApVMYH
	WEIZUlT0qze5nZ+z6syKlsClA0jUNUJsT+iHFwZjp9nR5+TxkiU7iSsto/LQWbIqW3fI8cY6ARY
	gMNQCkB5XM0QJ1Vy8on902UrpQAoT9D+JMpFTMyXY6iKCS4u79tLYK5S+RymTckEWEb1fkAMp0w
	NnZupvS+RQhLxbO8b84x4PD4zklXkalOkdMheYk+EElUfTfhdkIU2+JmiBTiEvD0yJVo5K40+z1
	HZ2O4kOtPwJLnUgIGvDCtdcr2+UjPeJ6iTAKckBVf
X-Received: by 2002:a05:6870:16e4:b0:519:ec90:f3b7 with SMTP id 586e51a60fabf-51a7a5619e3mr19859246fac.57.1798572200557;
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767283fac.17.2026.12.29.11.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:20 -0800 (PST)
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
Subject: [PATCH] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192318.19-1-jreilly1821@gmail.com>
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

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Fixes: e7b59e1d06fb ("media: qcom: camss: Add support for VFE 690")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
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

