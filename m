Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719406;
	b=16mmDqbCyfL5ApiCt9uOAqutz7d1F4DjoJyxhk3OKGEV3PW7gL6Ij1VD3l50r1r2j585
	 /5QlmrRKbSdeMLlyNwA6pyQR+ief4o0QDmVQGLTJPOuXFVIBMZHRmH4kgNjBe4i/i61li
	 rmunO1i/fUkurnLh0NoQ36DQbsfSVdpodsSJquLKhQmF4spkSIh8ZSDklhu3F73U5JBlf
	 4jBtGcSY9q0eHZi04n/q4d7w+nEIh2MtCkKP3cwysShtx/E45cX3HNmLSfU2AdR4MuivJ
	 6ym97gKwf8Wf37LeBO6Fbl16Ra1h9l97h6XcTxT7gpA7XW0y9arwCbWmm2e/VjRN91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sQtdAh595OxCqYyA7Ngs5rR2arNzpxkSRxZ/2+STLZE=;
	b=PDu+ubO0up2J91PLfoQtWKKVpq1AKDtnt/GZrv7qzXpJvDIE14xTInj4HMheAeDyrx4i
	 05C857UFGPEEF9Wn6Sliig8vGFPBIpxEB9d9KmwlslEfADmVUD2E5J0xrQHcCTRnMVRZv
	 iV4CBO4Xiu72bavkgYsBKRA5kN72Sgt09SNqtuxvU9lc2tFnlnTcSbRqVTOcMnKJe2o1O
	 uaFGFzD96kAw1GELxZZPXo2EpGhbIquK/W0l3JmR1Dt2AIHLabiHSsJTUFvoBTE4ZE7if
	 0s9c/6Ztz23/lCmqbVWeECIrxQTVJ7Hm8T9pbGk8vsA0Njs+YGoBCuSyrGCYo5wxqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JYEVMVjS;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DFC606A31D;
	Tue,  8 Dec 2026 08:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JYEVMVjS
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUoLm3040026;
	Tue, 8 Dec 2026 08:43:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=sQtdAh
	595OxCqYyA7Ngs5rR2arNzpxkSRxZ/2+STLZE=; b=JYEVMVjSXPaCjha+MgDA2/
	CgrCb72/U2UWxH6awEuNtrM5C9HX5JVtnwmzq0B0TYSTKFeGCPfN7yD2rDBGmTDX
	MfyRkNb2BAQrF4zdoCPspMcadjF3GNrlg6RaaARiQyIvk7nCJaHncSUhfy0ORgWW
	6ZygEBjsCyzyksHUNZcWL6nV5h9tK3vZXk91I6QVMvPZe+dOWvUGB3MmK+dRMBBg
	QlsC13LfCWycYKlCc1Od5b1HeY7wedir/PY0pw3Pnb6bjcZJUPsgkqtFF+rZyfH2
	ULG5+GNeLh/tmoWHA4KcCW6IT07cP+GZbNEIFKEldYw+hhAGPGUIcVsuV0sIp0aA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3w70c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:43:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B834rAU4102854;
	Tue, 8 Dec 2026 08:43:02 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9jes-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:43:02 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88h1sA66978088
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:43:01 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ABDB45804E;
	Tue,  8 Dec 2026 08:43:01 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67CA85803F;
	Tue,  8 Dec 2026 08:42:58 +0000 (GMT)
Received: from [9.61.22.61] (unknown [9.61.22.61])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 08:42:58 +0000 (GMT)
Message-ID: <37d5f200-a42f-420d-ad61-170d5b9b6120@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:12:56 +0530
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
Subject: Re: [PATCH 05/10] nvmet: Free namespace via kfree_rcu_mightsleep()
To: Lee Jones <lee@kernel.org>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
        linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-6-lee@kernel.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261207145416.3697979-6-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXxgh9YdXPXuKD
 ATgbTwGPcKaN/BHnMoHovty0IXmsHQrJppsqEa/10tCEU27w+Kv5aI7voWToqeFrTjoIWYP5poE
 CoFy1YwspD5zUYDHExarKU2PfGAEKfKh60X2bSEHUBdVq5liBPvuq+tsi/2R3zdxKFUMTdBY61S
 0GdXcZrXw3RpGZRQnlLt165wVY9MVNEloCaXdlAFX7vczwv/VE6dreOdn9TiYUhsC+DUGD3fwNT
 KDcQ//n2pmWYhRE24ZvEPEgOXJ1OyNhJyMXpFVSRzZNEzQzeEtRS9P9iT12TZkW2AH5Uo4/9AWA
 6hu1tIuP4QchgPO+jktT1/U64SGiPdYS5vkHYPh7j4IKn2UypGH0GqfkbbFq6asQ0HceUfhtg9/
 HreaHOhU2vKFs2/dbKn6Js+t45U6/cyf8Fl6eGDtICyt/IS/zohFBiJZMvFHeSfyY/Y7pR+tvOK
 iywXNyYWZr16aJc7I8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX7ukiwghCeoha
 c1mR0nNMpgvjqsPrGU0Xvg7Jpl6cLxwCG3F0ei5IdrCZsC/FDeKtNzj+wKipjw3j3OIcuna+lLH
 YTA0a4S6c4LwhbwPTufxK2m3ZSfZMtk=
X-Proofpoint-GUID: UxA1vYN6KmNq4onDODFF_wPGvWgABg4w
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17c317 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=cpLiYRlf1tNWTXR4FcYA:9 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: UxA1vYN6KmNq4onDODFF_wPGvWgABg4w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029

On 12/7/26 8:23 PM, Lee Jones wrote:
> nvmet_ns_free() erases ns from subsys->namespaces and frees ns
> immediately with kfree() without waiting for an RCU grace period.  A
> concurrent nvmet_req_find_ns() under rcu_read_lock() can load ns just
> before xa_erase() and dereference ns->flags or ns->ref after kfree(ns).
> 
> Free ns with kfree_rcu_mightsleep() so RCU readers complete safely
> without stalling per-namespace configfs removal with synchronize_rcu().
> 
> Fixes: 408232680707 ("nvmet: Fix crash when a namespace is disabled")
> Closes:https://sashiko.dev/#/bug/linux-a674b331-ed9a-4029-b6d0-2a1abec4aaf0
> Cc:stable@vger.kernel.org
> Signed-off-by: Lee Jones<lee@kernel.org>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
