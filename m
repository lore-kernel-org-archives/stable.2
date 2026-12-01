Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144491;
	b=Rm6UMsvr9CbRXVggbiFKtV2oMrxSjslRSl0oiqaJpWG1WwDNkklD8iv3S7iXKTcOweWP
	 FUeHSRfVGuyySXsMYWdwKYur//JXVMXZaHFumLt1lhQnNH2sqxbH3AbywZ1a4dfmdLdDA
	 alNXT5gbkeFiTGoldigP6L9FEpllebGMZD/xvQ1Kj4SsulX5paCSJCcWG6/8ibjpZ6j+r
	 2vDBg2UbsvKuIXkp3QEfQzREBH385RywkwYxoLXzhHbL3eJsOt5n41WHkdnZ25tNXtdB7
	 xh0tV12WPGlB4EGhl2lenFH0dAk2tejnMIqMJYEUJToxoFBsWuIdVX9S+KqlzUM0jmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
	b=JDkKqWOgS8BmEXelbjYbzE/ikREHbJSPkbwAxXSojRARBFseqIuhEvvOObymr1k9Etls
	 EECnY9je0YQS57kYuMYEf2ttvmrPcx8rpqrN+fCBJxljoWHRzIOaviEd8W9lrACCnwIlf
	 Tp3Itgrcqatb9nKqi70n2kl6PwPEUEwWMIx+gcCUNPUKHwTw9MD7sQzMOUZpBXrBssZQ5
	 gueKt/0qR+D6u9v+wrs2mC6wH2m/a14zGU4djBrO3SNskWuTdofbV3SDQOIl5GjUA6gYO
	 CGc4zNDFjGlJC3dR5c/l0t/KMevTZ75Fx9Oa77keu6Kfjrhv5GoaUSGbtIdszCr7hXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HpNsvdGJ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D35606A329
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 17:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HpNsvdGJ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51d016c75dso726395466b.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144489; x=1796749289; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=HpNsvdGJDOjwGgRfVFM/a4OYvbooC/KSlCCzOZf3IHteXEgGO/qCDF/CrS0KeU0mBM
         /ixgQShvlowVA10EjNMXxs5+bMRkWO6N3FBDzSBQ8Mn30XKIqRh+45s/KFfwSHPJw3Ck
         zoAjpadiVmjalRojlFtcatphou3aEQIH0gMf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144489; x=1796749289;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=MsT+q2m4za/26On0Hhr57eNyKmtFA57PJO0fA6J4s/LVhCpM1l+6xN7aQ4TZMiVbHG
         ZLy4vQ6APBzSZp3QHTfKyk0ZRQCw8GA9eyl645wsyGHVD1QqX6YRMR2LRsjqIh99UVzy
         oGwJTdsAiPsvV72O/NygQRhgiCY008x/PrB6DaHlbg6DVXe+BYlSHhWeajQvOxiA0AkY
         GvKma9GpqsRSgpIdinilvS0OECsUpeQX7BlC/sWwmR6BK+og0mZ2Dna4/QXteM0OsfCM
         FRDw2n09qXcK6Ppe09N6cxHLJEBz6UUGpG45U9t2nJIasWt2zrRIze7Vs4/CmaKsN/wi
         Ya0Q==
X-Forwarded-Encrypted: i=1; AL+hErHRP4GTGMBTq1P698vWjAahDB6mK38Clfp/JcAY04OHZ+DTDJYQqMU6eiR/TacAgIPwZ09TI8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TpG94onbKk+HUjs/gkCvzA2EVQ3nSpCL1Cv2Q5GRl4wMULV8f
	8xlm3cY2Sb65p5CqaibVZBqQW2kQ7urxhAMmb2JMSqyE+7IiDjoiPBzeVhj+nCp2FaLozW1xqLm
	xU5oANv0=
X-Gm-Gg: AZFdTZcSq/PVabqIMwPp9xBL9iQ7QcbIRnKD8MOFTo2SuDfYXkwCSeFVXmpgnvTEP9i
	YVMzX/3UXPFXsWbc53tB5vJQ0GaJK/QGplPaNMEEs2B1rntn9HQZzwu/X7IClLlAQ03GzUQ35E9
	e/AzgMasBIfKafW9Lkyu25+AoRCiRX8OANv8B8Mgt28WqWJFGSDoBxqjHzjDgB0MAqT+JTmsTrB
	vsWmkqK8vRNXSJcrnwz6Jvtrep+OXF0wwJoWBRauYReDWZ7VJaahuRJsb7G1I3YWXFDTrqcKO1i
	IcjzWRJmKJ8YAdDcoQ28Znq6xKReFp/jExYqWLzFEbL7qqDhzG6apyTuRRh4WFWlzWMLfWsa69l
	Wziw18yVF1I6I+BYjzVZXUZTD1p7GY9agDH7fkIXgrJ1ZIkeY8iA2BVT2jqmi9iGp/HaELPpDOn
	YxZLXmehjrtK2VXnKfjmciSBS+EMuqmHPFlM9GvGX+jQA5uHcNgnRbKfgzXCCkypAF3xiEqu0zQ
	Ya6gqi+Gh0SP1BND6SR5yfiSJ8wui354ZRR5sgR34AIsY7Sx9EzYACOFgUvxVp2IILFCi7Tc9I1
	2gjbhfaABsufwJcWgvkLVbZ1VO4wKATQNE+o9IZ2XwhOheDMklnCEk+vAymX7iWEjmODQvzeJq6
	oQ8wJqLe3pLFxCb6piUfhXbA=
X-Received: by 2002:a17:907:584:b0:c46:c3ad:e1ca with SMTP id a640c23a62f3a-c513a84dcf9mr2364570666b.9.1796144488474;
        Tue, 01 Dec 2026 09:01:28 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acff65bsm1316980666b.4.2026.12.01.09.01.27
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:01:27 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c51373ae637so926621066b.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:01:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdEB8S4QuBaJb51sJiNH9ec7luNbE/Oqq51oQ3jSnSY5DvC5IlPWIcZ8+QXtyPAO9O63WRCBE=@vger.kernel.org
X-Received: by 2002:a17:906:4fc7:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c513a88a001mr2951081766b.19.1796144487380; Tue, 01 Dec 2026
 09:01:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au> <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au> <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au> <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan> <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:01:10 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4YRFOIhFpTTTTHaTUqsgkpLv7cOUx-aLfi39RHLxJAz9mLJ9-N3eNqFc
Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>, 
	Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>, 
	Michal Hocko <mhocko@kernel.org>, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>, 
	Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>, 
	Martin KaFai Lau <martin.lau@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 00:52, Herbert Xu <herbert@gondor.apana.org.au> wrote:
>
> Fix the UDP path to not call kvmalloc when BH spin locks are held.

Bah. I don't love your previous patch, but it's better than this one.

So I applied the one to just not support kvmalloc in irq context.

              Linus
