Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874557;
	b=JN1V/lcuvBgj8JG01PaFgENlWItAW0+woFL5/Jlm2xgIyhB953fj+PJ3Krz8rm1Mfp+W
	 ZQr1zOqquZSgL5kdgBq8AE4Grjn+KI2w96IyygiSrGfHqBRyxH/g2THMybWs1HKUrqmKV
	 PY6lHsPN7s79hgjpQF1yYa7uu/QPIIMrddr0iv7c0XvdgA1NyBmPnOg9LbH/DhBQoKGW7
	 G99Bi5W6ec6mA/oXk/xptvXznE0rnVdSGJ/08IjMCcoCyH0BH7kxnh0M0HrwVTToaMbHO
	 Xny3F58g4ySF5dVGdzAnPH4aaDwaNsiqOal7bfMTIzObJTXCHTxYeTRdOIRr/eNF+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=ehoixHVTMtcXHoqsxGaGv/pv5y1u9mjGEM+AwgFFh1ZG9PGCWNrcXrbianO6rB7L5xO8
	 A4zZhC6MtY+nuNDnOYv/6AThlG/nmgg8diG6fmhDpXA8idj51kCsCigd2YgiA/NBkjeq4
	 rZJc1BP+p7H4uhKG9J4cE21hgcILX2QlEMrdD0qcx/43P3PTdHBobAnCdtRGBWpmbv5F1
	 +nnVGoNQ9rYiyWWCGOd7BMh/2XJqmwRDR2o5jUhjeIzlHV1XEOiT8HQ2bsAeGGxUW5ZWX
	 mvtIJoxrPk4MDsmV0ZhlpufzYYHXCPAP45fFc1USDwcwRoGVOQe3kqEpp8lfOHc+O/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UngIOApT;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91308606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91308606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UngIOApT
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1659115d50.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874557; x=1797479357; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=UngIOApT3Xsgj7mUV0/dt/6aI1NDHelHk5UT7emdORmv4HBccmJggDSF9vm6oeUf5+
         cbCMkT/lUQHdBWe3K/zjImpg8uKHVDJVBSu0irKLPvLbP3TwV4NESS6bMSdB77Q6UQi7
         ZoirozJ2zK+vaFOuR0nbEXRN29MQ9JvtZhmbA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874557; x=1797479357;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=j2qUdmVhSRP6KKYX9IiRBmCUZFj9HHmC3wLVO7phFxkR1wjMEuTUzfVdm326rjJxWo
         LFK+MSKX0tPTvZIFQLOuc0BilnUZRz8LHCigL9VzEwzsvklTNthPgDr0RJYlVly4pARF
         K8HFR3Nflo5iGeM3NMeAPk+Ngll9rCxlxGbnSC1ZlY9aHhKBYoFSp1CzHJ9MZ2LDw1g4
         iQ+lYuXjyAj/QY/CEeSkzcvlzyWSYZcV+rjTeaAtSrVrYLccdAmv9mMf3HEvOIZqPE1J
         qdvwzWhvwwm1exmNmjyMg27FTz1S8Rv7qTlPgUPIx4JhqarwhrHbmUUN5W/5jbCkkpvP
         gKvw==
X-Forwarded-Encrypted: i=1; AL+hErHKpQuWVO+LA0IvDlu3JfWcVICQrvrz8XD0Q5e7CE02HjNI/N5/HdkOShCx9g2Ry67C0G3rC98=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vbx1HsCPZCyZbfBdPalPdHHLTTIFAAjrW7ZE5yguzG6swIg3k
	1nuxtJaS5+kD3dr72pepC5bAbMYu5mWG42x+M+pEVegZiLMSqBTstpq3/iI3/Lv1ElM=
X-Gm-Gg: AZFdTZd9JwisLvHZQNLwMm94EBAAfGezLTQDwHTGFkieECphScwqWw5/S1EfG0XJhzs
	aXqT41+EreT38kSaALVMOH5Mr2cZbpoV4h16jry5eQVLJignSzOG/7M6XXfGn9h7XgdjPMlmtaj
	qySrqnjXe75qQmMcI/yzp4eM0hbvF2kmlK8YSzE7rZJB18YMSQTAvznzlHWMl9AmzGldP21fP5N
	76OIefX6OznCZIwro0TmbkRjTy86ORRsALduQxMBqp+kCJU9oqLYLH6VJM0rkOd65DRNbIakYIV
	QoU9ApulVxWoNLdxgS46eINQGF2EUobjFZdiLG9ydBKMI6NzopWc1bmgueu7NG934VvUMPABQcw
	25JaAC3FO1CKNx8yC0lGexqu+nwOX5UrAfPBnV49V7Xbetlx+B3QupL4Zo1qLiNgKqq3ka28Yrq
	GgN8XUFZVTp+RLXGbGodEGtEoy5jIm05qVfDxUsLN8PfXfECjbavvSyLMedhV5wAVRcFAyZpAHn
	UCSkJbGeS4k7jFD8RvlzApYVVdV0t+6mdCbF94plBHJIA2ReZEXXsfevSyaQ2lzSYrdxYji0/r0
	J2VnTzf6c8rjdNFaErtWXo9VjPZkb1PfMdvcT5AVVGVMZIiwM6t0vimv2i2/UVPFS/8I57cK51j
	mI5S/6ItOWAgaqPwako6Q240aSl49GvR0Xsjm6Sd9jtE2j8rJjxcHdntJdjY7S1pg3IswZ05kH2
	Gcbrucg0LGDZm1R9q0mt+/TNZEWTt1inQUcx2m8AKYqj0VXl29J3K4WVOHy2d08r/hKVLlJwRv/
	oVq45goPs51EQLl1vM=
X-Received: by 2002:a05:690e:168d:b0:67d:a7cb:7a1d with SMTP id 956f58d0204a3-6802db43afcmr2717183d50.64.1796874556565;
        Wed, 09 Dec 2026 19:49:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b3asm2366840d50.8.2026.12.09.19.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:15 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:13 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
Message-ID: <axohOZZzSwegDjmb@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Reviewed-by: Chris Down <chris@chrisdown.name>
