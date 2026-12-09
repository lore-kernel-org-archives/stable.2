Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830038;
	b=pC3u4fZO5nX78J8qBFG0BWPt4/DbBGwOSLRed7kvEoHwuxjknAZbgjl/fzdxkuEOJdS8
	 jYCoahmuex3q+A7c+wEvrYiGSPcCfWJMZcO5g9jAq7trK8ZkQWROoMLcccSJmUdYNLgEC
	 UDCoJc8emGabUF/Ri4wjQVcQm67q8UnHfT0lOiEv7OBObOOhqMHQA/iqK0y2hcfsAPMyK
	 iaAHb9MHlPPUtM7P179+rW13Ff3sNlefCcanl9SqDXLxPbhM2ArX6yx8CGb7f5ycCKg75
	 Wt1kgePCUvdOMDAhuAX3nyLvrOfpVAPhaa4PrhtxJf+0LL+yp7A8ZYjbWv7ff2r4oWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
	b=X7bW9rkLuVsdXjazLmGuw3LBIBpB1F2cU/X99xTbx0gFGxhIsw5sJh2BBR1oItckjfvs
	 I7wGS59mgeNZ2wGQC8w74fKJcbgxs/IVKlWwwI5Tg2K9J1hCEGkB19IHbo+tnq65rBIoh
	 Z/YliqK6UDvrC9LzQ6CqLE16K6QKzmiNcWHGdrV9aslqlC8CZVAOZEUm9wwEO86D7m3al
	 8uFwJ0kzIod8p+TUfk92tCcu9zS69aCFKePyoDVQcaZLQdC1/DABrRa2kOIL+YDFy/xx0
	 Wnp+NfgfKgNGRIryFH74l0KAdB3omFklhSOIv1QC5zy3YcmTui8wfgrqA4d09cnsrvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PKrO4CT4;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA09606A69E
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA09606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PKrO4CT4
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so930611c88.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 07:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796830037; x=1797434837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
        b=PKrO4CT4D+J+9guhp/et4kOL9JroglNn+dsAAY/MoY7TZGNGlqZD/BlB0qmMtNor5J
         btn37T1Gu3BYYmht1swiyDxSC8Op0KmnUr1tNSd/3P3DkUsrXsQqAbGmxwMYJxEMdRAN
         KiMQGk8LYxHtVJEQxEmtj7hXTSlQnLJFvWiVTKQIToYebcbxU4UFxME8wtLZ+bwAV5fg
         lTQ88wphu5Yb85hP3137qdHg4bQG5jyscN8iAl4GGn/oY8/w90BdKr9AU7/W0X7Ysxoj
         dIprkM34p0coM1F+BF3lbHENsPsjkFRlyQsP0nHsNuoOnR9BwpNEZCwD7rmUvxSm38jj
         PSdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830037; x=1797434837;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgKrJsb/ZHlVzH/WlvLvh4rXM/BAQuPKOYf0Txql4AE=;
        b=PzQd6Z+fb3mcDV1wAzid2+NQr/zNybR+5AdMD/8Wjf+eH5QMUuFykHe5JwZ2gnuYRt
         RKa4qRW+vC/OIGXyazLiup58VMws3WEGWvoAJ+0wOBE8Hk2cs7Oz+1Orh8a9/AbY1JV0
         Decg3lDh+0qwdSnETsRti8DAoZU6cso346I2b0wjCQbQX7ESgFPWmpKRkvuO2NSSxX1O
         qXyC8LVA3lnNTAlKo66U3A55A4ElTFpAW/oHV1LhGIXAQ0nSVtL2uiwi1QYi7M5jIaI/
         bh0PCcyupbfiXySjoB4eDxnST7NI1boQu+fD/LinZBgeMCBDb/MRVCGPVr3JLyHaEYRu
         iZrQ==
X-Forwarded-Encrypted: i=1; AL+hErFRVP7L0TzFbst1nllHGzuL7N09tunVivL3zc4VK3p8BSu0ek4xUrb6gIc6zqm1jcJMeCJnhnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s2QbRLgPScUnGGzsXF3ayCD+PuXoKRAmE9qUGvVNaBcbApoVK
	Da0gnPMbs8qOHluAqj+rA+WyapvhKFuHi0wKa8NZW6eeSSE5zL2ihoTTBtZumZ7xB74=
X-Gm-Gg: AZFdTZcX1ZQPfD8sMSqUove3ABXIg0lNFe3nrfbOc5akOZj2gR001hPtxpql+U8xB8n
	9tswUp4GLAW7A3ckMg7V4IVqow8go3SpsZU6XQy/WGZ7Qyp6ttj0e/CeiJgJyz3sF9Kb5Gk+Ekm
	u6x1/KytKwD2rcTdkV1CAOcAeZ7x6jJtslrXUX4DJiO+4Nc1kymmTsGk9pIk9o3c78Pxj4kZXyV
	oWGA3e6XtCIzJZgnu55adWl6i6oURD2Y4J2Br7fB9wU5C0WtbFziYMj+EhZObUrIDKE8526oClA
	4lB+fGuoKFHrGlSVIKWJFDBQ8MO0d2C9QJYHCC584Om1+zBM7lZ97KmmXQ3s9qnfNMeDiyuZdiU
	IM8Fg+AJo6y3F7+AAdQbHq61PPN+sgulc/5IeM7r72pWmi92rkCBPh3fsy7sjKxpZWmpWFA3cUL
	zhB1FXfrn9/tFUUhxCCg0NjA+4Rtxlu9YoNlnjjRlJJzz6UVK99LPs+6ix7iAmAeoY2fEg5t2Kr
	I29PovJDK8Gqyf1YcsTAD3qDHUEO/PPPztO3jZ+UJGjp/LuoRoT8KrBR/1dgLmRb23Pm4jsjdyd
	8WqfBJjLhyvtOkVY2zErbWhQ4BxiEm/K2k0pqJ+AS8lbO0cciE0SP6K3T40OB7kKhJCuQqtwlcq
	lRqcl67ad5B129ssv47/0pXhpbghjapeW4JNtRhbpYKRq7x1T
X-Received: by 2002:a05:701a:ca01:b0:1a3:8d5f:6f93 with SMTP id a92af1059eb24-1b5fe88865cmr2651587c88.17.1796830036631;
        Wed, 09 Dec 2026 07:27:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm8855956c88.6.2026.12.09.07.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:27:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Jingyi Sun <1045704958@qq.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
References: <tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com>
Subject: Re: [PATCH] io_uring/napi: use ktime_get() to avoid 32-bit
 overflow in busy polling
Message-Id: <179683003452.12440.11125551482098684014.b4-ty@b4>
Date: Wed, 09 Dec 2026 08:27:14 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 20:55:21 +0800, Jingyi Sun wrote:
> In io_uring/napi.c, net_to_ktime() converts the unsigned long value
> returned by busy_loop_current_time() back into a ktime_t via:
> 
>     return ns_to_ktime(t << 10);
> 
> On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
> truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
> (~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
> absolute 64-bit deadline:
> 
> [...]

Applied, thanks!

[1/1] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
      commit: b81ab8976999e0a3f5e6cedf533be42327c733c9

Best regards,
-- 
Jens Axboe



