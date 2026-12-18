Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585307;
	b=yFubdQi1lB1bxiwMKSjpV3+ixWz29oM0K1D8npuuf385bb8V35tLwuDWaXW3yhm3on9c
	 7YDXjMJNb5yQiZP79zmw8Nwv02ZnWQzSZWUo55YtymEMlpDWfjKVqNr3XA0fYjvnmVwaj
	 kcwpJQq5OpKENMpkm6Zhhnr+sFMPplOZqg5FmPZF1dEfCyRFjUsO5WXwNa6J4d2Zx5vdS
	 MhOgk53ehX3Ye16m8JF32IgLY5gA8PKApC8cTfPZm1zCuvIcc9uq2ZCC+yqL3Xo7Wpeej
	 N81pbccV9viw0aEptfUYpuHAtzMdjLXDAKuutKNRMdVP5+5Pk9u4HAYWKnDN7WMrhRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
	b=hneR1ks/yfl0XeAn09iGXjjRprCQ3D8PoFmlTBg7qRAlmd2QFeDPAgqGBPZWQw7jGjTz
	 GA930dTBiVO/7RijF1HAs03UCqb4ipnoL9QBWJadFEJcrz+eltL2AzpFRpxc2e/bI0D8K
	 j/wswqudukeN3xpCvRxPye+MMe83Yvq0TGR4ER8qbLStbLA2ugpoyxDG7XzpSxQAYJPQK
	 8rBW28jp6y3SIph304iW+xM1sH4FEFubQS7AItSAYuPRPBrO6307b9qRW7TVHwOBJ+P3W
	 GEKDBp7IoWTDzFkw8YkWcUDurDkBPxbmhslQbEdnVLjYXYtgKOgiahR7yzVn0OwT8WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3EQHFI4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9fWyphA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA94606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA94606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3EQHFI4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9fWyphA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBCc1837334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=; b=K3EQHFI49jSAvSs+
	tBISTtdHZi/Ndq3jkuavT6ry8Uc/XP0dZ2pZ+YiAT+nmHmDNO1hrfGYwNCPsGq+a
	RbHJHROo02CoLQSofVVnba+DZ/6yeHm5uXXpYrp//fu+Ucmvrz3XG3zlJm5IcAFS
	R794zzhhIztbWakysaEewPRsDn9Xl3by0P3ZFXATyLa9+mwj4MZWt+pz1AJckUHj
	l6rEni7pYTUyEko3nGXmHDzJLxNAsEadq+R+V8vgbaiPE3P9FkQQq9LW7ULHkhWV
	mO0ZHNR11FRvvksJrmyaezq4x5hXCsaTbue2Xr2cGGmrYCepsIlJ1hC4ozXuaQDE
	8jh/5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1u9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so301770985a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585305; x=1798190105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
        b=j9fWyphAyaPdbRbuGzx7n9N55bzrtjhTC5rInuO+hUNKRj9EfOzDMt2uKagq6HwZ25
         NlhEMgH/GzdaNE5fs9EpzYlFJpNcOqevyKeX2/fCSNN63cULGQT5yxqUAypJwbNOYk8w
         558VUefJchTdQmufu2l4vZuVSwuZ5ZydASII09z7iHSE5hkchKaEztv65JkaGKMPeN8m
         lvXjguhTTcoLoH95v6s7TXLqTAA0tltFUi3ESsdnmWQHw9IBofR0lu4OYaDO63lUlSoV
         zI8+ZY7pDPgLISDH60k5TiOh89CEAq9HawdF5IXxt+qylUORzJhYgqmvhcdIzFUlB7A8
         WORw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585305; x=1798190105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
        b=0xuce0kjE8mPaRX9jtCibUJNxgsydoysv01QdI+gPyUg613qKNfNGjUqU8OeWFCqlO
         Iu35TSpwI6Onkim/Aidse6osMn6yOP9cyG+atZhzl0Rm4TKObAho/TSRo/YlpRYUnb4V
         hPmS93YV6i+Y/kr2cx3PDsELMF/CfIFd2oV9GVeUVzer4iK01YLDCwsVmFlkPZVH82X6
         wI9iwGVXqkUkqhEe7UUuoIeWUeuphBEv0TKIdRAv+OvuWxw+VpN1JY2Cd1rPR076OX+u
         rg/Cw6MGV+jlw0rkXSKKxhmsStYXu22bj59rCb4o9UEQpfxIs/WAXTQEwSTg/AIyTUav
         Un4g==
X-Forwarded-Encrypted: i=1; AL+hErFbXupAnTVMkic4JRtWLxB4MpeYUBS365NCzoY4Jk4I+1SI0ZQj9x+8LwG80yetZMD6LNkIgwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2LQcz0ZMWRV+BwVkXiktbUn+by8SyzIR26P+LuRVI1aXs/1v+
	yUDcjW6Yg1TcjxfiqbV8dD/KOs9AW36B24abn7Fl/8HNmnUc76rOgdR72Nv7l4D3/+NWfZbS0cG
	Z5PrJFcDLhqg3YOekh7KxIN9hTe6wdArxXQRDJc4NdYthnRbqBIvxvD6jAuA=
X-Gm-Gg: AZFdTZdI/pMy3Pu614wE0erwfPVNN45YukHB3MdPUT1GFGD7I4U7MHGq5DwcOzv7yFn
	yS+/hzLd5FkUJ7mFguNymWoHKbzcWlu6wg3/5gKK2yE5zJ77xZcp2quC1od3n97AuAGgiI0oZVg
	0Q7iN43ig/0S+6dS5LUJMr6oucc1CGIPt6wn68tRKcZdqaZWOzxHd5Wz63MlTaeNfOciB25oCJy
	6Kd+D2cMlddmM8XXwv9VjtM2u4ZIJ3/eaqvhJZKFYiUJfCfPkh1v/RNXMAoaUvMWIMfi+HQ0XPR
	EJJ+L9kSRS1e+VtKMfVfPH3JwVpoFqczpI35anMgvBoPp/GcESV12UXKZfnxjLo4+NzJMOdWwXr
	eY4/gdBgAim/WRZK89Pbsuqw2cxKODdlKveF1QuHR0UQ8KtIG9lGwLGBECeYmYMX1PGfswA8a3v
	ELe7DQndG1/ps473r5olc6c0JeZaYjxQxXovMG+YmVwNHe5Mv7hdg=
X-Received: by 2002:a05:620a:1a07:b0:949:49f0:3adb with SMTP id af79cd13be357-94f0f2333f3mr912670785a.3.1797585305164;
        Fri, 18 Dec 2026 01:15:05 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:949:49f0:3adb with SMTP id af79cd13be357-94f0f2333f3mr912666085a.3.1797585304666;
        Fri, 18 Dec 2026 01:15:04 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:15:04 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:39 +0800
Subject: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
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
Message-Id: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=1701;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=dm9AyCr7yezrpD6ATJwOMn3NVFjwinm5vAcy2RVOyio=;
 b=dS5Mrtp6fL9RQLrygwjOWowbq1J6Ensei1z8C0oojsNRF/z68Y3wq2cOpEn4vUNvEgwLWWeoL
 l5ZtIRr92TCCULDwK4HKJaFMmFowaM7dajldueE1Bx+Fk8jqqDEG9m0
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24f99a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J07SpyfNFAF8WK74auUA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX7GBxeFRquoWJ
 cibTAmVLuJpHRvCULU3yUGAZZVT14CGjAWTxbiCeXjHI1T897qXgNflu+Lcp9ovX9Wl9rG+A59F
 r3kZMtmhF2x5Fp714Lus5iPQJAJ9W77lHCPKE1DZ8kcmmEcpDv3nGD/4sNRMbfinb0ONTLDOJPj
 9djuPJEdbqTkJXFbkoCihSr+VvBCTQvZFcYEzOuhK4+/P6wLcSk4BJzcatfBYd5vsLKyccmWpfX
 7mmMwXJZLQvCENGxyU9E1UT/d845fwFBw3hxc9nCWg6GQEOV3Y16cMUZ6qlpJJUwD6UtdMhPd9y
 I6TL0P2eKQbRacbH7lCtx/d9D4tkPsTpVWBRPS3vywd8JT8uyuq1TMKU1d+NVqjKzDjABnl3qtY
 PWjn82L4hq8XygW0j9bLikzCAkNkERgMxXNs3njMr3pgGDUXK3DqGs9DJpu2gQ/HUiRTkjZu9g6
 NSjDC1i7rBahddcDHMw==
X-Proofpoint-ORIG-GUID: lAWOLpCDd3yxel2rxBvls6BIuIvfb4yN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX4LsnJqts6/a3
 ZONqGIV+cty8nGet5BisO37xyJ4oJ7jCl2oN/TrxNKGabjCGQLWGa7izLdZkQ89Y4CODnKGsgY1
 AIORM+vY/5Ss8IaelwEKHB8EpgrrsiU=
X-Proofpoint-GUID: lAWOLpCDd3yxel2rxBvls6BIuIvfb4yN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
wm_output_map[wm] into "line" before taking vfe->output_lock, while
vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
index vfe->line[-1].

Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version Titan 170")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 9606236046629c2210740d829bbf5f55cbc09f1a..11a1a18dfba1c156ba0dc80f002729cfaf6339ab 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -467,7 +467,7 @@ static void vfe_isr_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
  */
 static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 {
-	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
+	struct vfe_line *line;
 	struct camss_buffer *ready_buf;
 	struct vfe_output *output;
 	unsigned long flags;
@@ -481,7 +481,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 				    "Received wm done for unmapped index\n");
 		goto out_unlock;
 	}
-	output = &vfe->line[vfe->wm_output_map[wm]].output;
+	line = &vfe->line[vfe->wm_output_map[wm]];
+	output = &line->output;
 
 	ready_buf = output->buf[0];
 	if (!ready_buf) {

-- 
2.34.1

