Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148956;
	b=E6pIhXlq1ioba/4M4T/rm8hUvyxsvCpmwJ8aiY0qjnJrTTy4Iy9f0sgSo25lTbp7jkTF
	 /ggJ07Q1J8Te/AapkKAGlnbaifL/5WzAV1IP9UchuySIrplCf7lPgeRiMPbOXbTJ9tKhR
	 o5MMb60i9Ca8fNFyVrACeFBtB/Pk6rD53D4sJqu+6cTiWMX4tlMD3teS8jnEL6gUISj5H
	 W9YardKYm6tubKgrKWxG61YPn4CRVgvfDOyaVKZYIXF1gw8m6Tm+kIEkhyld9drMYQBFz
	 uTJYUr7Aq2CDM6yryn2oJfH9yZuEJ/GCYX5nolHdAJJBX0raJhoUGfYmW5TkWVRYDwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=D2fT+FSrP6ngpQDpzozR34Q1eDsq/VyCQsvT3Bxe7fk=;
	b=tF5rPmgYVuyVddS5AbtGcatklp9OfmBgHBoM4RWd0kNPe9LumhY5rMMMJHmTnnQ5+etL
	 YNNWDo1sIoM/miFhZLeVrQRdHcMdaJy7zx711xwl0gkjsObwvv4NEbsYeWH0aAgVmJI6m
	 kLV2j8M/smTYRkJLajs0a+VVScS6LAta8/7TK54SIMFkGJ8mpyitmz6eG4HT6qraD0s5G
	 LRdpdWyLcYNVxkWBO75kpHbZfQ/bcroVsMYLS4Cp7kjf5h0zGo8zas99zkY74+j2O6zDO
	 tH1ORexrEHlKQmMSB2z5G9QQojIN+bUaTPatePrlQsSJ+mlVXpV7MEXbFVBp8JWCIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv8qNDc6;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A787606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 18:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A787606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv8qNDc6
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f052ae3c86so66465075ad.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 10:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148955; x=1796753755; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2fT+FSrP6ngpQDpzozR34Q1eDsq/VyCQsvT3Bxe7fk=;
        b=fv8qNDc6z29tdMCefnL2HX03/bAqIHq9mZzxEMp3gKUWrZHtPYTwK0lVVvy7SFaKwI
         +pYHDC0mLJgXjBB2RE1RtJdqHhzo0erV/RevBRnqDigArkgQzY0QUhS3aJf+Ph8h/ALn
         UYd89v3cSEtSf0kBRCmv1AbK9m4eBJ+eWJ5XvVRqyiAFb72cxzSYp0jgnFZJPeJPd8bL
         2k23IDWZYSiSdk0Rowx5xC5n/rSNNJKXaIYTW5s4gNjhO6j6VtQfrmzV+5dlbsIZDFK2
         8ISQFlE4gfmVYx0tt+5Y5jSXWS0wSzLKW1q5AwmXZoiNLE1cSZgayq832mwZqGE9FC78
         DBiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148955; x=1796753755;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D2fT+FSrP6ngpQDpzozR34Q1eDsq/VyCQsvT3Bxe7fk=;
        b=ye0AJgqwdLK82BWGg9oHWJdYwNsArVVdvxzIsBBbA9lbUf4JE0pLVrq1Dj8npB17es
         lPmRVWT9FiR6HOEiXD9cE9guhhuePMacznW6xYsm/qjYbXvVHfllfuqd+RqdsgWpl8RW
         CSRYtcT17qdM7ciGqBuUZzDOa+I7W49+KGlib8upURLhYJ5kljzxRjCCVIHtNWnqxnSY
         ATpHf42T5HDH2fDBqj/0vmHyMjTqOzFxx8P0Kd88PaDdophJrEhqmTAaVyIE4kqY/Jyn
         zle5BsS7HB2teabI7GMwmPJucgGbW63uqBgowrnl47g/4U3dkwlGZBgWXtybqZRwBQ/+
         o3aQ==
X-Forwarded-Encrypted: i=1; AL+hErFbUZVMdSKUxxUWwxAPwFwROmJz6ncna1W80Fp7elqcq/xEXX33MKQ8x9QH7pschZetyElFtyI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lzWqSD79QEmr01kOpJqba7+tpDgtWVObe/9bVIqjdfhk7bD72
	nxlOzvhQ+/57TF6zetusNFaMTJ8QoV0eMS2GE08URWx+mVrOfswA8zaY
X-Gm-Gg: AZFdTZef5RUDpeZw0iDaj3eEZSYbUgWddlCG9sx0dJ1g2Uo1E3CnTtM0O0grRHvNLtJ
	9Tm+OllMVpBkWek0pTJYK4OKT7T50u6vKyFpG+54PdPbX0kG34fxEEOefyrpnApN7XpcnC5bm2p
	5dzQmuucSRiX9dhh4FQR8+TvfLnV3j9uFw63D/BvZGp0EoAJF6ta+mCSkiAUSvFln7UhZlxJf6b
	r4j1J9n9WW5aQveBYcqvaypDXmOUM2Z/0cQO/U7znbzU2UVt965zSDz3ZUWybUZW9kjPdt/IDKe
	I7a/EbQ8Avpwezpr9QgATHSE3H5GOfLCFHrNSFVaRiu8MD3nK1LC3BEkj8Uid5OuMdY8L+I20io
	1DuD++mLD/XZPhPUGoYvsW+HJTN96PUdZn94dCYBCr32Rsg2Irl8W4hYGruji/VGuSzJmalubA8
	maBkBxavcK7zt0YwV/HhpR390mYIeeAXb8rIGSjTERRAWTacEKBW0FvN2Sn/JqK0y+a3H+T1Enp
	VneppuXpEuNnSdUH8OBEsBlGx0Ficx2QY5KZzrGtm0eNJdu0RNx/dtcL1tzFXvXnFwPWd6fodn9
	n6/jaccxu9Z73qI2k6ywPmGLAaNFWSPDpEahD1HxizQYJuxI8MMFcBRdT1jOkIvRfInHnF+cbYp
	h
X-Received: by 2002:a17:902:c40c:b0:2e9:a782:bb82 with SMTP id d9443c01a7336-2f03f1ec257mr421857325ad.54.1796148955147;
        Tue, 01 Dec 2026 10:15:55 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm188026335ad.13.2026.12.01.10.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:15:54 -0800 (PST)
Date: Tue, 1 Dec 2026 23:45:47 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: Renzo Davoli <renzo@cs.unibo.it>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Christophe Leroy <chleroy@kernel.org>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Michal =?utf-8?B?U3VjaMOhbmVr?= <msuchanek@suse.de>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	"Dmitry V . Levin" <ldv@strace.io>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] powerpc/syscall: Remove TIF_SYSCALL_RET
Message-ID: <aw8Oo7pyPGECQFNl@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <20261030084926.1068384-2-renzo@cs.unibo.it>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261030084926.1068384-2-renzo@cs.unibo.it>

On Fri, Oct 30, 2026 at 09:49:24AM +0100, Renzo Davoli wrote:
> Commit 69cb2be898be ("powerpc/syscall: Fix syscall skip handling for
> seccomp and ptrace") added TIF_SYSCALL_RET, set by
> syscall_set_return_value(), so that system_call_exception() skips a
> system call whose return value has already been set.
> 
> The flag is set with set_thread_flag(), i.e. on current rather than on
> the task passed to syscall_set_return_value().  When the caller is a
> tracer, as with PTRACE_SET_SYSCALL_INFO and op ==
> PTRACE_SYSCALL_INFO_EXIT, the flag ends up on the tracer, and the next
> system call of the tracer is silently not executed.  Setting it on the
> right task would not be enough either: at a syscall-exit stop the flag
> would then skip the next system call of the tracee.
> 
> The flag is not needed anymore.  Commit 05c033db7e9a ("entry, treewide:
> Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
> made syscall_enter_from_user_mode_randomize_stack() return false when
> ptrace or seccomp skip the system call, and every in-kernel caller of
> syscall_set_return_value() on the syscall entry path (SECCOMP_RET_ERRNO,
> SECCOMP_RET_TRACE without a tracer, SECCOMP_RET_USER_NOTIF) also makes
> it return false.  A system call with an invalid number, including
> syscall(-1), still gets -ENOSYS.
> 
> Remove the flag.
> 
Yeah it's not needed anymore.

Reviewed-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> Fixes: 69cb2be898be ("powerpc/syscall: Fix syscall skip handling for seccomp and ptrace")
> Cc: stable@vger.kernel.org # v7.3
> Suggested-by: Michal Suchánek <msuchanek@suse.de>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> ---
>  arch/powerpc/include/asm/syscall.h     | 6 ------
>  arch/powerpc/include/asm/thread_info.h | 1 -
>  arch/powerpc/kernel/syscall.c          | 4 +---
>  3 files changed, 1 insertion(+), 10 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/syscall.h b/arch/powerpc/include/asm/syscall.h
> index 32be22b995cc..4b3c52ed6e9d 100644
> --- a/arch/powerpc/include/asm/syscall.h
> +++ b/arch/powerpc/include/asm/syscall.h
> @@ -98,12 +98,6 @@ static inline void syscall_set_return_value(struct task_struct *task,
>  			regs->gpr[3] = val;
>  		}
>  	}
> -	/*
> -	 * Mark that a return value has been explicitly set by seccomp or
> -	 * ptrace so that system_call_exception() can skip the syscall
> -	 * unconditionally, even when the user requested syscall(-1).
> -	 */
> -	set_thread_flag(TIF_SYSCALL_RET);
>  }
>  
>  static inline void syscall_get_arguments(struct task_struct *task,
> diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
> index 1e069a2e7ce8..0487e94d3416 100644
> --- a/arch/powerpc/include/asm/thread_info.h
> +++ b/arch/powerpc/include/asm/thread_info.h
> @@ -120,7 +120,6 @@ void arch_setup_new_exec(void);
>  #endif
>  #define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
>  #define TIF_32BIT		20	/* 32 bit binary */
> -#define TIF_SYSCALL_RET		21	/* syscall error value set */
>  
>  /* as above, but as bit values */
>  #define _TIF_SYSCALL_TRACE	(1<<TIF_SYSCALL_TRACE)
> diff --git a/arch/powerpc/kernel/syscall.c b/arch/powerpc/kernel/syscall.c
> index 8529827d697f..f7412556a9e8 100644
> --- a/arch/powerpc/kernel/syscall.c
> +++ b/arch/powerpc/kernel/syscall.c
> @@ -18,9 +18,7 @@ notrace long system_call_exception(struct pt_regs *regs, unsigned long r0)
>  	long ret;
>  	syscall_fn f;
>  
> -	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0) ||
> -			test_thread_flag(TIF_SYSCALL_RET))) {
> -		clear_thread_flag(TIF_SYSCALL_RET);
> +	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0))) {
>  		return syscall_get_error(current, regs);
>  	}
>  
> -- 
> 2.55.0
> 
