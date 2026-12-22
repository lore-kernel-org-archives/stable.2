Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922483;
	b=nwzYPSyfNsow7KHBqSAuZOljBOnyXLsOpmMJj90PUTYh4DoNSfGYm1CEUUxv2e2BDczW
	 yW9Gbdy5ABfGkYRZVvgOHx8M9VGpnyIhQ8BXQUE7TK8ODPTyeob5Lpd2rqhR8fzEpUMYB
	 WKkymiCyFRHcytNUu0EFgWMzZFO619ZVs/2dbtdAwo4K3UtMcpQ6vdbdt6Z9VT6Wsgwn/
	 InDxXgCjwnjiRSrNyYvAIi+e/ixmTCvR3BwFaTnjaQ5Msfdl7EQRWkw+TG8aJlfYu8RnT
	 bNjj2SW4H5FOdDwiFKedW6kkuIkwi23PMBAIRWyBB2udq2qk0DMqc6rwN04hbTcuMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=;
	b=kav3+Zuqz9Tzad0SUO7jxMGs4ZIhORbBbHe5vnYaTwH5uLvU9Gy6ayL9edpUvqPxyVcP
	 mz50fGYSedTwFaP9M+W9KIsQwJF/3/7w8sJtJpXwYVYaP6LZFdNBE3ktaY7XMomhAYa/I
	 VWFo3BDIu73e+M6XFUtJvpHNMzWe/QLxdmY4hUsskyjXe4hzNbodc8j0DSmijhLX49ITS
	 HP55XcUBAh24uBO4XCFMsIVP/WALYtntet3PnbphaW2wdtrZR9dKYXJTH/Bfxx3U0zj4c
	 OHndFVPqLZwLm6sa6+8p46CM4EeDV0W9H8HHqUXea6kJ2s6CQAjstjsLM/0J+X0Ad7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwKXRYNX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PhVnFjlt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BEF606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwKXRYNX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PhVnFjlt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V2aZ1145568
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=; b=OwKXRYNXo+LLc9k3
	0QBrhokxYV/nBOQvh0g+Xfk/QoaNPPQYUMinvzSp3ypNvXMtZpq//faneKzNC26H
	0EutoqyIsa3bo5+RdYPVzbMo96gHuXB3Db4kVmpZtDSnXK04daw50hPFtICyaMP5
	7/O60RNd6y2teMhdCe3zXyTnVkBN6HHN8TIEcKaL4+rPNGOxj242WCApzoJyD61j
	21ZBHcoZN2nVLniw5iunw24r8KUSpIUveRySPfVfJDLTC7vdLJYYHx0sGUr6kTwD
	Qg0BHewQbLq0oLyNdxW3GSYgzVboZXti7enVDDh93jIqWxxWrltlM49MGlPW7zpI
	CRL18g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhjxd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so435558a91.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922481; x=1798527281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=;
        b=PhVnFjltrwtGkyQ8w492K3VMkzbnOH7L73UtGLsUvlW6ItmrWRkK8s9NZ4rnTkSDAZ
         is6e3R0QiILoA7+D5hfH/0//ujofQUYDL1wloDscYCQgsrsg9/0OFf0ShUv+kkxwuixz
         Nt+P5A5yNCLY6swxecJnptVgZauLnWS9rNl9gD1PpIBykS5jlLM51BpucFn6PfYFcj2z
         8wMYJLnZMGF+Fbj1p2aeWGYOFlng0Mh8nXFcU9RAbP09gHTG96aj7NueK889zON79wTs
         7PNCAzcyq4zUlv+xqBXvyBnaO5dcQX5KFZO0NTYgQrIOjCDEmZoeLQ2uxgSyaNRxg+XZ
         q4ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922481; x=1798527281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=;
        b=1JrcfRxar8ioEwtbmB6EQf6VkLi6SOEwyjxYWJqkRo2EfstTw+sAF3vn2yjPOoDyJX
         L3sDNaG0NsU57m4d0EeSK+tLTdPHLea74iG/+oXzIpJSAPHukUcqIJA5nu25VjEwvqkA
         XDgxJe1ow5Wr2VcSvD+Y4EOfRkOjgKz+E3b1wkI/5tKQuOlFQvO7lVDiAYMJZCNnWcUY
         K3kJjqEagK+YeVXljqe241/PXQ0gd/6LTfunozVcDJeB0t+cu47FfDtDnBHH6bifwIsj
         l0iLLTh081BCPlikuDBVbCXDDtwUC5+vD45P3DdT7Wcj9RHsLANBaey/Sb1O6U0UfyQG
         KljQ==
X-Forwarded-Encrypted: i=1; AL+hErGcxjENpb0U9SaHethn5AcpT7fQZ2XPmWAVdoXT2WKQXAVnKTK1sw81+m0b9an4FuzqUCQKQ7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0TH4sENYDlohUF7Y4QTAVXnNQZXTLZjZasTzwvIsXUEEQqsh+
	3RYWNtwD5++ZNitYhViGIqDQD1+ymKgXsUN/c15r0bcppgZEEtHz5BDLxuLl8k9gA7rUasz3Yo4
	eKh3YBxBClk8TWpeW6Ub7tA2kFRF8i6BNYj54qkpgoM1UPCIkj/D6Z9IW1s0=
X-Gm-Gg: AZFdTZcj2bvEtT2OvVRoBd89hEV/82ytz5fF+r5yufFI5jE1BBtR+HTsu02DzIub7SK
	6AQQSd/kZe+8NuHTm8omjE1nKrG8UVR2ibT9gNra+DFUhaGECPmckJRdZfvEdg8ax85IvwALpcK
	0RCBWzeefS+CC2M0Dv7PdjD5+WgOo00/hAQLkRp+gMUwoUV1XutbobDnK1GdEoKsQX7iSl8g4q4
	+e/tlb9KKsUSQ/AR1r619KNuzoi9q/8WbRXAIlSiuDIxFLhqViymRhoV61az7GEQw2g4fkVe2T/
	rM41PNJyvWDw32WhH21LlpMnzCW2OE44Z+K0wXKKDUw9+BJNGhY3DyeF41tiahMsliwbNo6ue5Z
	XrzSLrTD9cfwpzrBY0mV7mxFKrRonHs5Plkt/IhzE1zcq35x8BBugeFS7zDXiOj3bXR6woCb0Uf
	3PyQ/tU2xFgIkz7B4=
X-Received: by 2002:a17:903:2284:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f772373a6cmr8975535ad.55.1797922481224;
        Mon, 21 Dec 2026 22:54:41 -0800 (PST)
X-Received: by 2002:a17:903:2284:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f772373a6cmr8975335ad.55.1797922480744;
        Mon, 21 Dec 2026 22:54:40 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:40 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:19 +0530
Subject: [PATCH v2 1/5] media: iris: Tear the core down when the firmware
 does not become ready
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-1-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1538;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=rntz9XPxOEhnvJzo6tkTWSCNOj5fMwY34CNBW6TbQpw=;
 b=8kUOBTQll7QdHt+x5kdvUekM1nqKMVpgvc/bZ6GlvSwWO9rK5oTk+GMvGt/AFMCz5EUhITg7i
 lBf9A3c3zaDD9go/5fMAjd3UcfmOoJTrtbZKhOPQoVDkjhtnckFhSL/
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: vRAn69uwptsz80EBpagTojHChrGH6bjO
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1eb1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hDhgF2QBNJwIqAGDDbcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2JLPwz/k667q
 2tP+uVTzH9o9SPO57dVMcUhOyeG+ZhY5XYFaOqZefyhEGYK5fKOMreqMIM49giTVgb5zxCGM1z4
 fR76ugRfMpfXraZn/VZjYrmJcI0rJhU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4Xv7o6Cpbpnx
 RYOJDxIYHxYDFNOIBS5ASIaaqhVsdcjEXXB5NPbyXgfdhW+rbFD61Gzbgd871UsAYo40Wd+jSuN
 ttmzDtQf5OFK2j8DSUa9xif8Csu3Nae7/3ZsYg8cvmB8tCTJWQHXociZfevzjbpthbli1jsUScC
 PflnvQ9E1zBIh+ghWw7lqivE6jIhsZTDBFn1uwLdffV2CbxVjzDfyFv+sRS0IB3MEjuCdpUFnT+
 8Dww85YO73FjtRfbNNxFMgkDCdomPQjYZ893r7zjC5akdPUGnl02PNkDLWIv1zLj/6QdCQVMbd+
 BFzkJijf6Hny1uVAwddVtkAcoE9UYZPoTyrwwHr+LrBBGsimjGFEmDIY+P3t4LZLOjrDoevGGkm
 OEukWs5hbOXsfqqCgt75LVOStyZaXTLM0qFU4K74ij8L15gIUgcseAp4P1dvIzZDKnRAPjkCjKg
 3tLulybpbZJUMQIcA5g==
X-Proofpoint-GUID: vRAn69uwptsz80EBpagTojHChrGH6bjO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

If the firmware does not report ready in time, core init returns an
error but leaves the core powered, with the firmware loaded and the
queues allocated, and the state set to error. The next open only resets
the state, and the one after that repeats the whole initialisation on
top of the old one. The queue DMA buffers are leaked, clocks and power
domains are enabled twice, and the firmware is loaded again while it is
still running.

Deinitialise the core when the wait fails. This powers off the VPU,
unloads the firmware and frees the queues, so that the next open starts
from a clean state.

Cc: stable@vger.kernel.org
Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff0..e9b2c11f255ff 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
 
 	mutex_unlock(&core->lock);
 
-	return iris_wait_for_system_response(core);
+	ret = iris_wait_for_system_response(core);
+	if (ret)
+		iris_core_deinit(core);
+
+	return ret;
 
 error_unload_fw:
 	iris_fw_unload(core);

-- 
2.34.1

