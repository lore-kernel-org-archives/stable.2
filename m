Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033381;
	b=Ns1CbyCQdnhCNx05TB9GDW/tt3U9/0PXvMmbketcvKBog/Lbz4Gw0QPlKlmrJ0nUDXJD
	 TDTVaKzDF/12yUSm/P0jsVIo8hwPzdg021Bap3nOjXTaAAvegSVK+HKktzN/39Rv0IK/D
	 z3VE1BsrHIw+40XKMrUVRO9Cmhv8cB5VhRay9BK6/mHlguhMhnrw75B8MntNwsUfpKHO5
	 bO6SqnLEadwQA7ycRzOEdzGAWUtYCFNJq1pUXb7Tc/PE5/TIU+JBy6ceZGNRLXB66x7Pe
	 AK9aVF+xuIyZxYrNGa0bHHKFZ0pz+X2JL/tLdqX4GBtcOvteiQkXSdVAXWuiB4Sn9+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
	b=qZigpTqrZgM2vwtxsFWzBWu9vT6h6dVHJpLxZVZyCud9YoCmUgR1/BRdKavaFqUxZKxk
	 Mtu8mYccTDb4iaj0w2WLzFyAWCUwFDJUA30oap+6kyQ71hMVGMVCuB2/+UeRqwvJlMu4u
	 vbl0K9xSUSr56YTnPKUMD1ZyBu1sN2S9voBCMSrLmIGOhu2JeknQoSnM3RVuuEUZZ3VIC
	 zJEkTpyfYUweMtQuGO7McR25vq37EfqYeTrGGv5Hulf1NBdOn/oblNB0y0YIq0D+C/GFM
	 /K6CDRjbeSNhPTj6q3jkCKxPGBPS42Pa/TpQbfJGMj9W/IcPEHjxv6xyy1H54W75JrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AI1qnSxD;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C8C606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 23:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C8C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AI1qnSxD
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0621eec70so14268415ad.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033381; x=1797638181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
        b=AI1qnSxD7rGJjHuGRwJepTHxkNyz0aoVow3oeIHbYZe9I9r+MeZByXwIp62ainhJX3
         btjkG3jdjGO1Mhj2yzbdEKc2AtBB3bl71JQaGdklGcq5YEhB54r62XheOvC1/gEd0kHj
         UehxPXElpTaSCFDSJnDyNgpdbHTVoGDhc4G/fLmN84qUzgVjVJu56LB+V0sMIYe0BEjg
         B+TI1QpexlB5cETBYNGl8kYaZAq+WkN736G9Y5IeReOf3qkipE0P+NLKe4voLxxQoLj+
         eJySTUELit0IYnM2+Ow+lhFdlu88fM5rLuT5Lq603+7kd3TFnuenuKggPu706R8sn+1f
         L0LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033381; x=1797638181;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Frx2PT4lwsfN92ZsNPmWuS75NO5hZpIAaNf0ZlucLmw=;
        b=tqIszLKHVJKXniLz2t4ryziE2kqrLfe6jYFfr1ptiBLWPxEgd4Nm2LklW7/gUtAYQq
         FN7HQXDKceZaC4Ev2YbkfvRWsnU6rnVLl1zZiGr7aCj8hHe7D7Aw3q1QjtBy4SrpHmaQ
         /WjUJ9pRf6tQkjOWwdapTLRSiOK5dDIDd0AS6nqqtNiosHRDwcOzop0A9md+ndnPZmdI
         sX83g/W2LE5D2WmVLbwpsC/pfuT9sJQynfEtIojyUDloxw+NL3xaH8u6XgOLGO+vVXrN
         oWJAlci+9B+5PboAkiXBiWWaajF7ws0xbxL2mgyk5agJLX49BeyRylnoHxnm8WxJnBUH
         uvNA==
X-Forwarded-Encrypted: i=1; AL+hErEYZidrj6/df7e6H71PFVLeX9TT6FMo7xxQcv6zvjjNlGQOUX/u9s2foU65uBCMdTZvfWeRZOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlcWZHkCzj0OfufMMMSVAO3luWEpAvtNcrR/VexaJs3EE4l74g
	B54efvriLPJicnFt0G94v0qzGNn6lbOBFewEMN7Kgj9G3hSju1xaMFlt
X-Gm-Gg: AZFdTZcQO9YfUbdhW9H+UIFlVLwazxxdKDppfbH3nHUNZorzKV+gA0ZperWNysbw9nN
	gXWbNJa/1D1jJIOuo3JqNh+pJbcJHqLUowtC7ibmB+2/Sif/uCWRv6Ua5xFmbD3Fp/10lXd59SY
	6tgaAWDRmlxwHPPIqO+aYDiS8xrvPdOX23NhR+Z2uRNvhN1zggUzvCZ2r3B1x9C/h5dpWN20wbB
	IMLiU+wdBN5K6uJCtOe/UhcmXLgZCib9lZdJ1NksqRAWBomWezrFC/QYIaAG1s159PlNABy9Gse
	slsat6Cj8xMcL+D0DcV+XaB7t5PXz3f/lYD4LxVt3vQiUDRXzX+RyItYTmv28nmYAv7b570NiVL
	UN2qRYy3CGIJrzlXn6Uz04gVXApNZAu/qbNRheJCr+BnCbJY9eAUkUUKu3IOUfS/H/qarPGl1Vn
	wNFIBWZJym/wjgpcfmqRbTJmE17BrIcNdaJw1mmWWkAJkkDR27wo0+k956jNrC265JdLm0qHNYd
	8MtdTgu9hooQ8zZHRi4Wv8f2yH/zuq2DcO/DKfXFNJ3iTBdfRI4YjYrI7URxC/cyfRRBrzVzBDL
	HL0Urx93jRN9LeERXmjUoBosWw48OKa2Lg==
X-Received: by 2002:a17:903:985:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f49f55aa3amr1721585ad.45.1797033380685;
        Fri, 11 Dec 2026 15:56:20 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d803c4bsm28712525ad.0.2026.12.11.15.56.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 15:56:20 -0800 (PST)
Message-ID: <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Date: Sat, 12 Dec 2026 08:56:15 +0900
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h


Hi, Greg:

6.18.68-rc2 successfully built and booted in my system without
notable dmesg regressions. However, an unexpected EFI stub warning 
appears from GRUB, which is not observed in 7.3.9-rc1.

EFI stub: WARNING: Failed to measure data for event 1: 0x000000000000000b

[    0.000000] Linux version 6.18.68-rc2-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Sat Dec 12 01:46:13 KST 2026
[    0.000000] Command line: BOOT_IMAGE=/vmlinuz-6.18.68-rc2-myllvm+ root=UUID=52b2b584-3bd2-46a3-8459-cb0cec71ef2c ro quiet splash logo.nologo audit=0 rd.timeout=120 dm_mod.use_blk_mq=1 rd.systemd.show_status=0 systemd.show_status=0

Distribution: OpenMandriva Lx (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

