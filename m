Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025853;
	b=GjPd0aTG19hRm2Hcx2BhuHf6ldSMYc+dIyNB1a5dpyR9lQ6hA1W+qnWZC+UUEgdXNLNd
	 q9Vg+7XuXnmchMvBmUCY2Q+9F5rPEraUrECZzzT3LmV7MX+wXFD6Lq8cJ+7MLYzAntiZv
	 pT2dcamsVIxEkAD8WetXeoarjFEPUjdUu5HhIkGyZsKpNoY+TIW3BK7S1OuM2Pwvv9wd3
	 26rtmvoeTKIFXlQvTQRKs38fUEjikfwdrqrLVmpxZaI4VLPkmRRK4+N4j7xfpi/KBUZOm
	 jn+b0dDiGTQYBMzxgX2+LQXsP7Z5pmSiH88336eFUyO+L3Gee29DJGfd5lK/TMN1lfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=;
	b=qKBEMmsCfmxTiZNO7c9xMelsOs2bZkzkFdp0CqRMM02VGsONlB7g+SICvOVJEdyZJPXe
	 ghQ+XR4jhCnjSlYcYaredN/bhdQSuixXzVLKFbccDlFiTOhk+6NdGhY89BhrSl75aSiKA
	 PNvCrmBw3Pd4pG4d5kIoCGewLEEdhIMmB+sjt7rsYux83+ZITRINnVB4zXdv3Zsv9kPPR
	 MNg1YgdtaGltHEnTP5ri8mpk4U+HdEZjxfDJtrdaNWOnSBP+QrhBHfeY96nlDYBT5eDw8
	 jJg7byXdBI0BlMkjIvU87vsxBktiF0vZcnu8+Zu2NgvMWuQAWRn1HZoXE+COcje7fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=REx1Am0k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gc7NBYra;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91824606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91824606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=REx1Am0k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gc7NBYra
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GOn12449070
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=; b=REx1Am0ks2xVB2+H
	lsQDurnWw3iIOfWxZKz7WWQMJbvzpGbx8Rk3wz9b/jVGLoYob4VMcU3MgxgcDcWo
	unubkfAiwy1w5V7b3N7u5fgt4NYssv0HlVQBjSbUM4FKIkcFjcZx6kiszJGhu2qS
	kNEXH5h51hTy4J8eyMNFKYW0koOFzbyQeFJkrGoNGF+Fhz+OF4Osf3ji1DeCS4p/
	BlDIwTXgfae/fUY3A5lXG3kSS2LGJN4Zez50UUf6HIugGQkmfiBaLKI3RdEOUnLz
	cefGSa2KS4EDvnwzSvp6oJcNZ5RgTZ8OkdOlSv9b98RAaxDSFPgBPAwl+IkwY9+f
	TlkX8w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgk28-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:11 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99c3ff9015aso143417241.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025850; x=1796630650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=;
        b=Gc7NBYrae9G7dDWmFNmq5zXsCo2j1yOTDf3ky4yUUTEobfumxbWBEMbpdWDUFXXxyt
         lRcGD4DfChZSWuA6v7q+EEvztNF/aNCy8Ry8roQHDxRBhC9GLjP9s8qKy5GgF6tF32eW
         k8KpddYskoU2u80xLPMmc2v9N8/0sKceR3e6QMqVRKocH9k5zP6GjwkWfPPgsSas7/Yq
         M06txWPOfItCorXsqWCc0DYh4bz1kumaXI02ZlUcUyy+VSjvsFyTXvzIPDr+mTyIStdI
         XDG9zp0t/aFWxOYObBhO2KMtL9yqoIcXHdWIhc+lpTB1GR44Bb9WGnA9OIMJ9i8IX2X4
         XNvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025850; x=1796630650;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=;
        b=gI936u51XtIOpgeCXk4H4TqWPuroBO5EJZ9OVjN53jAlgnQ/009XJ7dROSEr7gHWaL
         LOyC/OU1h1qs5FHED3n878bmt/m4CDcOOXmdabwFVeBXmCFFTV5D2PzY4L6CV6zrI6IT
         7rD+ZWZbH2mV3wf/YE0XWqlBBVYomNDrg8nC4EKGILUlts2s+geQvyev5YurelZrMG3q
         VDkSzO7KQC/k3QkDQaHTWuJaePY5OEAxxlcOnvtbCrwBwAeLdSiHAhxbLYaCTqclho2v
         PU5MXVVHfn198N3Ob31+INULurS14R8v4Yx7zBBXWy0GZM+ocTue6rU85bOofHjmTz5+
         9fmg==
X-Forwarded-Encrypted: i=1; AL+hErEym5C7u7HcQvuSWvOLhwNRAmLo4PUicL0Sp95oWigMut4SMBUTfWWHaIzbAyLp1l6lETgeYPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z86thVZoY0Wo5mLYkgValnTraAgTNTKvn0N2XHyEWyd+6r6rRAk
	x/xoBA6xM9hvaToTQuwETzCim7p83JyTKvnNSpyd7kx4O8hzbEEa/w3tdNys4u1oQdod5mSDudA
	9SdrTfbtWidYKWOBsWspS4AhM8lY4RjaQm20Hc31UJ1AgCOjR1xnAX9HRN9E=
X-Gm-Gg: AZFdTZeM2luqVCJDijMafeWoSCA/m95G1SpVUMnvC2R7nWc6yMu6rximSm61kDX+oAr
	9vigNhjrNajU6ZcCFpFgX0qb7mOJ/Riydj/0AOjV6thz5WrgLOTUF420rqDrnwkhHaRzySMoHlo
	mRwIkci7LwOr63RKT9zKRByp+h+Loa7dNb4Ew8KJG8lk+3296Y75YoTvXA7fIy9jWznQMX7pg4c
	Bzf+wdThdfqmCwu6je2HTH9xNaVdKteou6Tcw1nFpOod+Robem0QZqee813To4qoZhdka594M7w
	/Wn6Jvme5q3NFPSOvE/N/l6CfgcwsPwbRl/dYIO3CQ19bORHbUIujG2ib+jWfKy4E5uepHEWnHm
	LevX1DTB80dS5x2nDfoGuki9q6yc0SLh1pJ59oSqJ0k75LaowQ4D7ZetvhDhuTrGa+kyNPco=
X-Received: by 2002:a05:6122:8b13:b0:5ef:e8cd:125e with SMTP id 71dfb90a1353d-5efe8cd1342mr2007477e0c.4.1796025849973;
        Mon, 30 Nov 2026 00:04:09 -0800 (PST)
X-Received: by 2002:a05:6122:8b13:b0:5ef:e8cd:125e with SMTP id 71dfb90a1353d-5efe8cd1342mr2007420e0c.4.1796025849496;
        Mon, 30 Nov 2026 00:04:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1119971466b.10.2026.11.30.00.04.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:04:08 -0800 (PST)
Message-ID: <137f4e88-cff5-4b78-bb0b-6bf54bc25b08@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:04:03 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
        quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jTgHSdJBu4eOEaRbIM1fSHDnAlzqbllS
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d2dfb cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=P67A89TnnuBqDK853loA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX2+/rR3evihdp
 cUyuRh2zui/VE01e18dTJNVjX13RBM0MIvtjlF+nVMWO96HD1TXS+ySDWfxhVHRYfasw8BbO60o
 6+/dUQ+RXyg7g0jC9TtRtNyKOPmyVcQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfXwfAeZsJ56zKk
 Vn2ISAtYp3iTQ3xpslmonkYm3lyk8ueZBTvwhcgXWm8zl8p3RCTGswIs9MRoXW2BFg7C5oFW+Ty
 aWd+WesZSMva2midnI7Q0qYHnFz9vtsX9OfUMeBnpAr8r5k/1kSU2XXbVhsa/IJge/dnFoyRqmE
 gfVmioTrY6TI8c1vNfYKGaDA2ir3osq1kssB2pwjKidEMLeMwunCkPxK458Ox1cdWMb3k3rdInn
 N0qozYnoIUuNv6fkjKmOOoU4fvqR0vLzx9y+z69OfX8waM91gNSBiEh5EeknMJIULYWbL00yTHU
 ArVxGnaAklGf610kOTeJXttJyrm3JInTbeXEDfsWwY3wnGV5qMp2GwAKO4YEdhRX2TtphmoFCUr
 6X2uKueH+pnHwUaAW+DAY/Pl1CKTL84B2feyc4Dm2Ef0bCUAu0tgnW9mVrkxrr+RFHAdeituMgc
 6LtbeJzNpd82L+NNNQQ==
X-Proofpoint-GUID: jTgHSdJBu4eOEaRbIM1fSHDnAlzqbllS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
> it vmapped, but a6xx_destroy() only unpins its iova before dropping the
> last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
> after the firmware is copied in, it is freed still vmapped:
> 
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
> 
> Release it with msm_gem_kernel_put(), the counterpart of
> msm_gem_kernel_new().
> 
> Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
