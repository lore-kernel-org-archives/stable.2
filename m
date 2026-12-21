Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824726;
	b=Ealn8jH69iDVuIXyUX5H9YoGSdyMNY3x55SPMW1DHk1s9ZO6/K35ggi9gJZhvIvV4CYN
	 lBSL4QQ1twP/HDBg89HSAfC06ysW4z8+aI91ITRSoIlSBP2mbmhamA/pV9+B1pE3vbMC+
	 X9Wes8TXBv07Mff1JtVuUAQC72fGqAVi3pPE1i1/MuSWiNJ7QV55T5GmD6nEPrxu+LxQ3
	 MKyF9jh/1gnnKgs4/EX1Po7ojN2Ef4S9kh5yfKT1vcx+nZiOe9CQyi3flTWqLlVZCzKeK
	 Hg4mpApHCXwT+OEtR7FrzDqn0yKgsGYOS0RrT8rGMm8ICULQ4c3yKMh6WaY54gsCiLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
	b=DmquJkCnp8jU8J+NvQJE7IUNDZXkS1s9V0YaHl3X4uhGwvWGv6P34nOFcniSeI0vqdbt
	 HcgndDPwEjdB4Nf1Gx5DYMGzAqH9ay6xHMBzkSLYk50o5u/TuIyJSC3UpwYdCQrehkZ5c
	 NvLNG0dv4YsZzOpqIRtm/rCUejIzrd8UPQr/rrk8XXRDpXmgMt5wVQi+M7aeZQ/JdX1CO
	 Ovch60lbmyjwfQzOgB8dHYQ0sC5/Y5qHc6ca81XgsbnPSbbsiOxn4ymPNG2evmTc25y3M
	 SMayzbvkAoxActbSqu2rzzdo0zU1N70ZCOXKuwkYKHwe1Zu3mnnVCYEhtzjic6OQg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDopOeKo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202B4606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202B4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDopOeKo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vU6E2656276
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=; b=C11+I7Qt8lrrHpQl
	0E8YC27fGOVfUWS8dK1cXcFdVRJzgETcuX//xvyduAAIUaygwP8nfadml84ERafY
	f0JKy6lrg3tTeHf3EUp1AV4lV8UrjN3ORg2zkJVT/LrBbzUxkFNRl+c4glQI4BNP
	WtN/EIh3Hwkp7TGYIyHechlvYOMg0uouzqLDaH0r/2w4AXmKUKA8/qJtq1SYokNd
	JK95d9f3vNrEnn0SxbhW9ryDYjkLwPGqj9cLaJyoZFqGOYqSs3/6GnPOdoZyjx2Q
	1WdmghplFUtkLrYXN4RucsX07yyVo3TSI/PqS5+JN8Wh4cXNcLY+hKCvIYKLHkUl
	6e3WTg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymjy8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:45:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f229e13935so2549307b3a.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797824723; x=1798429523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=FDopOeKocZkqLjlq619WUlnqKIUiSQy885Jnh9ZOPQntzqztNh3uOHfuh1Z8LWUfpQ
         2UEePHk2JbHACa4Lg5J9QnGwNtyEkUkLKJx/yDlgQnUJPCsQvlsCHJGhl6JgUfALEGAH
         +cMR8Y4p2LUzn9i11AM6w0hewrsjYhwyYEhxLRX1y2Od+q5U66HEp4kZN+QaK6EhcjbT
         rwfcDgsxWiETxfo80Eg8l0P6TIDhR0a0Ye+h99LC8nUlbjo7v1Vd4B6A1ZII2amiamJK
         EEy2SYFR9inR6P31XC6Vt988q+LTYoNGB1tVC5e7N49DyqDAk7DST86kTQyEwDJgvV05
         YtaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824723; x=1798429523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=KZREaim8XFt6A+cjenHZXZSv/PsCnq1cTHrvMq+9wtUswwRhKTiKRgdK2H5ZmnQI0l
         UPHE7b8tU/vWS9eGQpBaxyTilQLhVHCOl4CGVBBOL4lLRBdkDGUoyGcJu0yP0/L8dtRg
         eJiUnxwa+8zFe2v3vEqqIzDMlC3EOOtrfKMqen1Jacr0AowQlWlwLs9vTz+h75a+8y97
         QiUP46FGumAG/1HyqNQwgInc1vLtRCUmLi5D2Y8hEjCdhrLlZ5zsb2EF3I9AwtDQko9a
         GDuOmejZZSuTMPnq1vnnqYjew/RdtbnX7UTl/xVHkr1S6U2SmRT8fe+Wefk9pcgZQEve
         h2Hw==
X-Forwarded-Encrypted: i=1; AL+hErFa/vW1rHiw9lJl4w8VULoKnDA9eOfXn1wHX2DuoTzof2N76iT25CR2oI6544FxVD1AQFEdRes=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdoqaghvPogiaDMXgx9Um6ezFR1kbWvL7IkWSIFy+JeSE2AWLL
	4dfacV/zaSF+8luU0hf9XF5PdyZW7bRx6hWYkEfPWFsRcM2SNdrscRJU6qnvIGVZ29t1rnhbzaK
	zGPrDK0eyA0fxiNgb9ytpqa9NWe2smVHRYZw//m/++1J/BxKD3BXst/r6FnM=
X-Gm-Gg: AZFdTZfaJdel0Bkjtc3DABQvY5DJqTEmin7B0yNtlU0NiTmr2TO0QjlOdKzVU5xVbtB
	LLGbjVjgASRArMIUUwjyqCdyg52ADEAhafaNFFQxDZA57+fUBEcew/JKprDKsz65MGHNvHn09MZ
	gRAcj/41eueLywKsYlrRR6HCzJdSa7/gnMsn2NK/5tDehA8tT1f1jZwvm0lmgGH4IADplIa2QQx
	mvKLcMl7e3+JjbsnLzxY4iLNblnK+qc7Y88XQMT5YHf9ily9YhuzsURzTex7uxCwWUH/xsQ4Zdo
	zoQ4KhEX+8F+/wZORHAya6Ali1+AavolGm/PIJwTQWTMqnXys3A02tsxk1zE+ccitCvYI2K/7n4
	cz4jrnF9BheMWgGv153dB/6J5wCD0N2htW0gcPHOsgFwxCUNRssq8OhO29VtXMnwZZHBT74lAlK
	aKedzGBb7eAfzieyVdeQ==
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802198a91.20.1797824722497;
        Sun, 20 Dec 2026 19:45:22 -0800 (PST)
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802177a91.20.1797824721987;
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm8924183a91.7.2026.12.20.19.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Message-ID: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:15:15 +0530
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
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX91Yrf11m1WPR
 oZu5+FtIa428P1JiAT/x/pVFxUg+cgLinpHdfp+PqIozGifrHdvU7sFVVVSu8FF6+k/qtgnFK6p
 8tiQrdYv67NKGk6CeNOSFaUr2BkGIMU=
X-Proofpoint-GUID: 01SMWX9CGAo8ziuXa0B1jL7j0zcnI5vq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX3wiCT3U2ifw2
 n0NX5YJjdnOE3GILJJq7+eh8H1mdWJzqTReYAELHeQ2Goa8NPoXJ2AGNGBViULH/liKxRpHFMAn
 Y0sTSDxL/CkQ8f9NY3/EkYzaSSzTuSJUMTJnzCvMCplqE0BrujAhx1MHCKqJr6bvzipovjbnhOB
 KX661D6huvS4ZcwdOGipUiq4z1Ec1vDT7CIBi391bbcKB/kpkqfrtvlWBI8WFlLVGdeOztCDc+m
 TjZsv6ZKj+Ak6g66wBb+n21Qios645lacfJ84zD403LcXKEANhAZFoGufdKtx8s0D+nIbyehjIG
 JeVzLv4ErKueZNa8yqu5LorWaCIix+WNuBq1HdGkk/HrtpY7iCroc4lrpChsH7Q1CS8h1tvJaKA
 YyYwazOVzFswkJPxo6V5SZXdeMF/XY8fRpypb2Azeyn7LFR1QosmCqjfWgC/2QN40Z2pZSNLxTq
 vDqtZzJ3eqoSLcJgyEA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28a0d3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=YG64nluAAAAA:20 a=VwQbUJbxAAAA:8 a=_5xAYZxb5ROwfIj3SJkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: 01SMWX9CGAo8ziuXa0B1jL7j0zcnI5vq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210010



On 12/19/2026 11:59 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> The driver leaves N_FTS, the number of Fast Training Sequences the Root
> Port needs to get out of L0s, at the hardware default of 44.  On
> ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
> drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
> SATA ports, loses the ASM1061 after 2 to 17 rounds, until it gets PERST#.
> Since v6.18 the ASPM core turns both states on by default on devicetree
> platforms if both ends of the link support them.
>
> More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
> round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
> maximum, as pcie-dw-rockchip does.
>
> 255 FTS take about 2 us at 5 GT/s, but the Root Port advertises an L0s
> exit latency of 512 ns to 1 us.  Advertise 2 us to 4 us, which is what
> the RK3568 Root Port reports, so that the ASPM core leaves L0s off for an
> endpoint that accepts less.  The ASM1061 accepts at most 1 us, so
> ODROID-HC4 now runs with L1 only.
>
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
> Cc: stable@vger.kernel.org # 6.18.x
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> This is the N_FTS change that the cover letter of the meson PCIe suspend
> series v3 mentions; it does not depend on that series.
>
> The 1700 rounds with 255 were run with L0s on and the old latency.  With
> this patch L0s stays off on ODROID-HC4: 200 rebinds, then 3 s2idle, 5
> suspend-to-RAM and 3 hibernation cycles (on top of the suspend series),
> no loss and no error in AER.
>
> With L0s on, the Root Port logged a Replay Timer Timeout in every round I
> checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
> number rollover too; with L1 alone there was none.  I do not know which
> end of the link is at fault.
>
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this patch.
>
> Yue, which N_FTS does Amlogic recommend for this controller?
I would suggest to use devicetree[1] to pass this information for the platform
you are using seeing the issue instead of hard cording in the driver.

[1] dt-schema/dtschema/schemas/pci/pci-bus-common.yaml at main ·
devicetree-org/dt-schema
<https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/pci/pci-bus-common.yaml#L131>

- Krishna Chaitanya.
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index fcfdd032d925..37d3a6780b93 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -287,6 +287,22 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>  	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>  }
>  
> +static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
> +{
> +	struct dw_pcie *pci = &mp->pci;
> +	u8 offset = dw_pcie_get_pcie_cap(pci);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	/* 2us to 4us: 255 FTS take 2us at 5 GT/s */
> +	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, 0x6);
> +	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +}
> +
>  static int meson_pcie_start_link(struct dw_pcie *pci)
>  {
>  	struct meson_pcie *mp = to_meson_pcie(pci);
> @@ -346,6 +362,7 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>  	pp->bridge->ops = &meson_pci_ops;
>  
>  	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
> +	meson_set_l0s_exit_latency(mp);
>  
>  	return 0;
>  }
> @@ -373,6 +390,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci = &mp->pci;
>  	pci->dev = dev;
>  	pci->ops = &dw_pcie_ops;
> +	/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
> +	pci->n_fts[0] = 255; /* Gen1 */
> +	pci->n_fts[1] = 255; /* Gen2 */
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
>
> ---
> base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
> change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569
>
> Best regards,

