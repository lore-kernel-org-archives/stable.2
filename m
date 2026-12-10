Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878212;
	b=HgwIrcQezBeT1pa9wmylA8EfcvRnYgB4Kqb8+/VPsmGurKxkpG+Py3kW2Q1yA0qvk210
	 LlXbdJhDgU/5hD91Xurbg59aLTcXlZuI+Xf7cVVSZj0FHJb0dMiHLeWPTa6/o44uYsq3x
	 LOV4TRc9HqpetIGRBncpdvle35Lw5USQ2W4d+EREQOMKIfhcWns02K6aBtejmBiJ9lEZG
	 L1YHn9PYcccWcIqP/2lwO2oeHHf+FIJgEG/IzCVv9OuBs7LOyXyEGQcGEtektcBHq02sp
	 Ryf66KGor0gIBiiORQSssTUeYa+Bk+TbYLQ/1g2HlgNJDJO5Tq8PpUufancK48Kirag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
	b=o/Ttx3hcfC9a0S3cGunpboZZlwrYEKVQOVEITjMo4LP2JqJA7sJC3YnZEsAw++gOkXZ3
	 z91pqsbVeEnVP0waa/zde09Klt/6fvrdy+m3KwOAHRFEWQWEPSj+h0OnJvW0BEM62KtNr
	 WXAZBwopU6Hr6qtt+GZ4Ko43fRX4+H3zl8bUPmw2dilQuJ0DiUTAdphAJbhAXqK82esNj
	 PnMf5Cz8t24emSQffddZGerF9HOij9wEjbWv9dkcEjw5YSF8f2aUkbKYRH0yFUuMUbuWQ
	 p/+61E2i7pPNgrCNnZLeYBrA27VZKSzss6XpOrpYtdmYIzdOw9WOxaZOMXt6SisdnIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=n3l3hvFo;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A286606A330
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A286606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=n3l3hvFo
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5981c4834so15105677b3.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878211; x=1797483011; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
        b=n3l3hvFon13TNFtq4i5wnge6Vx0V7Ub9QyhK9u/fzJrlIjr4Jvzt34Ub+UDonI0kcd
         4kVXETmRHT+3ZY/VZnErjeUSUnPDXmCYA5PUL1ZLKwZrzzLm3/YQosHo98UKgkl5StsS
         7iNT6o1YHjJ9dQoE1rAxkX6mnW/kIxq/JrJd8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878211; x=1797483011;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ExiTz472zWHxkR2yWVNb6rGfoPM2XlRdCcTxNt6wGc=;
        b=sRtrph+bBukSq++4XDwxlDtalJjiAwRPu3oRLLUz7y9cDpwItLH/dLepVCvtF4gfyu
         B6vWPRWx8VVjvStB68HK3hSbiB2ZurTViShEPmwtPMjjLnNuPZwgV4UTIDDB4y3ZBYje
         0ifZcw7KRvovIdKVIzX+qBgseW6nqBY7/bWkQAz2V2lIQO97e+DbAvhjac+Z2DOj5AVl
         +zqJSDtvvMYZWJsBDdnQIAXnqNRsVPSjOyAD2IwKIoshSbJigKkvFJAN7zgdubOap9y+
         JTJBkh5v4fWnCAndMMY7suMApxzAvivzL87vFD+kN+Q7BLs/zQ4y4UUjo8nZm5CAW+IS
         eANQ==
X-Forwarded-Encrypted: i=1; AL+hErHjsup7z16sEi74L5jHDWBPPCjqkJizXbrOM1MCOPUwg7ycRFPRI4SS73dnc5RHpruBCX3UsEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i3HAsJ8iwiaxYyZaKFWGvpFOUvjBdxx9cRiIzPBbsqAk0/aKh
	7lgLOJDpLrtbCiO9iBB92VvUKRas3paXm9PaqAxE+QmVSUw9zmaanPI6kneQk3MmJcA=
X-Gm-Gg: AZFdTZfTFbfXc1eWfMT+gxI2jfskftvN0PMFFDbgx6Y/UKEHfYB+s+u4DII4h6F5GwR
	Mozx2NxrHV2T3f2qF2o5G2P3AHkaHQcFbeBhWC6PC9l1IG3vxJrORaX28tCEAgitZtYhYYg85/k
	kA5SCNYxPbTFcwCo1ScJ6ekcj6aauDl/KlGSoUNUY3vbsCGZ93Ipmo0ED31TmST9RLbBCVZpG6/
	d7WrXPWRcHnPfJmA66p9rdKlPNLv3VUrt89o+CTMZpkKSxCDSv9hmKhDdK5agtvD5dHjpWfNp7j
	7TWYYkSXdT0HvDDraSXarfnHW1aOd8jwywZLT/bvt7L8VGv0EOkV6xEFNeEI6YMXLjIc+wzsgQt
	On8VipB7CBgIfojx4021W1Z2V8jW9CKcln+7a/6ZILMc/WeQ2BlAkVN9A23WLX1SO4tcvLKottp
	JJTC2Cv88l8g2tXnR7nuLfQbZX4K8ecN52tf2Drdye14GSi4fJsn+Eqs4nkwDFcb5U0g2VD3uhU
	m3dZhyVcFiHg+r5F6KbO24Vm9QeCnjiApLMWthVPJKFbhSLdA7CDHowJlVcTDsaHWRI8L9tdu68
	BqIoFm7MPc+YkZmC+D5pJLjvzMR3URVo5H6RbzzhtXtX4y28xsckqsqm6vndLm0SuXFL7IeVf3o
	9pVgVEXuO/sO7ozaHUSu8TE37Lm0orn1B1Bs7PuUGjKhWPYrB5BHTqaNoabYiuHfcdyIE80l6tc
	axF8saNQhpC8btEXRRlIIRssRkPWj7N9c1Z8x2qX0mMHUb3ijGxgNPyUpeZ5OPLzqRhx2PtwvOK
	yHx7l2RZO+3fpQ3DZo=
X-Received: by 2002:a05:690c:1b:b0:8b4:f24d:b702 with SMTP id 00721157ae682-8b735a45926mr28346877b3.10.1796878211455;
        Wed, 09 Dec 2026 20:50:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d889sm19666347b3.8.2026.12.09.20.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:10 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:06 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 3/8] sched/numa: scan read-only file mappings in
 tiering mode
In-Reply-To: <20261210022805.3519876-4-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-4-gourry@gourry.net>
Message-ID: <axovfphyWRymoKu_@chrisdown.name>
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

Hi Gregory,

Thanks, I've verified affected pages now get promoted.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
