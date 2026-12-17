Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508258;
	b=QCwXWqjU6KIIWWRRfhihAS0DY2J9BJkBOqSOp94EfTr9AoPsd0mQ41mnjOORnED05LGR
	 /tePDP0OT9xGyXbNlQjL6WnwyLB+xj5UL7OV2UYiKeZvch1A5jmU7C6vkewMCkIZOwNpj
	 conkUnThAXxO0hZL37J2ZUKzypj+EoXX0HVhY3H6yckryAX4q7j22oSg+KefzMB2fyjTG
	 vVufozYWhfGnl6uKTL5ol30Ggvqmfo0aqJJ1p1nVxKfosl7on/w9GtVBzbwAKDdE12tOf
	 8GZtzG3EhQDKPXsXhY1vQGQFM3lZB7URacALwPelwOLDcgvlqtop6rTUXG2+j/ysdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508258;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rleF5RkIu3Wpe1G4Cosfs7zxpf9eSnU7M/y3nTr6E2o=;
	b=l6KJ8MQn0PKSGCz5GZsdjVTQ6w0WChiHLTq/k69LKzIms0PitZ6/MLS7fWfHytfA1fnP
	 6welChdp1LqvPrkvDtXsSlbYejDzeww9taROiDZLkeWMNVZzOJy8Fv/uTsjte1hdydzVP
	 wuDJ5wBbC1nbx7YgdRBHIL8FITkkMmsyOSAlJMMyk/K97zs3zwUDTAhtSkAwffDe+LSc+
	 ZwcoFApivnq73T9abW+rAEjgKqzjSN8XZE4FgE1hlOTza/k667ND3ekrCbY4ujAGYKjlm
	 IPb9y0je9S4UfkGZqU0DMDlDK267tNrc0/F7HAzK4bZQR52CuK2Y7whFpr9LCU2nO9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fPfzYgq0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0EDAW++P;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02141606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02141606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fPfzYgq0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0EDAW++P
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 308011D00137
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:50:57 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 06:50:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797508256;
	 x=1797594656; bh=rleF5RkIu3Wpe1G4Cosfs7zxpf9eSnU7M/y3nTr6E2o=; b=
	fPfzYgq0Y8Fvhyvetbriho5OokpqChPCW6nIjUYo2Pl4z1FZq3hSSsM2wSlXEHEP
	7BVA9/zP7EZNCQDR4cBaA/1BtlQitCWPZg7ryAe4pY2ICxn0vyzZkcF8KXzuntLa
	UdRyb+8fQ08FcuHObGsUaYHdL3qNvcteE0Ry5pMWODAdrttvUSc2ha9KIHLwhlrZ
	+EUcy4QRKafhIpSztksX99GlL8bEhJ3Ov5h/pbQV+vjzJpVicMQNx9503AN6oaK9
	rSHUMFRjTf9Iusj7qh+OXfhsfER2JA3txjF9icEVpRYcZKmBLPjnLW3+mZmmKodX
	JVqz14pksFFwGti8XZFdqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797508256; x=
	1797594656; bh=rleF5RkIu3Wpe1G4Cosfs7zxpf9eSnU7M/y3nTr6E2o=; b=0
	EDAW++P2sRZeLWeQUaJ5XJxMQ1c0mYQM07DPxhfBZJHdRtb8cenLvQygpZkcYZa1
	XvoWG6ZHxcB07MYX0UQSy0tYd4b98sOijoJ747olf5+hQ9CkgSaVUACYeeSKpUp7
	Ge8WzDXMN8bIE0RwNycSKJ6C0h+DFfmLwrP7GhjlLEjppBnR2EL293GMFQYcR1Qe
	U8HjE7MG4ohmPJcsUz6pEjlfCLTRBfeMJNkcCRVOzjdeqaOrw6QtxwIa6wkzn3VV
	JAEpLceryWusb1zMbwB5Pvwf8dGreXShu5j/E6VBdz5RQ4+xqAP3+DCIOKM3bEG3
	kA2cOn6DENQH7qiUrQC0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797508256; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qXDSIx+Bv+9xUap39EEf8xPRVVmCd8Dz9ZRSqEnnLZzauOo
	CaAdqqe/4eV/BsqlzaufvdqeOEEt558iKysGGlG9Jy50SkXNy+QWCVeu0qxRUBuM
	ZuE9WdyCMQKN14toydeBURm8yN70/3tp/KG2dAzFRwjeD6eDe6+dPXQpgxH8HSTm
	Uk+25yY9MdvK7ZpiPsduhSb9fHlZAvn0pRP/0+0VyqYa7VFqTzlw6Fv1k2Omeu5z
	mWGjTcNt1l69z0atqoZVlXqd7JHA6gj1/1QyQlZxBJmVcMEflfF5CCGWFb74lwHe
	1yP2ROE6WweRe98y1fC1eAbWcBBK3sW+I015rXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:T7ucjwlj1orBdBLfL1CBJ7Cva893cK0+bvOpHqK+wjE=:1V+/5wDUvioRNoU143c9XyArdDQTcFgnL1lqIEk77e0=;
X-ME-Sender: <xms:n8wja9ewy_HuZPXQ1NuKZcly9Tz05wHIUClUFwKXke5tdZKVfJRI8Q>
    <xme:n8wja3HE0kjHbK35efp54uKF_c5QsNmVVd2jyUvaIqtF1OHGgJLxzKwnRn__6xqTl
    rOC1oNafDQcb-qAkVxQFKDa6mU3Bpr4xH7XDi0Pqiei9cp2Gc-crgXH>
X-ME-Received: <xmr:n8wjayARe3169YGb6qwBZncO7lZaO-DapkYZfAF5ET7ays7RdTPsjTkXeQFFFutpGg4JXJjN8DWHgRD-xDYev6gdLqCQ6LzH>
X-ME-Proxy-Cause: dmFkZTGgHkzSEHdf+zapyPLVM3eOt2G1p4PXFBblPZvWsMxk05eh/rXp7Tqy2wV5WZq8P+
    bkfi6k+reEw3avPi4WGyGEwmu2od0Y9tSxMktfqsE/UhAQZ9c/W4NxTuh1kGrDuhYNpMVr
    xE8mT5bE55jFyCgcMgXv8eSdGh9IU5XF0KC7ewDazWyCMPPykeEBSQFi5x8TD/NO9cdNU3
    SdcGlwFo7ieuAXRikphmQKJwpXVIauwZ63ynTOJ/ujS17uAQAyYOgwoHWDvgkKWFHC1FHW
    lvOQ6nE9b8glQgqn3IySvfL1G70dYyAym6e3vE0cdZbY9Jogq6496QAVnynax7BA0nXGVj
    v09nXUcBsRImTf6qbtkRG31C4VM6Z43aBl797yzHmkUEH7397W9mI7nPmIMJ7zgLIbz9NH
    KVHmaXZrZo4w9lt632ImMqaMzYGZp0Ez2T0UzQxWj5nRCkdXa/PUweLbZctbIRQLirXq4K
    k21+6oIBz6UNI71v3sNL3ycOoCiEyUqiLOZYolEPLHhbum34aSYr0kN3DlgQz4eNjwsWtY
    TwYFMrXvoLvJQCaQuxl5wFY3euNO41l0r82D+eG/HX4TV9g/Ls5MwQ6eGYw+gFsNssxkTX
    0Mj+nMBShIRsHNquQ8eLJMQvNX+9xgUh7gxE3TbnOugBwdWod376Zrf0MKPA
X-ME-Proxy: <xmx:n8wja670u9sIS2OJggX81qnW11bbjQcwbBjqVRIf1ErmIpwaMSbnIw>
    <xmx:n8wjaxk7r1wlm0zJHwD_nVFwiqqnwTsZuQC1hQJGTBA6VJuWn3rXbw>
    <xmx:n8wjaz42HM9Nvj6s0AZmqRPIiGSTNwtsThaK31qKnNhc7hacNtnUpQ>
    <xmx:n8wja_XtsFbJsYcCBLd3mHPsleIX9Kdzj4f96afttQE7nogmHeIvKQ>
    <xmx:oMwjazzgaj436okGPAfgc39gJZjoTnUkR5P-uftIx5mCG3r93MevI415>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:50:53 -0500 (EST)
Message-ID: <dcb7d628-4344-409b-9c3c-a9b27d54745a@pobox.com>
Date: Thu, 17 Dec 2026 03:50:52 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 6:44 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.1.195 + stable-queue as of commit
ac050406152a1e564a64355d3430e2aba612d01f ("6.1-stable patches"). This
includes all of the changes after 6.1.196-rc1, as of this writing.

Tested on my Lenovo ThinkPad T14 Gen 1 and 2 virtual machines (1 arm64,
1 amd64). Working well, no regressions observed.

Of particular note, the amd64 VM I tested has an f2fs root filesystem;
I have confirmed that this kernel fixes the 6.1.191-6.1.195 f2fs oopses.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
