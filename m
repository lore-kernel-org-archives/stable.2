Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587897;
	b=GxucAkV3PlDRV4g1E3l4WQJfkDHAmbYoe/nR1O3hmP4SHNVyVwJHGiIIbTZyD2zSmb0w
	 GDz9q9ZhNpGbExNCXvEyJNHbNTRsi7Iin8LEmnKGTwmjz0bUGiOpCzckhOzH0Gsb+tjkg
	 Vmx9BuMLCOXZY7qitouNqFQy/8SCYpXij0te6sQz7u9fR9+Tcb/oZhOfze+W1sIWgGBik
	 Hnor2u9w4efGAx8e4DDK5BvyuG4lSNDPCTLCCLe+s+rL99s/j9zogg1gKYKWXNCuZy4Fl
	 Mi03uGvskmgNE1jcbtjKW/OwBXVtxQej/5u6opV9AC+SG3WyHfK/PNkbukBcGvYZ6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=;
	b=G16FbrJUaTqBzbBYVjTcl+vvg4W8KBfw2tzHRj3zIjxsssHRNYtSA+xJl8nvyxP/Jci+
	 UktqVEeIplogU+JhwOXRf+PAm0BhbZUnAXqg64yIyvcGYwXPVNXM1yAOqepwuOLeJqLCD
	 CnZyS3y6xDzR0L1f6e0PaWM/5VVgVbWL/2taq9CW2eqdpVyh9RXslL5+M76KlxzKCkbmF
	 n8dRb7WYyomJTQKYqRIm+R24R9crZebBbZE3dYEaOeW1q8LVtkUkPPfqzd+kz/BkfbGTC
	 S3hLHPW72cn+fEfHehFFBUy5o9G96eINZ1GlzGjJzTJTpX5Ru6N29B+LNWQH+ifw7Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qt74joYH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrStQYzK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC30C606A33E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC30C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qt74joYH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrStQYzK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QM6E482421
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=; b=Qt74joYHuHao2obB
	mAD9iHaJLFcA/EO24dI62wB1OLrKW7Q18AjggpufZygGL83PxMXEx7mzu3dYmLPV
	DRNmS1HurICNdgNmPtKDhzpyvGx5NTWeD8ZQmgPdeLRVSDT/498rlDUTRe8Zof+n
	93VcnHfWsyeK9ax/PJ8notFc7ZgxVghii5P5mrCdPsUHK2dgEReFzuIWx8qcX97J
	6eWMUYq/sLy6Ngmu048qc22ZEsW0QFaCQ+nqYdQ1j8q8o5B7bTQAtc/rr5DhPIZi
	SVvdzxUs8yuZ2TWPbxfcZ7C5C1B6w2RhpEH8lF+iYfUB22Kh/X9WvtI1RyW2+4Ja
	EnLEWg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb355-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:58:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so420723685a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587895; x=1798192695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=;
        b=GrStQYzKrA4+VnYGT4f0EvREx0irehFKaeL8VTWpI5v8YSIJHxjGLbqWisww65CS+n
         3tOu5cwn8qzb8DzMRqHoFM9eU1JkahsdjYIBV1xmZyVL81oOXDP1BQqafi7ohwNWfg/w
         ecfFR5AojYNggcRSQFd6enxReN71ZKfd2LnS59l0Gs90+6+3O1jpX7+RPzaru+JuFM/m
         mNkOKeQxNEVzWe21lLREjyTPJkKST21Z0K2K8z5ZOUZN3ooIgYbGowI7vDjNEgxEN1PO
         kfudHdMNzlHRhevib4OCub+/sjzS3FmwvvSS/6pVCYMC8hUHIotQvJA3MF34COVe7nxE
         hRbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587895; x=1798192695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=;
        b=vtd/7ZCXt8zhkFigeRmgxAKYn6zszemBqPaA9X7+bwR91dGl3x8SkMkKP2g4zqB35s
         DkoEUd0na+e9KcUbX2qBgzOav4N/Tm+TaDvt2u8w1lsTsXGqTJxMbw31UrXlULwdqZb6
         NUgTXxvJjTd4jq7WPYB+J5I5Y6YWAg4Dd3tpZvQ+FDoMdInPAMWMarz8HxGgU/MLSvr8
         eES6cpo7/BJIZoVUaxoPEgY4sugxymImjjeju1LGN/KP1F1DDc921uie7VM5z8hmSedd
         S0j9TaCKKmny1hxP4v0YDJAHc7N7F0/Bge9QvMUFtj9aJY7p7oLv4C9Wx26IAYVE5Bie
         5wvw==
X-Forwarded-Encrypted: i=1; AL+hErEB8mvkTs+8WrXcXcKqtttApR3hBGdlyWq6cZyBjEJCh7N6ugs7AHV7QLLdf41/Z3ikvII7NF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1aChXtdd+l89HuL9FiiTCuuWZ1sdNKFfG4WgVhqbTWf48bWFQ
	/Y6vxEP7EjEeoKdDSrtnfk0cpn/2lWKzoECceyV+Rl2Cx/OClJoW657xrdHiFC+Ip6Dx4/Uj/al
	mfeOxnlgmPaNEEYkFtB/w5T2z72Dg6QmlAwP70YAv8wwUEY9OEK3tnqY70PVnZYGCAtw=
X-Gm-Gg: AZFdTZcSxiVZsi2x9FUgjel0TrRHxx11drjcmBsyS1K1X685T3h4F9gMDERDyw6JkOG
	6bNjSiG8cqFhZaN1VdVoEZaBPhZR35xcrP8oeNybY9x3LqDo0akrKvjm2c3YEe4y7DqSQAHj8dY
	MhiGdqMWdTTt7/7Cp7fZp7Fz7GjnXrze+wNzUDXGEGIKU+pY6lHofYvhr9BKUu/9sBP57Htu60n
	XQAxAJ4N9PcBsBvGuBQcRH1ydy2FqxytQlP1Vhm4TTRvl3c6OEEI3qluMBXFe+x9+Zy1pzuqPTp
	NtN+GyHF+2Mig5sznZbMdj/WlXk94e33fGOHhepEK/HmWGKQHoCSkel2QmhDhvzANEzhADsGTuH
	J1ENueTio8E/LET0Wf84cP/FVzWreYyAxf/ImzTvQuaVa1I6dIh0W9qMoe+OzBBrvRONvEhEkJ1
	TN92f512KlPn/S
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr842493185a.19.1797587894912;
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr842490785a.19.1797587894455;
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:08 +0100
Subject: [PATCH v3 1/2] misc: fastrpc: don't dereference the user from
 dma-buf callbacks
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
Message-Id: <20261218-fastrpc-uaf-v3-1-9715b602b5fd@oss.qualcomm.com>
References: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
In-Reply-To: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3594;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=drpwpcPKYZhLGgo+JblQnswDi9FJotHt4Sla7EzfJHY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOyDbnAnrSHo1xky0F2HPtqbx/D/sU+8RvOD
 U/se1xf6saJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsgAKCRAFnS7L/zaE
 w/vKD/9MvahBfsNGWueUH+gy3i4ZSihbShbG2OEA/gb0w/m6phQuGdisd45BO3ZTEMC0ELD3bT7
 QPJNP8IIpMmzkLz6C3+gYEmQvC973zchmPEwYEApsEiPaqjnqyMPttqZMgN3yIZUtX58yZ2KpEy
 kLHlwrCvQqGN4MHr9n/D/x9OxYYjj5cu8aZV70XNM3trYFEWo50mv+6zlXiUTHG0yGsExDFqxzg
 rzIP/iCgRiM9wAiOWrtnsf8Igi7Ttg/m1egcv7f2C9wZO7k2TFPpvv0jo3UIwx0ODxuNkOueEMf
 9dzhCHEdTamXFU5Y/PJAoE/KckPfZ0wP53RHf0/4Ez6pbw8rV1Zs2vCQsQ7zgZuDJjkzqhTui7C
 uZRtneJaSreSpE3BhxqtYd1/Ish8rSEA82vko4+l9m0Xa09iItpbLyqZHxYrvrs3x4dAUltrmTa
 mX023aD1lDbZERaoHy8K8Go3t4Lr6s1pHAZoC69YcBOoYPKcFbAO5PbEqzs0yG1JIWUXglU/77V
 NhHjRn0MyyRFupRnQn7IdCEPbDDQwsiw3omBeMmj8hpp6s2zryFkGoarthYkCk1s21mTR0MG30Y
 Z/azyBnMNwmi1EzatgO8PrA08q1DlvO0SB3H/cW99LNoZGJa1mHLF0k2ZQwdEOTh26qgC4p9LXp
 X8U9sVcHEfORznQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3KfRAXvfc476
 uIOCN4Rmv8AUGOFBVPJIkxyjzOqmmqit3iQ8QTzuZr4NlKND2qag/HSI1JaJzaWBBTXsn/C27b7
 tzp3dqmynTKT8lX1355hrVONzjraY6vSyz4+QbGWYCIxy5urpxShpnTI+58NlaVmp+/dnRA0H4v
 mrqiqavdSaC1IY4r59zicRnXUtlL101IO6CqPjw8r3BAPkrhdipIIR0JQuQ15Ccs0gcLPC5ndtd
 bZ+8xNFCm3pnjYFaN8GFQ0TJca7tRgtnr638/swtOjta9AEqRV1+iCVmKVDRSN51sEu1NK6tpZw
 pbFOvb8p7aFqUP/B2ptfX2/C5/UNNhJlMsByI1dSmR/TU0GoIcWYZFpDn775pCJGJvHmB2knojt
 Xwx+BxClrj/taF8LTJFgM5eMdWzErYfPmBGqsfyXLW2ZmRv2LZsvbysXi+VaPbimrrFxiDxe434
 QT+hkssN8zOnr8PqALA==
X-Proofpoint-ORIG-GUID: JIPXhkNtf3SaZWYrg4FzjlnAizqMuX06
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2503b7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=sVJV-TE3xhsmMhPTuKMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6kRLt2r8YU20
 lTHwhWnNYxPpCk+DkNbGpONgAqoEleGY2RyyKQ1fA8oQM5UDgcjz7atWUwqdMathCmiWcakAOt1
 Pnq7mw+bROqyPPuAGUoHXeHOSGYS8g0=
X-Proofpoint-GUID: JIPXhkNtf3SaZWYrg4FzjlnAizqMuX06
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Buffers exported with FASTRPC_IOCTL_ALLOC_DMA_BUFF dereference
buf->fl->cctx in attach(), mmap() and release() to strip the SID from
the DSP address, but the dma-buf can outlive the device file and with
it struct fastrpc_user. Releasing the dma-buf after the file is closed
then results in a use-after-free. On Seca this oopses in
fastrpc_release() when a CDSP is stopped with cdsprpcd running.

Keep the raw DMA API handle in struct fastrpc_buf and use it instead.

Cc: stable@vger.kernel.org
Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa8e18f95c72db4ec6ef8933a23a1..8b3529ca7b023bb89069e065b7db45c273fae7cd 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -228,10 +228,11 @@ struct fastrpc_buf_overlap {
 };
 
 struct fastrpc_buf {
-	struct fastrpc_user *fl;
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* Raw DMA API handle, without the SID offset */
+	dma_addr_t dma_handle;
 	dma_addr_t dma_addr;
 	u64 size;
 	/* Lock for dma buf attachments */
@@ -375,14 +376,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -486,8 +479,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -504,14 +496,13 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	INIT_LIST_HEAD(&buf->node);
 	mutex_init(&buf->lock);
 
-	buf->fl = fl;
 	buf->virt = NULL;
 	buf->dma_addr = 0;
 	buf->size = size;
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_handle,
 				       GFP_KERNEL);
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
@@ -519,6 +510,8 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_addr = buf->dma_handle;
+
 	*obuf = buf;
 
 	return 0;
@@ -890,8 +883,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -939,8 +931,7 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle, size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {

-- 
2.47.3

