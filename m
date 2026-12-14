Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237189;
	b=nji3MToBNvMFVq/kdvCfhFnzeD39L5UeYt26Dbqnz+u+FD3364gpRoFJl78ENhTRvfXr
	 fp6HIMWZoKln1Jj5kRtIQ/9tlzmjVxVH9MEM9964CHRFGs4AX0k2YOhIaTskOuk15egH6
	 MBpsbXpUrzCVyVv6ZLm08F7pVJHGX1xN+vTsUQ/jE6xgWlLb8tmhxsGVOPuaXDGRlnV5S
	 xa8zRDyh6VDM7HqAiIcHLEtRKNRwwqsjI7fB18KdLWJUeyDrSgcf/PlhvXw470avNaaU5
	 U6PxKNdeVHibuyAeTbN77IApl5P5CP8dT4H5akhBDk+CT+88crlb6mW7l3V/J/udSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
	b=Bd7qro3njIjVhYzVViRjq07sMpiAKlQDWccAQXBSsqy59aAUgIsMEeY50S0O8fMIcbXx
	 UFhN8YH4mAqiZT66PJd64AXwxJwv0GpKTWzAY1Hw6CJ2VlKA4slkyHyMTxm7ajRe2Rf9k
	 S9v79SV+SP+dUNq6GfdNS6/iPDB130ixdHDwGSd9sgIjjBvg4ju21VXIxmE5DpCBzkDBY
	 nc9lsmZ4hWT6mYOMmvyOJbLHL0ryeXw+M7HdungTxj2Xcgn0348hSfWaYpYPOk85Q8eBs
	 /cpSjRWtxV1B/+e46ZK5E2/Pe1jiuFpFZ2mnP0fZbJwIkSI58X0IErdLVHeqwML0bPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qwrDcBe7;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CD3606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qwrDcBe7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e47347279so1804869f8f.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237187; x=1797841987; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
        b=qwrDcBe7eMyuXpMoGQxHFm1eRCCvuZ1S0hYXVdsNF47WS49dasbac52SAb1uC1H1pQ
         y3TiYvlNosW5M7VJNvLqwXOrcj3+Qati43Rk6YeJS9z0Kks0ApGg+ehkdjryEh9wMhFp
         mNsF8UF8QUPW812fLtogQsuTS7s4U61bdDO2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237187; x=1797841987;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
        b=p0lRwlk2Waxhf8AIOXZU6sTNdYk3MY7qsmwohSePuyDQm+rfbIW2e0+X0H30eczbnu
         +A67CVyn/Ay49NII9Zk235coEShIkrojpqYYNMA/DscwZqkQPRypGk6Dh70tJiGXgWdL
         KEUqbl2BvbslaRhmh8zcfdrJ/0w4rBNsev7FYQ2n0YdKOGLf3Bn7l/sG7aoAA6fnfNxw
         NotIgv96Y3Sa+FbB1I4FQdcz9kVG7kTe3JQnizrhKeww8W2b7n+QgweGE3YkJYhjoVkl
         qDYXIOt66t3buX2Xouczpv4uBZbjquXgsMrKUN9whxUuZ8+2NEnpXe8njZzcOXUrLa6j
         Y3yw==
X-Forwarded-Encrypted: i=1; AL+hErGS/xxOIes7wh8m0W6M7GTrDWRIujG1AS/PJpZlO4jDlWQmd1NN46btgdLYN/JQXyv+JcP+B48=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdB9gdH7iDxAWZptS9ww3d8B7xWUX6ip/lAY+HKzXHD2F4peZo
	Ul7OBUjyRWt3tgEe+WV0T7Lx3cRojdkCOMTNmDym5E3KKiG+x1LjHO2j0Ndh1SpmP4Y=
X-Gm-Gg: AZFdTZfWel/eZEVreA0oFApCH3swRPjPni4WNS3wignmj2MaDrODjtywjR4atInaTui
	VbKijxDVlGhJlVlG2oBp6pbR4RwJznzuYCXJ/VwxtevHTb+hKAhEsjyTk6s+CEyxse0wRSsEiLa
	bOlsm/8aMgvrLH7xXZjcyuy5hrDzdafeQWRWHgIkrH9Gap50ceQHw9AS0mU7C5f/YH5GrNYAjHL
	a+wBpCljUgKLYZsDeFk81/BwRYVZQQy3FNXQHZ0JkpU/O8nXDgPq1zw9PlK8XslasBkV43GXxCW
	PoJYNpYmspkJ8naSIVdtZNUGN+23qq4J4ldh28mCqBqiGtzq0FyGpf2LGQg/mGLSY9bUm0Dp76F
	FniDxKHsVflMyjObdu69D7vxEIczzE03xSePUJrwi211/MBJbVZihiiHZqzIB4FJsRb/+77Tb5q
	P6UwS2qfERGyi71QAUcnJ4GP+ZcNeZQEGygf1EuyVEm08eO9t0LjeusLDjHYR6xXnEw1kQoW2NZ
	EYwbHTqR40Nm6q84nNisLFoiSWJPvclZwaXoVCYcMfsXmokcrc5YMWINpETT6qV7DNATDnoHYiE
	nthFfXWX/n5FwqdQyNO/eeKHZBPBw5BSWkeBbxAdfYi1YmWHvyvxQEB/psOxv2LW4uCqcsWkpco
	nmMV1hrJMCVEzjqq8sWJAehddjlHahwg9fZIi1jvHKs84XJR0+iveHqDQwKntALxnZ67Dkx+GhS
	jf29A7nuRMsryAlnqrLRdF1HfG34/TZcIUa6QHCoE5ytKU+e7UIwvb2nlj9Dy684FxiMCKhQRlU
	oaD
X-Received: by 2002:a05:6000:2502:b0:4e7:3a6c:906a with SMTP id ffacd0b85a97d-4e73a6c90cbmr3595349f8f.28.1797237186936;
        Mon, 14 Dec 2026 00:33:06 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm8546303f8f.10.2026.12.14.00.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:33:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:33:03 +0000
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, Sang-Heon Jeon <ekffu200098@gmail.com>,
 stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>,
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
Message-ID: <ax-pv95mSuQP7oBk@chrisdown.name>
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

Hi Harry, Sang-Heon,

Thanks, I've reproduced this and have verified that this patch fixes it. So
feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
