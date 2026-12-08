Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734713;
	b=oMdFtEjz55MKVD1hb7F6vKY9GTEJ6zcAB+7lIQeCAHWEOCPRvFOQntgsVbvfdlPXLi1/
	 RTjKTlS00jX2Vbkk9+LKGHkrfELkWqaXdKF+CbyAm5aUQ5jTqEBPkTBrzgd+sNTedkDra
	 b+bpZ/z4ir6C7Pd/Ff+QnK7J0Ubni5X0iedqbYMjNany6YQgDVbWFHPuubaRRd6mkAVeD
	 fMycSVzSUKxhGIoOLUMoJ4eEawfV9rdWHvzj0UvjW+k5jvyJKuBozLpvCshLAxsuofgqI
	 om0Ty+Fupz2bXalUiRpzvXaXxO82WrrJlnBs7yUAu9wjV763NrTQ+N8HXAaN3WUDTOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
	b=dKLvgfLek3+MOmwzIProagaNRutX8mCUrvlwE3DonbBLgKmOzSp8P/z0xjSvXiuO8moj
	 HCW67pp9+D8DwDszebBE1uYJUYZWtO82A91jbIhTt1NjtDZH2b5WMOoIJ/NgPxEbPSNCM
	 TbGjDFVBEBRH+OOz3PsnekQ9c4cnr0/oM+vn4pgyQlKEBzo+eUOHIShdmQmKGsGzZgpGh
	 ktNFqSYklNM+xUGBi+k4oYiPwKrRm86ARe8WIrS8EBDNuIigP5dFMnedylKeDzhQ3VMct
	 DMtt7KLlzBiJpCqhQKy/f59F+SltmIaz+vxKCJhe3rIg6Walk8G3TxNZVkG9P6ypA1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q38ZpGna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB83A606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB83A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q38ZpGna
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so1766287e87.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796734711; cv=none;
        d=google.com; s=arc-20260327;
        b=DvgxNrmhO6rV5GUX6KapFGHU6hJxzyWfJtnaRHEoz6HZtssVNuGDU5O1wP5YlfRi6t
         ifcVvEl8sFNi/TPhPiSe7afWWF6KLG/TUg4iKyxVnt3iYjJjHLFaR7iwaGc3yaMZIybx
         ng0fmr+WPs/FcGeuXjfaN3BqxNJucvTZsH3SKhYySKWSFfumsEqfqLLEZAGLwUFzQ9qy
         Q95EIXESmrJ8mlAobvRsYinplCec+ME25WN0Qw59tQWo52TBaGMCy5IHpkt2VtVRLnDW
         fwzEqscMftJB9XU9gcu9CHM1PWzBTj6WXudSvyXemRmFfrDBiL9EYGMbvYgtUK5Dp+xj
         rGeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        fh=RPjowIC/nFh2TyHqJ4VttP9pvy9CaYbp0GtIW/xlPN4=;
        b=Tm8j9ZWt6cleyiIAXuDsRRJu1X8bxpLJ/miOzWc7RUq1UEM72Mj62Vw5kWhTAcGH/h
         WB9SPlk2+qphKdAHwzBbseTbICWaP9fEi6ViI5Y5zvFZAEHC5xaz49XtTGRcREZZIHBG
         lr8UdNub7B7edcLc0s6tjYd2w/ZELHbrS1LtXk6+GYSiORhYNZRr+WHclt4NFFKFWOwH
         qdKPVvjOx8uhBLo1cNYfZkOEcmfUooL/+ZKpfU2gUqc4CpqkjhUx15PhKzd3pBaVTHom
         0dMzFxdF01a4RLWXFs0vYeydH06E8LlFZdhkJ7tc2gCCBgc8l1s2MtPp3ogEaaXWbGXx
         xoKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=Q38ZpGnaKdUYiGUt7A7Pk+is3K+lTc0Z8r8jlyKWQ+Umbzf7gpS3WVfYS1yxaWyskW
         mmYqPVdKGPK2AV19WwJtvtCiMOW3Nt3AFzcGNj8sHq31JOKBUI5tK6cvDzN7nDH/K4QL
         O9ZTIiHcmhEMSpjHiv3EY5vnYFaUZrOfAc8A8Jmas0dOX0vFMy0oNs9pYnurvbw9Zg15
         pi9UAdRs9Jm78vJzeGCmmi4Sdw0vnIuYmhhCj/jf5OcskBEm9unRXHwer+q6u1V0RLH9
         fW9Y/8t9QhNUTrL9Cb2RKfv2Ri3PhZO0R+cNE21l9QxIi2flNaK9twbhTdw9gJx0kq2m
         iopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=n+PcPKqN8IDpoUp95rpmzLgLjt77MEQkWS2FMODr9qFr7nhbGIk/z0PF/DPOuvBkD4
         CBWMRLqSU57z0KuUXDl1FD4kFVFh1tYto3fkK51TaRJorr71FZvaQ/P6O4/lZo4CkCXk
         +QZ43e+QfIEc1tqjCJihhE/VZWtA37mvidyVkUki65bA0sBOjZbvZfT1WxSI0k/HWiLc
         ji/kZgT0Si59qgYQDW/KT9YMntmJbHfkj1Jm7Uf1fw7tuVoF5eDwc4Ha9VUkSCzx9+91
         ZHtSwaqPQIIPPnuYrWZ/vgP2GvvyuXvY3/Xe91NW99ZnUISvDmQyq0AZqWEaOyF8hDSO
         O1Mg==
X-Gm-Message-State: AB4q+uEqSf9lSu+vIKH1qCr6Z4AkZmmyK6EgQCgJqyjRJsBKrCNS4wuP
	eUOHsTjR/ILaBR3AdX0Y8yUMYVsGRwA6htNskbwnQNa1TgMZ2sTVc5s3K/l7dkDcEjd4KBv9x4p
	OqzYoLUsp/VWJjE1+TowT410mT6gYicck0nOgBo4=
X-Gm-Gg: AZFdTZfSIkG5oP1qtplS0KW+eTMI23LUW5s2DqdTtvoTmS1+4M4kV8nm9daQxfLPRuN
	53fmCkiqLUtU+mgwPvgB1v41A9/WRbmALmFTbUf0AOEBTvs5S0TD+5FbpBUgVm4GGTV520Usc8M
	YwmFnaEhktN3IJbrNVUSBHq7jwu8X6stjylie0SXnVkd1uL1UHzD0ON8jZbrzseYtVFAgAlZRZB
	PpgRfiSQ2xzNWyDchZqbjcT9Bo5EfUXHlgGZMhkmou+CvEVFDH/9lri6UMJKICFmMzP9BYfUYNv
	nXOrJGI5V8e64Rcf3jHcxc9mTjeVv8hi55oSMkldnyNitsBkPQZkMLPVYKo8HHafnR7pRMsSn6Q
	D7oDVF0JKrXYSdIZKPhEvZxqjCol7tL9HbwilNoxHgpQkan/QkJR74liuUOdm6kS/9P5FFcsKfk
	jsyCAcCO0bKBKpvbua0ijnsMnxfUqAjAhxytl/uB1XJo6NF54e
X-Received: by 2002:a05:6512:4024:b0:5c3:9bc4:366e with SMTP id
 2adb3069b0e04-5c39bc43a66mr1686601e87.65.1796734710957; Tue, 08 Dec 2026
 04:58:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 13:58:20 +0100
X-Gm-Features: Aa3M54pnmwH7quUVlPdYzPciH5E-hIye1R_QHZc6QL26CwgPh4cmRg6NrmOeq2w
Message-ID: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
Subject: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints only
 run on CPUs with a perf event
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mykyta Yatsenko <yatsenko@meta.com>, linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

Since v7.1.6, a BPF program attached to a syscall enter tracepoint
(PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
syscalls on CPUs where that tracepoint has no perf event, when the
syscall's enter event reads user memory (execve, openat, ...).

Tools that attach through perf_event_open(pid=-1, cpu=0), as
cilium/ebpf does for every tracepoint, now see these syscalls only on
CPU 0. The exit tracepoints are not affected.

#regzbot introduced: be94a3a77e7e

Cause
-----

The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(),
inside the "if (mayfault)" block:

/* The above may have caused a migration */
head = this_cpu_ptr(sys_data->enter_event->perf_events);
if (hlist_empty(head))
return;

In mainline the same check comes after the BPF program has run:
57918341dd19 ("bpf: Add sleepable support for classic tracepoint
programs") had already moved perf_call_bpf_enter() in front of every
hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
new early return skips perf_call_bpf_enter() whenever the current CPU
has no perf event for the tracepoint, even though a BPF program is
attached (valid_prog_array is true).

perf_syscall_exit() has no such block, so exit programs still run on
every CPU.

I checked perf_syscall_enter() in the published trees:

  mainline, v6.19, v7.0, v7.1               OK
  linux-7.1.y v7.1.1 .. v7.1.5              OK
  linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
  linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)

Reproducer
----------

The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
programs that each increment a per-CPU counter. It attaches them to
syscalls/sys_enter_execve and syscalls/sys_exit_execve with
perf_event_open(pid=-1, cpu=<C>), runs 50 execve() of /bin/true pinned
to each CPU and prints both counters per CPU.

  $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
  $ sudo ./tp_cpu_repro 0 50
  kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
execve per CPU
  cpu      enter     exit
  0           50       50
  1            0       50   <-- enter missed
  2            0       50   <-- enter missed
  [... same for CPUs 3-22 ...]
  23           0       50   <-- enter missed
  BUG: enter program missed execs on 23 of 24 CPUs

With the perf event on CPU 7 instead, the enter program runs on CPU 7
only. CPU 0 also counts in my run, because another tool on that host
holds a perf event on the same tracepoint on CPU 0.

Opening one more perf event on sys_enter_execve, with no BPF program,
on CPU 5 (EXTRA_CPU=5) makes the enter program run on CPU 5 as well:

  $ sudo EXTRA_CPU=5 ./tp_cpu_repro 7 50
  cpu      enter     exit
  0           50       50
  5           50       50
  7           50       50
  (0 on every other CPU)

The expected result, and what I would expect from v7.1.5, is
enter == exit == 50 on every CPU. Note: I have not booted v7.1.5
myself. That comes from reading the source of each tag.

Impact
------

Inspektor Gadget records exec arguments at sys_enter_execve to detect
new containers through its fanotify container hook. On affected kernels
that only works when the runtime's "runc create" happens to run on
CPU 0, so most new containers go undetected, and nothing reports the
loss. Every tool that keeps state from a syscall enter tracepoint (exec
and open tracers, for example) loses events from the other CPUs the
same way.

Possible fixes
--------------

Either drop the early return from the mayfault block in 7.1.y, keeping
the existing "if (!valid_prog_array && hlist_empty(head))" check after
it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.

Thanks,
Matthias Bertschy
