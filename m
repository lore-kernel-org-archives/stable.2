Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206203;
	b=3GqOjS1+shV1OT8rNuAbsdeZzp3XWGq/lEKLHesHyO6dJxq75CyK4cMABqNC0JNmm2tL
	 SEOQzRDoRF8ywfe9PwLWe/daDO1xloSpJXKQbosNlFbGXut8nHm8b7Htc9HkQ5d0Fc0Td
	 gmE08rEHa18sqA/gOo3j+eOFxEehItGKu2PqIAFtv6g6x4EipoUF8V4h3/zlE+mopAKpD
	 rAuNbI1JQUIj42heTZsSsqjzwkSRpMfMKpcpV3EntXx6Buy9IXp7HMnBHvlbU28nibq5Y
	 nf92JC45kecXjP3sGQhYU0S0EJe0BGc8us2QaWbwA+VPOtFEfv94qTS7VFFk6YFbRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MJhongMrq76mEO+as4lwgGLQGFKWJ6hKxSOQs8x9aHg=;
	b=daBgyiCmRWjJIWhQcP3g5GC+gctAmtc5E5WT/5DO/xXFK0djDSK+0RRSzDuFbTNg02MM
	 9Sb5a6C92Mmc1bBErKx/TpRGKxMM46DZoc2ssFlxox5PbV16qHsVXyMSB+lwTNj3yuIIv
	 7m+POVN5G+HO/Z6fddouP793PimyM6du9oiB1G2nCOJje53aeZAn9laRQm/potcmIuRyY
	 oKSSNzoydnH7gEc5VZ8F7I7Msaxgj1vWfJ2K5bWFNnsyYlT1DbDZvB01thtbNAOBMxQrm
	 xpew4sapf7TUNDbYTaO5pIclRBwUG5pPi5LgU5sVwhN7SeWsw0U5QnMQcjsRFeJ52zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KogkQAGO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98092606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98092606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KogkQAGO
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274WT44033972;
	Wed, 2 Dec 2026 10:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MJhong
	Mrq76mEO+as4lwgGLQGFKWJ6hKxSOQs8x9aHg=; b=KogkQAGORayIomKzNuJbdZ
	aKi0CUnW3+Y4n8tlsiVmVY+8w6p/di8RXs3wN5XOFsOWR/DaKtwaz+osYlclv47W
	KDthEIVf8UY2fkWhIVhko7wpCFwHZNusRnXJO6XiVY6xeW7Y6P2AOz+1F4QyKOw/
	v2mXCKb8kCOhHBFI98p4o11UL5h/i/APolHYvKWh2u8JJTd3pfbjwV59JF38AMmg
	nRi6lrcUJdg9ytmCTxn8CjvoS+KuKJ6x4pbvFggtf42rzOlxuQ+3oddemtcgyF81
	Mx3usxwLOi91fzlO1B634QVZUCY30y3PhiKpDZbZXTzjWnHQfd4jQxDSzs22nZag
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp6155v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:09:48 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nGet4173548;
	Wed, 2 Dec 2026 10:09:47 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fvr6w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:09:47 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2A9kU431457848
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 10:09:47 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2E1E58056;
	Wed,  2 Dec 2026 10:09:46 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 922BC5805D;
	Wed,  2 Dec 2026 10:09:45 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 10:09:45 +0000 (GMT)
Message-ID: <8e789380-8319-4d21-bf74-9603a29c1e18@linux.ibm.com>
Date: Wed, 2 Dec 2026 15:39:44 +0530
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
Subject: Re: [PATCH 5.15.y] net/smc: fix link group ownership in handshake
 abort
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: kuba@kernel.org
References: <20261126060536.642851-1-mjambigi@linux.ibm.com>
 <2026-11-26-1-daily-reply-0042@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <2026-11-26-1-daily-reply-0042@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: h8NFZCh2nnPIhyjbfDOM6EU1PsQ7_677
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXz6y85v48H1hW
 /OYEpli/cr73CV0vpfMCDpiuRWTrI6lKhHkpneu24wfGl1kzbkuq1c7HLbgFayFkZ+E3nRwP7s3
 owXo3IYpHUQTHeIEH6+LDFgfyYvKl4A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXwK1JmMczfOOW
 Nu+PUcLcuudXsJ6ExsRt7XGYHJmyCCDLljkmvSZmpgOLSITpCLAvJucKldUr5gJiUX83M7saeD/
 m60VQ4PNj6N+6Cko3w4hsnO+PI+Vq/Sjb1Kzr6+GWbJ9Wftll7wbS1WDnM2gpgA+7qykQLKse+A
 eULcvyMVkBrDIgDwiLUATo/5WgPIuXaAsxg/Ty3QGMfE3XPn7X6QXNNJE7FqPPbJl/bHM14zG23
 jPvSET72sSKWEDgWM+kDKbEFXtFFA3/oyjYhq+iPVtff8s7dfKeBOuvgogp/9wnO6Nf64HRUfrp
 OXd4RBr2850cMq/QAsc6NIPhqgM/NlUCbhYLRZ+CEMm8ovC6wZeAGb34Bq0Si1JOkzo/p1HfHWu
 MRi/kw6HMDLaMOwsvJM+yhJ1yvZgb/ViXzTlgs5gqg9H1kx+EI8M3Lk77kE4PD6nq7wKQE96gQJ
 NRCEXmMjaENdYmR3nZg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0fee6c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=Z1Yc2qBGOVVyKjMmIzMA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: h8NFZCh2nnPIhyjbfDOM6EU1PsQ7_677
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040



On 27/11/26 10:31 pm, Sasha Levin wrote:
>> [ 5.15 adaptation: there is no link group refcount here, so the lgr
>>   hold/put around the abort is omitted.
> 
> Without that hold I don't see what keeps the lgr alive across smc_conn_abort()
> on 5.15. This makes smc_conn_free() unregister the connection unconditionally,
> and 5.15 has no conn->lgr reference either: 61f434b0280e ("net/smc: Resolve the
> race between link group access and termination") is v5.17. So far the
> connection's entry in lgr->conns_all is what keeps a link group claimed by
> another context alive, since the terminator has to lock_sock() the handshake
> socket before it can call smc_lgr_free(). With the connection unregistered
> first, terminate_work can free the lgr while the abort path still reads
> lgr->conns_num, arms lgr->free_work and terminates the group again.
> 
> How does the lgr stay alive there on 5.15? If it needs a 5.15-specific pin,
> could you send a v2 with it? Please also keep the Link: and Jakub's

Thanks for the review. You're right: without a link group reference on
5.15, the lgr does not stay alive across the abort, and the only way to
pin it is a 5.15-only refcount rather than the upstream lifetime design.

Given that, and that 5.15 is at or past EOL, let's drop this back-port.
I'd rather not add a new lifetime mechanism to stable for a narrow race.

The fix stays upstream only.

