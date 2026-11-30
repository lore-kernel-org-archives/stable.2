Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043416;
	b=SQdK8IFDNUBiaNYxsGcnMTaQKBPuzvUkfHcTl97adzhveNuHTyHSkNq4uGL2CzHfesao
	 36K4EKsBv/vTm6YRYmjZriUXM5hL3P8+D6+7ql8AF4LETezeAlpdVIuNORvT3wbUxvKsk
	 HK5ZdhEbTtUhdCVEf+RJ00Au7D1yghW/tWqS6DeH9Q92BnphVOqGnAo6nZsB3c+1lq1Hj
	 JfYdlftMGvN3sK6c9CpzITqWL306JgtO7no8junshfViXclH+st4Kxf4KNgN0hl5LGcqO
	 qhDvHfnf4OYVNPufdGO/rGrA4JcgpBQ55t4hD5CtID9R2S7xC8wan9sRZXVe/2C00AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043416;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=molkayltwDZ3/iYvSULPY2cJQKPDd5gXUak3LSoypmvVAtkHBNC0fs9BqNTPCXJWp3VD
	 /DQNMpBFmtszKdvksWnUSvsKB4qDulFr6K4iZzZo8abEXvDdEWI9Yo8ghV4CrvDD+ud6B
	 lI4IhH7XL7gBQZGzao+vJECtPE41buGJ0ji8nw36C9j4Q7hiIiAg959NL/nuxIt78HvB2
	 G6h0zKfOwYEF29cp2VxTGBDBELLwZrYFE4VuarZLI51/u2ObwEw9cYmPs1wcahq3XaGri
	 G6dUyCpe6oEV71j5M5O6fHzMJhw8FNqBiSWCjenEy+RVF0FzAK1hVGy9jkqu6x23/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="cnrRS/SN";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4215606A32A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4215606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cnrRS/SN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796043414;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=WNq6liB06A24Z8vlYrKBXqx9dBclAjJ8q+g8vQ9YE1EH4eI6HeGowOqcXSjJmvgewou632
	L+w7jG/027vYi00wY3e2aLIytO6KyugQySIZABGin8kfA223GB83vXDr54+SCnDNE9pbMF
	8i/2SiHeawTfz6u1liwaeoVZocJ8cuk=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-475-rvLzyQd3PK2gS9tywK6-QA-1; Mon, 30 Nov 2026 12:56:53 +0000
X-MC-Unique: rvLzyQd3PK2gS9tywK6-QA-1
X-Mimecast-MFC-AGG-ID: rvLzyQd3PK2gS9tywK6-QA_1796043412
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so28145815e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796043412; x=1796648212; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=cnrRS/SNuIbh7y+dBB96T+tPu9nOb5YUkc++JHbSMcj96XTxX9CgFsGZZLluNLzM2B
         6cCeltqVPyKMCuPfMQh1MAHNHvRkPa6RBxhgOfQhcBPo6pouM0TezSDgqNAgAj66qAUP
         bTyXvzkesPyPeGNe0pqrwYL7jd0RNjZkIkH+RH9L/sgfLvQGbcCFcmSYygw9admaTB3K
         P3Ssymvvn+W6siRQsRntxp21bZ/mv5H0wfAWPd+f8IHegiQt6TvISYZkBtKatrONvw6X
         axSSVyQoJVvxXabbRqwt4VYCeBnCv1+i3JpXQGFiuyeJG3ck+Pb7F/stp2V865BgWsgJ
         XZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043412; x=1796648212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=hQZty/j0HqcpDxUi1D/m8D7WXKG+t19kyL9eT+wfs9iELFfBTWeRINU9Cx6/1et4ce
         uP8MdZOzRozd6nB1C+ze6dAkMXx/Jn22SSPzMmK/g305KLGFGYr8SaqjwjkAskD1E572
         mhsd0Kz7i4nsgit0YTS2lCcHXwZDMHZjfYAFLFg3Tum/yGc9eh7YSH8IXF6cgVDaOTWl
         hqUX3VpRbyhd6OUpNpbFHUi5RbO6P5qRUQM4xMj1F7u3D1dp5CSrTvjTh3Fb5R10XZTi
         lnzfAxxDMDvylMJEmjime9AQ9RTfoaeifeKXJ87pzJPCHg6CK9WNj1F9BIbL0ssT8rz1
         orwg==
X-Forwarded-Encrypted: i=1; AL+hErHpJ5SO4p4PRN/YZVkg2nRUgKOQUyjyiHZ/Kjx5c7pj9WHwCxWQ2ECSx+JC8IyBSwRu9FLgCpA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MrDVCeGObiB0g1JsZ4yVj5Xn0Xai2oslG4HTdRnsr5qR+gF4d
	0BAQt871m710DDPgBmWXHgYeEUP2LiVEBu+MXTwGE4eTCXK7/DPOdq3nVrB4VGIANm9u+2bFoEJ
	VB6TocqfSUKtByWgAolHhcJwsa8HMJvPMSEeLKtwRDsE8K6rxn6lpIfJ+uQ==
X-Gm-Gg: AZFdTZfgmZhau5Y0KOmRtvtExKqmY5+ki8R+6kwxg9qryZrlbOwTRJ4gD2A6EGWgD0P
	YL5OTqTtNrFwlkeWKIKEl0xdFC7MQxUCct/aZNpYvS10+0T9SOvV5UH5tKAYx86g/Zx3wLfm62l
	Rn+dWWhV3TY1uANI2R+OsBxizsQe4n/M13AchHlzz2tvoQuGuacXj6/uE8+E0QTzza9WTG4m9Oq
	cyiYi8DjtqahyGhE3O1f2xBje1n8IAUXFSQGbl6sUxfkv/4XDMvuFt+qMoE4C6PH0RYhqgRtzIJ
	P3dEVxmmhxV/YOWfbdcQTfJrQIh7x6VoUdYvUgZgQWUTuVx8WCiLqVBZioYWDSa6Zk5A8yyas32
	ZXLopbTDzn3yIxMVcqtiHhBU1CdB1T4850yan1KSORpwlNr4KujUl7/+kTYMAwV2AAUcW/vTQpx
	m4d3Qb
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972905e9.11.1796043411876;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972425e9.11.1796043411522;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1144497855e9.6.2026.11.30.04.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:50 -0800 (PST)
Date: Mon, 30 Nov 2026 13:56:48 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth to
 32 bits in __dl_add/sub()
Message-ID: <aw1ykItMlv6n3cmV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:
> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
