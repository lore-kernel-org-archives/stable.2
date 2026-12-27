Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405859;
	b=mKX4nQBxSqVcZAwDv/STLaUJlqnhovIcnieCxR4AXx8YKprQD23kk2YlCZkatein28TQ
	 SPgJvKzx5t+lO14e04Y8gJcBm1J/x5QboFIestj4zIpq+1w2wwiGDOzfYg5bUeGsNJr0S
	 0tbBs8Oz7zJrVo5UXr8eEMddp6GeHiTX3JHLKvTIegEwjbzf3AceOza8LRmo4xWQjYMC9
	 iB4GLXX4Uc4WTXn7vDu0nYkV2blyCxjPe2DUHpMSU2JyU2nan+F/j6bGL22ONx2ysJGWr
	 +Dh/6ZSWNQHWueXUWOYbnLx/2nmM0CbM8RygQYkkwY9Gdk4obr0hIKlrleQivqkMlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
	b=KoOnCuBEA31CbyRIGJtIB0xL0DcO9wmWW0LbW9MX4vSFCLXUvna5nUh+C1QdwX34mdlt
	 fFYNzNxy6PePDHcgP2qPVAWLmbrEmWdH1uRFSlXw1rnx2bRjLML2mYyMc2pboyquTgKT7
	 V7gVC59dE/uJEE2/IxKWwfSICnuyjtDmHMK4+cFq63TydCqxPRzBDe6ZuBgGO7paTBsV9
	 NRYL6rK8bsSGOLPp/JzpoZs7TY3WS9QIgGKnd+YZ8oYyWF7JVxDX7eZDX1YAXDYtiytj6
	 5BvvR2ngWiP8BSjY75cBBLJaGDQXP3Uenv272QKA9mh0DSW4QifVAOpmjXQNA5t0taA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4ymvPgv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsceR0Lo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8A8606A32C
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8A8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4ymvPgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsceR0Lo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1m5F022890
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ieXNGnyNszck9ADIFRbvSDXf
	FbtgA3pdpo9ruj7bm3g=; b=Y4ymvPgvwngZqugXUfi+DWZZRl6lRHv8JgPGVAxv
	MAU2YfrB4d/rhBmXI0fk9DeLMpsrDTDENvA1TPdU54OaULv72/B822ztSiWNIxX5
	5CKCL4+fCnmYeubEuXNu8cL9TFkqrA+XSo+szhgflVcDetBG9ISOVk91iVyLva+3
	me33OokXEns1Y3tYjXadJmloNK0Y+QeQqzXfzM+to2arQjuqMA0shu8/eqkzsqhU
	UtnPEFSfkzCH3g+e849wxHqgNk2n/tK8qM6i8FacJRPGXYm0lV8isdqTBkUdSXua
	mAmj6hfIqcgECJm4IbATQt+jozObWR3bcYcRgJTGMxkQrg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9u1hr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:10:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92492ac44faso70464556d6.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 13:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405857; x=1799010657; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
        b=LsceR0Lo5C0xL49iSeOheJWv7XyRIIqwcqW8DhrMMwoXGarWFlM9hccBWi0D2Zvabq
         qT4d+5n5G4VzCuTCYkrkX7voAJaHc/8P4/cNhaW3UUVoLQRiEaCP8p3LXs2oRr7BfCFu
         IPmlJsdSjV2qQz6Mka8Mk7OTO1yybO/VDwSxoPUBdaWjTrrmbq/BwCCFSfF5A9jfw0oC
         lUgmGsBK9rSaQfJgw6d/HolozhC4+nPYQWQsfHVFvorQjf2SO4uD4SNgGM20EsTzpmfl
         Q23zmpl8xVqc/wH/F10qBTsJrE0TG+BhZpxFhjGrNKuF7h5KuycZVp82OBed3KdockUw
         KxMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405857; x=1799010657;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
        b=PDuOmbtgczVrc+RJ6Y9vfJyy7e+0ZTBvEtHqafJNFD4XOTFWmG5pi3vQN/VTnLrxjP
         lsM3P/sT7cmYBxobQ1sV8PkyucDACVeBUX0GF5sIx8fb6wt7L1HT2X8OzWGFSNMmguej
         sPhYeSo2um/VG0ojvWUrxNuhqhSoZ3G30BIKC4meAML3W+nVy7EEDlQu/aErfYPDMVjG
         PNiaAI1Hglx/VTREi8DQ4H2HLJaAQlpgEl5H8O8iPNH4Gf9sLrEy1aPo/JK/ojNV/eX6
         BF4hmOjh6tcBEY3zVwKJqzNngB53GuQx1us/yka40uqYdi2dHTn8lS4pWeawXoeKOwv+
         T8yQ==
X-Forwarded-Encrypted: i=1; AL+hErGIfgQ8KmDTyN2PK6M8xa8OTe+jesR2LHmthXvydefIyvRnu2jOle3F6DjFSI8eIRCKqSWjAn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMFl2E96WL6MZ3NehXXbRG9yzjFOZiuZiA60A7rLU28xwS6MGE
	9CXFXHTm8IvsMqyygwdbwgvAIKXYPTK30KTU3cW5pH4X6ULI5U3uL27u5gXKSosbc5Se3cZ6Z56
	eC4s+eBtld10kBnvXgbHI5tDYtfaTIetNu9zdA/PfWkSDx1o/M57Bh9jXRK4=
X-Gm-Gg: AZFdTZcfH5L48n3kkkA59lG7DYhS67WvgYS3zgaNhUW1Nq3CZsa8IRL41VemnUpzBgc
	yOxbCXwkeMJKDIEe7rfGki9+tD7qesPE1G6Keda2GqiaEH4LEhGMfYTJCHLwfxfcBO4afiKIxJy
	Gikzexd5XOzlygbKiTTyWOGszTyC3aJ8GOCrIo+tsVjwTMqkFZDAdMLo/4wtZ/d5pbAmwM9Da4z
	WbQfUKBYRTLPFxJzPOCDpWjAG4b7GnpKx2BhWZQKAr1WozAvncitSjEjjTAQevohiGc0H1ZLP3Y
	0sgMUCxU8+Xy4MiWINFk1M79GKJ/IghoNgONYILPk2AKN1g9jklH3cJPMvqKQ1ZQKeitCCBCLn3
	yoZ/JJvNAUjAZmgtEvwS3Nfra5K9WHZzL/l22F4xRFpjJO2wYRSj8NggD1X5jmv19F2awpdfO7m
	Rl80QJBOI34F14Bq/79kBfibGXJKhGhufY7jVY1Pi08myhutuxFAze7Rcpojkl8ym/8xMfbooR
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr348481926d6.31.1798405857566;
        Sun, 27 Dec 2026 13:10:57 -0800 (PST)
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr348481406d6.31.1798405856996;
        Sun, 27 Dec 2026 13:10:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a4absm4869355e87.50.2026.12.27.13.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:10:55 -0800 (PST)
Date: Sun, 27 Dec 2026 23:10:53 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
Message-ID: <vir3dubtow26paleqh4k54zxjcuadv4e6sd5zqs7rhdpye4tab@lhv7laumnf6y>
References: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
 <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b317ee2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=si3SlpV4wafkLxlEM7gA:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: bdmaKTqm5zlYJMzZ5BDnP5iz1IOjfyXB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX8FxlrmvCV1gd
 rsakVfuoWaAmh5/euyCUGXNDwG865hyqUNl2KX54qSOIRKVFvSoKCI4myuv9AdH7KzngiTL/C1U
 N10F+kWTCEqbyLCsyI4b7kgvOeBjboD7iARnz9U7wtrNGqdq3dBzptzfpGFdYvoIS3CX92jQqMl
 18RYjGmpgvnGFN6jVs8sHZwdwLO8TtxBxv1Viy7N2ciV+ONFZVneW0k/Tg74LpEKD+YBK1R3Oyu
 LNZ/+tYZ6HZzCpMHDklwqlldHfSM8a7bdFDa5tSDvPVXqkcy1QywKDq61Ac2j2t5wDTmbnSXvw0
 z+rtaZ7RT9AfeNgCefUa7Va5BxMUONtkrjTzrMExT2MXHxiUTfMkWyOgRtc3IfXbyE8phqeRZq9
 r7DzreyuQ62hFKBPmoBqw+0adpV29pEhq2mxPdG3AeAV3ZNl2ufK4i0oiNAlKTd3B7JlbUPA7Zc
 xbhXx7F5oEF6LdwtY8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX3kzwneHogVMa
 tcdA1XcCAx5lQWnIfTHqgVne1tAl5FnLDYk0zdretMtcaCTMuBCTXWW7IgyVzP0e6tc6Ibk053Q
 hyRi5bG+DuZsxV5D2/L8oMeRDV0YUBk=
X-Proofpoint-GUID: bdmaKTqm5zlYJMzZ5BDnP5iz1IOjfyXB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270084

On Sun, Dec 27, 2026 at 11:12:24PM +0800, Xilin Wu wrote:
> On 12/27/2026 11:53 AM, Dmitry Baryshkov wrote:
> > The Lenovo ThinkPad X13s resets when resuming from s2idle once the
> > interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
> > ("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
> > when the links enter D3cold. That leaves the PCI0 BCM without any vote,
> > and the platform does not survive waking up with it off.
> > 
> > The problem stays hidden for as long as any interconnect consumer
> > remains unbound, because the interconnect core then keeps its boot-time
> > votes on all nodes. On the X13s it shows up as soon as a driver binds to
> > the video codec.
> > 
> > Mark the BCM as keepalive, which provides necessary votes and still
> > allows PCI0 to be turned off while the SoC sleeps.
> > 
> > Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Hi Dmitry,
> 
> Thanks for looking into this! I posted a patch addressing the same resume
> issue earlier this month [1], which includes the same PCI0 keepalive change
> and also marks CN1 as keepalive. It received Tested-by tags from Jens, Eric
> and Clark on the X13s.

Excuse me, I missed your patch.

> 
> Have you found that keeping PCI0 alive alone is sufficient, without CN1?

Yes, in my tests having a vote on PCI0 was enough. But there might be a
difference since I'm using X13s with NVMe (while I guess you developed
your patch on Q8B).

> 
> [1] https://lore.kernel.org/r/20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com

-- 
With best wishes
Dmitry
