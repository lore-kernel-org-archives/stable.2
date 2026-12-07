Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653244;
	b=qu873EukzCJDNgk0AiXIiQJ47jMcGT23XN9wvfPF9T0Fq4giezmL3GHQnBTjgmlu1hyu
	 h5YeMBcR3O2WPKRCrtfS0sJNaXUdyX0Jc6/TNQUjKtH2YrTM7aU0O0W5bDLX5MhldMfCu
	 hcS16BSQap3kiAXcYXZ02NzXZwvMA4+k3vkUBJqHggoFtUgdbUVCUCWmjzGg2lIalr3/X
	 ELImcLrydL2QL1J2c6QTMTEZdiMHFl0qt4QPkdd17G0tCVOw4NfawisL7TNx+2BUWAT9d
	 yR+Le0mgXQETsO7WQDrjfF+38lpHiwkPV65lqqdZhBkiibh2iJRl1BfyMXmohWtV91g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
	b=2/DrD61L0n1rOY2ueLVRxS04Lwz1cpsUIR1XyhPTkffWC/aS4K3cF3lCwkPm2CjQIA4C
	 /3xcsSAQ9BJ0Y5jCeSy6v8IGa+UuO/bF4asZQ+JBdQPYYhGLrwm53Et7ZMrNDfFu7i9sP
	 kZQjZiWRl8XnBjuZrvhFLkEXVWsWmmdXpccHTkmQkjXcFAwW32ZfRVl/1EsR/E9rqFsmb
	 7JJPGKxSX84pGTpwgEq/1JB3mZrnGOU5wPinn9iqf8+blynr+DJCeKgF4Lhd59W6rLhVg
	 lrnU1j3bWuo7ipl2BT3NgTmmya198doq5HBl/FsfKvC5Ci77X16ok0y4N/R34+cWDiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=S72Qkgrx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEA8606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=S72Qkgrx
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552751333so168314866b.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653242; cv=none;
        d=google.com; s=arc-20260327;
        b=MsIkDXpyBfFm7uTOMTLBaMT68kSyQ4MMIEZxKtYgw+QAg8wpg7GgTz5K9swTY6vska
         QPcDgt9efkM4Bb1LhoCgcphuOtSHt9KGuEKQzP4NhW1zssVbSL9LoexxJXkyXded0m9B
         GFeSWfPq01BHGPTiSxspZsx9G4r3HRpc870k6E4BpOHfAcGLwvDu6xCyeJRJY1thoHH1
         CWi34I0++4b/SFCoaKUgU1i3nT050t0hlRtCnkRGcMPPWufyIyqi+7jziChRqd0ddqT0
         nwzkwHvVTFZ6y4F+ECXvBBsyW9EvAZxlhDn1XUcwusU7XeyGS8mpvCMqSV5QQDQ9Dn54
         O6qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        fh=5rJOWQpAv6Q3rrN8c91cI+fCQ2/IlueLQVLdjqLA8WI=;
        b=e/EZ5IzEuA61MQCdQjyUdnjkQ4Uzuz4vRqjGlzC0+XgdrxHnBL8VTFAs6ys6O6JYvp
         QhEhJ/qxjz8QRadRh9JuFrukMy6imHstdMBpWecDqOn/dmwnEaKgaKp3HfNjlowMC3PX
         NUPrTAyHPbgjQzX5iTIUWuVTI4iiyEFHbuoqnIjk+tkwfFbiWDfBBWxw5fpdLiIpSuZJ
         Tkri49nHdBv0YOX1nxXlY5ojfxeWH6r3oyjvcPlAK+chmtR6evQM5KQcaX9ZWrxN1Xmn
         MhNs+4iEEnQ3mSP6z7wCKfJryM/vTckfC7FzNFPzdQaQqQH8Ci7ZxhEY7AzZG9y4La7s
         Ezbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653242; x=1797258042; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=S72Qkgrxx0z0RiCYV+eqIdrgb6xMMBnPvoJ/AG1nbnAbDtL78Bn4fbg7jproCPsymO
         b2fS5qGEakC0H88pbynM1aJ0ULm+EZg8Bf9FA8A8itAU3mzL4EbDx+rSK9dC5j1ZIViQ
         GbiNhhL4dBBMvmxq600byep9Ta0SxqlXtxdeWIOJ5mQpVTn8BY9UK7KrlzhHL/YoFSB0
         bi5eNj6Od0rSYqCvRZSzu3RbfynTxurrjb4XuCKH74hwlQNkAXrSVUy91oN7W93yb/9G
         uqL79IYZlG+J6uX7mjLQewfdvQseAvnnDPBTaeH6twJQ+DUeXr0/67MRs/FbGGPz2LZA
         6Hmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653242; x=1797258042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=gscoQlMTsPOG/NtZCM8Rbhhv87MND3WtM9FsB9swoybAyFSWn/rJb+ZXmZl1K4kc7T
         1NuYVf1lScULciyjUYOZZVCMOiQTGP2vZCZb754Zg2cJdPZYA6n5VbOAyd+NkKwgLPwL
         3OXVf5UKfcYCTeFCsc4HQabLBjZbLmXe8f4naquUwvO3f+sejon2nn+hBm9eQWdTdocs
         wMj+rsFPJVqWRjxjcKK3dkBJW1tqmuf0KqrEN84nVaSQpfsIiaEv5K0ixAXxbopqUio7
         2I5x9AvpIqV1abIlElWCm8wqWXjHzzF11btnhzvNKUTKtFc3Hsl+N48OoXD6bHbpLHDz
         Wgdg==
X-Forwarded-Encrypted: i=1; AL+hErFa7iEzac7fVHNBepbSu+q+k9bDXTAX8GyJ26Dn8Qvdzo7DOdQUxsspw9uKQShwyZDF4+4OdYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S+wu5bdXTZCsVD8xoMnf5rwN/GzR6dYHiNJrC+jX4BUIwJkCU
	T6RVxmkyiUW31R8mZxqPeDzbYLQznVjl9oTj0cTYdHSlUttt8v9iXFpe64ZLc6EHNJeXmPqcpj3
	pV+UCH1cDCmmOCumiDjoByLeWiZyfFfVI1WvVH2LL1Q==
X-Gm-Gg: AZFdTZeu3aBxWi+1tCPJbvNhss/8zXBpFn3Au4gerfYYdF7OUKW4XgRpTDODBYOTfLg
	t9AGfkyjDZgEiRBAHnrRTWIDNm9cd9ywX8xjhZdOiqPS02diZ5HMunMlj+FIL7N8iNr+KIDHFyv
	hpMg0f1aHebhPK8xLmDmTlNx9BHOT3G5MsZTeWWe+rN8Slqfk1oWwdSQDTTI0NuC38NkNmOsmDf
	Gi+rXQVd68WJVBYoq8bGtMCbNlnETnL6wjgpgtEspMyeXIdMx97tGfYs5bwB7KIxrdxzi7DHFQW
	ZRSZapKXrOAVCYOEwtSL6vlwXEqQAvFg4Gy+1VCBY2Dpux7ESirqsw5JxP/S5vGMHDoB0i2nFd7
	djBVaQKyZ+dC1tFQJr8xipfyPDJDeb7yOEp4=
X-Received: by 2002:a17:907:9603:b0:c51:f967:649c with SMTP id
 a640c23a62f3a-c52624e2ae8mr744167666b.8.1796653242237; Mon, 07 Dec 2026
 06:20:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104236.4179425-1-rmustafin@cloudlinux.com>
 <179551712630.3135.52212996809224784@kernel.org> <CAG6=z5vW4aPe9f5S_8m73oKvEkxSZySc7tJJo_hbK7F-bL3ZJA@mail.gmail.com>
 <axZykZJDCR2qwSGp@gauss4>
In-Reply-To: <axZykZJDCR2qwSGp@gauss4>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 7 Dec 2026 21:20:30 +0700
X-Gm-Features: Aa3M54p7qfUDGfUOxN-BdcnZLktbFnPjNbZwDu1QJ1oe8GsNGU4Ek2v-KwvbuW8
Message-ID: <CAG6=z5t3qqUdcQLu0sf6gHLV+4bXHQJGJvGn7rU_f7iFoWpaSg@mail.gmail.com>
Subject: Re: [PATCH ipsec v2] xfrm: use the frame's own socket in the too big checks
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: netdev-bot+sashiko@kernel.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 3:47 PM Steffen Klassert
<steffen.klassert@secunet.com> wrote:
>
> This one was removed from the ipsec patchwork with 'changes requested'
> before your reply. Please resend it, so we can track it properly.

Resent as v3, with how the bug was found added to the commit message:
https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/

Br,
Rustam
