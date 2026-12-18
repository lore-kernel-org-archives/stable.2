Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588674;
	b=Z/UINHCLYLFyFS0E8oWYyQaQVg59NIXI3zudEoD/NDB/bDQD3V/dSe1m7Ajd/6qFGY5F
	 3p3lFZO1JvPhvSZ/mtukURsSN3sULQeURPUzw4v+zB77Yggmc/MtJmmpLytwrv5XFzWDx
	 b7zKjA11W37JSNFnmBACDY5QLx/fx7htfstRELrzVT2dMeN6HeaWRKpJ5U7LJvGwCOt9+
	 6A0nRSETuTRN4Um3hETkby+Wq+a7SmX7c5+B6CZ4m5CAFoYjmT23aX6OHY9Ai9ZsZeiL6
	 p74+7teAqoJs0RUu8vnst+QLOv8wk759Py29A2p3tvP8fxR8BQl0r/8OgIBliPLzWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
	b=eAJfTYyAKNIkNqezb4FfuLirLAZ2jMKVpeZHpd9Vq5GjqBz/0llYMOhNwlJhxUbB612F
	 8I+N2vZwUA/mtAqltDX6Ceotw/09KTXAtCotpP0jZv0p1X1GAhElGqXbduNhPrqQD3+LB
	 ZV1/S7gLyZggWVLePCpH9n8nmU/LGo2dyUZOwOaO6E2ve3fWxYAaXbRYFTLDr8IgkbDRT
	 NpTXoPP4YdDGuSl/Gun2j8emRQI6ol6D6QaXVbakYjwSDNWFj3JfYhbHUYRqEvTnQm28z
	 RnXRBQ3PdaRSzjemdtSeGKGC0aqwOQTBONZz+2SFWAqXZngZkjg1vNDxd045t0QnlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5C0606A6A3
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5C0606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0A0E+PZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjKQFLZy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PseE1844289
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=; b=f0A0E+PZI2FaAO2q
	c8lEaE7ev/HorTRZTjxefm9cWjqEHp1RbA9ry2pfPzeqS6WVYHdXy5gM/bzoNe7W
	aGRtEfk/0oKW5INh/uu/YIB8+4xV5lpQ0P/gjKUd1t0McuXNV+Zit8OCg+QJkTUZ
	110ipKokyWKgjnA6h14wn5pwBRXZJeIU/voBuoNKE0fUf0nFSO9nU9hFfLq8Isjl
	BJ40xOZIJcHR7IW0P+aeBULSkqi5vd142WdOzwK9+1dRfeJDnCIwKr24PrgFLklP
	kEowZ52Fuk0PI3DKHorlIMDzo9xf65InW935lMYAKkvB0uzYXI0s5r6ui0u4Iv6o
	OrTrPw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so380061685a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588671; x=1798193471; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=kjKQFLZy5im5ENcNAtb5jf+tiPSHprzQtoSUc5/yaVqfD2vItZXEXIpr8vhFZMpsOv
         FScf3SouoqZru77i/rdxbcmmnX/Y75EtTR4w3JklDUb0cmF/WUUNbemdnI1eEzM1ju4a
         dcOQi5udvt0iGW6mFUWb4ILE4SjfSlXBXnmxLaHRwy73KaZMKbk5jZWxokBR/6P/CuAx
         +rptU5Jr6eURsMwGEefOaVp1aNzMXi3rOPSlxY4kXrMUbaXADbbbcQwTSpgwKdSkd/aa
         YgxuTV3VHkAMMo0ZLSVAdYhDPeKxWnfI3mN9lbpEdilTJwJdhmnvS6JDAtv5q4+O8dpU
         JgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588671; x=1798193471;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WgXssH4t2QuhSkmDJud1U85hOaOgxvswO9Ce9lE3yW0=;
        b=04c66FXVf1Fxlv8tW2btLbM3LObLpd+ex8NPc9BachJDkQ1toF9cgYI0XK5Pq9CDJm
         IIYHqM7DDcvykk8sJMe2d5q0/0iCDZdDfOAablHjH9Hs+Csr/C4UPNWOEx0GPuaPwia+
         RxH3cGAy9Xl7gHAJYBAvRMUSDacLeqQOsptewSdkDnrTZZBssY7KTRg8A7V5mDNHbSoy
         BDkspbySPAQyTaPEhFDBr/+4pGzRvGNVLydBWTlNFsfQtIQYw7cx4OJYz2s16aichLoI
         XsB9HPFJuabzDbl/ebi/ZpUTPc8BGT2OMJTHuNTWm6tXp/ZdvksPLZif3tMN8+Sftqa3
         GFNg==
X-Forwarded-Encrypted: i=1; AL+hErFU6Egt8Qxttd/5njK57Lt6CZSr7lfFSMSOWHl6mRiG/zCl5dtAXaVDeDvB7Ltx8OOo7m7DMlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uExLMviaUJNk0x343lroBwYz9s+S0aVvdRUZ0dlswW4eMGlHdpF
	tT+Xtl3xDyM0HWxsFad9ycxFW/oRtk3ND1xGSu2c/l1SAmQKiCzA87wtYGSdNLK4y6Mkrr1cXwT
	99kT55/eVi35BiPX5UnA9c9tupnam6sQtrEerX2/sy4dEREEOQhPKXRmc+9c=
X-Gm-Gg: AZFdTZdSPvPoFG6EPcVOT8wyZ78LomZveImfjoJdv5e2YElgyXDvO8oB4SutCUpBF6x
	oh0c/xQNB3tbZzxpckXxTUhjQAnZ4pTwudJS064dXDZUpAjppPN4B+dKmtEo20GQ9l0a/icnkYV
	ba3G6kVM9sxyPVH6daCmrZT518iRzeaAmrw0ndmwhw1mpRFvU1+A2JfBEc80a135r+jT50/fn5w
	R42DAnKCX2QlbpuyxBJfJ/HHocJQo3GZTDMfMLOljPjymNv7djFe88a7M53944lMrP45/KG2DYB
	rduEIcOR5NA0zxOOQFB+AevSv5eLhMDWw2LF1Y+G4I0I609RIZtLBCB9BiQoxgH+qGyBGbhKk+X
	BHANPJYQWPjBbGN23uUJQxn+gCeRNzC8+L6yJdKDpa6jgQGsOWJFNPV7tynx3oq1qqf9rnEtfWJ
	HuU2nj3n/JreVIU8euitLmbQ3M/WiyKej0FwuTnEH1GG0UB3hj86SNGIJ+Uai5XZonp5dXWq/DV
	KWph58Vi+T5C1yCulJFmB1GM+8+GYqRjMPOso0=
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636646185a.59.1797588671118;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id af79cd13be357-94f1326dfebmr636642985a.59.1797588670530;
        Fri, 18 Dec 2026 02:11:10 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:06 +0100
Subject: [PATCH v10 3/9] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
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
Message-Id: <20261218-cci-imp-v10-3-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: f-q_V2IKvRo05P241yBq9Dei06mbDiRh
X-Proofpoint-ORIG-GUID: f-q_V2IKvRo05P241yBq9Dei06mbDiRh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4zBJfiaVaSGl
 d0T78QYlT7+DlPprSLVjdDlPjEyvv5SGPjxfy9DGSTS71qRL5xwmHQQV2lRHtrdZLRSDkhALrr6
 by9gN/pje6LWuofOKBLXAu04vasWFD6dH8Mi3g1uWTGUYqqBhBgdx4pHe/G6xmF60Q9Ij3aHPRP
 Vp+Ut6PNj6tek9Ff9F3EOY+5wfF789VNq3lzWPp3SmKjPXtP0BmRvpQqVpI9OmzSgq05tiEH41N
 2pcGcr4XHvrvmIxM20//QiReZfq7BEJwUJ4u6wPmW1tWmB/N7mpwXKfO4F24v3SrvsB5GIdZuUJ
 smwtggT7vFzvTOHrDYKxO1VjmvLLFQH8RWUVnqVt4sKXj2Dt/vPuVVUTxjaxvxhH/nd6HZ2rMTu
 LZkXBEpiyDadxdn+q+MWaexNxxyo8gUd6K2S34jfTB7ix+mj8tNBHI6ZB3j4NbSaRuWg+vjl12M
 +a+YjyyTcBptr+248UQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9RL5c/b7e3kI
 SgiJ5w9RM/HIphLbtElbzkay1VIMY9RE7bAZsQS88/ZG5snN3aR5H3tHqgTYMVfhM7/lAtP5GMc
 hUYgWSjWx+WigaHoxd0Jy74WUSj2gDI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506bf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. An error unwind that
runs after that point has nothing left to undo and must not disable them
again.

Only call cci_disable_clocks() while runtime PM has not taken over yet.
pm_runtime_enabled() covers both the error paths taken before
devm_pm_runtime_set_active_enabled() has succeeded and a CONFIG_PM=n
build, where devm_pm_runtime_set_active_enabled() is a no-op stub, no
devres cleanup runs and the clocks stay on for the lifetime of the
device.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 8e1b669cae6458f93b8a4512823a6325e3d01c94..ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -809,7 +809,12 @@ static int cci_probe(struct platform_device *pdev)
 	/* Keep the handler off the hardware once the clocks are gone */
 	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
-	cci_disable_clocks(cci);
+	/*
+	 * Once runtime PM is enabled it owns the clocks and its devres cleanup
+	 * suspends the device, which disables them.
+	 */
+	if (!pm_runtime_enabled(dev))
+		cci_disable_clocks(cci);
 
 	return ret;
 }

-- 
2.34.1

