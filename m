Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026189;
	b=3Bb2nihLuCDbNxNLXTSw8wydmMYnmyuLYTm6kUKKgBJrbwlscdia06DW116TERuiQH5F
	 RZoa2M/UtIAsmZyelXK9x4xMjnAnYKsQEHfTwDf8rChVovCEBJD0HUzmPPr+OMKLIjvSw
	 5x3JSId6GJRM7EB9/pgNrZas249OS6H6rmKSKP01gPBtjgzKqMkk0kR/CmARiGngl0Ptu
	 YfxVBFjn96ntPdpqAtuDKmV4hI2eQqbV4fXU+Zk0bChuuwdGSX+1pwz2XCrvIEGryyZYy
	 b6+9JIcWdrOz2Gp9DidSD2/OTa9EAHCY7psC3FTEu4sC4Bo8qNypwIbNW+KEb1r2tAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
	b=cuM7cpbEFGtVb03a3XWRtXrHeLNYIAe2bACXbfQwjanAWDSkw15YgvTT8ojrDEnCfSVi
	 3LeOmsqXa60gBiyRzmzd7gE4Vu1ZrWl8Jljns3wHuJvd1ExAIg/IgTAwralXHXcxPzUCg
	 Ta6VnD77Jngu5kS0KrvhG9Uxl3FNjjkka8F1P1bCcFPLJepGyFriKcTOHL8ELsrChSOIC
	 nAIYnRPlQmsZjN51YRt/iVx9H5M3pKxxanWRxXbQPRkxkxtCMcMvgHL3LQpowPDqrK81b
	 Ko7hQ+VK8LIj/1z2nZ8qAWTpNxftWI+wm1tnrCG5q3L7htVh7BR8mENRRhetYrWu9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJc3ip9p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+KHl+N2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CF7606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJc3ip9p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+KHl+N2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLof2039619
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=; b=IJc3ip9p6BlphEma
	UiRQfJ5ybEYrgnxcz/uM9sAsV9WUFgd0C3AArRzykegG3aNtHj4NU+J5izi+2QO8
	FuYsfZho5cyrcTWDKygkiWrzR/hXGpYawmBBg7MWYFVWafQiDlqbJwfNv/Et/UNQ
	Gv0lB+MgJ4qgPGlXbB4chxgstak6xFn9XFoeNk22AjuTQxKVH9Ax2cg8WytoaV8u
	WHGjlmRiBj0Wn1oN2/dBxDwrD1NmvwwWiGPiQc7y6xOsdKv4IuyAlmxF+cnpJ0BV
	QikF2mPLpnpb6Z01zzb8rgxWwWOe1al9JuA/pc3EPw5B2vbvUxMXZ7k+RlBb03nH
	/4g2SA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurmd1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:09:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03a137f6aso87075405ad.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026188; x=1796630988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
        b=K+KHl+N2b1bwPFERo/M+QfEnzwEbx9FDMPLq3HZD8NJ9xqZ0tEZT2c9f1hBR5RSg3x
         kFiACyIyxgo6Mf2r0dfUdp3Vy3W/8k5Zd8rE1CY1utlDJg9NCQyAVikw9fg5IMkzzXlP
         KH2Z63qhmXzVZVf+RKI0nv0DysDgwolyLaOjB157qZSbFIW6JBYHg3AT6XEn8e7enVCU
         fk40pDkWh6/abrE4z/CHNNAhgY22HbuZeS4FuXrGPdAvNRTKFhoF1uxG6txWevvQsGll
         1lFx5RqA1UNRLnrNOzk5g4LIEnu6SVpgOEioZoyYVsY/Szuner8+KLLKF4Fcl8BpVSkn
         H/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026188; x=1796630988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
        b=MaiCxVb3G/EtA0KxQ/UeFPzqtz0hNc92DNNCYfQkQxsTwUP5R9+sxlJliZZ0GMH46Y
         wsJTAl7NsCL2hOuhQuEkPkLGjSU8dqHsK2G7CLblzX9oupDHMQnjsewzhfRm148useLf
         7qQphdEdCcV1d9wyk+6i3eal6BmLDejWjRaZ395IdSzsxqKk7EfC+N/e4eAomBVC7pcA
         bj7KpoFF9YU8Tl1spSkVbE78NHrvv6ZRJLQhysL7R9hEgozm6seY40U2oEgT8FB0qJNe
         y3F4GbQbRf5HqVffRgp+51spDyzPRfcQ3sVLLfIAXB76NYQyuag/yNWaXlrcdkgzR0Te
         HURA==
X-Forwarded-Encrypted: i=1; AL+hErHUeE4+tPWT9oVdQ3CzUOPtSEhOyDR1COdiWcLIQi/U+nQafQSD5JzRH4jwepqp20RTFGr//LM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sgQqhLB8fGd0LAhCh+gK35S6U89/CgeRdAUntHBwCEvAl1Qeq
	C8wNGLgpHoS0j/3YBsaDZe2BAWKuvv13BQ5b++WdxEohEFQL5HUu43lCKHI9OwxhMZavf0bTgnX
	ozbztVXZ3hBO5DJ8WwN6p8bgNv6Y+nvgR9Pq1Z7yuqUpCxf+jXCXTclkXP68biIoUmus=
X-Gm-Gg: AZFdTZd0KC6GTCwEStncYqhw4HjNi8M3M5d6Qr3R405E+wXZUrK912EVtU8cah7XV9b
	IZ/KE0QqvU21EoNiqC74ksqKbnQsISEJ2GeyxwrAX8IYNcF3FQ+F2GRsEJvukl+/Entvyv7xois
	PduHvWY4IDNWqq9wjwIFiC8HHHEHld048px21cBsxnKGlSkLbV48aj1oofTJGmPL0p8mVF+q6f5
	TT5eYhVYJI5uxYnJM6DdPoHwR1XZGvGYos3eYllZQ7dnJhlKFLHibKFr6opJQ+BOn5T7AD+ujZI
	Ox+wDvmfQsunVXLMUSDVt6Gy+Krxc6XRlfrDm7HL1exUwCoX3AoIwgWRrJEOhY6Z+1iOzu+gzAw
	tOV6um8oJ4S8ZtrflYQ5OXZDOs/AMFtiF3GVd0y4r54J1XULUyJaT68H187QsxQGne1YZIgYnRp
	Ac2g==
X-Received: by 2002:a17:903:2b0f:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f03f18ad81mr335444285ad.39.1796026187568;
        Mon, 30 Nov 2026 00:09:47 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f03f18ad81mr335444095ad.39.1796026187096;
        Mon, 30 Nov 2026 00:09:47 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee848c1sm160332745ad.10.2026.11.30.00.09.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:09:46 -0800 (PST)
Message-ID: <aaed1345-55f9-46b0-bb23-becf74acd745@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:39:42 +0530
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
Subject: Re: [PATCH] misc: fastrpc: make put_work scheduling lock-free
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: v0XDRCqWx0zG9A7NcDP_E4SwACOVHGFh
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d2f4c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nuBZ55paaMCq4FNzAmAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXwbi0ozZ6gsg7
 mTWJpP5pfvLRZWeWMu+c2Ynvo1bdh+ElB9g2O3diNmPATbne92L2Z+HJPKsNKfjDdgMR9t6t1gP
 3EWaIj7023489+W7kFdfKnEl/raynpkweEbS6VEzB18ElKq8j++YQcEzCOZY6Gp0K9b0jpdCtWV
 76ubAdecUfvXeqUtSARLccSbStV16nsRicM2t4lFHAiHTyXSjp0dpTmcHl37zbYTjx8OAPND618
 vHsAtYqnCp7PyI4whjMaGUzB0fNW0sUM/0U6x8rGk9xK52KMrfHuPxEeCtNSwVDbKwGwNh/X2re
 crxVJH51z5BcnVORMLFIOvHtaolHOXmJsOjPmiz7myHDt+56cAfU+6TcXONEIGQamDJrKY8dzDo
 e7lrItig8iIr5FwtJI3w76IRhSBBfLrvk9I+b4QrLpEejyp5Z1T0RJDj3LeIHHESmSctxohVjFy
 1mLUbDIiq1+gZWXPK1w==
X-Proofpoint-ORIG-GUID: v0XDRCqWx0zG9A7NcDP_E4SwACOVHGFh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXwm9ezbV2X4QP
 zkgRI/yFF9p6EAPBImkgK0na7bryX8HsUqNkHP862Ko4vFkeKsT3kgiSeh6T+QH/EbgwY/uL5oz
 j6JU+XvCxinamy9Ca4k2rSq1KwTZesw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 27-11-2026 15:34, Vinayak Katoch wrote:
> fastrpc_context_schedule_put_work() guards the once-only schedule_work()
> with fl->lock. That helper is called from fastrpc_rpmsg_callback(), which
> runs in hard-IRQ context on the glink rx interrupt, while every other
> user of fl->lock takes it with a plain spin_lock() in process context
> with interrupts enabled.
> 
> If the glink interrupt fires on a CPU that is already holding fl->lock,
> for example fastrpc_context_put_wq() -> fastrpc_context_free() or
> fastrpc_free_map() running in a kworker on that CPU, the handler spins
> on the lock the interrupted code holds. The holder can never run again,
> so the CPU hangs with interrupts masked, an RCU stall is reported for
> it, and the system is eventually reset by the watchdog. It is easy to
> hit because schedule_work() queues onto the local CPU's worker pool, so
> the worker that takes fl->lock tends to run on the very CPU that
> receives the glink interrupt.
> 
> The same helper is also called by fastrpc_notify_users() while it holds
> user->lock, and ctx->fl == user, so a context left on fl->pending or
> fl->interrupted when the channel is removed deadlocks on the same lock
> there too.
> 
> The flag is only used to make sure put_work is queued once, so no lock
> is needed. Turn it into an atomic_t and claim it with atomic_xchg().
> Whichever caller sees the old value 0 queues the work; any later or
> racing caller sees 1 and does nothing. This makes the helper safe from
> hard-IRQ context and with fl->lock already held.
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
