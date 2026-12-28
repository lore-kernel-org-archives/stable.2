Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426546;
	b=pmepkUneA7QX/G9E0SqTg+9lBNWKDI+QuWvmWrZ4RjYmLcjAE/AZjLJzitMg9Of1W8v0
	 Xv2lWQlz50/wWGhJKKzPgz8M6vaey/N45Y2gps9a68nrTIzX9dC5RAB8e6/6N1r01tJ+z
	 5vPSsKKpiSyOHMydq3O3mObkDw17tvsZvJqRp4SN4zv8WkTLYzNBCMoAxJBn8llIn+slT
	 wzmpAyROzu87SBwX/q6gIvoSxFzKK1/krUHg0YorlwU3jDLDL0+5yV0cesNSdcmjP+shT
	 HtEeid4sh0ZNw8mgFXC75yFWxT5Qeq3pV/XVvJ8cuttHP4V/5u2EVMVizPkSeUNAFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426546;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5ix1rYswSUKEgEupVx/I1n3Wynr0IMJKAjDGTC5v6lY=;
	b=X//nE5CfYcOgNMWfk1LSDrNeWCVjdKf8G3d+U4avRLnRg1397z1/Fp1y15loOf8KDDId
	 ufKPUBbDCeE+qyJWUulHpeYYxOpuaTImmSsSwMjYDP/DQBvVsLMdZPQL7ajqPPQrafntm
	 QjumN50TJ9yliANScuSF2UXXlm0lYepty+bAOJ/k45kCVtCR36Aj6UycPA2LA4xcVT5MP
	 tF6goEUwf9DRKAiEMSzf+eesb5EROIN7x/36trmstkQPCGztIFnRBR1IEYsnWqEXwfPj/
	 RcE1erCyEPRaYau+EcUzAMgeiih3Sitm6bbmeEHHAGby/YMl10yiWeobFTmEf8H4Fug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmFdnp+8;
	arc=none smtp.remote-ip=91.218.175.37
Received: from out-37.mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A3606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7A3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmFdnp+8
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7mWL7r7dcXLQnJtJv5Un5xyjtpIMeVT104EEaJe6KlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798426543; v=1; x=1799031343;
 b=vmFdnp+8eHJe9EAZ7cEBAaYzf0UiRJM1wB9LSo8Hr+/e6MLaqe3hGe0gQV7DKJI02Z+Y6aHR
 klwZTeH6Oq+MtOs/dKVE0vsk5+gm3P+UJIr2CEHIfFZR78lsmdTDbFTZuw3ZnoLH2NFvgfhFFX5
 0cMKIiWvVUVoSzh/z4T51efg=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id efeff3d95529ebe8;
	Mon, 28 Dec 2026 02:55:37 +0000
X-Mizu-Trace-ID: efeff3d95529ebe8
X-Migadu-Flow: FLOW_OUT
Message-ID: <a96ea3cd-1d73-4da0-8fb3-d3c34059638f@linux.dev>
Date: Mon, 28 Dec 2026 10:55:33 +0800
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
Subject: Re: [PATCH] module: load codetags before parsing parameters
To: desmitry@gmail.com
Cc: Kent Overstreet <kent.overstreet@linux.dev>, linux-mm@kvack.org,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>,
 Petr Pavlu <petr.pavlu@suse.com>, Sami Tolvanen <samitolvanen@google.com>,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
References: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/27 13:59, Dmitry Bakhmatov via B4 Relay wrote:
> From: Dmitry Bakhmatov <desmitry@gmail.com>
> 
> The callback of a module parameter may allocate memory. With memory
> allocation profiling enabled, the allocation is accounted to a tag of the
> module, but load_module() calls parse_args() before codetag_load_module()
> allocates the per-CPU counters of the tags. The kernel then writes through
> a NULL per-CPU pointer:
> 
>   BUG: unable to handle page fault for address: ffff88809db24008
>   RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
>   Call Trace:
>    __kmalloc_noprof+0x17c/0x190
>    quirks_param_set+0xd7/0x340 [nvme]
>    parse_args+0x12c/0x260
>    load_module+0x168a/0x1890
> 
> This one is nvme.quirks= with nvme built as a module. When it happens in
> the initramfs, the machine doesn't find its root disk.
> 
> Load the codetags right before parse_args(). Unload them when one of the
> steps that follow fails; that wasn't needed as long as
> codetag_load_module() came last.
> 
> Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
> Tested with 7.4.0 in QEMU, before and after: nvme.quirks=, and a small
> module with a parameter that allocates. Loading, a bad second parameter,
> a failing init function, loading again and unloading all work now.
> 
> A callback that frees its memory in .free is still reported as "has N
> allocated at module unload", because free_module() unloads the codetags
> before it calls module_destroy_params(). The same happens today when such a
> parameter is written through sysfs, so I left that alone.
> 
> Found when a laptop didn't boot with nvme.quirks=. Investigated and written
> with the help of Claude Code (Opus 5.6 Max).
> ---
>  kernel/module/main.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 3fda27a55a..367f4a75fd 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -3616,6 +3616,11 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  	if (err)
>  		goto bug_cleanup;
>  
> +	/* Parsing args may allocate memory in the module, so do this first. */
> +	err = codetag_load_module(mod);
> +	if (err)
> +		goto coming_cleanup;
> +
>  	mod->async_probe_requested = async_probe;
>  
>  	/* Module is ready to execute: parsing args may do that. */
> @@ -3643,10 +3648,6 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  			goto sysfs_cleanup;
>  	}
>  
> -	err = codetag_load_module(mod);
> -	if (err)
> -		goto livepatch_cleanup;
> -
>  	/* Get rid of temporary copy. */
>  	free_copy(info, flags);
>  
> @@ -3655,14 +3656,12 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  
>  	return do_init_module(mod);
>  
> - livepatch_cleanup:
> -	if (is_livepatch_module(mod))
> -		free_module_elf(mod);
>   sysfs_cleanup:
>  	mod_sysfs_teardown(mod);
>   coming_cleanup:
>  	mod->state = MODULE_STATE_GOING;
>  	module_destroy_params(mod->kp, mod->num_kp);
> +	codetag_unload_module(mod);
>  	blocking_notifier_call_chain(&module_notify_list,
>  				     MODULE_STATE_GOING, mod);
>  	klp_module_going(mod);
> 
> ---
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> change-id: 20261227-module-codetag-params-4a629572dccb
> 
> Best regards,
> --  
> Dmitry Bakhmatov <desmitry@gmail.com>
> 
> 
