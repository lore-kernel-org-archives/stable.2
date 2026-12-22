Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921277;
	b=gkcRxDSi65eX7tJUebPp/6yf4JVd9lOKu+jL+q/Ese8XW4V+PHH9RV9Fkne33u5hCbCK
	 hJfnqerwRDYX58qzd20zUDM4MQ4WMVICKPtoHFzTb47EQeYzphma8tEU3bsxsa1ap2w1F
	 Z1yS4lUjoBYgB3UOtUYuwQxRbJ+216wmUUy9AKsqzkN99a5O8TU4tJNpXrkGF4BzjizUx
	 iGK9pVS66AsOOKgDamW1GoiFFIu2/qkNhaX9dQKTrB3zFyv2UCBINjYbU+W895WVf0sO+
	 CiVZ0YxucG4E488tjyIlNw0IJnjJDb/o6fUY+3uIKyoBiUJ5JoKfk5p4pYfzKjmVOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
	b=FzUz7H25f0ekLizNP116HhdjWbhT0+Zju0BOd1Hp7BHKsCjS0yceZsDgCCDgjpYC2e15
	 +45nE4LPexWykfPtiPzU4V6uUv3WOymBtvaoWrVaJOuQrZR8q71PSXKZ3gyWjet5jCv2s
	 Xq5k0gYiTRvkvZxgk+lwjhf/kuVKw7w1Exet6aG7SnHhtqjXV95g20EObe70yzrq6DtFb
	 2X9pLQigOVfSRtUzFOGu5pAOCexj3uNlxLBiTjE4Hr850gSOki9NX/Ubh6NiGbkvWox4X
	 g9Hx/07O5luxS+pDQld5iY08S9X3mCNPnWOAs4yo1+wNNxMYjLCssTu2fJNDQnDFuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BSX/04k1";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5521A606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5521A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSX/04k1
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso248318a12.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921277; x=1798526077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
        b=BSX/04k1EywJlJXAweKO/tVKa21UoeGI52jsfLxenicge3yxizxv8ltu09vq6M0FiQ
         6d+Q5USmjbualyGjf0MxnCoMJs1/vHwYOmvc4wWeCKU8NrxehNywxJDTiQfjjI18kfkY
         zjErjysj6jhVCquG5zMYCgJzbMzwE+YDm0tcD0GzBZ3Ic4EVkjNfA+fMLrxhjTz/w6cJ
         rM8XmNg4LzUrMrqwIThRySB+fbkR+4S2ekxmvYMH9u4ABeDolvz2LIDiOPAZh+ow7B1L
         n8W8yLTuGSkOAQy0yqWFX7TpkhSwSAD2Bh7b39+71Ng1xZXU4w55aKgrNUXfggchPJ1w
         HG+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921277; x=1798526077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5IKlhkIbeVateqtPY8sNt38jajfQPCmsTE21NDim2Q=;
        b=tPM5a2NN9XR1MLlOGndT0+xtf9Ki+77Zk56Hn+ahLBzn8tMY+obcKXyzsisyX3GOCL
         WeGIXcV0mPhTPX/g1l5jahpiVAs3YX18AsPQFsNig1zvUYyWxJjicBjjj2RX7t+oLi3s
         7MrsCe2zVGJeja7++tfch6xX6bHSeZwpUaS6vxY1nCAaHn54aaolbzrniKqmIiZ+8vO5
         b2fclEpVh1JPAwaJCC1tqk43EifzmbkulHRx1o41quHZ+LboZ3YOT9df9F60pUt4FcDc
         ZNOkLnd0gzyNa4PQ1OHRRW/VgWntjZs3FT/ZDaiYZiOZFGqr8IU6IG/MixwQvb1VFzQL
         Ujfw==
X-Forwarded-Encrypted: i=1; AL+hErF+J7dx7VWIqmeW1R7Z2uUmiZmYlqZPk37rQYizHpfWvGnlGWf86mY+Ok8JbEuRs+SABP1I0VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRkw+A7XhG2ILIvZCT2QNt3m1hzMiZLzl65fAfwxGsycDF9T+R
	b1qhom9qvV3CgtKiYCmp6JQUGOXvJjjXK1WtLJFFcByNV9kboIKVd1wm
X-Gm-Gg: AZFdTZdx0og8yl+6up4RbUHTJz7xk3lPCDYJurZ91L7S8kiX7ir5A1G4QIxPaG0e/l7
	Z2amCo0IqyxIQCXG//X+LElC2OII0dK8ITySmFa2y9mbMjhbnnWpKpUE1eUyupWZBSBcdc6BpFO
	ch4sjfLIbbqbgFVWPUeSaKFzgnfUqdf1JkPfkQp8Ze5wdWeBWA5+nVsGU7AHcDxhCyUrmhsCYIU
	rLTRl8oXxcMayfOJtrvxveDg2zIgvenhTD40fJcnGalOke0brNR000VlcMsDaLp9TlkVD409/ik
	AXEqurwlcF9VO0WY5pIfJDAVYZNKpU6iDRsJzeS4V74kA4xLgj0YaAM7PMhGgKiNPkRNKsOhdHp
	wMViO3PoKkb+NoooWkV60DXIJSsrnIXEy0bVmJwBi91xyVfMCQhTelMBkrAFtZDHevjTMS88X/M
	bzpv60H/WvsORA7WU715ZsJmRIUg4jRXOXAuxnmIODYN8zJR4SqwwELTxwU63BYVPAAHssTY4iU
	xE72yWLJLjiJBsSCx8nuQLjFCxLSpKkYTZIKR4hMpFbk7ew/3m4JSdANMRT5h0i74SObK7m6HgC
	O/39Fu+SfTCkj+8sL7WXnV9kyYdrJEJu0D6OkdVKInq2gW9mlP4z3VeKoY9YtIdvEtOHaK3xCdA
	bQLAD0u4fLQ==
X-Received: by 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3bbbb7c79cbmr1116079a91.50.1797921276515;
        Mon, 21 Dec 2026 22:34:36 -0800 (PST)
Received: from [192.168.0.24] ([118.235.40.120])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm7325871b3a.30.2026.12.21.22.34.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:34:36 -0800 (PST)
Message-ID: <8ab77af0-0e4e-4c50-a188-d82a89eca0b2@gmail.com>
Date: Tue, 22 Dec 2026 15:34:30 +0900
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 00:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 

Hi, Greg:

7.3.11-rc1 was built and booted successfully on my system 
without any notable regressions.

Note that the dirty flag is due to the omv-specific kernel patches.
(in order to build with the LLVM toolchain)

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

[    0.000000] Linux version 7.3.11-rc1-myllvm-gf81e55b84457-dirty (user1@omv-zenbook) (OpenMandriva 23.1.8-2 clang version 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/clang 4998b793c17ac742a8b30428c93d882c50fe7fce), OpenMandriva 23.1.8-2 LLD 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/llvm 4998b793c17ac742a8b30428c93d882c50fe7fce)) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 09:19:18 KST 2026


Best,
Joungmin


