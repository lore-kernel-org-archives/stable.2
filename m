Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751541;
	b=mbrKytE9IUbasdATIL+MC48cECLcc7xEKVITIN600ESi7scwl20p2hG3p5RPJd/RXmMD
	 wfCBGCcX1VsOxKPqZS6aQdWVebveP7ALo73AHKcX7H+/y/Fvg0FFqbnHwk+/F1h8Rr8Bw
	 lmlfVi4BLkS1w+64Pmm25dKJ/KOGIkufi3aayENnhEZ5CPmy20L/Kdz0tKxvTUCqHXiCM
	 FPsQjiiSCT5RbJDugQXUDe307dKmSr0NDYdODQvPQwt0+Ev85JAsPQHbGJ0LRMFnQHpcO
	 SsvIAsjRdExZkBGF75ugaUcba7kzh9QzdbD3Loc3lRYvzLcpxFWYHzktX1g7XT8Bebw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
	b=VC8Aft/lP1I2r+8+s/dpS72p6MyrGgFmba4GA4MbIZ5ivH1NzGLcKAcef/M7JxBfRU/q
	 wws2Pugp4BDlSu8/EDm3R3RNwpGHtLkyNzZs8wJqbGTKnAtYNhU2uQ2uvbtmA8fLc8kYD
	 8p3aa1dXV5DuiSD8tUvHLSxqo/3xdv3CZf/9yTxdBNmVzZnrjS9vjTAp46aCTZ0WzywiB
	 0FO06Iq1BFEGb8s5MAVNjhMeqFHdZ884Klpxngh7ogpfqsz7xM4MuBRy+xBtjGcJ20pxI
	 iTq1CIXngo5OgT8YGTAVecDRAlb23kNSRdgGGcogJDrefp5CI6LiT4gSlwjPI5Lk72g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F77C606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F77C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d5b5b981so525425d50.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:25:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751540; cv=none;
        d=google.com; s=arc-20260327;
        b=qKFRpXs79AYRJeZOpj2SPn39puWxzq8HL0E/9MVJNll1TWmZ9F1Xix1JowVLEgv0n4
         HDnIpSYO0Zv8/kC1yNq15cXiZjKiYD8fcX2HSPg+j7ALH1bePaBk0CkAJL1CtzLnk2OD
         atR1JQdNW58FnsWjaKa9qPBkSREM292Qpm3T98MWjOMnBpccI49/ULYWsUYxpA70P7wA
         JM0qM3AId+X+SHMl7DA3kLDHYspld4DOLebz2zBgIWpf0W6G83TUxfUrKihClo5JjfGt
         a/cUz2kneqDQwkgscWzpJUkPFIIVUO/4XKqkOslb8TJgsr5/JJ/eHHy/91KZtqQUJ7Ho
         4nyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        fh=DTubVUj0G4EwhkS+9irPA8VfBMHm3bUtYXdYL3mgDKk=;
        b=MsJ0UrR+KmraT0wY6KIooTLhTtUFSCoSQYSYzinMhqJHgHknrmIm5rYnsj97bSuK2S
         ijdyfG2E96lvf9I635hB1PhvaVyQU18CtCdqJvVGmQqUnpOE0R8kvLh3YYWoOjIFQZEE
         edxt7nu5rWvZSTvRc56AqowcWHf70Riwu8FnYr+BARNAiSj+ruXSn2IJUX0xV+VoK8Xv
         TvtiahtHbvtDgD0RjfrbyozIcbVA6rldPdzaktRRbP8mI6eYnkJlT5ENYGss5l0nhsX6
         HVMULDHIfumOauMA/YMJMVyp+VeLPdAtS8qX7MzOeZxA5KJbifSOoQjyLoul1/+YGRDK
         SGUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751540; x=1798356340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=hop9iWqbvxSy8aAT5S3HSpYtEhEqPHrHsjo3LqZMxxT5qSw9OjPLDs5T+Uya1SVnBw
         U6RjVhUPAOzvyvcVWAqn+nd/wuiQs28Qf2QZzkdMfDeQFbz8en7pn5uxdhvQgRuCEpcE
         mbqmVYIqQ19APdxbiGIgy181VjKq/BSynLhjRAadFW+d4rkPRzP4z20GzXPDmUr2P1li
         9K6JMrc3olUGnxbC0M/eqnGzD9zyI1HnaMTSvgs8zXITgFAOaDbf+2mI0CIVjODk7Lvl
         UzKIJW6ygJ5uPBMu4uRQN7hE/lGWSkk5BOgAvLD4hzi1l2FaNtr50W+ms5Ci6myca30q
         DJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751540; x=1798356340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=znyJ/QklAdp1D6KrVJRgme5M8KXlWFhwM2NQtlQIA41H60CUDnRJ+lKXwgW8Byn7SC
         t6wQmvT7DfBwP0MJ0NwT9vGRCt4oVXETfGxoS36ITbIXq9XsaeihOtw16mfUVE4iar+y
         +3K8ZsvQrK3P57lFnkwDAhsyx33K+vsdx44FvI0R9dl2mghC7xAoDMqmTXasCeisVEpf
         MctETV0KbaRJI9PxvKUEnhZqeJdaQ5JRktljv+vVxT+ebpRgkh2awhmf7k6kvvBvtZb/
         2CJVbZJpIFLxs9ILpFaC9lOKsHktxn7kL128ljk2fU77d9FsLx5GtRgf6V2yHcLfNpFi
         2mvA==
X-Forwarded-Encrypted: i=1; AL+hErHYvSfa60WZde5d5qpK7cFWZHoDW+Ei1/p3JqYkqrn5MQ6WxhQHNxU8ltuZcFwEt4isRZy3wKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGykUxdLaEYDpnSSKO8JWBV0lkInOQPYGGDkC569BcezNjYXfhF
	6UXvnUz310/2CFZcIuPVLSqWYqRoz2Fl+EJOX+bgLsGyLUMixOiOBtNpTscb7pUvFLQ7ODl4x5g
	3431l1GMIxlg9D+ojE0nIMwQi4FSlPSo=
X-Gm-Gg: AZFdTZdyi2EPOLk/0abcQswprSBkF8p0ieLye/d567q62Hh0Xtkn1r5VJvW2NvhpoQH
	J4UVceKvhVgs685aG4pC20UvNOVTjZwH5rr5IxNIisTRmOQRb1s0lTHtND/CtE0WX2Mjt+2rRHk
	j9UXc323fXjuHWdKoRcrqJv3GmbSOml+Dj/NE+O9+OAdasPmoxMYyjOcGJXEOxn0Xj/+CvRGFWA
	RXYFVSX7m7NMoC+sQY4V1U/5DgtPk3mnj5CVJM7+fqu1Djr19tf23Wb590nugRSB+CfiZBM4UyJ
	o8/f+H9Cv6yvfbcYe72UmKUvsKYgg7ZzNPCsIHzPpjwtCTD+ybY+Qn1LroTlym6QEQcMuiFqnJx
	prkKIyBM2DhqT1xw9Awqgz8rFRzHESKuP3QWmENvzBlR18NWMx9XB33G9RjA=
X-Received: by 2002:a05:690c:79c:b0:8b1:2db3:b845 with SMTP id
 00721157ae682-8b8e4d863famr11272187b3.14.1797751540475; Sat, 19 Dec 2026
 23:25:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
 <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
In-Reply-To: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:29 +0800
X-Gm-Features: Aa3M54rmnZ8yFHf0nFYhCAv2u55WZZbQCcyGSllp90Z2hIPcHkc0ZdWr33TwLnU
Message-ID: <CAAwbnpeUyHWccPLsRFZP2XEWLU_v7qnqLu+-MpUmxxzGFh+6NA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
