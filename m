Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798810816;
	b=VAZsaGsyWV3Y4v7Adm6K0VpDLyGW/AEivqPxDAkJtn/g046NkaMo7mlSGYUNwwDrkG/s
	 p1juKjAsg8wEjM6D/AphWJLI2If1QUp1dmpuvr6QY/RYjOXU12hYwlI4+gOCYMbFLvqtX
	 08IBgxWsSOW1BClviz1cmgZ3AZRohtUC2IUxrQQecckz1jKvlitfzXU5lX4bgL/kQWYhT
	 QOz7Zdd9A3HV6dVgUM7t3Sr2s9lu7L2Gc1cGZc9qjQa0HKUWWn1w9ywUNFWH4T2eBCVS2
	 bUH0At5td5WUqzRD2QZURPiN/88TpGtl+lWI5J9lMda6tKoeGKWa3VyJ+8954Vxn7aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ORcU/6gMLDszb8iUO2MuXWl8S2MeTtw6umzCWRHqrag=;
	b=Uv1gVM9ygICEdTF9yJG51/CkTXOHkBKQzsFGg+NccudUSTcHrgtZKT4Fh3EP+SljhzZj
	 SjKV27DeSTVURSU6W39lO6p/TgLzjrxqSOFQog/mNArP7IFOLoU45WMJVhjKniMHEq8UU
	 MGU2MnkMVlyYkzorDYqvn6yUQZ8vEQ/wepnn3AJtnqUWS545y0Tv4r/J92jL5qFgePCoW
	 oM/L/CDHIYDdMbycl2nt32ViavJsEmhCUYjrZFoKOzif7Pw4zoTJzir2s6aaVvqrZZS4X
	 mLahqGNiADDzOfOM9sf2g6nj+PfFg646vL/VZ2QHp9WvSNXbTQ7wD1+iqDoO5hdfUFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVMIWjeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EA2606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVMIWjeS
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68226988f6cso5806329d50.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 05:40:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798810815; cv=none;
        d=google.com; s=arc-20260327;
        b=jZO5FLEnM65O9al/+Udjne3bXC7AXbqH4Ehs2TfgBW3U6F+riSlgILd1GnwaOmv01o
         HpFBtDNeoQmqjtdilWIjBwoRrGWgJGMWl0fdwhmGQdPQcIcp3hrU6kVLbiwZzmLKAfYY
         9J5SJxIzaxZIuZhB0NAtOEmb0IUY92GV31F/6PhbYaem1H0fAwfCrNRJ0AGW+aD1/mF4
         Bevx5sQ8CugjM7Rrjrgr8E+wuEDfDXqVeVGYGfapwIRLqoXW+c0h5BXP32L88HXYLhTM
         JKtLejzu0Ne9/6HSvQERFyqXa4TOtQLe7XFjUQt6yFG8vFca8qTKrLicCxDSEeJH/IW9
         1XqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ORcU/6gMLDszb8iUO2MuXWl8S2MeTtw6umzCWRHqrag=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=ZK4wTHkgL/StCAPZU2wuhMUwG6P634mdAYWPqREAMe0lgPa7cYgormsoIfxvs0bvaE
         G+W1d2kE6jtjbo1U/uNGfrljSyk/QGuKqpRyXGblSMmzDOnbM3wWRYihPkIowlfTr/V1
         6p2QTRPi5IeuRYND9apgRuuaGd3AjAC5O0RkFvunYKqtSpiMR0vqId8c0GOnxDHmt9Kh
         Hi2tkKK6PXW4gyzUhmE9i08GfkelQgyJBzOXDl/hLmPOrsk6l3H6KWZQ915Bp9eqa3lJ
         Bg0Vywf77N03CdJo4D1tYQCkjmGS2imiM43t9HAb+Kfucduqz2N7ooF4vLsmPu3/2hbs
         hIMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810815; x=1799415615; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ORcU/6gMLDszb8iUO2MuXWl8S2MeTtw6umzCWRHqrag=;
        b=wVMIWjeSNbf9Tk1L12H2DdCEiwswd4IH8k0JkpnUZ+trg9noSGjDCP9pyo+irb8JQu
         7Y9lozq41ymkWrGWy8eie0KmT/04aIyjOxwquPw4NSbk/XRgCuangHX8fZbzlursi+ee
         T5D0E1M6vu6LTG8UteOA2rHOQ06cSJpBmQ2HhXmoMulZiCHfge12N59MpbhRvOZGhX0a
         cYyIiO77c6F4EpGgsxqH+mQoMsbHoAC4MJRkA6M00R/7aymmpwEO61Us576qgZ+uXEEr
         ky9YFZWm1oWbjSq32RMSrr7QY+t8Gg0wjzYqkUGAdiVKUJuDsDRbkkECctuu+QjkzoW4
         AJNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810815; x=1799415615;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ORcU/6gMLDszb8iUO2MuXWl8S2MeTtw6umzCWRHqrag=;
        b=pffVHwMxMd9DJeyMuFd2PUNDxRqZXQaWtl++eCgInuJn0my5MZdfljbKg1Kblek4Hd
         5PHQkfGVF+lwBNA3XvrK4FxJWT4byDFwnPq0b4biz3TAP8XkB5Ec08WnUAfKzABuUPTE
         XbAv4H8eKn1ql9SvcanEeeHMqmUQDX0BhbOVVZGp6lEJiqgMim1L7zkkIHHx8LbeAFY7
         9sKKPAvXNff4UVsvlLYlWHObPI+TpCAwriYDMDlYvswtrIy0XeNjUnQr5lwcO9AaP0ZF
         mHBr5LXAI7JfmrlwlMO8iIaP/EIRrThAe0KtDkMNHbTePuK9C0ea2d/jnM2P+OqrOEB7
         EImQ==
X-Gm-Message-State: AB4q+uHKmHV3h7b5tDJuCfkwxottwLnBFTDknwyzegQHCd/A/kzC6MKo
	vJsGPTnhgIPPsuyNmwxnqhNCyOJhnpq0ceLBU/qkDCE0UJyp8SLEoK2mNawhuetzJVEmtDTwBUL
	XJcn9gHMp4U80d0oLeinzRUR3t3ZcZUlfbkSxSbI=
X-Gm-Gg: AZFdTZc+bS1IZg6qH5XSnICe3Wf/o57w8t61pa4RfFdIaZqn/ArUUckIW7+JXmV2iSv
	MMzcYB4e1LsFECKIX7e9/fYOtvIGBMH68Lu3hcO3hbtDq8utr9NmnAMCHpFXOtnco/jkh2NZTwv
	53g6xz5VXMOd9b2S8gBIBMZTbdog9Tbz26m3MAyVy55KldtCJdVO2rVPCNU9QleIdOjFSqlzFEj
	dqtp6efmDJXOV+zbwSimlF15hq0hCAGYK/K/Nb5EID92IbLkpAH3Mz5k8Ac+qKUC1IY1fxNd5my
	fmdSIsAtTuxQBf+gUW1lY54Si49jtdJEEVdconqWfWzB3uXX1QA6nTDci5ixO22QQ/0x/FhKWIf
	VkVESoODIzDUWeiyk1Z7TKWG7yHE4OrbTBNN2igeQCZs+/0PusnwHAhTq
X-Received: by 2002:a05:690e:144b:b0:680:abd7:d49b with SMTP id
 956f58d0204a3-6820eb2ca9cmr8682919d50.44.1798810815572; Fri, 01 Jan 2027
 05:40:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 05:40:14 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: iNJiR_ <sasaspicin0@gmail.com>
Date: Fri, 1 Jan 2027 05:40:14 -0800
X-Gm-Features: Aa3M54r_jFTa7zlhdRIw8Y9s4vBarP-fOnzK9AlfitmHvKeEEiBxc-gc1s17kbg
Message-ID: <CAAoS0mBcXiKU32UZUjNFZiipxTeQ57tx0t0hqop518UsY2hCag@mail.gmail.com>
Subject: [stable request] ftrace: backport 976c208caaf2 to 7.4.y
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Could you please consider backporting commit
976c208caaf22187bb19c0efbccc73da86961584 to 7.4.y?

The patch applies cleanly to vanilla 7.4. In my KVM tests,
median AMDGPU module insertion time dropped from 2.774 s
to 0.242 s over six boots per build.

On my ASUS Vivobook with AMD Rembrandt, an adapted backport
to 7.3.9-arch1 reduced Linux boot time from 9.6 to 6.8 s.

All selected ftrace selftests passed.

https://git.kernel.org/linus/976c208caaf22187bb19c0efbccc73da86961584

I can provide full measurements if needed.

Thanks,
Alexey Schmelev
