Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559225;
	b=0o3ffVDRqKSLpFD0hb+EiGflpQAGM+QrD0sIgLBQrQb+J6MztNKWXAFn5UYUevNsgBct
	 GF8MyjObu/pIDOIpuovFMPT8RB+8F54DEAJyKESluFfKky1F4Nlk2vv9N+SQxh8cob9WA
	 zSUCycJlvqbaJ5e67bnk4YP8pT4truUHjcG1WBJmzUDSOWL1ZP39YUVdd3iNK2jRdsZ93
	 y1aDT7IaL/0ahSC1Dh5z6cnutYRR2zN6vYwCKRl0XMT2vVVzSiYiVURIyyX5MjwrDMrBG
	 eS4eMNdmjpQlxhvV9BvBrXjvefFzPiXo+s3Wm8/PwIGCU2WHRqIqj6AdaUUyg5WUvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ObWXfexoJzrDb7u1lx+eR+PS7zzy2IQoWWerCS/CvuI=;
	b=KOvdaEpC+L7Bcse7TClbzdsJGd8gwJfIXWWOyVFvbhuaC8xa9pdMGU7YXb+Wubs4tH55
	 up35X6BKpowb5kT3SxnX/y5dLP2w3gi2Hy3519CbzPSRX+/c3/KDZHK5CWpuWFaY9/apS
	 auco+0fORsHFt1kkqp2UBdrSG+Zr4HqJPxFsuSuTMWWlspGC4E05DGNwMCLWa6VHUa5yg
	 1VxemxMwi6CyO0G5Kf4M7fsbLggEC+LBrvRaVUZ/HcjmI/RqaqPpR5eigMtZTDDc/haaO
	 MljPSjkLUOeV1wRw/j4x/6XDvVgsS5DQ7G79+hO6mrmGfhAyZ9JRUsvE0NEE8wQAxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z9b7uDh5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACD4606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 15:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACD4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z9b7uDh5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so56540095e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798559222; x=1799164022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObWXfexoJzrDb7u1lx+eR+PS7zzy2IQoWWerCS/CvuI=;
        b=Z9b7uDh5LqcgMkzdil12V1pA/e0KGtNadnNAVFDb2zJSICP7H+iUCS3w13HwRQjtlm
         JHS9l8J/v/Dgz6wiQ/o9OkDUYYmKGj5yeVfxw0z8mNmu4Yi7olYM/RBILRr8uSuFwU8G
         X28LV83ht/gmcDux9rYnnSnF491LMflpeFQgyWeNlvvpIRvggmgrKfWroolobJwkDL4D
         r8zHBKThE95q1dCFTTeTuuxUITjPzcvKXBwnq096k2h0qasaSGJ4eOdk5zEXtSNr3Sht
         9HVEF5hYeAlO9ywEfon+18F0yRi8P9Ik11nwLhDHAIf4r2Oo6sd48dg6nI8lkZo1YgUW
         skug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559222; x=1799164022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ObWXfexoJzrDb7u1lx+eR+PS7zzy2IQoWWerCS/CvuI=;
        b=ax0h/6/tXnHxXcVDZy3bNP2BElCswXlMI165+pm50l4P99hbywlA/J9PiAyw8iqhqS
         8OtIUio7bEnuFczM2TBxSPDfj33RrxzLWKnzHVsUuOe1LwU0fZrGRQWAhplrwDwozntB
         oN6pOQIYBINWy9uftFPHlfS6r6st9a0Ppwpz6k/wu8ZGfLSUUx/iXEGUCIGUtn74IpIY
         iQ2wtqiZnnKC0AiO1k3C1KEgQM8KiBLsuWMJyn50xoWeyDM7kWgQJ0SzobfgOwn0u1Cs
         /8iiMAgCG4mv11S+jDM/1ULyC0o/qjw5yNuIVIrUqW/MvwtYS4RPZP3/dT3TxuGwbNSu
         siFQ==
X-Forwarded-Encrypted: i=1; AL+hErHaqjiHgrXkYQE0VOSMGFJgpW9wHPe8iTz3Igjgm91WhkyqCtsRsrqlIngITuh24SJ2JcdSai8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgh6qsUKvXG9upaBqOf4IFrry+4oM72uCIbzXlRxqcL6Ig9ls9
	t4NUcoB7pq1/4PvBR2TGavKVTQgO17NHkXVzGkSmda17DtnHPNPQKF7UA/MVIP+NdVE=
X-Gm-Gg: AZFdTZce7IKVqwYMpUeo4KlmQ3trdY4+2aMfIyNMsJb6/j6qB+Huo5SgGX6HfCO+MjW
	l1CGZn0Z3+Znuq24ouRyYVJDVwSdI+6fxcGMuWV+LrQiGIGbTtjikVynfMi39GOB/d11wj4VVIP
	fwdGHt0WQ+e3eDsRcshwh6p2+Zg4KH5zHwmsw2IZ3PZnLR/+PHo7mJY6XvU+jzytDpSX7bHp+l5
	UzF5SkLWdX8ywFzaRr6JpgqBzDMvM4gh3nbkZKjjiTdJAU4tUN1IPliQwfICD8Qy/gVG4kmZYxg
	7ReDllUHwr4GYj54LGkR70BLa+p7EjH+PFENFcEFQ5YyB6TKz208x48taY6dXPEk8ON5TTxSWa5
	YyV+qw7fnWxJ9JHNBHSSOklYoiv7L88TFWR5o5Ta49jRuE5sQXqzajq/cejhNTskA9XG/rDe8sb
	rdMPWKeD88VG4Lee5rNJNhS18jEge3t+GaFAPcSAGM9pe0gs5Pv3XDRQKABGUHgdavUXqB6B5jy
	hIUAvOk4Ndeeg+HCcG40FIqrXNuHeKFBH0QCeAgKignNh8cL771H9+9Hf44jHwpMLXGvfczjGEc
	Z0Tb72ml70VCbYpJXhps6w/3inp4DpFTVCpT9SDpxd1RAOCFcMohvtksHon/jcFpHVi76nJqisZ
	hHAF4r/Y7MSY=
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr351610685e9.24.1798559222489;
        Tue, 29 Dec 2026 07:47:02 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm648015295e9.7.2026.12.29.07.47.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:47:02 -0800 (PST)
Message-ID: <0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com>
Date: Tue, 29 Dec 2026 16:47:01 +0100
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
Subject: Re: [PATCH] kbuild: Regenerate module BTF when the link command
 changes
To: Sasha Levin <sashal@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 linux-kbuild@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227010906.3143020-1-sashal@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227010906.3143020-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 2:09 AM, Sasha Levin wrote:
> A module is relinked when one of its prerequisites is newer or when the
> link command has changed. BTF generation follows the link, but it only
> looks for newer prerequisites. A relink that happens just because the
> command changed leaves the module without its .BTF section:
> 
>   $ make V=2 modules
>   $ make V=2 modules LDFLAGS_MODULE=--no-warn-rwx-segments
>     LD [M]  lib/tests/lineinfo_kunit_test.ko - due to command line change
> 
> An external module loses .BTF and .BTF.base in the same way, also when
> a configuration option changes nothing but the link command. The build
> does not report this, and the module then loads without its BTF.
> 
> Use the condition of if_changed for the BTF step as well. An unchanged
> rebuild still runs neither step, and a newer vmlinux still regenerates
> the BTF of in-tree modules.
> 
> Fixes: 5f9ae91f7c0d ("kbuild: Build kernel module BTFs if BTF is enabled and pahole supports it")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  scripts/Makefile.modfinal | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> index 458b56620ce70..e1692fe94c175 100644
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal
> @@ -120,7 +120,7 @@ endif
>  %.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
>  	+$(call if_changed,ld_ko_o)
>  ifdef CONFIG_DEBUG_INFO_BTF_MODULES
> -	+$(if $(newer-prereqs),$(call cmd,btf_ko))
> +	+$(if $(call if-changed-cond,ld_ko_o),$(call cmd,btf_ko))
>  endif
>  	+$(call cmd,check_tracepoint)
>  

Two other issues are that the BTF step isn't rerun when btf_ko changes
and that %.ko is missing a dependency on scripts/gen-btf.sh. The latter
is trivial to fix but the former would require extending if_changed to
handle multiple commands in some form, which I'm not sure is desirable.

With the addition of kallsyms-lineinfo support, which overrides
cmd_ld_ko_o in a unusual way, it may be worth reworking this
%.ko rule.

One approach would be to also move the gen-btf.sh invocation into
cmd_ld_ko_o. The disadvantage is that the build output would then show
only a single "LD [M]" line, hiding all the steps needed to link and
post-process a module. This might be acceptable, but it would be
somewhat misleading and inconsistent with the output for linking
vmlinux.

A better approach might be to introduce scripts/link-mod.sh to link
modules, mirroring scripts/link-vmlinux.sh. A shell script offers more
control over how modules are built than trying to express the same logic
in makefiles. It also makes it possible to keep separate info lines for
the different steps. At the makefile level, it would then be recorded
that modules should be relinked if scripts/link-mod.sh or any of its
dependencies (gen_lineinfo, gen-btf.sh) change.

-- 
Cheers,
Petr
