Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874555;
	b=2dtrWpPrYr3pxO6+G5hC5Z4Jh0lENxSPEWT3r1GE5/PFeMSNknc+liPIhOQbIP2RFeKw
	 X6Fq5KJWycnTxz8Ug5zSZ+pgybtkvhDuVncazsLOVMdfwrE959JmDnQOO4RxUTvVVIiA9
	 XgztphlJYHK/IlGpuxtnap33f4ej6EAOQFzQXgrU20JaTXA+sB+zjzM5znzYup8Q6jPr/
	 VMqQsZyd2DPMROSqSYtQlMHOISfDdLgCyDX3EKCsiceVLR27OS5hkBo8jZPO+C7tLnGRs
	 2wkuE+oNA4bkFsZiFxZKrLJVA4r3ntJCxu3GRoKlamkaiVMAASAUC/vNt5CxeWWqdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
	b=ws3q2Vmdl//pEdiSzKMnYFT8CAo8usivVnWqUIM6sgI0M2qgDyLfQ0veapzwBXwvaVak
	 yGQ77iuB0VZB2zbZrXAgFOeMeO1NyeGAMDkcTr/AmJjg0rsf2wktV4yyCupDzycjdW1x9
	 MSX4XSOKBphia8PUPaJ0N9ljFDrJ/K8R70EoR3iwl8r/o8o41CBucQxcXgua0+rxVHrnP
	 NS9eMcRfV4DKNWIYLKLLuv6Ifa8dM3kju/4+E25zzzW4Xy7e6nvWe9Cf0UlWy/Zfht4o3
	 Y174I6Yv85kh5Blg0wdtEWF1BrNfuEhHPr76epfyZlFdvUy9HiUx09TJ8Z1iUZ+srZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hyK2RioN;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28311606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28311606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hyK2RioN
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1588898d50.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874554; x=1797479354; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=hyK2RioN1Hy2LPnsOLX5vtMdN01R8pU+4q9RQeXTsP6lkI5kNiwSjOG9bjlecMdYwH
         /9MPE5GVta7efgUhX3pIep3EMNOjMNe68/R5umJG/z583D0Jq1Gs/+d8hRbTc+wAzV0w
         0iFh5RPMQ+4vEl7MIuYYXKp5rBhcKK8IoWKZA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874554; x=1797479354;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=LY+xonvZiKjlJF1YiHAyszTLTIVPxdzzEt9uYw3jno7BFJFySH4vMjUB/doW+Nj5nk
         xroD6nuRNS1kig1DOyM4TwuNoSlICC2BkuFxqSdEqEgOlywG4Vw9hLJatl/idpHaaHGo
         KnqZpfOJbPTJbus10YGstDP0FROKD5YPPG7hQAYf/xfLo2e3HSdCZlL7NaPu8VPErb6/
         Gi76MQzgqxpppFEEJQk+Gi61KavAox5Ni5tPAO1/ewfeUz2r3vFg5bmSA499xGOGZWEm
         snIMQmB8NjsWlbYpoMMoV8VmGX+dAh4TGrSV7MGao9rmTRz5URH82W4ZoWK02ptWWHJ7
         j2Zw==
X-Forwarded-Encrypted: i=1; AL+hErH3QSk9z9p2Xy8bFHQ1zgkl0GeW5Ecke17EaBQNfK7elufZwzzhGO72pQ8rQQ34+wMOILRQ9j0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bHahdfLEYaSzQ4NzJOOgymsZKGyeIOz+jBy3rTHM6sVIi+FSI
	2I3rZM+WZm1zGbckhfKYDCJbxr5HRYvVponRUPtBhWnJOFdHF6zwZw6wcGQ0P2BzGzE=
X-Gm-Gg: AZFdTZcKZaI6z+btjqR5UNcisIAcCe0ylRqN7m5rKeDw0hC0vaB/vT+RujUc38bl16/
	5AIVIeAWH5pP8OmIB2VT9klLDVJXg6W0jy2WmRuiPWNxyWv4bDiVeY5aH7lE+8S/B4wUSwLwwqd
	QdDCHoa12YhlMdOk7kzIxNGFENOwSetbKu7J8gQRFLEVTbYBROkipT+WduoMMILE4XYuiPsLxCR
	9HC+MZIkRWAbkTOC/A41QHx3rl4EKhuUHA3hcXgmI67kImZ0cdcjArx27qgK0yBNE7Kq3dKC4SC
	PPeub+vr6FuJUSMsJTsyfaMkczjSoIpZu19zmNaGx9m472hU4lUuawyrVTrmu/xwbCfyEKi9rT4
	hLzx6UjR2bResJHXU+FH+bGUr3NCYm09kQyLFvllsUbZqZDoUnGJxUfXU0GGOfo+Y75rUOyKZ+V
	5wPEmCbEMGo9RMtUXP5LyuqTHQHM/5COLusorCgZR9NMIaD5F+tZaBYj8vUBqaENCZCrMQUJwZP
	cPTn5hU1Iu5L05OHx+oA89Omqs2IXp5+W3Oo7RrfP5Ms2REqQAETAIXW2EqHsOolfBgpQZzgn5b
	OTLJ5ZwQ2XoYMizF+2V6YkAxE2TTudcIYh4XyuTv2ntQNzNAVag7AiEb1O0Z3vT4w426lBjC7Cc
	pmK1XYCSCP/LqjIrGghl2FKfWBbXhm2TNhSRWyZkBR5MyiX4tBVYBk8zpAkMEetmt2gTMEJK96Y
	yw8jSJbNBvLglQG1y9j1Ud57duxbxehaoBZWPSf/OYxCkhIhxIIVBDsmafySYnAtpE2kUxLIcCw
	M0CHar0GwdFKhpYGf4=
X-Received: by 2002:a05:690e:4002:b0:67d:b6db:e65e with SMTP id 956f58d0204a3-6802db0e517mr1842367d50.44.1796874554176;
        Wed, 09 Dec 2026 19:49:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm19260037b3.6.2026.12.09.19.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:13 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Jan Kara <jack@suse.cz>
Cc: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
In-Reply-To: <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
 <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
Message-ID: <axohNmbP1Q7wu6CL@chrisdown.name>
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

Jan Kara writes:
>Although I have a nagging feeling I've seen a fix for this somewhere
>already.

I suspect it's probably this one [0], which does something similar.

Chris

[0]: https://lore.kernel.org/all/20261112190911.84702-3-snitzer@kernel.org/
