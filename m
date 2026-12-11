Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958985;
	b=FaPxJwz2Mn86ZBVHHd4Tr2UGT/yNpDY+nhAS76njdMGDkxpxs/mDh0C2h28uwjFwiqzg
	 jSu3/4HqvoHx6OS+jKB15wRpmSCB6d4RjQrOXXsy7E9i74rP7UNQTjYhE4IxpRkpTg+ur
	 B3h0kNve/klSPvhVuXoyPGXDVvJfxh3p06Lc2dNj0YznDJHj/bazqg6yteuapQKRyM/YM
	 7C4i/FMCilTiyKMDYmXe0zfKLD7zCQ56wpTF7U6paPHrqC+BQyIl2kilPqnSzXVUGL0Es
	 c/Ql0dOBEZKiJaym6vcZbb80xxNxDaFzychS2WsKKW4ZCWFuF2WK87zLouJwIf/w4Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
	b=jiT5i/IaC/rAlCRfyjXf2qw9v824+aKefDaLo9ot3Mtjr8AZsmuVHK1we4JbLlQTUPM8
	 vSxW9orLZWAlsN8rXEyrhMxMErnYrBsAIdzo7eF446ZLuqVq8z+HBd+4PPDhj/QiTrs7J
	 BhTr+Zbs8RnoND4+k/HXw/Q91xTTnfzdc1VY5RVjD+RNQ0+rD2oVzFx2uP2eR/kCn1J4h
	 xXC0x8AQ2eDdyqKgyLuAaMdhB0JGNpntcWeSyh8FyDXAKoLAz75M/8EcqzrTxE749tYUX
	 ur004tUAXJH2LRcnVozHKgl/GGXieCT2z8h3MmWyHT0DQwRTwU15czVJizlTzjrIPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D9h1xW3;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E026E606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E026E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D9h1xW3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so128230b3a.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958984; x=1797563784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
        b=0D9h1xW37o5hwRWngcqZCmj/+znoCy+Yvpkxk++F83bG7c1AkX5Mo97jQku6uHZ2+Q
         EM+XtmJ/X9M8ofgPZVn3JokQO/rWOLRF6VJvl/uokIz2nrmti3VybfzwnStvxi1ZZyqn
         8nx5NJfziiSvT/eSN9+xDV6nyvk8bD9S2A5N6xZ+hpf0vlAvhV0AYbQKp90KoopUzWFB
         L+2bx/r/hBnEbcmasu49RCcPCFtEYoLG9mwD2bSXcOy7bxjBhUNSb0Wv+ir2kaWk61cT
         Za1duuVa8L3AWlSe/jFVIK2pNQ9KNZdVSwAoI3dkiyPFlYvKPd7wEnMmQutZZcejvQdZ
         OMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958984; x=1797563784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
        b=1ALo2F97X8ZLIcTKqKyFkcDJZEBwNt1So0mMuwksehxERSYMkxguhECUeCAL5XQadb
         I+fS98K+tWZ6gm60HGocWERGCUNHi6/8PyfLaWBGKAmLjgb8jNfm72qnctjKNyX+FKXY
         SZxavo3y8Z1NrtjXFEOlI9vFDYGhg3N7o4omY6x2HbodnvGfoM9CsaExANnSi/Mz6XMB
         Nr2LWCje3TgfzQgQkupWlO8IAGos6sPwCkdu/O+Tv7V1OXrPRETDrBCEmzvCVRvS35ap
         DYoxptZeyTGdwFWg8+xV7OabetNJ3VAjNJR5RLbVCVPmDOQ7NZ4ec/J6uCjBBX0NLrjD
         qgFQ==
X-Forwarded-Encrypted: i=1; AL+hErFZY8ZVLSz2syD7DhFvGHRmVQCkjZ0ncJUikdDRotkEIUTt1Y/87OnG9MxOViapA5Aq4uBNHYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHY8WZBll38T841zNw2bt4TeYeo9E8yAoQ9PzGmhmpDH1l9Z3H
	HcIsSomG5a93HcORXQ2hxeQrQEqb1BLmbO7CnUGX3iLZsadxHLBCDdUP
X-Gm-Gg: AZFdTZcL5wz/f7X/dzH2RMmaXZx/RKKBfJYbd+a3BGwm5ahxnOLIT0/3U7xPB/JotkI
	eJZT4zTvHW/s0vLRAoOCg8/CjalfqTBwiMAggfxdvNmEneje8vYBoq2pHq94/IAYZx6njW6jza0
	zpeistI7VfPvadoVDmw9jTu0Mz8XcPNaiSw//jLu6sSgpAlJBi7JQ0uxcBC4AicNzNFik9zhxox
	lCAdqlezqLFA9N9B+kGfe5Yl7lJDemYNOZ7Z/KJ2yox2Cdu9nU2ZizOzdTXwj4lSWSOiwfVvTFl
	qMl1d2uhjhkOKvkSCRb+FzrPYXP4sh9TFN2UR310oTAbqLu1R8l+nXeec6scrjv0nC2SrX35lhM
	svAU8oUBlDLnLUVg69Oqg28/5gTdTd7Peffy2N5PuBYGFTYDtMqbH86jd+HbQMulGyZ4OoIcBNd
	0kWfsbI5AMjBzKt4DerY0Q+Qa9wW74IoeuQ6BUkKiKfwkjANMbJ8456lv1KHahG3Pa4qU8p95Dy
	/Rt4YGZUUMiV70F3hzlOC+4gIljasBKdah/NtFlHjhdTuFwjhL054LGFbSW1G5IhPe8aUnNPqW5
	dVO1CH7Gk+v3dWttHrU5xV00TdKGJsE0Bd7TAtCWXuTJwFkNVJc=
X-Received: by 2002:a05:6a00:2194:b0:8e3:c869:71a4 with SMTP id d2e1a72fcca58-8e7c876d66cmr1412064b3a.50.1796958984082;
        Thu, 10 Dec 2026 19:16:24 -0800 (PST)
Received: from [10.222.0.150] ([59.20.222.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm563310b3a.55.2026.12.10.19.16.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:16:23 -0800 (PST)
Message-ID: <4f84a0a4-0ac3-49d5-92fd-dd07c6c49c83@gmail.com>
Date: Fri, 11 Dec 2026 12:16:17 +0900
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134031.977578958@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Same build failure with LLVM as others reported.

  CC      fs/nfs/nfs4proc.o
  CC      drivers/pnp/manager.o
  CC      fs/nfs/nfs4xdr.o
  AR      net/ethtool/built-in.a
  CC      fs/nfs/nfs4state.o
  CC      fs/nfs/nfs4renewd.o
  CC      net/ipv4/tcp_output.o
  CC      net/ipv6/mcast.o
  CC      net/ipv6/reassembly.o
  CC      drivers/pnp/support.o
  CC      net/netfilter/nf_conntrack_proto_icmpv6.o
  CC      net/sunrpc/svcauth.o
fs/nfs/nfs4proc.c:7333:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
fs/nfs/nfs4proc.c:7333:10: note: forward declaration of 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
fs/nfs/nfs4proc.c:7337:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7337 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.
make[4]: *** [scripts/Makefile.build:287: fs/nfs/nfs4proc.o] Error 1
make[1]: *** [/home/user1/kernel/linux-6.18.y-rc/Makefile:2051: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2


Best,
Joungmin
