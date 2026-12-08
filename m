Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736386;
	b=qPfW2KJJ4fFNhKYqAwsL+qNoZw8Vu+l9KIOXZh5nlVfV7LlR0AmU6BybOATRcYiaLHeD
	 m3qIakVOH+XmwBJ9vZLq3m/wXvWBNcbC4vLdoPZecv7UFPCJEDsexP6uu/inE6D1WH4yP
	 5XawLKBOm5s8dOBVkKbo61TBU2J97F20TRXtqkgws3t9GjHYRr6oKJ17EP45KhTThRerJ
	 ORCVLQE8XI0vptTVBXDTMy4fo8qJZ4BTwUL2WrTkY4QVU+GRYiFs73Hv5I1WnUFAEHXwV
	 G2s63OBb9NOwc6DWEb1vq5ztO23MiYzskB48rKsaFKowPXWQWFnsqUcGd4b57MINAZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
	b=ruqHxMWIr+iQj0K+skIVaaWjpIrilc+QdS0fBZm8ZuQmG8faTgL4Xr+6mcuKmGswrOZN
	 dNDAR6qInpYeEc7Y0HEhCuWThY2p97UcKmjQfgFBBL5iSt8akqlJ17ljtLrRTUWN2jheg
	 GZMQv51wRC6ffO3rTW21nsDRuuXZs1HGGE2Z8U/yMMAzOYgHEDkRAb4IsBSfdoQPBHhc5
	 Kx5syBlWQcPVHIiBPV7g2cLp3oKyqeATCEcXq6CpJVdrwXlJAQhvSpbc5uLgCvEMhPniG
	 HUgQvB63bgniiIJzM39lMHLA907TcubN7HAFlxJNdEayYESVHiJ1KHg7+oETOoCYRlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHjqz3gC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259D5606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHjqz3gC
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso4875110e87.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:26:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736384; cv=none;
        d=google.com; s=arc-20260327;
        b=KtdsAruFLExhsjcHzYAkqE/RqHORdQk2EyCgRWKaLmUWyJLYv7iyy2gZaiKV/FQGWt
         bt1a6gu+IIRYTiC1WMz1gTTAWIKq2k28v1wDstlbNp/S8n9CWTX5Sj2i/8/oPfb82PZs
         SRjygDqRJmVdaeBgg8slfH6VU6Wo5WA73QKJAC4QCC9EjdbpNxo758u22BvwOy25WctH
         z08B0Q7UCYCY2XkMjzqMUn1aaebDrwusvwTptTQlxSdjiWwbrgzchQw24EAPkCVk4uew
         3AXCREJ91JtixhI/ZUpSZFlhVk81GMZjko7eDkQAUF0RJP2mffqPsO2hNEOxtz3Oy/Ge
         x4Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        fh=PmCZfe4SpfKf3zKDV6V+JCIWtxWBhstPhrqePa8vs3s=;
        b=AUM5ZyVBT5+YddCBpt3umvUHOHO0Gbxk+zRDfIa0SpmSIYjbAyUwidPi9+cYEtQJ0N
         K2Cz/gqc1NCd2gSCkmLFw/Ce1/jxF19h9Q9JbStR2qehjas9Zey5uHrgut2UaD6YZEOT
         R6c65SIoYhItFNl507gBxYtLE+Trmq/JEQge3Zp5Umo6W12NQj1uYKV5dXEOJjOM+31c
         rUUDpuGv8NwCe/lzbSXCR1hTVsEB1zFaDKt9rOZysFoz4Mhqw2tq+dczXaUtjmxczGkS
         khERmYe1gBaa01DE0UfFrAEePWuC4qIRocEQs2IqTbRvO7khuea8bGOYfn2HrKvTRYzf
         5Ahg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736384; x=1797341184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        b=hHjqz3gCrCUFqzHJZxgtap76BGOoQNMlaJmGhxcyuBaNsipR6YsAyRHH5zvBJ+TINQ
         hdvhqjSbsNjTLZdMV/jM7rV1HcJqjGSaQyYxQzrPVBl4//jV+/jec48wbSYrvmrdudJ4
         t0IRaxKEJjYxWMso5PgOq5FKUVSN9np3h9DmBxbeRPuU72QTz0Lhxq+VxYdltSq93/ex
         t9FKksZUTwlV3+ExCu0GnHR5FQ6U3uKKdFmChb/SYk+gqA+8GOBE0IcKgZJDmvbxOezf
         xakNJRB0qJvfRQFtPPVbDcZ9INnaUN6CtvccjQuDaQCHb1iUud8wDXQ8nLe9pYXNjKgw
         7cmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736384; x=1797341184;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        b=EKmFJsaB5VHnk3nvK67axa7Cz1KnGLjis41klOGvuaSpmY5WrlGtP7iWVky2/tXQf/
         uIoyI/DvqtD22D3Mh8skr7z1P4OxibmahA0DogeWg+AHdkZG+Bl+lrLLHTcUP/sycW3d
         Ff50OFSMV2QLyprkbQmJShELxqkWFun3BWJE443H6ZqrwRkfvwy8onkoCqKGsLbSPFtV
         NfdlC3G1vL+zRSIJn7mJGClbqas/DvmoeALGSfT32Rh1HF3vPW0/N1u0HOq4Sgeke01h
         QXDxaopog0F7A+s92sgfMGT/R9YGGGMAj/DcqcAWTrzZCSE0PacGdQABqdirXnnHw0LK
         WVVA==
X-Gm-Message-State: AB4q+uF+C0RTogFwnicqogE3DHobEkHl3TOR5VBj0LCXEn7Mc/7ONwAS
	6Fb0A3OKqCVlztYyUOwXukebhDVVMgZMNaJrD8PjN2EeGHjzrLhNVqttM5Kzfu7Ge7GuEBQ6ooZ
	/sEIcXwOh/cJ0gHltGdKD0p8+nf1ZCGI=
X-Gm-Gg: AZFdTZdMDsItgLMRq2NIvprlypcYV/ZoJNcm91xcSaaWiB0oU+mkRGC0rGjllGRsDfR
	wU9m9t6pCURHW2fiO6XIk8ZC5aZwuu9BaN1b5Aht6BDRzdeHjlNLBOkLvY1yAKVUSA0lJ6dAbXn
	lWlsJ5YdWf58rnV7UM84YSTIjtcN8bvYF1TAPQRO33hCUiX6/rdkUMS0mD3fWeX4C/Zvc7mPZF2
	kKtYfFT/JsQk9Ut3utR1qsNnfHOGXr8zsaK44d29fUYWHTeApxXHh3Za2TpFpf33t8RCNN8G0Rz
	taowTddz925QnlJSq9gWaxPyWC+wU0pfwSbdQY7Cn0GgXSe9M7Iur6Sctrgw0C06QaTkfBnQOjq
	1essEMhWWjWX0H9wxkmc/PmSKyhcOZsZobIV5nYf+RFT8pylZUiZwLYZBwB70jApDVJ1lY5cIcP
	Pu/hvtb/p3DrmkKAPmKVMdjcIuthFqY09ry5eCSyTDQ9zXm7A3
X-Received: by 2002:a05:6512:3b1f:b0:5c3:a326:5e80 with SMTP id
 2adb3069b0e04-5c3a32660admr1516790e87.4.1796736383904; Tue, 08 Dec 2026
 05:26:23 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
 <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
In-Reply-To: <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 14:26:12 +0100
X-Gm-Features: Aa3M54rMARFsHDc_WqCl1MIQe1aO5SWD-kmYVLjcsJvnC2qU-ybpG6BNc6nQ-tk
Message-ID: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: stable@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Mykyta Yatsenko <yatsenko@meta.com>, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right, sorry for the noise. I hit this on a distribution kernel
(Parrot, 7.1.13-based) and only checked that 7.1.y upstream carries the
same code, not that 7.1.y is still maintained. Mainline and the
maintained stable/longterm trees order the BPF call before the
hlist_empty() check, so they are not affected.

I'll report it to the distribution instead.

#regzbot resolved: only in EOL 7.1.y; reported to the distribution

On Tue, Dec 8, 2026 at 2:21=E2=80=AFPM Thorsten Leemhuis
<regressions@leemhuis.info> wrote:
>
> On 12/8/26 13:58, Matthias Bertschy wrote:
> >
> > Since v7.1.6, a BPF program attached to a syscall enter tracepoint
> > (PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
> > syscalls on CPUs where that tracepoint has no perf event, when the
> > syscall's enter event reads user memory (execve, openat, ...).
> >
> > Tools that attach through perf_event_open(pid=3D-1, cpu=3D0), as
> > cilium/ebpf does for every tracepoint, now see these syscalls only on
> > CPU 0. The exit tracepoints are not affected.
> >
> > #regzbot introduced: be94a3a77e7e
> >
> > Cause
> > -----
> >
> > The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
> > perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(=
),
> > inside the "if (mayfault)" block:
>
> Help me out here please, as I seem to miss something: why do you care
> about 7.1.y? It's EOL upstream for months now. If you are using a
> downstream vendor kernel based on it, you have to report the problem to
> the vendor.
>
> Ciao, Thorsten
>
> > /* The above may have caused a migration */
> > head =3D this_cpu_ptr(sys_data->enter_event->perf_events);
> > if (hlist_empty(head))
> > return;
> >
> > In mainline the same check comes after the BPF program has run:
> > 57918341dd19 ("bpf: Add sleepable support for classic tracepoint
> > programs") had already moved perf_call_bpf_enter() in front of every
> > hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
> > new early return skips perf_call_bpf_enter() whenever the current CPU
> > has no perf event for the tracepoint, even though a BPF program is
> > attached (valid_prog_array is true).
> >
> > perf_syscall_exit() has no such block, so exit programs still run on
> > every CPU.
> >
> > I checked perf_syscall_enter() in the published trees:
> >
> >   mainline, v6.19, v7.0, v7.1               OK
> >   linux-7.1.y v7.1.1 .. v7.1.5              OK
> >   linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
> >   linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)
> >
> > Reproducer
> > ----------
> >
> > The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
> > programs that each increment a per-CPU counter. It attaches them to
> > syscalls/sys_enter_execve and syscalls/sys_exit_execve with
> > perf_event_open(pid=3D-1, cpu=3D<C>), runs 50 execve() of /bin/true pin=
ned
> > to each CPU and prints both counters per CPU.
> >
> >   $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
> >   $ sudo ./tp_cpu_repro 0 50
> >   kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
> > execve per CPU
> >   cpu      enter     exit
> >   0           50       50
> >   1            0       50   <-- enter missed
> >   2            0       50   <-- enter missed
> >   [... same for CPUs 3-22 ...]
> >   23           0       50   <-- enter missed
> >   BUG: enter program missed execs on 23 of 24 CPUs
> >
> > With the perf event on CPU 7 instead, the enter program runs on CPU 7
> > only. CPU 0 also counts in my run, because another tool on that host
> > holds a perf event on the same tracepoint on CPU 0.
> >
> > Opening one more perf event on sys_enter_execve, with no BPF program,
> > on CPU 5 (EXTRA_CPU=3D5) makes the enter program run on CPU 5 as well:
> >
> >   $ sudo EXTRA_CPU=3D5 ./tp_cpu_repro 7 50
> >   cpu      enter     exit
> >   0           50       50
> >   5           50       50
> >   7           50       50
> >   (0 on every other CPU)
> >
> > The expected result, and what I would expect from v7.1.5, is
> > enter =3D=3D exit =3D=3D 50 on every CPU. Note: I have not booted v7.1.=
5
> > myself. That comes from reading the source of each tag.
> >
> > Impact
> > ------
> >
> > Inspektor Gadget records exec arguments at sys_enter_execve to detect
> > new containers through its fanotify container hook. On affected kernels
> > that only works when the runtime's "runc create" happens to run on
> > CPU 0, so most new containers go undetected, and nothing reports the
> > loss. Every tool that keeps state from a syscall enter tracepoint (exec
> > and open tracers, for example) loses events from the other CPUs the
> > same way.
> >
> > Possible fixes
> > --------------
> >
> > Either drop the early return from the mayfault block in 7.1.y, keeping
> > the existing "if (!valid_prog_array && hlist_empty(head))" check after
> > it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.
> >
> > Thanks,
> > Matthias Bertschy
>
