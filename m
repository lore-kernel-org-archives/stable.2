Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149004;
	b=j5VwHwkCa74z+BChvQsiZD+1lRlcNQGkxjoz5p07tOKZbup65zoBbfkCZX5gb5R+ikEs
	 miGF8/vPVkJ0YfCFbOj7G9yt9GzpYPmXNQuuujKUmeYFiaVgmaZkI4Rhp9QB40dPjOi4/
	 IiGo7v93gu2cYNbHfd7k+idbKZymD0EMmnbphL//BMYzFiE2gMwBkj725z8Du56/uoRC1
	 LBi66FKoXHhan/4msDvOlqHNHU4G3X+VcT4MZaOZQBK5zBNf9neLSMl9AVnBpqj30BiRs
	 CVfFDWIxc1FPP7iWOeoC4OTOBvgV4GWFwCAi0ySwdtsyxmfmy7QZXBZHMBY/ltAks/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
	b=r4HM0EowkOuUQjFYZY7jHCRKL6f/3PXPYhrNOXmNtX8l1cevuq0Jd5oEL4F12IwRDESZ
	 8v3ACi/P820cJsNDlHwdobI8fTpPKROi+WfaXzRDSXcwVWEB55H3WfpssdLNoIE2aq2U9
	 xQ/MoJLUoDt4i5YPVIAjeRT3/JcAgTxYlgQM0UHtOexx4aIzKnSaHZVEV6MBDCMsnI7EN
	 fY239q8JOWvo7zAOJUUSS/GwDXD/8OJTQJNlG88cuqsL5YJ409hL6+H8/QD5LVtahrf6O
	 1Ix9B2qEryzFzRHpSITxkWkcDmt+f0nWIf1q7AQwPy6CypZ435xo8op+xWwmvNX6HcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHqRcq7;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A575606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 18:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A575606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHqRcq7
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6189492c88.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 10:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149003; x=1796753803; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
        b=0YHqRcq70ldmX3PaN77EbkguD7B69NBBD8hrFKxrl6MLfH1TBcY8XVz1fCzqADwkxO
         aAaPlxQBTi3C/PQwjJvMsiQDsORBXihIz+FUN/NJwC1/es+YDjBtMq3cZaBvmYWDtuiz
         Kev1CfZizAPkC0QtCHdZdbo4Rq+nlkxrCgUEVkd5ir52oG+/D0k+s0Q/Xj8JiI6OOwxg
         67ww1Kc7IafLgMcEoQ0yHjE5bWusKtQhsZ29NSSSWXdF0HlYk6SJaV4aTjTZDfbMTsVX
         OHs9JuF34DRwdjDtyK1Xc1O3w/DuIrFPeZ8K45Uf48SkuZjYpM4k6rICijXAkR4aoA2L
         rHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149003; x=1796753803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
        b=V1L48s0GYd9RWRr07IVpiasq+B0AQDLvLHLgbxZCBdKNBmF71z66sS+wgLw8nNSTzr
         nldXZBhO51hL/HeNkUfxZXNs6Zk8RNL//5wkriRSZ6sdvCluydx2dU8eef2g6T+hRo0p
         w/86Uo64sMB1AscNGrlW5eid5jJ1b3M/zyVWD8yJPBFDny9gjZqNwgNorIcaZnyPkuDg
         66C0c4zQ8DNxSLg8UXrptzLUHSWxOVFFfJ2kTS07V2x62CDidizg0l0Hf02ElBekjcA9
         iZH7RGj/T5UKtOb+iXaZuL90WJzuHvxICfE796t8fhAS2ON3hyXLe+8JWPx0XoKkUTDB
         KITw==
X-Forwarded-Encrypted: i=1; AL+hErEyEvuU8Wd/CtPhcZP4dG2Oi7Si34mUILg3PFU1l6FjQ1Df+DznNnoUaRgasj+T6EMVUrNw7Rs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+leiIr++9IkJhqlHYqzzCRKWy4T5HhSWwyDPBKjbNcHgQm+Dp7
	tbIxQw6CQDt7F3MiiWC+CkMtaJ4dQPp0qKFdJd/aMpCxDBiPU5JFr/aR
X-Gm-Gg: AZFdTZdNG626mY10USJ5V36SEQUnN1eNMkrqw+ci5Bux1HE5J+LTPybYX0+jQHTBfGL
	Yilq9Ue13fHLZkGE/hdrjRb81avbtRKVW9x8gip83FWL62tfgUT0fLum+Ue8KatA8DiYPBkklV1
	K+b+b2KKK9uATEuEyIWPo6pO+xnlJJJrDot6lc9tOQu3EBFlOwbp89vdLSY6qA0zOPGvcy8UvJR
	WHubR+UvbN9drPIyMBD9wSNeAP6HXHMBMYO4qxT0bGWgkwC8wVnm5m2uKima/tX6vxg311yJZx0
	DEiT4nUefYvheaBCHhldc5zOwA4mWMjHpT39ZGmqVMlD6ZSbWp2OqwTMMXXG5T+XTUqqR6nyDWG
	0lCDdddX7N+I+15UBtBOy8N/shCxV6zA/JRn2iEVdNYNOeKryrL762U3apiqr2Vl0ENF7hSR7DP
	MrhqAC9p7F1GcZcDDdLiTqXl/9OZ+JscY4Z+K6v7LbQ6FFzjRq5IWHZhSBHGRQMn6cF4J20Nwbn
	LuIyv+ztbM1wNe+4ESny/QsEK5oKk2E/KJSAn1yx6qJPSvDt9ij2X/4V2acLGAaIP8mEXskKamc
	n28Pe7iA0FJtpY4G4vpGispDohfv2SXCy5iMhp4iLNLBt5uZu9eSk3t2WOpuVjU5Wte9V3Ri/EQ
	nCPdrSKyd73oTkjjtZztQmQ==
X-Received: by 2002:a05:7301:2222:b0:384:2662:a7fe with SMTP id 5a478bee46e88-3856c9a1180mr33575879eec.1.1796149003236;
        Tue, 01 Dec 2026 10:16:43 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm127866659eec.5.2026.12.01.10.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:16:42 -0800 (PST)
Date: Tue, 1 Dec 2026 23:46:35 +0530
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
Subject: Re: [PATCH v3 2/2] powerpc/syscall: Return the preset value of
 skipped syscalls
Message-ID: <aw8O86C11mccjcn9@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <20261030084926.1068384-3-renzo@cs.unibo.it>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261030084926.1068384-3-renzo@cs.unibo.it>

On Fri, Oct 30, 2026 at 09:49:25AM +0100, Renzo Davoli wrote:
> When ptrace or seccomp skip a system call, r3 (and CR0.SO for "sc")
> already hold its return value, set either through
> syscall_set_return_value() or directly by a tracer, e.g. with
> PTRACE_POKEUSER at a PTRACE_EVENT_SECCOMP stop.
> 
> Since commit 05c033db7e9a ("entry, treewide: Make
> syscall_enter_from_user_mode[_work]() indicate syscall execution"),
> system_call_exception() returns syscall_get_error() for a skipped system
> call.  syscall_get_error() is 0 for any non-error value, so a success
> value is replaced with 0: the value set by a tracer, or the val of a
> SECCOMP_RET_USER_NOTIF response.  Among others, the seccomp_bpf
> user_notification_* and TRACE_syscall.seccomp.syscall_faked selftests
> fail.
> 
> Return the error from syscall_get_error() if there is one, and the value
> in r3 otherwise.  The error path is unchanged, and a success value is
> returned as it was before the conversion to GENERIC_ENTRY, when
> system_call_exception() returned regs->gpr[3] for a skipped system call.
> 
> Fixes: 05c033db7e9a ("entry, treewide: Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
> Cc: stable@vger.kernel.org # v7.3
> Suggested-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> ---
>  arch/powerpc/kernel/syscall.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/kernel/syscall.c b/arch/powerpc/kernel/syscall.c
> index f7412556a9e8..7b35b895b70c 100644
> --- a/arch/powerpc/kernel/syscall.c
> +++ b/arch/powerpc/kernel/syscall.c
> @@ -19,7 +19,14 @@ notrace long system_call_exception(struct pt_regs *regs, unsigned long r0)
>  	syscall_fn f;
>  
>  	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0))) {
> -		return syscall_get_error(current, regs);
> +		/*
> +		 * The syscall was skipped by seccomp or ptrace. r3 (and CR0.SO
> +		 * for "sc") already hold the return value, set either through
> +		 * syscall_set_return_value() or directly by the tracer. Hand
> +		 * it back in the form syscall_exit_prepare() expects: -errno
> +		 * on failure, else the value in r3.
> +		 */
> +		return syscall_get_error(current, regs) ?: regs->gpr[3];
>  	}
>  
>  	if (unlikely(r0 >= NR_syscalls)) {
> -- 
> 2.55.0
> 

Reviewed-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
