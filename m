Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266042;
	b=38Cih5V+WWx+1ss+V15LzZ0k/7O5sp9koJbCxk+l2rnAXSUNj9ALXaAHrLp78dj0ud9G
	 jci2rnfjG2kHE6cDkyljLHCsD/E1/115HoT6rERh1NwkNJUZGSKTwKcKVAVjus244nmUs
	 z6DDrqTNChp2eAw17RAsmwakb3ArsFJEMlhJL1fVm8b0BPk0hFs+dzCZ6sMDnqthffR8B
	 8Qc/MkoqY8CtS2s2mo/iflxWiJhqRIRfd/p+6xQN5tF63hbZJLBB6RMwNgp03HGUtScRJ
	 FlL0X5CtxjNWdvFKg6L2wVm6pfnvCi52WhGZoGqNfPBwrJDyxvrYmMRaNkHM8M0Qufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=KtEexPAgY6ovF1tV2CjEHIdwznCh9RlmH52WQ5c6GIw=;
	b=Q/rr6NZHU+CscdcM+B6xohwJAZwcFDAyeKdlSIE5gen4og+tcLylqS093jSLV9jlOUeR
	 /O5rQ40hwf4LVDcZfJwRpJgwuVKNXRQGbmbKGSDoAmwXsL+rFwl34tyQzdzyIlxA8tRq1
	 ZYc+Vofi4OGFQKTe5sS9O4x9Od6RvROESlVUgSALA8xyEUlWCTUNGgxWOOsl+vc80NkSG
	 tv004w1csiKdDKCD7aGnYyibmO6wgzr5qWwK3xQSKrG85JfKJgk9cnYEXpmewEJOY1qHP
	 1Kdl1AFoF/csekNpS3sCqRmnRmwglkIa2u5Litc97wTdVR4GjKjMtGTBpZruxUXmYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FjWlIQ2H;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19E7606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FjWlIQ2H
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGA9lN938896
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:34:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=KtEexPAgY6ovF1tV2CjEHIdwznCh9RlmH52WQ
	5c6GIw=; b=FjWlIQ2HaiHhMGPV0FXWw34UIULwvWPCKGzdqCMmnZEOss/uhRDuX
	uB8Buq0NQvajTzVt1lQXd2xlq2eZ4IdulP4lWnxdTLay9/zoWggqoilpi8HS1LNT
	xzndCPT97bHw8cPKZDId3Z+pURR6187csLmvcvcV3QzLj7pB7ZLnz1ClytinD1Qf
	WvYmZCYoFx8Ki0ootWfr4Jqt86yy9NySvKOK9kJSKBP3dK7qOYsj5GNUxOWaz3oT
	xJmxofAM1fDYWQylgRu/KlS9askCXe0jgzUZiyODF5SHndLMm6WQG704bhna3I2T
	shHDpUoGm4N+JJSWDVhVVbn2lsaS/Vu0g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jjd3ajndh-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:34:00 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 9AF7130AA4AA2;
	Mon, 14 Dec 2026 08:33:46 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>,
        jingtao.liang
	<jingtao.liang@easystack.cn>
CC: <hch@lst.de>, <sagi@grimberg.me>, <kch@nvidia.com>,
        <stable@vger.kernel.org>
In-Reply-To: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
References: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
Subject: Re: [PATCH] nvmet-rdma: avoid use-after-free in discovery address
 lookup
Message-ID: <179726602663.2108814.875231213658152918.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:46 -0800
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
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXyaTvaWI8pJor
 R5Hnvq0IqLc52tqwbaUDO/C1lbK5v5zW40akiR5BELj5MK29kIKG6mHHEJ11y6pWDQgDG8y1Atf
 4oNDu0oYrXLdy4Z/aLOZUlUQtPHTeqomNVWYTSCdDt7hFxxPEcd3Eq9WFEWktlrUEV7CRCZNIk2
 B0z/rn8H/lmORlYNqjDWb411NFybXcQLpOsyzcNDBbPR5+I+Qv/OjfcF0T06xXk7Z9ChigzF4Ci
 DNEi6GlmoKEGbM1JCqTd5GrGwBIquEsDIuULe3IpMv5hX0MFn+9si5zP+qbjTq/rnUKE1pUehbl
 /humMjaBs2YoW4hBqg9eZmAF2x/rouHBuSj9VTpVkNXClIACgp4qiD0YPXQJClgUNwsJ1m4qAta
 NKl3YQ1L67bKDZE6CBLq47YZSJrXlX7FJXY5UHES9nbuFY181YOZ5x91Z1pNSGWJgqzyvyA4/e6
 acnR01B0J59IoQNv2hA==
X-Authority-Analysis: v=2.4 cv=DL8acCNb c=1 sm=1 tr=0 ts=6b201a78 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=PH407EuKhPcQsCQTZAcA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: RIY4oYdNEqb3gPCcnsPaKp0jjoSJ-4su
X-Proofpoint-ORIG-GUID: RIY4oYdNEqb3gPCcnsPaKp0jjoSJ-4su
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX9XKPHRYiEM3B
 ZOZ+qGInDNb+42wCqMNQIQLteM1tDbEkD0sTixPH1wI1O71MOwKYja+eXb0gzbxUX8Ai2NsdagO
 BWGUZsB88mIS/J8KIhUbXPGwJHqW3x4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 16:11:48 +0800, jingtao.liang wrote:
> Removing a listening RDMA port disconnects its queues asynchronously and
> frees the transport-private port without waiting for outstanding
> requests. A Discovery Get Log Page request can still be executing on one
> of those queues after nport->priv has been freed.
> 
> nvmet_rdma_disc_port_addr() dereferences that private port and its
> listening CM ID to check whether the listener uses a wildcard address.
> This can access freed memory or a cleared CM ID while building the
> discovery log.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-rdma: avoid use-after-free in discovery address lookup
      commit: 378c9b623aa08cfdb22f80261ea8440471c3261e
--
Keith Busch <kbusch@kernel.org>


