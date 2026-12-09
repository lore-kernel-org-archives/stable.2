Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=LHJteckMf1Pfvzxy7TPJHuY3fwFuAZ3qXvzTia98VH3gsXhXQYc6wxmhXvwoV2pG2GM7
	 epN1kuR11C9awgq+wjYTR60e9jBt5UrTwNKhvmzmJ22+PhkS4/xXf+mmDpB+wOtmWBzpT
	 LaEAtDxZP7Hv5ghyoOQDBPh2qNvAhmwD3juKFNHQLIbJxF+ZSJBfskM0/blXdbMFIZfDF
	 ZIeXBkV8ZdoSr86tyktfPKomZ8Fu7zGAsjGWZhT3UmGCNTQnSKsmEwxweAXTaYt8Y8LGi
	 j00Ax9BI/CyLhbQKmZI/97uM51Yyzu2FYkZMhE1hWdFIUfK4IqqDc0B1CdgnCwDGDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=ydjBTt7iwcKiyMGuKxoHDwn6QEKWvAiUc26reNmWzfneY/48fxQ3DnQ57BTP3vjDclOf
	 xCtNW41Ttu7oPfK0sGnDHDFCgbTVb/7oOc8Qe+OuGy3BtNeGTTdqR2PPQFnfFj/PHauHi
	 MD5zKvvdjblRGgtZUVZhy19LZPOm9q0HbfZgopMRMHVrYSemtk8yLgajq12djffqQeSfO
	 j6PEBM0r5ndBKKgv9K6LRFP+FcW8yZtecvIS8Y7/kp2BfwvyVia1EomxYtwjB62vcv9Q0
	 DjfpYPWgMTpP2Y1CU4I0ZGx7U3Fox/+K9O8k82Yc3NPPWjpsg+9QyRlCGQk5lQFsTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB04D606A685
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB04D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso456020241.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=HsMIOr0MU00fZH/u9jogx+YLmGRvNodZG/jZn3r1uSR/WgB3ozQgzSFM+gUZNkLytz
         0G40wTHron0Na2AKOaa4lN40CBgVgKonHJPrw1WNK/Lsz6D/DljlGD8LtncRczHnQz5p
         zMaYAbx8Xw5uaOTRfnsIG1sd/70jwrJyIQcqOlq7Gcgfzp+3mIHj1gyue7+9dZpKYl6M
         LjjfTOjCld/ToVvxD61e14fAJbwSldh0jf2C52oi66fHQMODaJGZm5xnnm+cFAg+12P2
         puWkFfFixA82YSiTT4a/efgKurk+Yf9fslnS81Op7IWWsSeC9AzRCSWISq2SoP2Ms0B5
         /MzQ==
X-Forwarded-Encrypted: i=1; AL+hErEb8uGskYbHl9vknyxUC2dSBNFKvlmRW5Ee1Pj+aSw0fj6Fji0ae0V0qcRBxVytdXc48BSy/0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKydVDjkl+vRmp9XEriUm3UZiY8L2vwfZ91i5IHgtk76S/SSJr
	IddWUYpbb3cJLQKxDXWqNPGh3OJtdv/C4FWvzmSV31ZYnpPKiT2ZPi/P
X-Gm-Gg: AZFdTZdQntNd7/rgzQgoNteMoEkV082tXtwNdmX04JusaIBR2mUxBxKcoKox1qS2sFb
	Z6qRBftpOwvMz6pAypZQPWJRBMS5h6ufQOodjMrVZYNdFdaXxkTihsHaYMw7NiOhmVWBuCiklR8
	8G084Wzei00DhiyJjQEGvT80SyGdANWxrbSflUoowk8qsak0nbxWvtEhFsBg8RZmVK1NKpUyYX4
	MWXRjskKIEnE1fPkNTmwzXjpusThZSK1NDEscvgLiIzYQJgbMRq5r5p2661qOQsScNnPBkAF3S6
	sR4uhLwGUi6Js7+V7floBEDaolPg2lDQONZE44I7jRxw2wX4xmgv6sT2HN39b8xLq2+lXaZwUVO
	+fqvjPL67+ezC9PmISt3FF6eF8aPz++MbjQzkxO+Fx7KaRIjfak7m0tJad5FDlOd7gTad+65MkG
	CKVOJK1N1DzTbH2uCP23k5YaozStu3ARkLzc+luD7sZ8xR91+3LD8Q7q6/88s/zskJi0t9u/awK
	c1ZpC/sVbEmEag0clIvL9km35sLXL+Huig42BFWxoMu76O/17IoAtTKGUSa71VsHXtKPi5PMps0
	l+YeqGGgRHgxdEuHUJSmVJFEBXTCTerII6bPsXqCS03hn+J1lb57M06GSZlJA1s7g3+HK/IJa1H
	kiOkItD2Q5ENciUHFxXGk6+SRNZp8DL+z8w==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
