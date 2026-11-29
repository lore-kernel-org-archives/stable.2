Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978814;
	b=jNf/KS9EVImfsL7tDT4/noFuNC0E9ayqVDib5bTfLpVdUd+IOQW+5w5b2C4Jy1eBuGio
	 SZxWK56WZIek1cXqnDzTjwJ7e2y51BfLW8Vv1HZn7n3pEKbay8CIi4sxOFRXNxbMMdPg8
	 rgIs2FU+0wv4iIsaAGse467AvHfuz95jx6CEkx72A+AFH9GiDZ5QB8ikos6XYblm4+cBY
	 i5zAetgrw1NAV8ngE+nyjSQKM0hI13xJhxrQiwSkz2Z3BIZV8AYMLxRLHgDSsuMWUhlMI
	 wxHapGmPJcxfaFKdyzYTKtZN2dSlpSvcK16XkT9YxtP9qoYUc7u/TJP4WvJ5WCttmJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BYJ/qsH7uWMawtLx3E4CxsgnwS5Ckg+FBVjfL9BnZqA=;
	b=q9KB6OSImpiJUh7bUnkd8KXCZf88f2pfeMUBPLEZCL1rtP59S7inPTvfsTzaczcThseN
	 1H9ONU+q7cGjaiRo9odBnN7pWFT+vPdqegj1GbVuz+Xzq0dVlLtOlWA9gvtzenYhx9xGm
	 ooWTMVJ6kXAIzZqUJMmKsBNY91Qeh/lNBzO0YwZRlK3fwINtrq8o1tLqADNYQxjXDVz/L
	 X5bYq+XVi/cah0UJihdJd9Ko/rav6z6bjxkY/wVO0YSRM6PxuB06LX0GzFfX+OzQfCdmO
	 rIajwens0fIO6xweK5mJCrOcgaV6WRZWz+Usp0kpPaf9ZH6SA+u4DIVYmYQ3wI1wOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SMzO/2Vt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246FA606A32A;
	Sun, 29 Nov 2026 19:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMzO/2Vt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD2A1F00898;
	Sun, 29 Nov 2026 19:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978813;
	bh=BYJ/qsH7uWMawtLx3E4CxsgnwS5Ckg+FBVjfL9BnZqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SMzO/2Vt+RXNXxj+P9vLh9ggsRhv3zdKcc/0JJ+Z1o4FadPnR1nTUrL0FJvTIESuN
	 lJhrYt68a4+VqQ0RbHf/VOTPjG06FiWrMj1kA3DXgUB1Hj6WC9BTB+mc1VVhnU2unX
	 zXOl0zd2eVN0HcbgrGBMSw2XoFovj5EhOUDAzWF61kjqSOPDFcVimNYzoZ4fzDAznJ
	 oqpyHtzlno+420dbEex9Qy7teR8VQz9FX2P1mFVEFVdpaNTGOE09FkTMM+ulrdMHJR
	 xAx48aJVLSdzTRqeIKRd6sRLjGtalT4EtcRP+xYRGcsFYxcVetJBkq0MToy6l+7XHP
	 Wpepgu4t8jQTg==
From: Sasha Levin <sashal@kernel.org>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Muchun Song <muchun.song@linux.dev>
Subject: Re: [REGRESSION] 6.12.y: HugeTLB vmemmap restore corrupts LRU links after THP split
Date: Sun, 29 Nov 2026 13:59:35 -0500
Message-ID: <2026-11-28-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <100adc4c-d19f-4678-b009-365e47c89c8e@oracle.com>
References: <100adc4c-d19f-4678-b009-365e47c89c8e@oracle.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I propose reverting 4b7920465ee8 pending a restoration change adapted
> to the 6.12.y metadata layout.

I've reverted it on 6.12, and on 6.18 as well, which has the same
layout: 622026e87c40 ("mm/hugetlb: remove fake head pages") isn't there
either.

Muchun, could you send a version of c7bde43f6daf ("mm/hugetlb_vmemmap:
fix incorrect vmemmap restore in rollback") adapted to 6.12.y and
6.18.y?

-- 
Thanks,
Sasha
