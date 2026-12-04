Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428325;
	b=lyE8LWqdAqem2vcxIS21jlM/seCtC6QZuTQmqwFc3dRC8LtjnJF6thRKYlqO9RzWIIWL
	 0ClkFW6IRqmduMDOnJ4cH6SmhXOFA26DWhEM/5JtQmD1bDmkVssLJeLjd6fzTE3LogZMp
	 4lzb4StSre/3TgJEcXEeHPaJCHz/EAhcszY2dMCHO2ytlYortg+PwLzyL9Pk1IumQrbAY
	 SA0tNNDweQSE03nQHcoDxNucltgocG+I77xSwDE5ve4qV0DWkeWr3wSDaV1mCPPvnC6Y/
	 dBm1ygA8VD4/xYFKXEmCfqCdxg7/NC4oEpcovLnl9vDu1sTThA2knG6j9TGR5citWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
	b=nYqU7Wcj8YuCAr2Z9kQS/3rUT5j8009IxsuwcbMITURJLz8tiu4LRqSWrKCVs4Chk2XN
	 v0orxI7VGAOBCMqySlaPanAngW97pOzLIc+bqHiFTiminVRE9OXzIyDazMCI6CrFSoZdz
	 CKLN7BAHvRfdxZb5W40I4S3IOVsb+lFoh6guwOKGtABXq7syVZVcWNsmVEZny3Tr4AgN/
	 1Kg9fiqT4wWAig/zLHFdMPOzfpvJZh/756aWtxa/sQqHM8Q0tCiY9WK/a09l0IUrz8Z7D
	 ufbQnDGCo3ML2mOslXcfFHhS32ssM1AOmFAU51d3b/NbJqNQ3txPF7Zy7BVQrv8oJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BDB606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BDB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso1863358eec.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428324; x=1797033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=h7gnESaHuAFrMLckHovgRhG/bKXlmVmDK2HVWTp3fiBh5fZzLE8hM3TQ4eK73gxpWj
         Gp+Mt5wbQpXjyUfWL6stJAywqu6XZjRMZ/kZZbJSjqmirrLg7GhL9tw8+19G6yyWh/Qx
         lDPeZFJErHLggWKPK/g7xBjYOlHpcPqlpLcx2tjARwPiBmAUtP5vV9vvNH1CqJrsATDk
         fEEEeiAi5hzBwT/4nT+ShO5nWciNrUXTlUBhgHGtgvxhUxk4jG+erjDKzZlqdrMijE5f
         A9NovyqF93KiED4NmJIiay6GYJ+S2Nghk4y7PzyvXtkl/nusk+auuyH+GchWjHBvoPXX
         OjaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428324; x=1797033124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=RjL9AK2kgbSumGZJzJI8KQwW/gaXcBjjI23KSm0jL12kyXf+GsjKiYIenDiZBqs7tE
         8r0i1hkTYV3ZoivHZNSkv2QZ4rCQ3azxTwhUTfrP4txQ4YTCU9Un7AG3UJSe7KRv6jT0
         oG88YlK5oqH8OEUcnitxkp+N+vHKbHSJ6Clf2rCriTIlLhKmdMr73XBeLUrZim7tBNMN
         9CfEWVImpFEXAMxL9EO99shnSgRMy2DdKh6OebdOxSdr5TOgZ0zDeMN2NKwBGiy9rn8S
         sRZNGERSzWYQD3nPC/vR+ScWzYhuSB/R6iTVTCzrSTtcKh8ZEoCOfJx/XMToh9yZs1na
         N9BQ==
X-Forwarded-Encrypted: i=1; AL+hErGTBQF/3LDo+8cHvu3oXZZreRAGwI3t0J3dAd/5ecjDC0NhyZvs2MuUTFEG+cW+oo4AqjRoZ90=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC3dUEUSnxIxqk2Ip9hONkK2a5Yw/pMVatok4frShyI6/Ryb+w
	c4RtKBeNbtgibgr3aov+yT6n+79KaV/GmfR0B29agbnJkXCsetI+KYtG
X-Gm-Gg: AZFdTZcQ0xn11asdGsmJwPrJhpDvsQ+cC/Kb5F8WiZlG8/p5nFg/skmHiVJoiL8/fNm
	fHSfrkZJNETz3vwWD37XQp9W2ldErloBaD4n3lrYIBSii/748BwMJhk3Kr5zsNe9ITD4bbcQT55
	hexnQcWLRaAXhvTKGSsTOi5PwqozqB3MQUJaRDovHJofsoQ9YJhNLEXuF7NVnD0XBU1/dj/f6W+
	vWxMBTEYkMGgDPHdtOZEB6ufAQAaB95WfXW5jviJeQ+qxliHKU8JQjIi4jrgetSQ7N+lcXNPsBz
	aZAO4EQBzQ8QYYLTqp1auWk+S/3iUuXrtVN7QQG8nkmdRUuunryPTdXDmM9TfSgkSNyXUBiX10s
	asLEykqTJt+RGpxvHFFQASsiv0Xmqwn2khs898MH99viGsgn4q7ydKrjnW5gqXv4yPre/wdPk4z
	IcrDToXZgusTNOj/Hx9bawwDuO5vfVV5GP7NoOPOw++fN2Zb8ATC7giaq1O5d1ijkgpPBzbM74m
	1zaq1Npu3fPj6X+qKDL0zx1OtSkvwGpqr208cCIuQ6HMggvpR3OcB3QZSJ2+1ahBXRSokX4YpRX
	U/+3VVAobMOOl5nPSlj+Y+fCtIW7gx7j4/W/p4wnIEj7kxCsvGw6W1qDulPpbR6x8o5LQkk2roW
	zd9085Q==
X-Received: by 2002:a05:7301:f2e:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38742a0b7ebmr5627226eec.0.1796428323906;
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm11499796eec.15.2026.12.04.15.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kel Modderman <kelvmod@gmail.com>,
	Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: venus: Skip the IOVA reservation when the range is already reserved
Date: Sat,  5 Dec 2026 09:51:39 +1000
Message-ID: <20261204235141.1264368-3-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204235141.1264368-1-kelvmod@gmail.com>
References: <20261204235141.1264368-1-kelvmod@gmail.com>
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

venus_reserve_iova_region() has the same problem as Iris: when the
device tree already reserves IOVA 0 to 0x25800000 for the video codec
with an "iommu-addresses" reserved-memory node, dma_iova_try_alloc()
can't get the range and the probe fails with -ENOMEM.

Skip the reservation when an IOMMU_RESV_RESERVED region already covers
it, as for Iris.

Claude Code (Claude Opus 5.5) wrote this change and its changelog
together with the Iris one. It is compile-tested only.

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Cc: stable@vger.kernel.org
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index 7087af32060..07d216e8c05 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -7,6 +7,7 @@
 #include <linux/interconnect.h>
 #include <linux/io.h>
 #include <linux/ioctl.h>
+#include <linux/iommu.h>
 #include <linux/delay.h>
 #include <linux/devcoredump.h>
 #include <linux/list.h>
@@ -385,6 +386,26 @@ static void venus_unreserve_iova_region(struct device *dev, struct dma_iova_stat
 		dma_iova_free(dev, &state[i]);
 }
 
+static bool venus_iova_region_reserved(struct device *dev, unsigned long start,
+				       unsigned long size)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	bool reserved = false;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	list_for_each_entry(region, &resv_regions, list) {
+		if (region->type == IOMMU_RESV_RESERVED && region->start <= start &&
+		    region->start + region->length >= start + size) {
+			reserved = true;
+			break;
+		}
+	}
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return reserved;
+}
+
 static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state **iova_state,
 				     unsigned long start, unsigned long size)
 {
@@ -398,6 +419,11 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
 	if (!state)
 		return ret;
 
+	if (venus_iova_region_reserved(dev, start, size)) {
+		*iova_state = state;
+		return 0;
+	}
+
 	end = start + size;
 	rem = end - max(start, PAGE_SIZE);
 	dev->bus_dma_limit = end - 1;
-- 
2.55.0

