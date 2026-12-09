Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821678;
	b=WWLvTyLG82U3juuy0zrUcH20AfphX62RHi8idDpJXGyURJY21xwojo6+L5zV4/r3nx65
	 eXXYGdKzNrcNvsnCRJdVXVlmNHwvU/V7FOgpUlm4Vg71uTC+V18lGGjCHhsP11p9kvf1g
	 eSxpttFMkHbNn+eaGU15JLDNArVky+FIm1KMqdF10KnFvtlm/848bRBBGqjQIqY7NIESc
	 sz3+VE0divoKE64VtTXA8pAZU/1KNG100rKsacWGgvRE63FuWVE6C7yQmqhoPCDVrZ985
	 4/6ouJXzBkHrz7FUqDYkiQl/eTGpiFcu96MkybivHovcjAmNTqp6mp/lFqXzLMCNSkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
	b=tQcUNJ9VehCf5Wwr4pcsyNoXc9fuBgvfxmoqyuMzFbMp5GioDHx1He/h8lYe0rKeFXI7
	 gT2305aLaCIBfPW3NTVIwmy2qvEHsq6eBpN/yqpb22N2Mg7FbXtT2Eim8bDdoSe+6h+96
	 OQvGt+mvLAbAeUaselPmnRtISH2yMtwA1fMKdpxlkaOdGatN2RQ1QNHqC+ggMPb2QTP64
	 deoWRubM9YmFVRfYv6sHwI3gp7PR+AGc3t7xhMpxgpEyRpzBR7Qsyq/NZ8tmEolLKQfjb
	 df+tJPNvhYOgMRyQoTafQRo1FyC9t+zeGfC0W11LPMuin4QgWwOiAV3ry+W+0+DmTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oshJCfN6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzsLj2dE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C46606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oshJCfN6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzsLj2dE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMAP1498664
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 13:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQ
	PI/YwKzQ=; b=oshJCfN6TFqW1IFFuw1ECo3NIFI5aAEFTOfgpaiGJvCt3AigXlT
	zWpBkg1pj125bPIC/VQtME6ofgOTNIvWByrqYlpu/eZXF+wmre3TTiHh5l2Trytg
	kjhmm3wYYB/1QQV8+OF8iz5Tgl08Ihjm51/MsetN24KEGnP3oHIeopTkvFYfmDFS
	ZHp3Tk1E0Vg440gqDxpf1a9KSpOF2vcZalBCEpf0yw24UfsLslHOocXx9h1limtu
	d2nPFzlM6KK5flvZDUYJ+Hr/AEqScRW0xZOqLlAlE/M+pYM91BX2SYOih0ZqtmYy
	lBds24x1ipvwoiFlE7CANjmiA8HOlGiis4w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1bph0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:07:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so1786607eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821675; x=1797426475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
        b=SzsLj2dEFJE0Qbu48m66VxI2Pxbh/GNL2ZKVRM8Nwsjbd6doL3Jd7YddSphga9oX5i
         9id+wkrSt5n+/wcKq1vy+3DauDVRcb6/U4chHp5pS6/pCkHtbZ0wqtYZz6Fs3XSwanPc
         3QcqA7UPFu88WqJPEP7BsXCWjCIe6ABkYXD00eguOwu59y+GBEHvf0yti+pqx71e5eYF
         AL7AfMEXc1iFtUVaMutRgpgFE6b8CKCIZcuPJtZEAiVVFl2hFCCOXC58PrmxRbYOFF+B
         7BYT72g6ATDReX/dou9rN+wOufm4kYUImhx1CuBHJBj5PcNmswZ/dL7dsmXPQVu+B4Mb
         izHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821675; x=1797426475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
        b=F2gTrSkx+B41lAjupfZyMGSrC6EmMYgtqJ6mllJo81vfb88RgSZ8Jp/TRACL5D3BxX
         pmoF3TPWgetnnqaRDslazPpnwPnLSz/Rl3XYIyZAxSkKUqJ5/Vn64xk4bKdsLOI05wF2
         rL/0CiDMKX4heexqF/XR1DpKqMoQX54JU3PbNviwDE8a0QTopYGHoQ/6oioxDyTd/YdA
         m773Ei5GPlDW+BLzVtH8k+bRt3gt7Q5yUJHmDDQzlEmK8fuyUt9UIhOjbKKIlY4RQB06
         wzMIUsSlPiUvxYdoL2DOFxrkYEvIoRtZOpjYtgk9TCXapVpaF+nhC1/Zzvy+QW3NrS/G
         h4vQ==
X-Forwarded-Encrypted: i=1; AL+hErETFc2n3WnT2veYf+eGA4IYNdqelo/nWW6HnuWSm5BRf9UCo8RvqYFvp0He1PPU6h22MnjISAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgxM9Hvm5pZxB0UXnmVUNz15gauzBycFJ2HIgZVR6MDKGbPdIL
	IUOP140UwYXaU1mA7mvppuG/zw/3+2WXkMjTj3feqz9VoJ7RqarnVN96Hd6lqPr50fIp+ASwt/1
	jd+JHa9Mn9VquYlnpLcILolinJQh6U36PAm56N+1puxqglC+f2vBp9l7f39M=
X-Gm-Gg: AZFdTZex9GSg3aCXf7brI8oILGS0gb/Oqa7pM3vCrMqg9AmrsLs/6MNz+0wvFrHzSjD
	Pb0MfxVgR1AGGR8JdOxTmq3D0uFwWlZVj6L++fl2EtS8TZrBQ4GisMt9RJT5QG+kUG7a5GqTc9o
	I2SvuKAesMHeLH+45eTba0z50ZelIoDPkkEkNB06mupKSpM2YbPjNPvw9pO2pxzRcvU6tbBcE0I
	zI5vV1x3UZT6yQw4E6RXXfyuOOg69S2I1XrgxFxlESap2AqygtM+W94fLwdcZUMqZnE/TYTYBm5
	o9xcByOnK1DDnsLeAivexAjZoj4QZ/19V4sfPH/EDUXfNRo6mms7qr6sbyLEMZ1SoZs983942rn
	+KLrpkkIeI1nYg/tKhmAAd4Q4RnXsgmRF0I2LdX0FYtnCUIQcQSDGDC/I3KOUV4BluNTs
X-Received: by 2002:a05:7301:da18:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389bc3312bemr2541069eec.3.1796821675259;
        Wed, 09 Dec 2026 05:07:55 -0800 (PST)
X-Received: by 2002:a05:7301:da18:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389bc3312bemr2541048eec.3.1796821674766;
        Wed, 09 Dec 2026 05:07:54 -0800 (PST)
Received: from debian ([59.92.237.189])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm10864365eec.27.2026.12.09.05.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:54 -0800 (PST)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: mani@kernel.org, Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Igor Velkov <iav@iav.lv>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH] PCI: dwc: Skip suspend if the 'pci->suspended' flag is set
Date: Wed,  9 Dec 2026 18:37:43 +0530
Message-ID: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: 3yXKFWMN61fOSZwPGR0UyIpdd915NaGP
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1952ac cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=i/+l64CVdkz6ZpvmSO7jcQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=CuNw874JguB9DiGqoSsA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX9qARxxGkBspl
 BNNOudLwd5tHbqPmvEfZhdCtVyBJZTJKGaalWxPVeNQUIZZb/GrTGB7vRowfZ01BYFZG0V/r1Ho
 gPfs3XqDmoZAInqleVafo4/W57qYgHcGOpIfzzFf8WilIZikTklFGHoj/jMeB0a5uZpbvwIq+9v
 PnVUsLDPswQPj/RxEQzxibJADZMWJz/4FMwmGFr8W8KzRIbd1XzTPzJvTPSP/s7aGayxuAWnalj
 OjtkktlE2vQ1zFIfWZ+0KU64tbVcpkuxe81IyWZlcnqE/ZkOVaE/iHKMTnu1CK7cZQJV70B+a/z
 +5iaoAvcpV0KJcdyePURF4P5DwfZWjnyK1Py4oRepbRb2SEz1rg2ccRYmSxL4NwjzV416gzJMsY
 OLL1HqXvkVftsOlGHhuym9Y2c0XdX+q6WdYxJq0p0+YeHZCUHa2IsvQb10q6mJez18ZgjqnDPJY
 pYoEQCpUmdjagX3pTXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX9Q4wEEZx4N/y
 BI+jIU5LPWnV65OM7LHRi6znrNNgAhvfjBQeSAPZKcpkyjVl1RjXFn3kpNStIOVCs0nAl0kQDaX
 M3y+3EDrinNNrIHFykWDxE7Dk2DCgFc=
X-Proofpoint-GUID: 3yXKFWMN61fOSZwPGR0UyIpdd915NaGP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1011
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

'pci->suspended' flag can still be set when the dw_pcie_suspend_noirq() API
gets called. This can happen when dw_pcie_resume_noirq() fails to resume
the controller and the host gets suspended again. PM framework will trigger
the driver's suspend_noirq() callback even when there is a failure with
resume_noirq(). So when dw_pcie_suspend_noirq() gets invoked when the
controller resources are not active, then a DBI access can lead to SError.

So to avoid it, check for the 'suspended' flag and skip the suspend if it
is set.

Fixes: edb5ca3262e2 ("PCI: dwc: Perform cleanup in the error path of dw_pcie_resume_noirq()")
Cc: stable@vger.kernel.org # v7.2+
Reported-by: Igor Velkov <iav@iav.lv>
Closes: https://lore.kernel.org/all/20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv/
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 869a39107a81..f7d249de8d26 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -1241,6 +1241,9 @@ int dw_pcie_suspend_noirq(struct dw_pcie *pci)
 	int ret = 0;
 	u32 val;
 
+	if (pci->suspended)
+		return 0;
+
 	if (!dw_pcie_link_up(pci))
 		goto stop_link;
 
-- 
2.53.0

