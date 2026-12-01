Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155210;
	b=svRHlp0PeZbG0ujrHSNtziQOkgtTrz9QAn34uBEtV7hYUQMLb17M+H5iGnjOejQEt6Kn
	 FoC5tTh6Is/Dzdf1VyIJ4caaG+IuratP5gOYQxAR+rLL6gC+vWLI2TvUhKmsnOr6E8Wam
	 luItTuANvQPRdqAPqstmcEVRNFmLs7iAbzx/HPgHw9HfBcNTmwo8Dkg7cDojTce3FXJjZ
	 PQWgaCZIRiotoNu7dFJPjeq2R4KN+HzzpTcjF/lrduX4etvRoKjtknb0QdukUU5xtkzsp
	 9d7OaH1x6MH2xzsv4K6lrBdQib0RHzelYSTXAM2VUZ17SUei/AFrC/P+P+Fz4VATzRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
	b=uYmTtrIbnM5VJ4Ng0b7IRq/+McuVnqUZiZdFdGSlCIr1ttLLtHAR9Ae4n7XU8J9VB+kK
	 ArXdBL96j5zUFTuUn334pYszgbI4Lio4g7Sn0wMdN6Y0zD0Tfx5OfSydpzjgR/c8m5k3o
	 SH0IqJrd+Nyae347DTYEWnOaXd7Bc0A5hPhS08I51tmu4E+EkMYsyueGJ15Sw0SnZAJzE
	 u0CeZEAwJe1YDjNYkos9gkKVFbWU3ihCaWuunp0bs3ZYs5M5laVwzkFBYPpSpWJH3IBDz
	 N4CwnUVk1dZ3ismpt7I+Eeod0+a8IP+M65KyJ7qf7LRYXWlIWLDtAhTmP59fEG+FLRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=columbia.edu;
	spf=pass smtp.mailfrom=columbia.edu;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=hU2aCm62;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=lionmail header.b=S6ot2tYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
Received: from mx0a-00364e01.pphosted.com (mx0a-00364e01.pphosted.com [148.163.135.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E8A606A336
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 20:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E8A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=columbia.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=columbia.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=hU2aCm62;
	dkim=pass (2048-bit key) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=lionmail header.b=S6ot2tYh
Received: from pps.filterd (m0167069.ppops.net [127.0.0.1])
	by mx0a-00364e01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JXOSG1946062
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 15:00:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=columbia.edu; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps01; bh=iwRi
	upEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=; b=hU2aCm62SPJPW5+u8Ylo
	JrVL1zDikI1I0ea2JvASoCWk6hYG0Anl4UOGo98MvvJMvPL3LiOvrOKnYl7QNPdn
	wdlHZsDCiuZUJJCCOjiqQRxBkBrtUZ5CWsb5F5H2yDOVyyfpzVaB4yX6uSTp/8b/
	qwCtGrhNjcd0pdV+n4vZNw1c+/xA8vmNQHI7vC9z6/KPz2Bu93Frzpqlo+y1oNAZ
	XrCm14X/gAA0jf/8eqwW/RHcn9eFDHrcZLvDRzUhyDp6dwbUoJbEz7TSLKL/Cee9
	Meb8fKry2TglYYffxprxk3WyQzETbHX2IIuk+62gKhEqeaw8fKwPhPRMI/NWL+7h
	7g==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-00364e01.pphosted.com (PPS) with ESMTPS id 4ja384925q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 15:00:04 -0500 (EST)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b952fb06so8265758a34.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 12:00:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155203; cv=none;
        d=google.com; s=arc-20260327;
        b=VxA30N2PJFXnOGzIZqNfELdjUrd2tvVi06t9cDuYQanS0U68yR+UxEHB3ISqijEGQ4
         EnQpWZq8tFSiYTQqKKQeXBEuibVenbWrBdgMTOiE2GWtY3LbfxgFpAaeFU+EmBtD3Icz
         RuBM1Wi8YglpwerPnT+ffCpME3gqnf7Fk0Dl5hoY49XRJMrw4QZztQngt0yWWq3v0RWg
         HGCIR/8k5gYp29t7fraPtuofJMkQmQrkqRHL+EtHZkFCny9JyqR/qJxj/42ZgPUVAeoV
         xS6ypeFTJs3VyLpvbqj8FKLJsJus7boVE1cWUmAqJvyS9GfDMs4jLubkPDZwPD9Ucp51
         g4Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        fh=YsdGAP9uswvTcGx7nrvK9m3nHo4S8FBt2Gwdrka7x14=;
        b=FHnck9CgYbANkI+w2F9SxY+KXdhB2bhRkBST2D5QdeNFYSX0iPZ7fqH9ANYGPA7AcJ
         90dyfBSyLzA1hlD6hF3MMgfWbRO+0RYRjql3jP4yoBGkQKlrJR8n67kHVmNWHYCQzV2V
         5i3H5VTW3lu6JPUUkcMYws6bIcq357GtLyGCxYu+0JGRrzp85iPRKCu4kbRvJWiQzmZH
         kE/ox6ZHKWvXu5P7S/vcglheejqnOcKcntV9MI03iZzJGcNFgTMW32vaAXBj3YtdoRT5
         s1Mk1gSrJzdcwGeC0CcquozwbFWQDppwoGid1G+YPM8WpAmDxkOqNg2faVzgz070CKdT
         rYRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=columbia.edu; s=lionmail; t=1796155203; x=1796760003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        b=S6ot2tYh0e3nCyi9WcmKtfD9pXwBF7xUOjGQ+pcPKvkrZDROxllEMGT9QjIs/p7A8f
         PLVIqVrL661PNfuI1heguAcw0q4NAvhh4Qw/JhTtKTpGxckmyRGKZoya7cKVgipNjky/
         WNicS6IxwKBEy9zvQRLzz4E8QJq9xT1DIi4lzRSofXvtZY+1GZQlnHo+BjjALpeLUHml
         ez+v+K9N38V/LaBHtODHaTswSIM4tCBiabQASaOoo4/knbYsa80n/PZsuBZZ1UPUBOcG
         NpbU+p8kNkJr63T+cDKQwoWslHc+Wfp7nuCyvtvQUF/BpJReNydTgPoO/4/7hWpekdtF
         Ac8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155203; x=1796760003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        b=KPG/rZmuCcwRsq92QV4cMBmXfT+SQN+T61OhRw3PMNhxDvug5TcXuGhcwPC3kSfGUy
         mfcp0AvAtbsDjfk/Ip1rWV+nCge1YSHItJl5/WROTKuJ1z7dyUeP3YMDUoY8OVJ2TaYf
         mHodTQ2Wxi3sY5a03CtvsQWmG9IRBQSpQk4b53baUBsPqTQGjDlFZUuwpAFfsLLNUB33
         sJt2xEjQfus4seU1NMFBOr1AVoa2MQQzIYBC+6J1x0mgGphGsTdmw7CJa3ScFRb8tvtx
         jMVExbKW2EI/r364VWmH3BPkljjhJedNu8fPPaGFVbSweGgbS2n2th6x0N4Tr7l2WVSA
         bcYw==
X-Forwarded-Encrypted: i=1; AL+hErEw6clLQ0xj9TNO9Nswn6UUaqE1aYGS25eljL6LO40mM6sSv6c3C0kl3u7QCQSTsBmFch4Pg6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VFyqZKONvJNoXe9BX0ikb042LPdaFPejYzeV2OdJI3rd/Sq1c
	nGjLui6QEzbNKVNNUC9NMYT82XpB3189dcG2W01oZ0gxaCWx/GmL6S+D72Kn9jdq//6Pib2kdTv
	E6yzCbmjAHJ2RUUffLNZHdnsgxBvuuP5IduQf0Yj3WfihMwTeDi0N8i+0IWkAwpRAPpbxRoKO8S
	rSyEsCxrS6qVilgxagfv3OdLtCyf/S
X-Gm-Gg: AZFdTZfFYg0pg5y6n+UB8ICh4GSwwFEX5TIXFAR51O1X1KAFnbHCUaZag9fq0cI+v6F
	0J4Y7D/0t6eU/8QJkzP9M36FWNtC1O+VJfl0OSABRqJMQDQTYYzaEdQVJgMVwfPOJo8vcJJShks
	CxUuZVXZS6icV8zOQj0VxoNuQ0VZ0GH4HbgWccEVdyaeNxS1PfvYAH8xB1CjZNzTx4zGU/ZD3U6
	oA6cuNNokJazpJCjF0zwPnwXfWi1uC6DBi6OspcGIlEa/b0B0pTRIvuTPlRs6HPH/IBjGYJf8tJ
	jrMh7XO8LFcQP+0N/NG3WKI2u314OFTpGGeDfWpeHmDooLOKuYETNjX7RZw=
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id 5614622812f47-57a0bb54177mr33770361b6e.51.1796155203512;
        Tue, 01 Dec 2026 12:00:03 -0800 (PST)
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id
 5614622812f47-57a0bb54177mr33770333b6e.51.1796155203145; Tue, 01 Dec 2026
 12:00:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103-blk-mq-del-quiesce-lock-v1-1-04aa29a481f6@columbia.edu>
 <b7d03393-79a1-4457-8ddf-e0d141e4b3e9@linux.ibm.com> <c0a08333-c236-4e41-867f-d94bc34ede6b@columbia.edu>
 <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
In-Reply-To: <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
From: Mani Tofigh <mt4022@columbia.edu>
Date: Tue, 1 Dec 2026 14:59:51 -0500
X-Gm-Features: Aa3M54pUQZpHphNKBoYTFptwr4_8Y1j102bfcsQ-qd87PUQRhgrIiTJYp5YLuQE
Message-ID: <CAE2e9Oz62kUCufdzBNkY+ujPugkustCzA0Lyj=jkNZ9Oubv3zQ@mail.gmail.com>
Subject: Re: [PATCH] blk-mq: take quiesce_lock when removing a queue from the
 tag set
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: Jens Axboe <axboe@kernel.dk>,
        Mohamed Khalfella <mkhalfella@purestorage.com>,
        Keith Busch <kbusch@kernel.org>, Ming Lei <tom.leiming@gmail.com>,
        Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
        Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
        linux-kernel@vger.kernel.org, tz2294@columbia.edu,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: bTzDovic_9ag4Ai1PPv8OirpJX4c4_Au
X-Proofpoint-ORIG-GUID: bTzDovic_9ag4Ai1PPv8OirpJX4c4_Au
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXwkaxfR/A+Tso
 rvOJKXNTvvggkTZKV6WjAU0zWIrUt9oSFpoWYVO1KfS1WzasgvK9Zsm8ZtSewnE6LME3MULp220
 AAYOlTNjJRz8Uxv0vPoNjoxlr3SFlZRrcVZRHJ2L8HldE0zf6WwF
X-Authority-Analysis: v=2.4 cv=dIkzC+Zb c=1 sm=1 tr=0 ts=6b0f2744 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=A0y_DWxS2BwA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Da8U98TiO7q1upZEImrf:22 a=JR4YdQiviy7OQf72WyZ1:22 a=VnNF1IyMAAAA:8
 a=MiCkWXD84bel_eh0FugA:9 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXzL1EAxkEPMQ+
 H+NwbVxmaqxoLHcPPOTwcikLJho7YYkmuiAxkqP0eX8huCdxr/mz0YEPcrYtmtE2aqvDs2btBti
 JVOA5dBEDDhewuTiIPcl0uBRZFEpXKoDk+OjE0UGPWW7wqCJlxfQcUmBX2+ORrKqmPezP5E1Yle
 LDeVPFzuDmZ4wywp+V2w5O2aSiD0qZK2j0ktlj6+6av2PQ3kasbdksGXL3X8hLeUXeDO46OfhyY
 AVJv2erndV/sfCAp3g7gTiu3luLehOcxaTCTiRelJVCvSQN8vMWqTPPcq00X+PXcdFD5KhFoBEF
 8ifffX0VDmYHaE3rTz7F2wRDHfwvMOmbRRgc1srHCTGxGWyI77lokJBHT3m3ZLi0n98wwoS1Nw7
 U591yRLRh2+JmEo7YS1VsbrJdD6UWPmGRsShTERg3MgtQk0nSC21QxvJJ/N3c6wEm8R5V0MW0By
 lhMqSNgjUQFRo8NX19w==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=10 spamscore=0 priorityscore=1501
 adultscore=0 malwarescore=0 lowpriorityscore=10 bulkscore=10 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

Hi Nilay,

Sorry this fell through the cracks. Yes, I've been pretty swamped
recently so please feel free to take this if you have the cycles.

Thanks a lot!
Mani

On Tue, Dec 1, 2026 at 5:54=E2=80=AFAM Nilay Shroff <nilay@linux.ibm.com> w=
rote:
>
> Hi Mani, A gentle reminder.=E2=80=8A.=E2=80=8A. On 11/6/26 9:=E2=80=8A47 =
PM, Mani Tofigh wrote: > > > On 11/4/26 8:=E2=80=8A19 AM, Nilay Shroff wrot=
e: >> Now that set->quiesce_lock serializes both traversal of set->tag_list=
 >> in blk_mq_[un]quiesce_tagset()
> ZjQcmQRYFpfptBannerStart
> This Message Is From an External Sender
> This message came from outside your organization.
>
> ZjQcmQRYFpfptBannerEnd
>
> Hi Mani,
>
> A gentle reminder...
>
> On 11/6/26 9:47 PM, Mani Tofigh wrote:
> >
> >
> > On 11/4/26 8:19 AM, Nilay Shroff wrote:
> >> Now that set->quiesce_lock serializes both traversal of set->tag_list
> >> in blk_mq_[un]quiesce_tagset() as well as modifications in
> >> blk_mq_[add|del]_queue_tag_set(), do we still need RCU protection for
> >> this list?
> >
> >
> > I don't think so.  The quiesce walks are the only users that don't
> > hold tag_list_lock and I didn't find any other reader of the list in
> > block or drivers.
> >
> >
> > I'd like to keep this fix minimal for stable though.  I'll drop the RCU
> > and add the __guarded_by() annotations as a separate cleanup.
> >
>
> I just saw that now the changes were merged upstream as well as picked up
> for stable, are you planning to address the above comment? or if in case
> you're busy, I can help fix it. Let me know.
>
> Thanks,
> --Nilay
>
>
