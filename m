Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041948;
	b=yJE4Tl+dGXJRvaIautUaLRgEJ9ODNAzHNaIhBwxfEfFvoagqTQQ8jl0r/iUKUhfmWVoe
	 RPgP+GuWMjU08mg5MHRVZYGFggnkpkY3cq8DzQs9JhfCzMckis3CZ8Xuki9JBHDXmnL6v
	 Lt0+ZyjTi9hIATnTrMbf4KFNGF1O7ROvi8ZnuZuBerLTEH32OwfoxRZM9jTz58K326bQt
	 q5+k8CQEK8m3BkeFVYrjtlyjTVfVz+Ix+6PnMUjApYHLmQTbXmHy3yimqFhIZ4CRjLGsk
	 UTsj0QPdwSBPWw8f6+i6EcVcn2UC1QTUSqOjSxQwZrpxMQoMVCWJn1Wc6qRhNWb2hCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
	b=W8K1c6AVQ9NTf7uYHGdzhFuex7eDr20fxb7/SygFCmNOIXqNZlWlqoTbnG5O+oQC5tV7
	 l+/ND0pm1Yewu86z1DetktjwgwsdPtxB3z9C6z2R80PfO6TcDOVTM4mfcDOkwUiPRmpig
	 Q46+Yz0HpgBZLqDDr+dm9DzuuzwAmqd2q+paIL8/EoLqqsNCNgiopW25zmhi4ssr379on
	 4b6tSkEo/98u0doFz10utmNWjihkF/jOvvNiY1D8tNWQdoz0Y4ue5MgteKo4qkoPQof+S
	 bSp/dY1FOyqOYBhoqVCbKYWoZ4DRygrqyyG9EXg8UXoL5otxFxLBJGeJYZt4AsunAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W/vXeG/Z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avCwfx1t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B5C606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B5C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W/vXeG/Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avCwfx1t
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUC5Clh2955507
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hkPe2Mi6MZfTGx+vOuVENe
	nu+uV4+LNzgh4wbvxxtm8=; b=W/vXeG/ZsmXkbu7ZDQBpY1buBMeDwxltzvAETo
	DNxNxqjHQh6ZG4bOFGaz4uulA9G+nFEgq5OTGwyyyoMMScam6rWAvpIMn/9e+aTa
	7rGf2tw8W5UCUFA2477bf0xNPlJHa5OBJT/albOkm29Ei06wTJ8f+78V7AVk9QtO
	Oods2G0Uk3VFbxJ7/59EdjXsWnwcwGv7EJjosdf2+FKeLfUfw+Za84tiVJT7vxjk
	DlV45E0b5lptXVY4OZnBjYFpcs9xEJcOQdAyaRk2SpmN5sPkN7GY+EBfbEra5h/n
	iBFlXTilwyxcG4bIhRMTjjg02YFzPO1LXxNjrwBQxWmIEV2w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud832y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:27 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e6e78e025so5084383241.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041946; x=1796646746; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
        b=avCwfx1tKCGt7SeyKA+plZGmrNFdpBiKxPBU+z9zdTGd5k5nSl/LFUq7IpKaZYWSJg
         phHVd+2a3rA8EVk9aY+C4YArRfgRO2X4xcC/7lylbKusewKbI3dhpfLBmhMepMp1LRnf
         DiuKnilI6Twzcp0c5Wee6HDDpEJxKthPCoO6LDowZQsv1TtPrg6Gy9681dsigehHM9Tt
         RBTeRwULbyjek8XkbgUkENM4n7x+j9oKVzxhYEPZjSjEpX3ZxxKQ8OQBzW/3xj2a9RIK
         8blEikkA3CUFp0D3Qk3wVmKoZt5AOmSnTj5ldvWT1rkdI8U8ifPLbfRr5KzVy8xEm2Ok
         w8KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041946; x=1796646746;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
        b=03VgKgTIUz2c68ChVzPO3FxG/h36CD9NSSPeuvl0ugL0vg+rY9OnwPeBCzQjm6UEk0
         5LiRhhG7xroqQUypaA7ZvMYs//PeoSnj7nyYg7Or49MJqZfdElfrS3CPKIaIS50352vX
         5+RRSBR850Iin4eDgjFEgJ7uqaSkszBqN+Jw2qbLDhz0ybLJ97YPiWvx3QUTdC5psFOm
         hykSvLti3LkxwwcZ0evDUbovHwW+2mNVS8is+qnS8W+3Xrd2I8wcowjFiKZGznaNvOtp
         n8PXhHuIU3BgRW5ShLyc6yMi2aryuXzrFQ3rX304Ce7Pq2EuIewAVrBtFhkHXB1GNU0r
         bKhw==
X-Forwarded-Encrypted: i=1; AL+hErHOnydiqk8kDKqSipV+5aC+f8VfvL5jqri26lg7/hBYTt676E9wWsq7+yQIa2qIZKCgLM9SNtM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Uye/p91vR6XTByKKdpuofugRdKSJkoxka/1N4YN6lG0KCa/1+
	Wp/upjeS+PEikMIronDiVcx0juVWs3ifc70zO/jItI/1ewb89Ur/8eVr/m+PsZ+CqKHKk6cXJDG
	ITo9g4Wpq2LzSeDimBApKDyqPPBYxkjfPBdsYNGwI252awMFh9ISIHhDC8Oo=
X-Gm-Gg: AZFdTZdtiY6931HinfGOoLAzhxmB3qsbblFa+PPLaMrE3qecTWlrC/lUXZPGE8DVGsp
	zrWicOA/5851Uhx3TtlHenBvmEG/b8vRRgTBD4Lbxn/vdyZMNYebhqD5vDNWU4P7MZyy+jIkqtj
	IKn2HF0tMnK8r2eK6UnHQumeWt3sd2IUgZ5+kb88S+70l1V7bHsJIOeCU+M7EmWdNFn2CxB471x
	TeskUTb8BsUtGNQsj5IS7tTjDV/Lg1/BzFGb5Y1V/IzvHYk4yI1hzQIfYKp1n7mtSjKvIWoelxJ
	rukL/bDZP6yzrh0LR3ptVQ+aEzaTeNOqLKRKp6MobodLlSAbohTBLtyfdVCAe/O45li67lNk94Z
	35ngEXa4nB6Y9lPMW1brF4af+id2vJoKmd65VpAHI5se7zMjA+1NbUClei976YGGqiahplbggKQ
	L5GDQ6ZnvWFxxWXDtw1qutw8oNnU0OHSy+61RlC+lFhWjiJliZXIIo8oQJ8fbOHbZynxJ8jMyBT
	Rq6ihKsqlwie1HJ9W8G5KW8NcVf
X-Received: by 2002:a05:6122:3c41:b0:5e9:176f:a548 with SMTP id 71dfb90a1353d-5ee8ad10eedmr20689309e0c.0.1796041946393;
        Mon, 30 Nov 2026 04:32:26 -0800 (PST)
X-Received: by 2002:a05:6122:3c41:b0:5e9:176f:a548 with SMTP id 71dfb90a1353d-5ee8ad10eedmr20689247e0c.0.1796041945855;
        Mon, 30 Nov 2026 04:32:25 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH 0/2] i2c: qcom-cci: Two runtime PM fixes
Date: Mon, 30 Nov 2026 13:32:23 +0100
Message-Id: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANdsDWsC/x3LTQqAIBBA4avErBvwJyW6SrQIHWsWmShEIN49a
 fnxeBUKZaYCy1Ah08OF79ghxwHcuceDkH03KKGslFqgc4w5XRj4pYKzm6wKQRsjPfQnZfpDX9a
 ttQ9ceUy3XwAAAA==
X-Change-ID: 20261130-cci-rpm-fixes-8c462ff3551d
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX+9bXrpDR+t1z
 yQ/cylgv4X3yy8OeLseo1szAi9VcyumZC0Jb9F/Ij8/VvxsKfp/X3lZqu9w4b8g71ILHp27ebJo
 PChA7X6M1IeUtYRhxYeJnbJv75P+Z3k=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d6cdb cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=whGlhlPgaIFAImetTSYA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX62Npa6vzYafN
 ZP5q2PXVsukQTksMTauQuOQg71I0yrUrDMgizFv4PJdkCdHpa6tsEUK2QR9VaK6dK1+EzGiu14j
 5iX6k3MUwQSwN2Zi+KhfBHBVbzAipTH6FhUhPs40U2JeYWYGXzsCxiiGv9DhmjFc+ZbYjGou6JO
 rkvElCeTK3om5VrjqohNGkbPMHLdBU5KfSMGUmt5mc1zYhTxYng6PPFnnnxiO+ZmsIM1ECU+TaX
 UsApCcf1PdwSnB1KUtBJ/KAFI1suhGDcpSlph65YCnLWSWN2TpRqvzSpW4IzAMgXac2DMcJcfGU
 PlzAnWsic1XcntlaIgNpWkFxCeP9+K2XDHHOLQNIsJUMqp4X0LGerVpwlmFLsEEvWNlJf8X7MB1
 x+2VjxQQf18Sc6c/b4mx3itneqZUCVG1GIxjALRIvlH6nfWvye22xMKAqjaJFHRSW8EtcBVfYuP
 Il7Ay0R749n+Ek3ScoQ==
X-Proofpoint-GUID: E3xDnRBOfN9-ppay9s_5RFwgXnQQEPw2
X-Proofpoint-ORIG-GUID: E3xDnRBOfN9-ppay9s_5RFwgXnQQEPw2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

Two unrelated runtime PM issues fixes in CCI driver:

The first one makes cci_remove() hold a runtime PM reference across the
master halt sequence. The driver core drops its own reference before
calling remove(), so the halt request was written with the CCI clocks
gated and the completion simply timed out.

The second one drops the now bogus clk disabling on the probe error
path, which since the devm_pm_runtime_set_active_enabled() conversion is
already taken care of by the runtime PM devres cleanup.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path

 drivers/i2c/busses/i2c-qcom-cci.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)
---
base-commit: 52ef84e575b0a2c6a51fd34039518ef0edfe2a54
change-id: 20261130-cci-rpm-fixes-8c462ff3551d

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

