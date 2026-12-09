Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821479;
	b=pLgWnoldwfkYgZ0Q8wqrs7JRD+2kSix2wcz4zYLresZVbyHo2k66gBUqcluUtwEVCibO
	 Iea8u6wjC4OgzrnAdl69sAfFtE1gyDkLq5nHFv9U5SgstbOWkOVjzoo/rFhFJ9mEPrS62
	 un+3H6nhoyxvjCda5qkyeLOyM4ikix9TMToUMCATjT4MAJwhXB3Mf6lytUBwkiwVxI6NU
	 gQMJxPrv5X02KA6y+ztlCZaz5r4eH6j93HvBPXPEg1n32la20CTwAD8YYs/uRPZ5nOAP9
	 e0fNB+apn4XnyBskmE0blFi1e2xOdtLjNxR9G8mLGb5gvJk1rPwJg4Wl9mtcDYaEE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mDoGiI6449La31Q7U6u3tEHgz8AnGy0kY572GwNA4XU=;
	b=lEKoomjW7a5mRyVZk0AkoVkhSrpemJG88Pud9lWVtAAI0TaKZfBQn5NryE6PiPYn4pPo
	 5kvPJ9E3GTOQIuieWHgBKWsJWPJk+jd56y6AS6JHElTTqlwKhAgMaHzddVCvZYHrVzbDZ
	 sxObfRfZFj6OihPbOMsXWGIfKI0fHhvjbWN8JrrGrbJE2lL+hI0JsHbPEdZiThKTldhRr
	 x9c4IElFmGpSv/HklgnEzHEurnKWNK6SX6ZgPwNWk1kIPVsI22LOQyB8fJVwFerqzA+a9
	 wDvMDX8/FgCKeSUeOLgQxX3CRtXSi2ZMLKZ+D6SYl1Lc+9jZFSDBy8Xs+ExQB1rtsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oxXVAcui;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+A79OJC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF36606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oxXVAcui;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+A79OJC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVd83721481
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 13:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mDoGiI6449La31Q7U6u3tE
	Hgz8AnGy0kY572GwNA4XU=; b=oxXVAcuiadq1k3jzgQYvusK7MdoPkKRu8D24VY
	/ofgkJMjfE4BgDRSlZOCbu5o4dsFdQenwA52gqY2OL1s6hk9s+8Kdcz+j4ndwnYB
	GQnQp3gc3SHMAA/2DdJ0fYctL2mLkqNAF3Iy7d8g476vdZX9+xWFLnEJ9pvy2Zxh
	nfrZNJJ4HouP9hmH8O6UrXl2q1I5um9pIrSACSST/mQSdEm7wh12BqE40XwqJqka
	k6Hi+UM5QmbZOAhuSJ/naUWS0UF79UmK2ci6Gfgf4tZ5ey/Gx6bnRlvkihNnvdmM
	VRNGTrQPnmq0Kp3cMANBgaZYw43I6Fdb6IYdBJgcOsCgfhBg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23fem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:04:37 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso188679241.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821476; x=1797426276; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mDoGiI6449La31Q7U6u3tEHgz8AnGy0kY572GwNA4XU=;
        b=C+A79OJCDECfWtAvaIN3/M4pgbEKk8/CNpdQGZDz1wyYhheSwXf/L9jUGZXSem5Nrj
         gKWAOqok+lWFN3zOoQq+V9zknowMHjzaVjhefpWImk9w+AtET4c/gTfZ52EAj6vqI2u9
         ruLGWcKfFFRbMHL2PZodf3QUmpfdXyUYS8Lyc7RBYDwxED96EQZH1Et2vqwB7u39tRzl
         Mr03Rb5lL8AkZX46PlI98qts7sjfCmRokziiSEyazbl5NhFHALx5DqmW2yBKyLUvmc8Q
         /RDUfYIIIknwMTQfdn71h82vEOQ9zEvAD4lklYlV3h7o8bAbWqoTPlQCEpiHNtzmACrv
         H7rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821476; x=1797426276;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mDoGiI6449La31Q7U6u3tEHgz8AnGy0kY572GwNA4XU=;
        b=oG/ZfOdq9eoG03S5//WprvXbUS2aeRC51eKMaKZiKleU7iZBZT0ig3iI1FtSqPG+R6
         5tVnLLy79pFk64Iu/Z2bDQprY1hzitQNFRxe16Z4NrHqEZ+7V9GCt1ZxSfzNo2/jgey9
         nyu8a+S993cgMRMAubK7xkorV+7jh4FW3+zIBDu07lx+J2AmuF2jEIKVErYwRV8dhBh4
         RMXYxP5SCsB/QctXd0aTaLiY8GGvVbMpPL6V0dlplD55zLJJ8n+Yq3YeecvcMDDscyPi
         e03RtrRTvWSXOWmx4SsCRrcopTHvVs1AlUm/vIPtHu2/bLQavUvRh2FMjjJffArmrArZ
         a10A==
X-Forwarded-Encrypted: i=1; AL+hErE4tabrkwKKTt+uiKSV575IgvYZtyuKL+IcW2xcoESQlSFkclE7IAV/bXFHKVNzkYtY7lVQEoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoQYjDF2yNm9ANGbtXj4Ipc4FYRX47lP45IS88nHhBBL4HVtE5
	dyzsy+bh16BqyA3zrm3ImfVXybUGy6hIgY2GUmeG9xy9/LRQQM1mOi5hvG7eLgpAKG++nrYuNoi
	cmiQ5bCffN568MtN2wBNmyoY3UWFGw7PxonGGTv735Ptl8t2ln1g6jv943bo=
X-Gm-Gg: AZFdTZc81EHLk8RTjl1SmqC8Za79iY4Cyf2gcpq3DvJzD44pl6fObVoyUxCaGpn1jI3
	kolEsmMSjnDNvooJL2Zq47yDKqcywpa7+74KYg34yO0VApp6SRwAod7LisvZaU8QgIQpldn4SnS
	TrSwtvNu330Hv0iCBNhP85tJAqzddJK77RsgRff2B/t/Z3Kpz+7lcTRLq2Lw9OKZKAbZJ7U5gQ0
	80nfXlwDvKsJ1llsdyNa8rfFtOg3/w7QUpfD4q8UGEgoOnKonXMrs39lGD0Df6fLx8hAORu9/mY
	tO1IG6sDkV2nk06SAQUfEX6/1tBZs8eFKt+Sv4wvZwhlG6yulrJBfVlFhh2FeDJleWiT25wMeg3
	XEUxy8TK5zixifF24FHQ+OkT83biB1BE+mgQtyutRwBx7aYGijFagLNucoHVSvd6mKA5q1It1ZX
	eYPIRpo8n1LhvCV3ihHyfbM4YU4i/c6JbcgdqhKwjUfBcv05HPq+kyjtPq2TSxNog=
X-Received: by 2002:a05:6122:310e:b0:5f0:495e:bafb with SMTP id 71dfb90a1353d-5f05327b5c8mr814830e0c.5.1796821476071;
        Wed, 09 Dec 2026 05:04:36 -0800 (PST)
X-Received: by 2002:a05:6122:310e:b0:5f0:495e:bafb with SMTP id 71dfb90a1353d-5f05327b5c8mr814767e0c.5.1796821475455;
        Wed, 09 Dec 2026 05:04:35 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm6309277f8f.52.2026.12.09.05.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:04:34 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:04:33 +0100
Subject: [PATCH] dmaengine: qcom: bam_dma: fix the descriptor FIFO free
 space calculation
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
Message-Id: <20261209-bam-fifo-space-v1-1-e1824b94424c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOBRGWsC/x3MQQqAIBBA0avIrBtQi7CuEi2sxppFKgoRiHdPW
 r7F/wUyJaYMsyiQ6OHMwTeoTsB+WX8S8tEMWupRaTnhZm907ALmaHdC1w9GGjVoYxW0KCZy/P7
 DZa31A6F0z5NgAAAA
X-Change-ID: 20261209-bam-fifo-space-f348081428a1
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <andy.gross@linaro.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3431;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kkOAKYey4xVMGrHL23YY4mP/RPB5CeNlEct+neJexOs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGVHh2bQ+cI0S6cY1IbfPtZI0BFkedyUKroffJ
 o0Z+vR1IdWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlR4QAKCRAFnS7L/zaE
 w5YeD/9XDVRgZDAjb8oihaEbIrTH8+mgcRJ76VLDCWe6hH/EHsiliXXz/lPFuIwGSqbFGRZmpdW
 MZ2PpD3XdwJfoubqTBfrdnjud27NbDVnHE8/aVBX7fb4q+sZRFmVHjQnqgViq43WXrUGnnNJZkq
 Q5M6xlXLqhtfJsX7HMKS7zFj8lJW/OLBYYdVYtVeQswCIto/uUChxxjxc4ZpCVYky2YGoveeSfA
 tKlT+hmdbcQrl+d6Oqbn+K4myKVrHZBrzjCZJ/SgWr1Wn0+o7cpbnuRVwE/BCPaCfhPo7jz3vpw
 4cPc+Q5MYo0PIuN47FGNF2IoWP8UTk9fjyesszJ1liGwN7WW4xSpKIBOPsf8/UYCFRYXjbsNlDG
 zOq+6GUcjXW+4U7zSdeuZLFJEuzGwFlQRAgeWRek6wKCdq+7G4x8ji103OjLlGH2KaBknNlho6O
 N0ImlzX5Go1K9ccMhJ1sjHI/eRRB5hJX7Kw2L+aO1OjN0WIpusU7DuQTAkG5z3/dvI4/3hzqhF1
 R5l6Codr+Wt6G5bmkIIRH43h8NmdxIpYh7824S0y0vlMWVcj5nquOeB7rlUspnLNOhTmzkII9NH
 sm4tnfoZmObbY2mhQQbZ+oJ/wYrF8/3pXgjk2KTd+SJKoNs5v6qWTadFFSqFgOnQCqMfbLB73Xo
 M3fgwc7QAAWQ2yw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: vJCLdGflmwkhVG5b6leDqehHvhf2VAXb
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1951e5 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=UcollGsWbO2Aqz5q22wA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: vJCLdGflmwkhVG5b6leDqehHvhf2VAXb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX9CQO5FMeJnuS
 Zc6z6aLrEZ2mNBr3f2rP2cNFuhHc31jbcBr6+VJ4FKMaKyCnQg59EUCrjGuLJ8CbFAV+hbdNh+W
 pqgz4Kgdi1M3m7VMFUtqE9dhRBAunWc6njcy6VhutXuMu4fFnySFEmsHCfeChkLGVzmG4tFIu/D
 01d1MFUpPakp28Yjsm75q789vw7PJk3Ru7SZPZY7Hv6jQR362feuXkamlMd5LGn7kXPw55vZ1KF
 RuFJsaLE8s5f1Rg76evCz/M/6uniel9vvGC7KHK4K4FMR4l45n+Sz+6D2EagfL0+sDFFoHcPuQA
 UgYWXS+JPcy6sHoT7tAAPSHayg+xGBh/2xBeyli2cuAuI8ez2MPmroD+oKiGZvYxRDiJYwKXjH1
 JJ/l+VNS8rY0fs5DaZhOcAbJ7TUyhWe7ISJ+38RHlI0lBlgr3I5B3m56nSfjM5Imh52YWD1FU4r
 UKziN2QLWKcyyxD39+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX6985FDodF7pk
 NyfNKDyQQQJBp1C6kl6VYBBi11FYAYMAay6o0D+NtDJ2QD+l15AdmltoRUnmL+WJLQiBtujCe0D
 cBL0cVUq6P5eXRPqoqiuUZGNc0kycTk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090048

The descriptor FIFO has MAX_DESCRIPTORS (4095) entries and the head and
tail indices wrap modulo MAX_DESCRIPTORS, but the free space is computed
with CIRC_SPACE() over a ring of MAX_DESCRIPTORS + 1 entries.

Whenever tail >= head this reports one free entry too many. With a full
FIFO the driver queues one more descriptor, the tail catches up with the
head and the hardware sees an empty FIFO, losing all pending descriptors.

The completion count had the same problem and was patched up by commit
f6034225442c ("dmaengine: qcom: bam_dma: Fix completed descriptors count").

Add helpers computing the count and the free space modulo MAX_DESCRIPTORS
and use them everywhere instead of the CIRC_*() macros.

Cc: stable@vger.kernel.org
Fixes: 6b4faeac05bc ("dmaengine: qcom-bam: Process multiple pending descriptors")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..528616689ad47743438b93401c8616387d9cc194 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -23,7 +23,6 @@
  * indication of where the hardware is currently working.
  */
 
-#include <linux/circ_buf.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/device.h>
@@ -371,8 +370,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 #define BAM_DESC_FIFO_SIZE	SZ_32K
 #define MAX_DESCRIPTORS (BAM_DESC_FIFO_SIZE / sizeof(struct bam_desc_hw) - 1)
 #define BAM_FIFO_SIZE	(SZ_32K - 8)
-#define IS_BUSY(chan)	(CIRC_SPACE(bchan->tail, bchan->head,\
-			 MAX_DESCRIPTORS + 1) == 0)
+#define IS_BUSY(chan)	(bam_fifo_space(chan) == 0)
 
 struct bam_chan {
 	struct virt_dma_chan vc;
@@ -407,6 +405,16 @@ static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
 	return container_of(common, struct bam_chan, vc.chan);
 }
 
+static inline u32 bam_fifo_cnt(u32 head, u32 tail)
+{
+	return (tail + MAX_DESCRIPTORS - head) % MAX_DESCRIPTORS;
+}
+
+static inline u32 bam_fifo_space(struct bam_chan *bchan)
+{
+	return MAX_DESCRIPTORS - 1 - bam_fifo_cnt(bchan->head, bchan->tail);
+}
+
 struct bam_device {
 	void __iomem *regs;
 	struct device *dev;
@@ -869,11 +877,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 				       P_SW_OFSTS_MASK;
 		offset /= sizeof(struct bam_desc_hw);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
-
-		if (offset < bchan->head)
-			avail--;
+		/* Number of descriptors processed by the hardware */
+		avail = bam_fifo_cnt(bchan->head, offset);
 
 		list_for_each_entry_safe(async_desc, tmp,
 					 &bchan->desc_list, desc_node) {
@@ -1060,8 +1065,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 			bam_apply_new_config(bchan, async_desc->dir);
 
 		desc = async_desc->curr_desc;
-		avail = CIRC_SPACE(bchan->tail, bchan->head,
-				   MAX_DESCRIPTORS + 1);
+		avail = bam_fifo_space(bchan);
 
 		if (async_desc->num_desc > avail)
 			async_desc->xfer_len = avail;

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-bam-fifo-space-f348081428a1

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

