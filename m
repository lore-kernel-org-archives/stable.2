Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878205;
	b=KNBBhSzxZw2JFf3exlEemY5MXY0I3A0oX3m4Bfj/V9Y7QvWq85EXu9ZGKcAUwessrD31
	 u53gCRv2zBaXJIOaeJS/fnmtJN1EaTqZ0s7kBGtWB5h6+AbQUnoX8+H2HNdbZDRiciWfP
	 VjHju6M2DtyOVUnomxF7egZyU2PYsGgp8JSDFZXDe/7TsBip+yjqEFINN0cBwvnZ/I4Sx
	 7M98t29+MMn5wCggOXAzHLGOWoDBdr8HGAvID0vRWhw4KCcoeqeBaYqJW1fO9pSDRuftw
	 Lbb9k0ja32NMXlhFwo7nxBttMIdwOyVvFZBG+HGHjUz5msgoYMX179hfNxqUyUPAXvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=PnBRRqz51Lx2CJmDUTqElyChTpRQQVY5O6DPWYe9RQ/4ulerp6nnuBYEV5lwIGzNvqUt
	 RK+RpmE9yilG9LELDtwnzEj2djkLCSjbd1+TGV2iN+V3X8k1+aHzgDgqKvNIuOOp1xNCf
	 MR6DeomauknrsOEExnn67OQ22XqjHxsRIVSCwFYa0DPtp6sd6YPcnB/x1+9nYKs8UACL/
	 ZXSsz7f2BQmSxbuugkJ56x674JcQ3S7pcqp2dtcsMhRK3T5WtLdg+mySED95uWxs1E6aj
	 JeUfzpWZc9yEWCid6DY/h2+3txlyqwEVO8qqtqcCqH9+NrBCRYrelQZyYlNxtM1i7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KLw3ZS8l;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570A6606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570A6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KLw3ZS8l
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db6d4054eso1679069d50.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878204; x=1797483004; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=KLw3ZS8l/v//B0zl8mVeJfJ1C0fJAFEpxPm8S3nqXqEVjlf4lyc5C+6KZ9lh9CbqgY
         9vAm/vru3e7lP+3lyyWrom3FZPmJsIVoRd9dwIUU8GpVL4Gg22u2SSj6RAhxQHWMcMGK
         SSJsp79QjxUSAw8oY+Ma3NtKbGq0Sy7I67doI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878204; x=1797483004;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=hcLauQ+cQv3S+nr3Vfob9NFJBN/9m6ZFB4jybnHmCGtH7pnQn1BFbN3Dg/ju8mzrRR
         /5GDfyaAIL0nhJY2CDQS/4ovACkCp415SbdYtZjDHUnwKiZ1xwmtfaiXV7tVetVtitP4
         uYayWgOxPnc+w1XzdmpCDOiZI6WAF7/dZN5unL8Y/r746QL+s9be9KfwwSLsxoojtf47
         +RIAZRfwtigt4ut6NnWmTRD/1Be8rNyrF0KlDM9kriR5XQysfFwr79eIU32WtETY1pwo
         +z4Kl12XDVVaDBqX373rz3JBFIR60tlb0N7be6ob1SoYrB7Al1VlOiwgGq8o9Xet2y3l
         lvcA==
X-Forwarded-Encrypted: i=1; AL+hErHe+M90M04wA4EHoeenFqca1+2geaOYgb8NorCzJIOVPL/ZejutzctCSn0XwnZMePlhztDglkE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K14MMVhL1mdxOHQHXWCdm8LABy9Ctj5LRT2bYD63HS/wNCjZz
	FMTxfacMa4itkJ/NUj+SkNZlAY+6iCSijzHXFc5m9qWtVnKm0US7eXFFxPdOXFRCGLE=
X-Gm-Gg: AZFdTZewFsFmfX5QrSiVVkr1RwvRutDpzbfycvZ1EkQqJc65Cs913xq7jXA0Ac1Ofeh
	HGtWV2oywqTgtIYDTy7AHSKoargsusPSIFpGC4f2zWjFqruG8MA67KbuBTbOY7c7VFTwe4ymUsv
	DeCvJfe6cTWmno6LMLor2wFsg8ekhd1vjPuGmHwobiV9WzxHBcYP1Zjuddd7nmaMq8r5mSTJD1P
	3OeGnK14NNqMP/xwYed92S+Ybxc7ykMeVcNe3CwQl0udtvtxqW3smU8x7jCGTtCa1n/8opQTnuA
	qCgM37vz3az4pyrwaGGTf27F0M2fiFG/m0LSQO7yR/Q5QJ+AOwKdW6OwkvniIP4vd2IoMOYIh4Y
	lGSyNTDEbxs2ZcSr3OT+lUA9eeMlu7qTuG61KIJspNdyhAkJldgPH/1M+cqVT0M83LQtmY5xNPB
	qCkF5MDhb4z7QFMXDksV724PiSrjZwN4DxIxIApWxkVDKe2sqJ4ZQmnKINvMYBrBVE4MRzjqJds
	a3oHXZLndoZw/YGnvAtqLsj8id7BBrxedasTE6nqDbqPcodusCmPOJ5suOkjxoaCHOLC3WYfpmP
	+ZrKuB+231sZtfma9FZOvCv6/kb1JyvS7gDYXiW7e/nd6g7DYu2KklYAKDTKUWUQfqPDqy5aPJ0
	IHXKDN7+HLfhLXRTEonub9768eTFsWxgwPzkwD34wyne8MAda2GS3HqI18lK4/YlcCb3L0hV4m2
	2TT6PnoccvK9fAHPbMX4knv8SnABANO29An4U67YhX4MRSydaYux+BdNwMapW1lPUXQLHWwL4gY
	TE/x1izv+uXFTPfzzQ=
X-Received: by 2002:a05:690e:12cc:b0:67d:d80e:bde with SMTP id 956f58d0204a3-6802d926cc5mr2720447d50.8.1796878204285;
        Wed, 09 Dec 2026 20:50:04 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b2fsm2394234d50.5.2026.12.09.20.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:02 -0800 (PST)
Date: Wed, 09 Dec 2026 23:49:59 -0500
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
Subject: Re: [PATCH v6 1/8] mm: support promotion-only NUMA hinting scans
In-Reply-To: <20261210022805.3519876-2-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-2-gourry@gourry.net>
Message-ID: <axovd5bA__C--qxO@chrisdown.name>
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
