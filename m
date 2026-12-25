Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798241154;
	b=AdyKWrYwt7iPjX26yZPt7iCSXSH0MtsAN7G7m1SpNkjAHjbIH0HRNCoK6sV0ALE3yFl3
	 Ie+NzcXL9Q4kmJ4j2HzsjxO4vZOf4mAunjRU0L9NokMjEqTY8puQo0hbpwFEB4djydVLZ
	 piCphiztEwTmNwCaHcP8Q/OxqEKZGGT4ZPIj2+zP1jPM4c0SaKcAZoyj4S8PqZzOufaWv
	 rAbcDFELnLsemtOos1xGF+kD8dV8BONETCt/htNoG9qNHxCXKflfFzGcTLzlmcLBgKLnY
	 93nVdw9lZt2lz3eP6ouyhE6BWuFgQ2Z7EqkYEDSUofGzvI9TT8uIxpwkaDofbN0cJ7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
	b=grie9dqtrAWUKxhUPDndfDnWFMxK+xxujJxEvZ5WtLKlPE7WV/7DlOnVfb9rBNCyWwes
	 WyivbYwOTPG5SHMa46XLxP8B6LIJQfG1kEior69HhQgKeeSALRRpPtaNfrQJfrnyDFlTr
	 Ic6uwtff+ABk0WqgQmAUPycB38CVWZvnyU6jxqnPLvW9e51rQnZJZ8dWNFrR7L50ZLMrM
	 9Api+2L0zzgSaMmzeiPqPGHtyk1NLeJXn2TvCRWRjWibp/6lju2lSSpqzbMdAGxgFD4kQ
	 x5rupXFlV6PbKy8EeiU4V6dqJcjsf1goDk0AVWAzLooeZBi0x7lY/vgoELENhUrxBpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=YhvPwW55;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86572606A321
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 23:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86572606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=YhvPwW55
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b90daf44d5so35894057b3.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 15:25:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798241153; cv=none;
        d=google.com; s=arc-20260327;
        b=jB8ilofdGIuE0gy7KacdW8jfvPVcQfjWWZA575Ewq/63jAIteDmmGYFfmTlKq4hJzG
         56pgDqlV/j2EScKKgf+pV83bVugvXdhc/URvespYkl71zajevjtsGHnkbsaIH6xJFBr/
         LqYLzpcfAZDNNmUNiAcovx/U7tX+X/uzLELV5PwZOQ4AcCjV8J8eulqCO2GUPYZLopSZ
         vFDt3WWJAUV60Xh9mtodBm+k0V1AxyIiplc7IR6pOKS19xo8MMCyduDWgRpsEa2Pb7b0
         osCtb9yvjaLbzjWfpgqct1KKzyMJywBG5REY61N6cvk9MdLYPkiBEQP0jIhgy2kEtI2j
         xovw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        fh=x65PZsY/1IMi2tu8QqA0ufN5WJWjt3MdBymUvtTzToA=;
        b=gU3+BINQbSLbp4sxHAhK1jvSyG4IJOULToielFxX5Ri+10r/Q8s9Tgbjm+xw0zpkWV
         RiOQaZ5jAeSp58yLAD9we7VF2yae87gBlfZa1+k2pBlpIIcyefTGgw1e6qbHIuokraJb
         jdOfTe0U/rGBffiZ5w1BuibryzBrcgCTRF3wiVVyrqWOImKBzNilADrvvu0xGpDYcc8r
         Q9Wvy8JotAaWlAHpecgSGlTuWAUaagAeuFjCqcd6QrEzXPYyx21nImiJc/A7rbxA4JV2
         +ORaTz85LXYFGb7xYn/MLwvqMk8Wn4oCjdO3gUnCIFawdn2pt20HCFwDsv1y65In/bY/
         dNMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798241153; x=1798845953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=YhvPwW55YH3RDdlJ5xtDCWTeCSyf+umS3Aue2CEQAY//Q/CX3FpXjNPv9I9Kee2lWp
         FcTEQJtmwbe3Ac0Ajf4aCaCh3sgYyn1D/8Mr3Z+CIZQQaR+ukt357nnVNtutip+aU6BD
         ws7TdPfCGU6ye0lWtyAsM4DPgydAnupkNCuTzo3j6XUtWukvkoBqKSXTA8rBjdaXrsyb
         0L2Y8bq5kS9YrIk1qBeLeLhGBXpZG4rwIOpkdUUXg5g60Tm/uVKTdUiPWiUzaYLM1pw5
         6pyAmWEmECg/4eUpgSSpx6DTDda+i9je0KVUtId1/lvbOFEDKuD9ZnuepscvhpqZxDHh
         3B4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241153; x=1798845953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=aLttfFTx9T+ewgvhaIXWRnVPt0tA8xYk8qO7zBGjUsmi+hY3x5xio7/QcZjGwyJk49
         AmCZot9uyrmEeFcGCXUd91V7Tx0VG+/5fkOR8PnrSebka/QSWZYrKtUhN6gnuz2DKlPE
         tNw00oRaHFTYp+SfqNZIgHnCNTqBwy3qehNDYn5uO7lFZ2DwccP9tvfHzLUBVbN8XlvG
         d5JFMqWYjtps0uIq2K7ge1vfbllqFDTTcXnVeTywh4JCD6nQ/0WjF8eCVbQAR0Paarsr
         Y+NuBdKdiD7ButIIvFVXF5oRDTQnLuunWuv7f96ujGxWjZBsY9QI4R9zRHDs0ojyR3A+
         ENCw==
X-Forwarded-Encrypted: i=1; AL+hErFtUy1m/tiCANXFT2GQi+mjzDRpunjBO2wigfwVrTQSCebhdYyyDdWDYvywAN17LgEZXWZuSqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmtsXVRdIQLT2wMcUWt8V2QeGe+wUUnbmxiMx8GkfyKvQ6yEVi
	+jltgRWQfIdUQdApcPUP13AtLXSCb8v8bJF2mKktyIs0MkvS3gmVfCcXCxuUpWkEk06lphCgrUF
	QEyUgSgW9Wi8IjGCTiB7/BU3kAuFYB6LEXpGllce1Jg==
X-Gm-Gg: AZFdTZc4WAw8AA9VXsib76QMhU7Bhovh11sQDxgEpV4b7cXud/5dq7yYumoQQf9V4AD
	/ir5nIq5rodBOVjhDxBjcbTzfg45lOguZWEMmhacq4b+7qfPwtKLHD2q4rGtqQAr4W2tjmvAB4T
	7Wj2smjzT94oGcciEIpQ5HIfNMYWfnES1lrvoqFkXigHNr9T3cZht1DTs2igM3ujzlIcDope96s
	93d1khhPcd0Fz13mp3C9+01PDURkBMdsRvswKkN7+rOzC/XlJCVdC2uHZ7lxXfvf9fbH2XXw6Jh
	slhDMDau5ddQ8hhMf3Sqo1aUbIrm9tzx9sdSRcyOr93XMnGKncmJGsjBWdLExVLxidYYJ7r9pmh
	SZA/VtiKitmPd6aVAcmNva19QsJL+44Wh5aUnsImb6cCB1zZ1vAjdK2L1/thDDgKi9rKV7dUFQO
	umAjJjdyoRsqiPRnM=
X-Received: by 2002:a05:690c:9988:b0:8b9:318f:b095 with SMTP id
 00721157ae682-8b9318fb4e0mr29125827b3.57.1798241153366; Fri, 25 Dec 2026
 15:25:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
 <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
In-Reply-To: <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
From: Fnu Samridh <samridh@modal.com>
Date: Fri, 25 Dec 2026 18:25:42 -0500
X-Gm-Features: Aa3M54p40hM6w2OyTGUdkRtdUWkIHrILDon8ru8BcZFvLQ7NKxPH87hgwvDoHJc
Message-ID: <CAKyepcTKRAOWxtzyyo22DqTXFEdGCZ_AzT5-0U79caSVxMcegg@mail.gmail.com>
Subject: Re: [PATCH v2] virtiofs: wait for pending release requests on
 submount unmount
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>, German Maglione <gmaglione@redhat.com>, 
	Vivek Goyal <vgoyal@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Greg Kurz <gkurz@redhat.com>, Zhihao Cheng <chengzhihao1@huawei.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> A normal close with ff->count == 1 sends RELEASE here should not
> be counted.

Ah right, I missed that. Will change it in v3.

> For virtiofs, asynchronous completion paths such as readahead and writeback
> should also be modified to call fuse_file_put synchronously.

I tried this but got a deadlock. The RELEASE is sent from
virtio_fs_requests_done_work() and then waits for a reply that needs the
same work to run. Setting may_block for those requests fixes it for me.
Is that what you mean? If so I'll add it to v3 as a second patch.

Thanks for the review
Samridh
