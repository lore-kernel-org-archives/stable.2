Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521406;
	b=fArGJpZhyhYhL+PymJ9e8MaXaNlwm3XUkbO5DOEMwDt2t0R7AfV5m4i2VkoH0Z17dKIN
	 jSivbpLLG6BFkkEnS7E+hMRJ6IxYMjKX9mCYJuwKidzO5ogRJg4dnzhmXeulHcXwsu4vT
	 TUHOcocKbvjSGTh9MaiWKUuEPH47Ge/jRP2FXwusOa2lL2iFX9dr+iEvfahzH9+pOByUc
	 cWAmm+2oA0JVESS1xi9aKPhEmkXuFHiZwRqR8/iTZZZoYcnVsGPmMkOZBOlcUOsbIBioP
	 QF0wXa06St0rt998RYx2VoZ4amnEKYyUN2SAR2P3QDG2/GRxKyUiMG1u2KTUEn/x5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
	b=qp97JBrwXsh+uYD/kM0qV1XaR0DWa0aj5CBpu3MjLQjNkc6XUwWpjxckZnsblt4Yvj9b
	 AavGwT4Zbiih8CxaUx/iUUL6u3wa8tzLv02+73H9kvyse8qZLlZvNXZYsreBM8MtKWekl
	 bAtPcSYbFDGAZqi58CAGcYGKit9nxwBU79kFYunvhLB0vCfO0+21ExXNNeiCCGEr6f9Hf
	 2s9b7vNBw+dc6ASw6QCjIssVBWEJHhE97gdphEbYyM02dV0Chmyg86mme7k7qgWgLK9yx
	 +zoyfEJP7jlVz+FYhKRGHuASONY+9hjW/NDH3oLD/WPD/7jvkLvpZHqq0SM5gAMdF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Q9zqJM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxeysDpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE33606A338
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE33606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Q9zqJM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxeysDpu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFB2JM617355
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=; b=K6Q9zqJM3DoSOO3J
	06UUGbvP7WBwEZFiIoILj2zyG392sutToRI/soCJAZ7US+lMB0wBMpjc69FABUXk
	bz9S7ZGU6o4Nwyz00lixcObEnfb9gOfIXrwIYfDu8MWjUsxUzhvRwohc86v636+e
	MMb7xblc+W5lm/nsmnq8lYhQlxLj8T3Vq08rgqCxjARHngVaz5qK63a8ZrRbjh/4
	gHSMJvTtk2gQrzWTGGlZvxoVs0AP0Gqer2sH8Zte8tmHlSxCBx+zw0P5MWc0Utup
	eH273SKfNGsqkh6AeppMgoTcL7W75m7XXJeOfvj3Qp09TmG5QQ2y5pMVy6XMFnqQ
	iGuKaw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s138j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:04 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc36b97a77so112149137.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521404; x=1798126204; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
        b=bxeysDpuTVzO1d86tEkP1oMYRbasjjRFkACP9U+7cQFlE7zZ1w0+ZWFKbuvogMNpWe
         Xg9WlnrhREBu0ke28DZ5x1TWefARwGmgn4IQzhDhbmeQhcQ8uyBvMu3QoANq0NS81k/5
         d9x8FAg64ZtlU2uYu1bM6rLH/R5rWFC7g/dyky10lXe1v37XuKw6mruqdfSzUY4EgF1V
         m1T66fdEkaOrMpjWhpseWsLjoGTDUib5P3j7YM2/ui07Qg7woxehLGgyYBZHdE1Sz4dm
         1FfFlG74AF8xcxV28ERsZ2dcGBEUftNYejh/BYnIu+Uiuts0JujkUi3o7Zzk5BPAdLJp
         aAmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521404; x=1798126204;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
        b=A2dtUFMhRWTmYUy44Bk6JDY3QmEzq/ktwGv1dq04Xp2Uy9zzQJA7VQrd9dATyjO2sF
         nzS5koL02sYFYXnmHucM/olR7wxRHLTifm9HsHAJESogr8WhMRElIh1+WnxDXMfOPfVZ
         44HMjKlm5NteLGUMbudXa+jL7LAre11HdE+MPrt0uRNot6C+xrXxppUUg/B47ZTD6Dbp
         D+0YKjaPdwr4zYIJA4C8frJz/jGRzXsb02bwzxK0R2eszKbRx5S1V/JadnzwJGKiIYJJ
         8D2cHz19Dpg1rbXOkP1VOdmZZBl82q1tUdsP/shtNSKMqHYi6l1psG/AO+4wIJx+dxd3
         b17w==
X-Forwarded-Encrypted: i=1; AL+hErHJUBQKLSTgOB9QQtF0CzO2/uaBSXVHj29Nlfe4LqUz38JCDXR5DBz/9Hk/X78XG6VA23vxIIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZLqN3XSSUkiw0K7GtFbwkUIZIC8CojMRo5KtSQnrN85JLp0iK
	sd6oZmjPJhX9ucXknW2sDGdt4IUx4wH+VWTTT74VM4W/baUa/hgfyinnwMHGtZI8viMwuplTHKQ
	hPx5mUkAeyyvwanV6zs50Xsc1RkTNMsO3Qfw8yR2AKhksQxe7FxkCCOH4z4E=
X-Gm-Gg: AZFdTZeops/H7yDubbPltO099o8dxAhuei2o1K19wta/X5lsTUeW7x6+9ovwhaQWEw/
	UrmzmTC5203YiUvgRikHLyX7tupFsgZyF0T+k4rm7XmJSqTqL08foO47NkuMh4BupPH8XMNveLP
	PTleQfWq5Rz4xHp8VSg3ITOG4aVBxILTD/yh3MIIqhUeY0xB+fEmCm5s0mH9FcmQ34KlpwFs+lk
	ngjLqaa7G1vvYeCUDQ0nrspz50S4PqdcRHf1YlZWPeGV/QEr1R5q+mduD07OdcaSR5qTjRs1f/o
	MzfBj3+6Z+nomhWM9li/0iqFWEajWLwMkgTayAd7yFeplxHCOEc69J9G8/V0KD2e70cT2GXVoNw
	9QROwwJX6a6HCGDyijCIra9KCWoWS0wc4naZOP3sTkTAAbUr1wT1Bna2/T10qEKKYx1n99HFIPq
	JhmSYT0lFAG1YtCj5UzmN7Sh5T4uKGf04oQhywtZZBzmCl7xkqiRBCOng9NQ2rvYHZSUVPywxm6
	w==
X-Received: by 2002:a05:6102:3907:b0:7bd:732e:c615 with SMTP id ada2fe7eead31-7dd6c1ec00bmr995079137.26.1797521404100;
        Thu, 17 Dec 2026 07:30:04 -0800 (PST)
X-Received: by 2002:a05:6102:3907:b0:7bd:732e:c615 with SMTP id ada2fe7eead31-7dd6c1ec00bmr995035137.26.1797521403570;
        Thu, 17 Dec 2026 07:30:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:29:57 +0100
Subject: [PATCH v2 1/2] misc: fastrpc: don't dereference the user from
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
Message-Id: <20261217-fastrpc-uaf-v2-1-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
In-Reply-To: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3379;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=odwzoqn32yUqALZy+M43QyxnF3MgvWfUflpf3LPRk80=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3vzhj8ts5f9yGa4axUZtsDogq1OBIAciUb
 5uOFmwH8NOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 w7z3D/9+E7AYRknjjPLyhMVkvJ6Uv4Mp/2o50qFdmT6qcUmAIHl8ukkFNlwDkuMh8GEFSXoyu08
 d8amWs4Z1Me0RLZc5SThYvVnssXqg3qesI+1zzJQXX/XhRn6fJtO228BMCsZmYFOCOpu8ZjLt02
 oYOCEPhOhrxRaa9Ey0yeSJwzCaBgqjIlVxGh1PKtIDM8pTsLfqCnTPIHLwSdsYZ/1FaQWFOZl4U
 KUXywVobRezMYqGmo/wmbXo8p9uu5AEX+mc6cDzKfkxZ88J7fKSZjAfHfhxXsyO61rDgHyl6vpQ
 9MwNh2NWaXVDP/eT7ORKOmTBkgC99z1PVfEcyjgpdmQYaIGQVHH/SpBn18Vnb84PL8I+1Hbxzu6
 B3ydo9rtX5neN83vznqVwP4w732SRHr53MuJF6SpA98i/JBVVtquuSkJ/yw9JD0di+KqWXhDX76
 w4EJyF1wr1y2R/yIcMsV7/z0rDU6JVrQ1fiiy/ECTqyNvPphq9eM5Z4q1D5avmo1W1W9hWbEtxc
 LMRMIogPu4A/szIN2Y1O6Qqx4d7AM4QEFtKobpGT+QUo/KXEV/i4iqQHdx7fYXX1Et5kkctSXBb
 yfCf3V5CyN5N5bhL6/drvVIBKLqZBk9wsScOPqgj0I5TICEiozhd+8E5N1Xq42QJywXHwaOtqVf
 V0QrABKp7jnhUqw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: PBGX9W5MAeWPLi2zsGY_BjvWavZLip_V
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23fffd cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=sVJV-TE3xhsmMhPTuKMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: PBGX9W5MAeWPLi2zsGY_BjvWavZLip_V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfXxI9GRCtfKdcy
 iVMVui51Fp72lIXki0wJLuAhd63gVwoWexdr8tUQS/a9v2Wcn6uc/V9Bpbc3p7OyUSvzFsMi0cy
 r8p6/jDpVzI6iD+FhLO/aBqTdvyH82xxedYfAVYgby9q47d79UOS8QW7Qn+exi4iq4Vq5Dn6l1u
 jte1AWNCjTf+63CrRLj9gm/C2kmc7J4U6ZzHZEAhnD/ie7SWst9D8oE1jX1qe+zdNvJIxl/b5jr
 OD/vljM58F8uoMbzwSylZIfub86rRgp5rLapy7BlZy+RE46Qw8g6kYhxIPdvvxacrHGszTOqQvN
 rinfXLhBb9XU2tpWldJDK2a8gmCd741MKFNsegil52QxurmYwN3qxXlh3hUTghsSr5wtJPuygHY
 X4um2WfTR7tJ8FEwReFAvyhm6O2fM+bSEDsRlSRxv0pEWic/GZ/hGrE3Qdi0AC0ImHZnDYpEiZW
 uxLBxQRJD/PA6YSJ/Aw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX41qVVrFHzvyq
 31x1YaDrnPAjOYmHJlYBLYoOyRsG/twu7GadbZjVLIiBU4Zpq7Kh5RzS2+FoMOwjPKhkv++yp70
 tziUF+1d7NsbTGZQZXLQiT5sd+i59Ik=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061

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
 drivers/misc/fastrpc.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa8e18f95c72db4ec6ef8933a23a1..b93d441ff033a3102068490f46d9d08c0fe8a0f4 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -232,6 +232,8 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* Raw DMA API handle, without the SID offset */
+	dma_addr_t dma_handle;
 	dma_addr_t dma_addr;
 	u64 size;
 	/* Lock for dma buf attachments */
@@ -375,14 +377,6 @@ struct fastrpc_user {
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
@@ -486,8 +480,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -511,7 +504,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_handle,
 				       GFP_KERNEL);
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
@@ -519,6 +512,8 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_addr = buf->dma_handle;
+
 	*obuf = buf;
 
 	return 0;
@@ -890,8 +885,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -939,8 +933,7 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle, size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {

-- 
2.47.3

