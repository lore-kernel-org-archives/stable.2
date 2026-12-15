Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315580;
	b=NYcJOuiOSwEt/L2F9PCe61vyVEOkSTixHro4Au3AsXr92JYckslGecj7BCaInEEWUO/K
	 H3PrrZ1sQ0m8069Sll3aFyloY7sJCrcvT9skyGo4KxctO20TJ318IgUvgko/NGrklLPsP
	 4Ljaxgdx9DDHubad9CSWawxGBITtEcCylp01zi83USXpIKdSkYDDk5WjLobgUd+9keu1M
	 hCNv2qqY56uGVyt4UOkiYesCqPZoxY7JuwM8CdR9BGBM5BWPIxYf+TZrC7YAdBO4I4hIh
	 CQWE2mGlzljdBY3UMJmtHusapd2SYqB+Mj614ktjPytkSiYaLRV42hkDXeLonU7M4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315580;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	b=NY/m1joqpyle26mWYIV1vYy/s1hw7hESX6TqyEySAJyc7bAgDmKk1MWjWRFk7W1cwqJc
	 xCpdk1YycJYCOZ4RYmANOlfFAK2CXRowu1yRIK9CMeyIC8PV2+CfVTa/EiDYHX2yEboEz
	 494r4aFRxSf/sktOZ4cOGWe8N80DVg/UELEAC9yEB0yae96qMApNUIbtLUMFG/eScMjkk
	 R5IrjyBQoigr1c8uAXShJrMykGFm1UMsyzBjz3qlPsKXBNC9XPrhhnPhjV+iA9re09C/Y
	 Z00UUcnh4U+vicCFc9p1yxFs5V1738jwa9d+SKjzO35SHPslkFD7leUx4OqElqXVV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jhzS2K1Q;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12055606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12055606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PstqM4NW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jhzS2K1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797315579;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	b=PstqM4NWATkJmnYRkN5sITEOHodTzvEABWMqWwYgio1Z8N0ng3Z1/5WtQmx8sHK8+URuc7
	IM6otQtY4xWzfnvs3OriFubc9RHgjCFRxpxzoUOWbzTFbnjHiRGHZF5R8qVpIsQDXdFFu+
	LUOoTvaXqeZzN/WduPJkKGQn4wYsv1g=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-133-gG85m1egOlimID0NG1vQWw-1; Tue, 15 Dec 2026 06:19:37 +0000
X-MC-Unique: gG85m1egOlimID0NG1vQWw-1
X-Mimecast-MFC-AGG-ID: gG85m1egOlimID0NG1vQWw_1797315576
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so411413a91.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797315576; x=1797920376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
        b=jhzS2K1QsE3B0ikqXGTAcLjmyEdkEht9QnzdfYT8VMV5afO/el3yFwgIkY2GCCiODV
         QnvfAVPar1qcuOQTPURXHxqsnSAVznr2PwUsPjSTF59NDJfje4xaFoAEO8cHwbYUhZol
         Frh/yE34Qc8hvbXBXYh2UvUSjm5+KygHG5g6Yzu3OuomAB+9+5ZZZHQnt8uEphs4h6cS
         t+z87lzFRoltz0u6WMimlqIEeM1qdl6Z7yGYBkVwoje9nE2MddrILyTrdKVDhiPN1ajr
         4iOD5PwDTFTvhh3KWoCRaQ9Ef7VZZFJg1PYyAl3+iBk83FvncztzadtYfNsG79jq5mc3
         hYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315576; x=1797920376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
        b=X95CUTvg1qb+ivJgLGVN08JhR0ED11+qFZTB9vLeGMqdClD92eRac/6/6UPf9l5gRD
         P3GmTI72E6vaFm83cmVOLs/NPujFwsmWCDJay+tUodQE4N7DExMqSOmpl6vjbKnyOpbu
         mtstuLoVFnjCZaMzTl+lcovLJBeD6ntIUD/Vc5096I/89bLE+VkXj0woo6Wzdq0m5U7G
         9XAmr/IJmbZbiRXLW6+L/vKYTUGEUUmhSXPIJEOOA2/92UNo88TDkZKYfpwoeuWF8FHL
         EtRef8r9OMz+J3QoNdGgzDhNsSifJMjmnU9EZy5c4jmz40V4zHKj+aWS4Pguz4nvvl9C
         Wvpg==
X-Forwarded-Encrypted: i=1; AL+hErFH4I8FaD5AohqOG9aVczWK0XDDH6TxBUZvTK3zpDGHhz/CF9keu19e5xh7MDU64ApOUICUtEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJX45O7n+ButUmNnzywpYHJPYSwBES4c2TE5g/JZluymD1vxN2
	z0lMBADWry9nKUfhXzxZ8UGDqwyg6oxykrVTA2xnICLSplc3i33cjf/6zVPQ0Ull5JlJw7nNotu
	aX/EKlddyaDVziv0iuWsbPODdOaVsHeCv99R4niV9mAeJKYs/CxESd9DRUw==
X-Gm-Gg: AZFdTZcAxu4UEw3KDSADEczElgnI82bR04zSiUZxt0ZxRlvpf0ipmkaPwmVo7wU4JX3
	z8cNfLZ4DMYZZbDjybUXi7XNRCoKJqtUuTHlO+Y//zsAw81OEXC9N6YhBogdzo6z7yDTVLCsYrQ
	ieP/9oqAdjVXNiYJNGOMF/9839rJeyiAsPiF0HwET6btZVS39JhamQY1RrB3Z+uswk7tsCBkjwG
	y3b7CuX/cVFMxkN+VvHR4QeZZk2t/rloT19QUTxtmVc2MgkuG24usfqSS4ArJUfjgp9UsK4ZAo3
	khRYOUSqGncht2qLv9XsQKWKZwv1uaFvBJeXa2wUIN/ZR/vbWk4xg/FvZk5ATunFZNUPTHOAmIz
	438kX2VyeCEygMfbPNipBF6zBoJjgYkKj7k6h4HThI/1Py3X5sFCiONr8cPRkecomV/chUoN4y1
	nzUbvhkKPgvhtWaYhvyJ17GSuGmvWEQ3TZoYEiIBDp23BirCX5GxQuBqI=
X-Received: by 2002:a17:90b:4f90:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ea02cb14mr6684749a91.42.1797315575613;
        Mon, 14 Dec 2026 22:19:35 -0800 (PST)
X-Received: by 2002:a17:90b:4f90:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ea02cb14mr6684707a91.42.1797315574738;
        Mon, 14 Dec 2026 22:19:34 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1? ([2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm13293259a91.2.2026.12.14.22.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:19:34 -0800 (PST)
Message-ID: <d853ad68-cf18-4d94-89a2-d1a137a6693d@redhat.com>
Date: Tue, 15 Dec 2026 11:49:25 +0530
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
Subject: Re: [PATCH v4 0/4] powerpc/kdump: Support high crashkernel
 reservation
To: Sourabh Jain <sourabhjain@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
 hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
 venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
 kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
 akpm@linux-foundation.org
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sourabh,

On 14/12/26 2:05 pm, Sourabh Jain wrote:
>  Content preview:  Add support for reserving crashkernel memory in higher address
>     ranges using the crashkernel=xxM,high command-line option. With this feature,
>     most of the crashkernel memory for kdump is reserved in high memory regions,
>     while only a small portion (64 MB) is reserved in low memory for RTAS usage.
>     This helps free up low memo [...] 
>  
>  Content analysis details:   (-2.6 points, 5.0 required)
>  
>   pts rule name              description
>  ---- ---------------------- --------------------------------------------------
>  -0.0 SPF_PASS               SPF: sender matches SPF record
>   0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
>  -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
>   0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
>  -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
>                              [score: 0.0000]
>  -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
>                              trust
>                              [148.163.158.5 listed in list.dnswl.org]
>  -0.0 DMARC_PASS             DMARC pass policy
>   0.0 RCVD_IN_MSPIKE_H5      RBL: Excellent reputation (+5)
>                              [148.163.158.5 listed in wl.mailspike.net]
>   0.0 RCVD_IN_MSPIKE_WL      Mailspike good senders
> X-BeenThere: kexec@lists.infradead.org
> X-Mailman-Version: 2.1.34
> Precedence: list
> List-Id: <kexec.lists.infradead.org>
> List-Unsubscribe: <http://lists.infradead.org/mailman/options/kexec>,
>  <mailto:kexec-request@lists.infradead.org?subject=unsubscribe>
> List-Archive: <http://lists.infradead.org/pipermail/kexec/>
> List-Post: <mailto:kexec@lists.infradead.org>
> List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
> List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
>  <mailto:kexec-request@lists.infradead.org?subject=subscribe>
> Sender: "kexec" <kexec-bounces@lists.infradead.org>
> Errors-To: kexec-bounces+mpilaniy=redhat.com@lists.infradead.org
> 
> Add support for reserving crashkernel memory in higher address ranges
> using the crashkernel=xxM,high command-line option.
> 
> With this feature, most of the crashkernel memory for kdump is reserved
> in high memory regions, while only a small portion (64 MB) is reserved
> in low memory for RTAS usage. This helps free up low memory for other
> components that require allocations in that region.
> 
> For example, if crashkernel=2G,high is specified, the kernel reserves
> 2 GB of crashkernel memory near the end of system RAM and an additional
> 64 MB of low memory (below 1 GB) for RTAS to function properly.
> 
> Currently, this feature is supported only on PPC64 systems with:
> - 64-bit RTAS support
> - Radix MMU enabled
> 
> HASH MMU is currently not supported because kexec segments are loaded
> into higher memory by default when using high crashkernel reservation,
> and HASH MMU does not support booting kernels loaded at higher memory
> addresses.
> 
> To support this feature:
> 
> - CPU feature discovery is moved before crashkernel reservation so the
>   MMU type is known before selecting crashkernel regions. (Patch 01/04)
> - RTAS argument handling, allowing RTAS to correctly return to kernel
>   addresses above 4 GB. (Patch 02/04)
> 
> This patch series leverages the new firmware capability property
> ("ibm,rtas-64-capable") to enable 64-bit RTAS support and significantly
> changes RTAS call handling. Feedback is requested, particularly on the
> overall approach and implementation of the 64-bit RTAS support.
> 
> - The approach used for enabling 64-bit RTAS support
> - The handling and conversion of RTAS arguments for 64-bit RTAS calls
> - The RTAS call flow and MSR handling in 64-bit mode
> 
> The new DT property "ibm,rtas-64-capable" is currently not described in
> PAPR.
> 
> Changelog:
> ----------
> v4:
> - Do not introduce a new device tree property, linux,rtas-64.
>   ibm,rtas-64-capable property is sufficient. (02/04 – Haren)
> - Update the comment to clarify that the first memory block
>   added is usable memory. (03/04 - Haren)
> - Rebase the series on top of v7.4-rc7.
Sashiko has flagged several issues. I haven't had a chance to go through
all of them yet, but some appear to be legitimate, could you please take
a look?

> 
> v3:
> https://lore.kernel.org/all/20260824081202.264913-1-sourabhjain@linux.ibm.com/
> - Fix minor format issues 1/4
> - Handle the kexec where prom_init() is not called 2/4
> - Single API to find high crash kernel support 4/4
> 
> v2:
> https://lore.kernel.org/all/20260708143357.673251-1-sourabhjain@linux.ibm.com/
> - Detect 64-bit RTAS capability using "ibm,rtas-64-capable" instead of
>   relying on instantiate-rtas-64 failure handling
> - Add proper 64-bit RTAS argument structure conversion and return value
>   handling
> - Add dedicated 64-bit RTAS entry path
> - Read the actual "linux,rtas-64" DT property value instead of checking
>   only property presence
> - Simplify rtas_64 initialization and tracking
> 
> v1:
> https://lore.kernel.org/all/20251027151338.819957-1-sourabhjain@linux.ibm.com/
> 
> Sourabh Jain (4):
>   powerpc/mmu: do MMU type discovery before crashkernel reservation
>   powerpc/rtas: Add support for 64-bit RTAS
>   powerpc/kdump: consider high crashkernel memory if enabled
>   powerpc/kdump: add support for high crashkernel reservation
> 
>  arch/powerpc/include/asm/book3s/64/mmu.h |  1 +
>  arch/powerpc/include/asm/crash_reserve.h |  6 +++
>  arch/powerpc/include/asm/kexec.h         |  1 +
>  arch/powerpc/include/asm/mmu.h           |  1 +
>  arch/powerpc/include/asm/rtas-types.h    |  8 ++++
>  arch/powerpc/include/asm/rtas.h          | 10 +++++
>  arch/powerpc/kernel/prom.c               | 29 ++++++++------
>  arch/powerpc/kernel/prom_init.c          | 17 ++++++--
>  arch/powerpc/kernel/rtas.c               | 48 ++++++++++++++++++++--
>  arch/powerpc/kernel/rtas_entry.S         | 17 +++++++-
>  arch/powerpc/kexec/core.c                | 51 ++++++++++++++++++------
>  arch/powerpc/kexec/elf_64.c              | 10 +++--
>  arch/powerpc/kexec/file_load_64.c        |  5 ++-
>  arch/powerpc/kexec/ranges.c              | 22 +++++++---
>  arch/powerpc/mm/init_64.c                | 26 +++++++-----
>  15 files changed, 200 insertions(+), 52 deletions(-)
> 

-- 
Regards,
Mukesh Pilaniya

