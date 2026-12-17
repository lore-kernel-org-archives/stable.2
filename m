Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526335;
	b=fIP2FbRCWH+5MO4fKgc8+IvBkjzEJS68z8XKJH0eoOVWsu6o7pL8kjUzUayHPu3rHIhr
	 2h/viNTsaLU9oWjLN82FG6IiWiGLfWe4n+i8Ydonn+sTfqDhOXg98SihvwNJX15Ayzv5/
	 kcrqijLpqbyjr6bkKPaLFC2g7qgrT5GrEfI1THaGGEARFfgW9N7aboUfCjC/fZwrEBxI/
	 R1jUoEJwMyWoNwwrqUKlnmANHEbJgLq/t/nLlTK334N+b+RVyKyqyc/k+XCjcyfR8fkag
	 05KsU7Z5RFaffYDov7ekhDSCcB/mnDT2CpP46lCLUcRKmHRNNAKwzmaMcGTWSDJneLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
	b=LJA8cso93alJsfg6Yb0bQh9yRVOnwrC6uy7uh4LASp+0u2Mj8P1xK/h2x1kHLTOFzorB
	 ZiiYi1ZZDpY2K2lUZ5FXLUsQ9BARDnx4CO63A1bBejyIVfW0e7psiebgUcX8MXM2PbaAJ
	 kgQtZ9P/k7kbb9gaj/9rl1vgOH7cGMI2rNZHle9nNmSOD/Ey9IvZMBkVRpp4bJ3P66R/M
	 Dic0oQ5k+QzuvodkrPq0hV+ravvriFJzvRpPxYxiQS0MXkXnQ3Cx5u0TH06Dpt7PUk18q
	 L2toeC2NYRdUPJCOwByBcPlBX2D/jYxt64K1ga1vde4NasPp4bKO6V/ca0XxLC7meTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WEB0nJf2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67537606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67537606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WEB0nJf2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f2049ea7aso71331085a.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526334; x=1798131134; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=WEB0nJf2qjBWjbxmgMI0JnDp8UT3BzB9tNKFCmCxNkmkw/qEnso1tKmBcLh/9LCQvn
         Gg3Y89pByn5OaJJvRI3ndhanzSIdXhZ29sBikTJzKQwGeM+FWyLLNDLxS0FJEso7+Dz4
         thaFI2VzRheKgkzCVbSkLhj782MBdipksPCJ4DsaigcGQaWe5jBoQGAGElYYjwZCD17U
         AGA5bNR//DsiuIDbu6nydmDFdrJzZ1bo4IflvGr9YuRxurUh2M+RzoHPQcqOxpoGvN0k
         jIp5NhxNK+wHZySYSF2ogyUPVLzgIhjQy3iaQ7C/sv6uCplPWpUaQdBG9OmCdLpi74B8
         wnbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526334; x=1798131134;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=GqceR3ouyl6/h4xOqwWQVyZlUJyFVznUrJ1vfILm9t+hvY/BHb9Nx6IVoSQ1mUFPIe
         mgq6JQq1TbM8IImJxHcUm7CQmJ7N6BF+EsGCf9DYvjatGvcf7AKJYE47unw2z5SVdcl2
         ipzg8f3JME7uaaikblnqxjwkhtWMqSCGoj2Qyi0/lr16F+v3vTOffRW6rZyXJzKc7KsX
         yMS42Jz+JUqdWpnYGTJTuFTNbRgjpZYXITT072xY4LqoWwgFoy3QU4YddIIhd35UwOQu
         fwSna226ElQIp2tA5DGmfy4crKSAtqg4XjLqB4YDLwmIhcAawjt0o006O9IniQddcyLa
         jUEQ==
X-Forwarded-Encrypted: i=1; AL+hErHVXhEKBsFUWn6hE9Dixpda7xnq7htRGFt/d/KpOnKyleLBG8x/vTFdWkXEghWZAhJEhrBw4+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtiJyXtclvYoSN2Tb80aqe6k5u29Nz5yAO5ENha69gZ+KOOcxG
	rPr43IpkcaEPT2BraHSQ65VozBHfVieuW1R/Gs8SVlpbgIMpdfaKpGOS7o4DOD2rS0s=
X-Gm-Gg: AZFdTZdKebOjvbWahDUB4RLJvxbQNLGdiaamt+wTUGCYldURi+FexEDGFSP9ecdUgP2
	bYp+LxRxzWwxbENC6dMrgFStuD0RG/nE4NhNz+8MoIIJ070Sq8LBqyS88g9XNE1pgqLyI1dQjg5
	cCxZvjmqcmTxSudJx40sHNAhFo6EMSZrzmx/q758kSQZlyF3IztrJCW6d8glKwo80xHNGu2v0eI
	BRPQVVzkTYKgSSrmmX+pYGkKfzuTme6d4LDXgCWuRudEb/DDu7bvBx/pwohXE8RYeDiiW53I1Vp
	tdsvXlnNThPnL8/LMWiX7ckAHx3dBXfgK5nMDwOGMzTrVzDi1KxlxiNLrFdoajT5Ft0nhiDVo/V
	4orDIQowcJ+ZQg0rjyW7/1U1w6DhoJM9SPiwN21U9pxvP9T4OMXaWPocbxUSyWrSItZB7S+1qfS
	DSKr9e7TeT0gexsU8XSFyOhLZ31gZ8DfxsdbmEnajkly7OpwAq+svldAfk7HtCO0FT4RNKbToFL
	Nr2ooI8eSRtrJaXM22R5/FCWaFQMpUhu1W2DYU421TWExcu++RMQF6zH5DFKTp5xr7nzEORc/bg
	5gYSBvYnHG59WGakVzZncq+IAuR058upIIxbwJGeSL+6O1ElginaKnoew6xodZzf8Y2wBJbS1KY
	UnrIqdzXCWszyztQ4QZbmRp78zMk=
X-Received: by 2002:a05:620a:ac08:b0:94c:bf77:50d9 with SMTP id af79cd13be357-94f11d04f38mr322248285a.18.1797526334225;
        Thu, 17 Dec 2026 08:52:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f269e10sm449920085a.40.2026.12.17.08.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:13 -0800 (PST)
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
Subject: Re: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124627.500509-13-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
 <20261217124627.500509-13-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:52:13 -0500
Message-Id: <179752633302.2329398.3391106635218851222.b4-reply@b4>
X-Mailer: b4 0.17-dev

> >  static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
> >  			      nodemask_t *nodes)
> >  {
> > -	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
> > +	unsigned long copy;
> >  	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
> >  	bool compat = in_compat_syscall();
> >  
> > +	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
> > +		return -EINVAL;
> > +	copy = ALIGN(maxnode - 1, 64) / 8;
> 
> Nit: Not sure this move was necessary but I guess we can skip some
> unnecessary calculations? (But maybe same for nbytes?)
> 

it's just code cleanliness.  compiler should produce basically the same
code tbh.

-- 
Gregory Price (Meta) <gourry@gourry.net>
