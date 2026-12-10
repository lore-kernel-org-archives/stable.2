Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881906;
	b=iGecOXJUnL+2IwXfAHzZU11iH5BmWpq76VP8rFF4QOeqtcWljtu9n2Tx/+T9R2XfIpOq
	 6A9KVIRin8zSH9tn6g1U1PmWkOzUldvgDBuI6cSbcgOCQTsTQ5nhaqXYY4rivrTRq7pGd
	 +4iyp0jMJqcpUbfQUkeWkaoi0w0ZdtA6cKXCo63Kz+wjisK0+a1LgMZmN3i6yc1NfnvXR
	 kw8laCXf85W3PgLFBbLQf0tXv3yqtajctuX1AKcOAgYZ2ACvOOX6hwxawSC95suYDlPuB
	 0IG99v4OCuJ50mHqWJptbRshzz2kT7GEGaeO4wrtYdCgiT8LERQA8tcdyJfGySdmomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
	b=ltFEj8d7ytkQz4HPY5pDeerifNysTGYtNAUbLTcDRjpvqvZ+aTCQzbTpyTbJ4vvsG/QZ
	 6RImKRE5JTLJOHyJoSZq7KW2FXghcfNVHimH6rrK0XlbTgoBXqv0UxuohUYCXP02pMGsK
	 s33rRvIEOYldWAiKCD5Oy8+r/iuIbzMVyvLVbMIfab6CO1vrpVUXwnDklJ0uNVFvfblnI
	 bsBzy5HUocGQB01nxaFASZR9zZm90rHSLmPwxLqeiV7eEb9nhwU5uQEs4MOW0r9XECnR8
	 jf0N9QtIq2oFVEO7vA0YlF6xECqNtDP6wsz4hENBQbcKubUNwBX/GPZh4hYeMXbggtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DUjDrtl6;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7611606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7611606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DUjDrtl6
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so992171b3a.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796881905; x=1797486705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=DUjDrtl6Kzu1DzEez+8GZ2ddInsl0J5QRJ+F0i4qvbfvxyN06AZBwVO6KHMjuJCQy1
         GFl4E7qvatdiLu7ovbc0t6R3TUCDqIB4v+s9V8psnUc4NTmXvY4pbJdew/6aXKvAooC1
         qJE4AHvDGoZ3Cagv9e+dLnQ8h6WVZKjG6uF44TEOomLzaqnON9bP9KIBFXryKf6DvWnu
         4vvTnIffNN0XWH5JBEDTTfFKqo+r1eoLzZ9NQri+QG2yFsCTL9SGgPSgWiJw14vEiNys
         uGJ6DVTcWo4la5ClYRT6JOX7d04jb+rWxqjZ8CnAtUfdibJGg+TyCaLcsFc5HlTlnIm1
         TReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881905; x=1797486705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=ac5aSGPwWHZj3mGXDE3VL5I4ltvov3nxpZ7TAbN9suM9v67PnXZAmqMuWAGdx9IyI8
         0/K9jkbmhpBVVZM9fd1OCYAiBnNCtdxdJ9+kSfmYbb6YCpk0W1Z0Db+waYdqOlMcIcco
         7uQUOLapt+uMVHxRkKXelWS5kUzNGZcQiNMoC3fav+f3gMGYydJf5yYsU8TvE2Ybhgr9
         EmJsOvO3T5TvqQTAlVLl+25/q8VqDV6jS3K8hDSWpt2IBmwM1b2ot33D8z5WEpLizzfT
         A0NcAmrciujIpPRbP6J8mkM/FmhmIsYRC2JUX7oz/8kpMykPi1Y0u+553i7Nvle6pWBj
         Firg==
X-Forwarded-Encrypted: i=1; AL+hErEQRaxEPA8q3sPkChBvMHjhXcJEYH6MbEtVzolCESQlzRMO1GUKytF9/vhhYeGnxAvoccVaXNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuqU0FwyoYbmhjQtRZNdzCVjLZbwCXorGV1Yr4SR2/Z57p7un1
	BVrTKnpXehJAI8k/kulGJbqVc31O9T9zfFESep/JtyzNm9sS3ZZl7j3wUW7AT0GajUY=
X-Gm-Gg: AZFdTZdu0aNstnWx0/asgeaeenFdyeE3d5x75ahNqsdlT1hRFLjMXkf8BdfBCh9He/n
	pzYTEbgIhfINnzCr3Ju34SuBYUveBuCd9oksNvGtV6BNgfSikVt1RITtyCgZLgqo2+q2stAZGwi
	M8PqsWf4Mk6U/vLrhNShKYvVZic5nNwL/N4olwUiYq8WnRvhOMYB2EV3RrPhjVtLfu+9+m3OCq8
	O6fyUFXHxS/ewCclfv1Nst2W/T2AcuZeCwx4w42qAdi2KvT64TZ8HVNuh+y0aoC36LJzBoz7hnG
	Fd6Lo2cmX56QFQiyvU/cBzdRkDo8B1awhl+KgqBVlBOGCNzdB0O9L8PN4o+rsgU9se7ToW1wW1T
	41pIvWLrV7cf1QA9U4p8obpViAdrkozsHpUNnpel3UlU7CSM6xmICcqIxFRBmQMyNta3VUR3g2q
	POUov9CxbnY+kqDGhQ1romWMOwHInn6hlDaeAy0YV60FVV2jbm8k6fPRzSUVLoxmakeH6M22C6k
	3L6w8nekyEDh6QpgO4UM48ECcWAVY0VVUv5ntV0AOKRyTeK08i9EstqlDn/j5DOYHN2cTJjuMAO
	1mdcQ9k/XNcXRrhjDw+iK4SKRSPyimgedeqrRdZdh10Il14kG8cLSY/j7n+OX6jKywo=
X-Received: by 2002:a05:6a00:1741:b0:8e1:d974:cd9c with SMTP id d2e1a72fcca58-8e4fc477376mr4900334b3a.44.1796881905010;
        Wed, 09 Dec 2026 21:51:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm2724772b3a.5.2026.12.09.21.51.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:51:42 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: atish.patra@linux.dev,
	anup@brainfault.org,
	will@kernel.org,
	mark.rutland@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	thecharlesjenkins@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 13:50:41 +0800
Message-Id: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

After unbinding the riscv-pmu-sbi driver and attempting to bind it again
through sysfs, a subsequent perf_event_open() dereferences NULL in
pmu_sbi_ctr_get_width().

The built-in driver initializes a single PMU at boot and has no remove
callback. Unbinding therefore leaves the original PMU registered.
Rebinding fails with -EEXIST, and the probe failure path frees and clears
the global pmu_ctr_list still used by the original PMU.

CPU PMU drivers generally do not need manual binding or unbinding. Set
suppress_bind_attrs to disable these sysfs interfaces.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Cc: stable@vger.kernel.org
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 1 +
 1 file changed, 1 insertion(+)

--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1587,6 +1587,7 @@
 	.probe		= pmu_sbi_device_probe,
 	.driver		= {
 		.name	= RISCV_PMU_SBI_PDEV_NAME,
+		.suppress_bind_attrs = true,
 	},
 };
 
