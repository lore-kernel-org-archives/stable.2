Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874553;
	b=vShpLlOtWuYRwGxLp7sAqp2Q/edb58yNsoyt8Rl23p3ZlJM8i46oiZgOSvc9mrmiQAYK
	 VcMGGghzFvLfMOj48WCIu5ClLzG79N6Goi1DBq2f5xK6f6wspjuTo9REh9fh2g1vYaCi0
	 ZTi62LH7jUc7wmVkDKg2rOb36LrRw1nQclwuZFLgdRXrFPXs552fWtd9me2QnvndsaQOB
	 O6QzWDCbKrbmhY7m354t29Yyq+SkGxliHoKzcJK76o9KyPouZdHd0fRsbeedcn7O9/IMm
	 WY0GcNy/VDJfCOc754/cL/JumGgpnwXWPQlJGM8ivhAoVoi5Es5FvFqXQj5aT9HqHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
	b=FAVRuHxjSP+W/+/0141grSdL07IgtHIef1T4eoDmWG3WRF3hk6CGNTejO+qN3dv1K3ZX
	 HbNs2ESW5eRHjDG2TKh+otGXb8s81C/x5nJ7Lv2xxyQFSSRE9VqXX5bkN/TJP6TF5US3N
	 0J2CyDUqwNij4ELhshAvgn1k8QZt/F33sQRqj/7n2sczhu3z2CCn3ajqL6ASuAjEkX345
	 Muu2sj3Zq3hBF5cHhF56wYBtYhtr5uGus8LyYfq7ArsXk1nNeHCusZvPAl8Ga+rzxC8jP
	 axxFYHJ1BGqCk97KNOTZxGDVXy/NR9zkyhRlDr4Qdeehb4sQXe+esO2ZPfVmjDX0lUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=auyqDitS;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E73606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=auyqDitS
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b6fc6923f7so22491947b3.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874552; x=1797479352; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=auyqDitSt0VDEhOpwkq3K/ZrTJ/SVyyFEQI7INSmasyfa+WZNHifk4k5gWLzGCzGM/
         hPYJFHR5CwGCVb6l6Xtqs2w39bMk3r198x8wXbQMeq+8BYBjeIV2RKbIvhI28nYJ/SoT
         W4TM2iRiArCFYxjA8kAIqh7iCjBJTCpZy4t9M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874552; x=1797479352;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=je5+/ux7er2Lz8WM78evg/WemVrHskO23Ma8kH+1sQ200YOPdcIgK/jkkrXdU07khQ
         UG1XhVEh1IIGz3eFrluJ5T+SN6UmCj2rKb8Sui+0CtdMR6o+OwD9GpV5sAQ54AyFDcva
         roq1q+QPfY+cfYEQl3/oeag69EMaD93lFCujeIoVUjaUOlcHXFCeTmOF3mUBF2jLi8Ch
         wS20YswuUT6fm/j0UCKEUXZn9Kx4BQHs74XOfCc7Uo5bd0Y+7JJu8IlJ1Rx6xTeSCvQc
         zV2FFIKJByOwPFIhvoQrnLOMxRAqyCMRK2pRdC8yzSTxT1e8eOP8KmDpUZ4odB02mrrm
         RiEA==
X-Forwarded-Encrypted: i=1; AL+hErEqvhrn8/5dK66Gn9S5Pg8FPkO5bbNNBP+O0hq069elbjdgSILqsVEp2t3F/n3Qh7NnT8yZEIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cEX+KwX7oKy6rCjmVIRZjD61NDFgJkrccrFuObgqnL737f7M1
	J9IPDVgiU5XllVcrKBzkMtTMDvKbLEOauQ63Fges5pnSZObwhnwRoDqo3d0KIeLy6fY=
X-Gm-Gg: AZFdTZcJvz+9dArtI/vFtf1in15tmDyMeET7SP+NLV7e7hcJiy/jXxnaoFcchcZLHl9
	I14/IFdG5IFd/hYHraDF/86J4Kcg+ihNQxeUp0pLPlvG4Oamcjuj647UOYM0++TgQSlNsEvoaH+
	G16PypXQXFFRVjdaIOjOQlFPHykAoI3URS/zHKKRKqJHCFiZ38KzaiiXzJiQcG/UQWkn5K6CteL
	n2QLCRiwKGQaDwJxfvmVGh9AGE0TQ+VMWcOABCMuouinMt76i5nHIEqMSArjCWrGOlukJPx67Rn
	0cgcZHm0yWmv7GT+z4l2VzFOWMSCItcyXhAsYoXZ1vls6nHq4fFirflJpVYRmNGErggN5a+jqG0
	SxFIvcnXihGn8RgG9BLfsFlcYf4jDCiPHkXlZzRKvvewfnqNzUZ6otopIbYonVo2n0BCQhKiPST
	pl1gHXtQqPRnA6NM4UV0mlHW292Hj/Aw6yNBgFwgLtqjNC811Hdw7yW22E7dA189s2jZo8Gs7Vs
	YJEgfU2QvbKzGXn017lrIngDY7d/bUE6a+owbTKvNiw9gLLB4SSiN83RtUy41s5feEFhqBeCQAn
	CAePsMq3o7XsRyrG9xR1wEvIQvv0bHAkRPKPthgtLl16FB5N11IA34Py9wfis6EQBVY0BEyJW5V
	0amW9bNwh14njS1uCJBwKPEMHxMr5sWW/rTTaH44VwbvKC2ULHR3FSpXEYkZs9XlAQ2P3FFJY9C
	d0r23QI/RZN8QiILNymgGtiI5khvZEGvZOiy+GAEpzrdlBiYj9d9+Gbc9GXqxZI5NSvzuNv42X/
	uoyA0jIXDr1i9irsHc=
X-Received: by 2002:a05:690e:4006:b0:679:941a:5b74 with SMTP id 956f58d0204a3-6802d9272e9mr2501265d50.9.1796874551778;
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13cb2sm2372721d50.21.2026.12.09.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:08 -0500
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
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
Message-ID: <axohNN1Q9qF-xuAy@chrisdown.name>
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

Thanks, I've reproduced the WB_DONTCACHE_DIRTY leak with RWF_DONTCACHE
writes on XFS while compaction was running, and have verified that this
patch fixes it.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
