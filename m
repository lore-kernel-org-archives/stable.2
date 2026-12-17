Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797547272;
	b=Cz+qzJ6DLcrOBYv2k4ml7Y3vMGiAwCt/VzFy5WKt33UjoskulzgPWv5Vmm7XdiKOE0k+
	 NeTNBgCvMKLRyWQt9pUigDKjEeswVgctquJlFu6leZFQSO9EoKgpfBUP8HPCM7ah4vs4U
	 IObScxY2w91x1H/rzGfMZDAoQbBqsqqK2DE1DUP0mQOMDN5vWOr8CTxD85nYv8fipXZSO
	 DMnYs3Nh7zUBavw2pkx6xQ7Jh4cuUV6HI/QvTAQjMzLoX2d//mL/nyqz7vhoW7757k0R2
	 o0jprKsuluBwgGPpdHpfuVvbd9M3VZ/V1AYo8uHFQyYbdjbL2FC9VH0zzsIcyG11LzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
	b=tAx+SQIA4D81Azb2xl9PcuHxCxu5WgVHcLCIgeJ81u8Fmwl0HiMVUT9JgTfcrCYXzB1+
	 ilYDzQwE/Ks8I2e8aZ2Ef0MUeZFa2UTn8RfQPJ5YQqsBHA/CfBEKEngRJaYZYLkqmMGX4
	 foCNoki4wA+BCNX/EBFoUtpQsdq72KmUHQaB/MIQh8615Me4rfdyQVIyNCE3GtQuPavDN
	 C7o/ZYDGhC2i5c1DPebrlc1SBNAN7r18efxGTXhvlQIj09+64sAudbWHsiXRd/5ZMI38m
	 ky3LIdPu7KzRSNpbEpXGlOM4HQbF7bMp9OBw2oCzgmPv5Q6eSYPOcwesIeqqcf25Egg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FOhEcMQ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F2F606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F2F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FOhEcMQ3
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9215934a14cso13799806d6.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:41:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797547270; cv=none;
        d=google.com; s=arc-20260327;
        b=SoratlDstGFSryxGbzkx/E0v48/TO/UETLFS+FXTVjbBOrshw8qZxiT24lwW65IckN
         werAAOtEdbl+suaHHpzd9xiNQEFpwmjfqJKJUcoOP5CkNVIaF49rfSSRsXl98m3Lsj7d
         iATCnIWbPb2FYE64y3lPKq+4NVlP6W8qcbiM70TnzEnOnIP8uyqY4AsaY2y6Zl+KUMBl
         oXCCXjGOM3XpZV+EAYrZoqCTSXxKId8i+bqsQXYXRMwB6uq8WWX7nM4jdTITjIA0ZdOs
         VpCWN706tC2oUcZZcKg8KX0uCKlT4rjIeUhoTwzETINoXgqFoJWZouDhHeWMa2yX+NQZ
         uaDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
        fh=pv2+LKBEeeg2S7rPYLz1xskb2lSVj/mczz7WojM2s58=;
        b=A+hcYUTB93Oah8Tzgxh/rO2stNdRHJO4scPXXOAxmpqrINRbIbeBCRZMpxaV/qiEhS
         CoRVq28zQBI7XxRxWyAMYZXk1rKplHw9F9lVYnrCzlBMwleWXp0OZS9W9xfl6jVBQSwx
         EfDJcylOslmSB0TntcCQ24eHwMSQH871wU7pacl1Wln0upfCpG7itQdv/YigbfQdCzFa
         cIAvKoXscd6IFjb3cpotVfiqNZZDgLLFv3T5plksN3Wm3LI+j5f7yhMqGvqkYjVDMFMV
         YSwHi107ox8vdEsLwRyJN35w4IUWvE2vg4UuUnMy8sO/EHRyfgdG/fAORQago/ZVXqP4
         0JAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797547270; x=1798152070; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
        b=FOhEcMQ3qnmAoR8XO6koi5l0rGWF0SPvphoZgxvn1XV4AM8XJ79hHToN+fl3hE55zq
         6GVlEiJUYjkqfe3JSU38UNQ1NPOWSKba+/YWqzISdBWA3ca8TzRqSSLsIDPsE9PoT4Oa
         XMZwoPM7BZC51nfpQx4VlaJOGePnCU9rjLfqM+HXtDhuX6oZrdVreW6t7FVRsWUL01Gx
         /QPDRSy0Eze2RLa61J9DBjAFCEVwHsb1CtGFMz3cNUENaEByIEQTbBFrzl05dlQ8Cywc
         8Rog1pXjjBSVI+1e9tKbu7NdqNyPqsQ9enclNkzwZnU8kdwluHSp/YEpcpyhCNtfYaTu
         H9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547270; x=1798152070;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
        b=kIN96gHIdPRMQJ3LXTnVQc0uK2sWtm3ww2xJk8leVPJ3AZFlo1ZA6nxcOwVfNw9ToJ
         Xw3NBIAjSe1pnsMRXh56md0DAAtqnfHMNzRtYWE5S6TcomYvIAOp1i6ik+asZ+MmumvV
         GnP6keG365AWUkHK6Ifg3zkTp/3MmyFBEz0nXCLRSvnkIdWZe28tmxQp8uYjKQlabbkC
         Kr9lu4dKJ1LVTwLXDHMLONdk2Xm9TTB99Hl0iz8NmITfTIlDze6cV1atYAJtRiPV9mOB
         7Q3u3Y32hzfM5kWtcI/ebfuSDcvShclGr3SixyY/vgQ6VDFvozoQ2bUqbujYbuCCPfvW
         5b9Q==
X-Gm-Message-State: AB4q+uGoi5cWfJ3wLDQ7ruovDxHrwDdZdQysGqG5EWrGaOhF5PnhGImQ
	c4BtO6IriUbDLDpLbqZGGSMvImT9ceExk5f3BaeQkuD4i+AA0SQED6xMhhHWk4r6b6iAFvLJtbj
	ig9wGnSkxyieG5KDkI8jFNO768cdym6KZ4Exmxu6b
X-Gm-Gg: AZFdTZeFHDKrQqKVJI6VkU23zCzrjkK6UJHDWRBGfJLT/aZPyqQSRUIRF4JSXbwodXY
	fo6VnG1wOoG9f43F5oYlYxNKhUKgAZyqwan3v/YV69ZhGOOxWXanmYO1QmJ4foZDLXCEoOJ9A6V
	rk6x8QNSCmskIlHOtLnDaL1MJ1FyMadbTv02NmQ7yIN4oBGK22nvsnvgtbHGvASS9G1YMYmnb1k
	w6ib/KeHmdwOj8cty7BonTf9hMYScvKDNpYWOIbb/kHZj6j8SRdZPQHA5VeX2tyRPl9sLOO+QWY
	v0BaWh9B/Q7nLzZ9JowbcpsgYv4S1WGiapnRkRXenrBBjXAY0Ww61C3eViFm9rnaSQQH43X3pKj
	W7oXrHgoNZD3L+35FJS8m0AqhT1/sTzGZ4qZdXQ2T4MwD1yfa+woKkBkII+vqUyUqds+1L7RvFW
	g9Ub8ztHev6Q==
X-Received: by 2002:ad4:5ce7:0:b0:921:e1d5:9e51 with SMTP id
 6a1803df08f44-924533ace83mr70712336d6.55.1797547269732; Thu, 17 Dec 2026
 14:41:09 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:41:09 -0800
In-Reply-To: <20261216145334.798844693@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org> <20261216145334.798844693@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Gabriel Marin <gmx@google.com>
Date: Thu, 17 Dec 2026 14:41:09 -0800
X-Gm-Features: Aa3M54qhPWvIWEboDJv1Mr4oo7cfBdwx2W6HGIlCYAvrl87LySVJj8aZGcsZeJI
Message-ID: <CAJ6M-TnOvnnf3Nnw0PUzd+Lvd+ddAO_xDa9bSxWSnADfFZzrbA@mail.gmail.com>
Subject: Re: [PATCH 6.18 223/986] perf test: Add inject ASLR test
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Ingo Molnar <mingo@redhat.com>, Jiri Olsa <jolsa@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@redhat.com>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Could you please drop 190c45463844 ("perf test: Add inject ASLR
test"), 5786fa53dc7a ("perf test: Skip failing 'perf test aslr' test
case"), and the tools/perf/tests/shell/inject_aslr.sh hunk of
a9aa5c5e40d9 ("perf test: Remove redundant shellcheck source paths")
from queue-6.18? Linux 6.18 doesn't have perf inject --aslr
(190c45463844 looks pulled in via Stable-dep-of 8e2287c5df74), and
perf test auto-runs all executable scripts under
tools/perf/tests/shell/, so keeping inject_aslr.sh will fail perf test
on 6.18-stable. I checked with Ian (CC'd) internally and he is fine
with me following up here.

Thanks,
Gabriel
