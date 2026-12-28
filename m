Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424697;
	b=304f0K3fWfFGzLctWh/JJWee2CKhOn1/MyUIjnaltgs05TajIp2mO2dw8K+po3Z5ktaU
	 TqU/onihbCWX483jltf+WyUqbKjcx+qaBN6AyvoPAGgS9ueZbyCTF1PuwB8fyk+81hmme
	 xCKqpqFqMc8dlFaTbOYIm5SpgdkqNcmTAxJML9hciwH7la4f3jwu16NpLU01ZSVEgyAKN
	 g38wV4UUkgHxg6/ynah/91QvcEszFAWRVXS/rzaODBGvc1pGUcK5Whq/PoNxQqd/e7gSC
	 0bX5X24UtKYSHr6XZSe9gBf850A4i8jnH8Mrh3s1q0VQoEWMtZ4GktIwOsDaj8paYHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CEbZ5e0UTHa7M+/1JwDr8OKzq2HPOwkyY/CbySyNkyg=;
	b=vwj069TBQXYzhvPESkxr2Bxbfr4O6cdcG3sVrAJiO8wJygvI5vWCEYK4Rcvx/VOF1UDB
	 OTIuSgjAsIFxrtqg0bsSjvNJYvDczof8Be+yZraprex6VyfQhSxGBru2KxMAz9urLXcQY
	 BtyWXBqFFRqxIFIwtxXWyWK/ITP70aGs2s/dOVtoqaneMe5jq6FaGx/M1vcwy8SYhg8TD
	 DzvOW/JOnQrZ3E6FM+OhJsJhkwm1OuyM4IIqHQcySBi3TxUPl06mVzXAbSGyeKWqh1iCm
	 yyByZrCsEwTNOLJof1S/WhZ3XfL//knUINTQZ4lWillklsZvV6xY9r67k57zs8a+lrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miyFnuii;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8BB606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miyFnuii
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so20824075ad.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798424696; x=1799029496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEbZ5e0UTHa7M+/1JwDr8OKzq2HPOwkyY/CbySyNkyg=;
        b=miyFnuiiF2nOcA8ppAMecBdCGp6u8S3TMApgev64mPKepevptN1CS3SxFWWOwimAJH
         HEbraFzvA8YIIl8OBj8xt3N0y1dKiP8+h7jAhod4W3o32LG6P09uD8TvzEhmxsUSQTCN
         RQYrqIUOYtCUnxpfBQz7y/8V9o2DnXsAzfikEAr53N1sA7hTcTwGJ7M6mM1F4bnpMeSk
         qlAOkCyjKgtcHCRvmo//n0Qf8BUlic62k5OaX8adCxNNptFy9om5x6cxvZIebb/yK7F3
         +P5VXTlgfXqM402SYRGMcjyqrH91g4C8fJkBRYBJswQskv3tRs3wjjT/mPgvdGBOcar4
         ryPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424696; x=1799029496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEbZ5e0UTHa7M+/1JwDr8OKzq2HPOwkyY/CbySyNkyg=;
        b=FACVAK5Bbr+QkssV48dKLcsDgM36rJCJrdfvL98DnDN3gjZYO3Fk2c6byJ0h9gzXLE
         ++DseRbxQ0RfLRU9ZQ9ZNgziU19xsBe6SGFsiwqe/h0xq2s9ZnGJlTc6qFiQN1Fe9pCd
         B0j7oxi9k9FOHETTze9w5AEIuRA6Z5UZENBU+X9wUWD2YDwxLUe0OHYKkFPMO3a8+W5S
         XH5CQmQoK+dEBQw9K7AUhLIWRY5lXF+IfJoPjjFc4RVIl5+FsgKIRjDpqNJj47qzCifP
         35itUPavygsv/NzHWgU/7RfDw/Xxa81JbNZoEUlBKieXt90eP/hYD1/Y8Jawr/1uj684
         ed8A==
X-Forwarded-Encrypted: i=1; AL+hErEt6YuMk4RvUVi8jcFDlHsyyGbNnGf3D+mWw/OTTPU/fI3VkwkQYICMeKzCWJ0VG+mE1r8PvAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEgPo5umzj0oirTIR0nyBfJgAiu/a52dh1nF7O4h0I1zmIQ6lp
	JUenCxT8qiVb/YdaynRMY/ck7GvDdpKpy+/fwFPeh6Ks/Pu60M0edmJg
X-Gm-Gg: AZFdTZeW+RxYcco26j0fAQB0de2tQLrkq8oFY/824tReSHLtzwF+GTPERDghLxKXLSe
	TpXa1fWP8w1njwnU0vUJTYZAsaVS2XnQs+JxSZuQT8/A1M9jbCSQNe+1x0lVTRcvy1/nfwyc945
	D3sWJ1SvTqdJ/CCUBi3+jgXAIm+EXgZidcsfhLY2L/3ZiOte9vin5f75Q5NKqU+wiFhCV8CDMhe
	NBDYBhtRsHs6zqlR4Y1h4Y8Rcy0XTfeca9SnZJF8vXymLywAFxcoQw027jL92Wgj8mhsPiTJWsO
	dBF0P/y0k3+eL1kPDa1mSCzlG6DmYxQTl0dR1c3QgTJ04F878g6zW54L5tP9bxJ3m3eixMBdr4Z
	LwnE+NyBAH98npnEDuce4J+5v4XKaJqsS7cq7rp91aPfb+ft7KfJtQ0DEDTpAketWB7VuHOl8uu
	FY5s4v+syDeR2dN7BPkkhver/4HGFD7JiCuE4Ry9MMphEadpV8Z196dwPkvP7XrbBioSMW/7FwA
	UHEwCQlmrp1UXpT8CFUMn1vCy39peOgeXl7mQ945hWwH2WtVeZmnkqQnK+nU8mEGiWouhdl6fZo
	lpWGrMtXXnnnWEaIvi+qChcwtkzj31uwlnc8DQ00snBW9hVZ5jwwVWWnoCo=
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr636075a91.25.1798424695914;
        Sun, 27 Dec 2026 18:24:55 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm22221465a91.0.2026.12.27.18.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:24:55 -0800 (PST)
From: l1za0.sec@gmail.com
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org,
	jlayton@kernel.org,
	trondmy@kernel.org,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	horms@kernel.org,
	yebin10@huawei.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Mon, 28 Dec 2026 10:24:47 +0800
Message-Id: <20261228022447.3992969-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <CAAwbnpeUyHWccPLsRFZP2XEWLU_v7qnqLu+-MpUmxxzGFh+6NA@mail.gmail.com>
References: <CAAwbnpeUyHWccPLsRFZP2XEWLU_v7qnqLu+-MpUmxxzGFh+6NA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 3:25 PM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 5:16 PM Li Zao <l1za0.sec@gmail.com> wrote:
> >
> > On Sat, Dec 19, 2026 at 12:54 PM <netdev-bot+sinfo@kernel.org> wrote:
> > >
> > > Hi!
> > >
> > > This is an automated message. This series looks like a fix, but its
> > > commit messages seem to be missing some information:
> > >
> > >  - How the issue was discovered, e.g. hit in production, hit during
> > >    development, syzbot report, manual code inspection, LLM or static
> > >    analysis tool scan.
> > >
> > >  - Whether the issue was actually triggered, or is only theoretical
> > >    (e.g. found by LLM and not proven at runtime). If it was triggered
> > >    please include the symptoms, like the stack trace or kernel messages.
> > >
> > > Please do not repost the series just to address the above. Instead,
> > > reply to this email with the missing information, so that reviewers
> > > can take it into account.
> > >
> > > *IMPORTANT*: If you do repost (for other reasons) - please include
> > > the relevant info in the cover letter or commit messages.
> > > --
> > > The evaluation is done by an LLM so it may be wrong, if you think
> > > that is the case please reply and explain.
> >
> > Hi,
> >
> > The issue was identified by a tool developed by our research group.
> > The tool combines static analysis with LLM-based analysis to identify
> > potential bugs in Linux kernel drivers.
> >
> > These issues were identified through analysis only and have not been
> > triggered or reproduced at runtime. Therefore, we do not have runtime
> > symptoms or corresponding kernel logs to report.
> >
> > Best regards,
> > Haocheng, Yihe
>
> Please hold off on applying this patch for now. I need to properly reproduce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

Testing:

Validated on Linux 7.4.0-rc7 at commit 9e74372f2d5d53703018ea93805f0f3315399193 
in a fresh x86-64 QEMU TCG guest (q35, 512 MiB, 2 vCPUs, no NIC, disk 
or host share). The kernel was built with CONFIG_SYSCTL=n and 
CONFIG_SUNRPC_XPRT_RDMA=m, together with the required 
RPC/RDMA dependencies and additional debugging options.

The reproducer loads rpcrdma.ko using finit_module. On five fresh boots 
without the patch, module loading consistently failed with -ENOMEM, and 
no RPC/RDMA transport registration occurred. Function tracing confirmed 
that the failure originated from svc_rdma_init() and triggered the expected 
rollback. With the patch, the module loaded successfully on ten fresh boots, 
both RPC/RDMA transport registrations appeared, and delete_module 
successfully unloaded the module. The unload trace confirmed that the 
cleanup functions were executed. A subsequent CPU1 offline/online transition 
also completed successfully. No ODEBUG warnings were observed with 
the patched version.

As an additional control, an init-only variant retaining the original early return 
in svc_rdma_proc_cleanup() produced four "ODEBUG: free active ... object 
type: percpu_counter" warnings during unload, confirming that the cleanup 
change is necessary.

All fifteen formal test boots completed with QEMU_EXIT=0 and no WARNING, 
BUG, Oops or panic. This validates module initialization and cleanup with 
CONFIG_SYSCTL disabled; it does not cover CONFIG_SYSCTL enabled or 
real RDMA hardware.

Reproducer:

The reproducer is a standalone static init program that can be compiled into 
an initramfs and executed in a disposable x86-64 QEMU guest. It mounts 
procfs, sysfs and tracefs, enables function tracing for the relevant RPC/RDMA 
initialization and cleanup functions, and attempts to load rpcrdma.ko using 
finit_module. If loading succeeds, it unloads the module using delete_module 
and records the kernel log, module state and function trace.

The complete reproducer source is included below for reference.

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/klog.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/utsname.h>
#include <unistd.h>

#ifndef SYS_finit_module
#define SYS_finit_module 313
#endif
#ifndef SYS_delete_module
#define SYS_delete_module 176
#endif

#define KLOG_LIMIT (2U * 1024U * 1024U)
#define TRACE_LIMIT (16U * 1024U * 1024U)

static const char *trace_dir;

static void say(const char *format, ...)
{
	char buffer[4096];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length <= 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = (int)sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void mount_filesystem(const char *source, const char *target,
			     const char *type)
{
	int result;

	(void)mkdir(target, 0755);
	errno = 0;
	result = mount(source, target, type, 0, NULL);
	say("SR_MOUNT type=%s target=%s rc=%d errno=%d\n", type, target,
	    result, result < 0 ? errno : 0);
}

static int write_text(const char *path, const char *text)
{
	int fd;
	size_t length = strlen(text);
	ssize_t written;

	fd = open(path, O_WRONLY | O_TRUNC | O_CLOEXEC);
	if (fd < 0)
		return -1;
	written = write(fd, text, length);
	if (written < 0) {
		int saved = errno;

		close(fd);
		errno = saved;
		return -1;
	}
	close(fd);
	if ((size_t)written != length) {
		errno = EIO;
		return -1;
	}
	return 0;
}

static char *read_file(const char *path, size_t limit, size_t *length_out)
{
	size_t capacity = 4096, used = 0;
	char *buffer;
	int fd;

	buffer = malloc(capacity + 1);
	if (!buffer)
		return NULL;
	fd = open(path, O_RDONLY | O_CLOEXEC);
	if (fd < 0) {
		free(buffer);
		return NULL;
	}
	for (;;) {
		ssize_t got;

		if (used == capacity) {
			char *grown;

			if (capacity >= limit)
				break;
			if (capacity * 2 > limit)
				capacity = limit;
			else
				capacity *= 2;
			grown = realloc(buffer, capacity + 1);
			if (!grown) {
				free(buffer);
				close(fd);
				return NULL;
			}
			buffer = grown;
		}
		got = read(fd, buffer + used, capacity - used);
		if (got < 0) {
			if (errno == EINTR)
				continue;
			break;
		}
		if (got == 0)
			break;
		used += (size_t)got;
	}
	close(fd);
	buffer[used] = '\0';
	if (length_out)
		*length_out = used;
	return buffer;
}

static size_t count_text(const char *haystack, const char *needle)
{
	size_t count = 0, length = strlen(needle);

	if (!haystack || !length)
		return 0;
	while ((haystack = strstr(haystack, needle)) != NULL) {
		count++;
		haystack += length;
	}
	return count;
}

static char *read_klog(void)
{
	int size;
	char *buffer;
	int got;

	size = klogctl(10, NULL, 0);
	if (size <= 0 || (size_t)size > KLOG_LIMIT)
		size = (int)KLOG_LIMIT;
	buffer = malloc((size_t)size + 1);
	if (!buffer)
		return NULL;
	got = klogctl(3, buffer, size);
	if (got < 0) {
		free(buffer);
		return NULL;
	}
	buffer[got] = '\0';
	return buffer;
}

static void report_klog(const char *prefix)
{
	char *klog = read_klog();
	size_t reg_rdma = 0, reg_bc = 0, unreg_rdma = 0, unreg_bc = 0;

	if (klog) {
		reg_rdma = count_text(klog, "RPC: Registered rdma transport module.");
		reg_bc = count_text(klog,
				    "RPC: Registered rdma backchannel transport module.");
		unreg_rdma = count_text(klog,
					"RPC: Unregistered rdma transport module.");
		unreg_bc = count_text(klog,
				      "RPC: Unregistered rdma backchannel transport module.");
		free(klog);
	}
	say("SR_%s_KLOG_REG_RDMA=%zu\n", prefix, reg_rdma);
	say("SR_%s_KLOG_REG_RDMA_BC=%zu\n", prefix, reg_bc);
	say("SR_%s_KLOG_UNREG_RDMA=%zu\n", prefix, unreg_rdma);
	say("SR_%s_KLOG_UNREG_RDMA_BC=%zu\n", prefix, unreg_bc);
}

static const char *find_trace_dir(void)
{
	static const char *paths[] = {
		"/trace", "/sys/kernel/tracing", "/debug/tracing"
	};
	char path[256];
	size_t i;

	for (i = 0; i < sizeof(paths) / sizeof(paths[0]); i++) {
		snprintf(path, sizeof(path), "%s/current_tracer", paths[i]);
		if (access(path, F_OK) == 0)
			return paths[i];
	}
	return NULL;
}

static void trace_path(char *buffer, size_t size, const char *name)
{
	snprintf(buffer, size, "%s/%s", trace_dir, name);
}

static int trace_setup(void)
{
	static const char *const lines[] = {
		"*:mod:rpcrdma\n",
		"ib_register_client\n",
		"ib_unregister_client\n",
		"xprt_register_transport\n",
		"xprt_unregister_transport\n",
	};
	char path[256];
	size_t i;
	int fd;
	int accepted = 0;

	trace_path(path, sizeof(path), "tracing_on");
	if (write_text(path, "0\n") < 0)
		return -1;
	trace_path(path, sizeof(path), "current_tracer");
	if (write_text(path, "nop\n") < 0)
		return -1;

	/* tracefs consumes one command per write() call. */
	trace_path(path, sizeof(path), "set_ftrace_filter");
	fd = open(path, O_WRONLY | O_TRUNC | O_CLOEXEC);
	if (fd < 0) {
		say("SR_TRACE_FILTER_OPEN_ERRNO=%d\n", errno);
		return -1;
	}
	for (i = 0; i < sizeof(lines) / sizeof(lines[0]); i++) {
		size_t length = strlen(lines[i]);
		ssize_t written;
		int saved = 0;

		errno = 0;
		written = write(fd, lines[i], length);
		if (written < 0)
			saved = errno;
		say("SR_TRACE_FILTER_LINE index=%zu rc=%zd errno=%d\n",
		    i, written, saved);
		if (written >= 0 && (size_t)written == length)
			accepted++;
	}
	close(fd);
	say("SR_TRACE_FILTER_ACCEPTED=%d\n", accepted);
	if (!accepted)
		return -1;

	trace_path(path, sizeof(path), "current_tracer");
	if (write_text(path, "function\n") < 0)
		return -1;
	return 0;
}

static void trace_clear(void)
{
	char path[256];
	int fd;

	trace_path(path, sizeof(path), "trace");
	fd = open(path, O_WRONLY | O_TRUNC | O_CLOEXEC);
	if (fd >= 0)
		close(fd);
}

static void trace_on(void)
{
	char path[256];

	trace_path(path, sizeof(path), "tracing_on");
	(void)write_text(path, "1\n");
}

static void trace_off(void)
{
	char path[256];

	trace_path(path, sizeof(path), "tracing_on");
	(void)write_text(path, "0\n");
}

static void report_trace(const char *phase)
{
	char path[256];
	char *trace;
	size_t length = 0;

	trace_path(path, sizeof(path), "trace");
	trace = read_file(path, TRACE_LIMIT, &length);
	if (!trace) {
		say("SR_TRACE_%s_READ_FAILED=1\n", phase);
		return;
	}
	say("SR_TRACE_%s_BYTES=%zu\n", phase, length);
	say("SR_TRACE_%s_RPC_INIT=%zu\n", phase,
	    count_text(trace, "rpc_rdma_init"));
	say("SR_TRACE_%s_IB_CLIENT_REG=%zu\n", phase,
	    count_text(trace, "rpcrdma_ib_client_register"));
	say("SR_TRACE_%s_IB_REGISTER_CLIENT=%zu\n", phase,
	    count_text(trace, "ib_register_client"));
	say("SR_TRACE_%s_IB_UNREGISTER_CLIENT=%zu\n", phase,
	    count_text(trace, "ib_unregister_client"));
	say("SR_TRACE_%s_SVC_INIT=%zu\n", phase,
	    count_text(trace, "svc_rdma_init"));
	say("SR_TRACE_%s_PROC_INIT=%zu\n", phase,
	    count_text(trace, "svc_rdma_proc_init"));
	say("SR_TRACE_%s_SVC_CLEANUP=%zu\n", phase,
	    count_text(trace, "svc_rdma_cleanup"));
	say("SR_TRACE_%s_PROC_CLEANUP=%zu\n", phase,
	    count_text(trace, "svc_rdma_proc_cleanup"));
	say("SR_TRACE_%s_XPRT_REG=%zu\n", phase,
	    count_text(trace, "xprt_register_transport"));
	say("SR_TRACE_%s_XPRT_UNREG=%zu\n", phase,
	    count_text(trace, "xprt_unregister_transport"));
	say("SR_TRACE_%s_PCPU_INIT=%zu\n", phase,
	    count_text(trace, "__percpu_counter_init_many"));
	say("SR_TRACE_%s_PCPU_DESTROY=%zu\n", phase,
	    count_text(trace, "percpu_counter_destroy_many"));
	if (length < 3000)
		say("SR_TRACE_%s_CONTENT_BEGIN\n%.*s\nSR_TRACE_%s_CONTENT_END\n",
		    phase, (int)length, trace, phase);
	free(trace);
}

static int module_present(void)
{
	return access("/sys/module/rpcrdma", F_OK) == 0;
}

static void report_module_section(const char *name, const char *label)
{
	char path[256], *text;
	size_t length = 0;

	snprintf(path, sizeof(path), "/sys/module/rpcrdma/sections/%s", name);
	text = read_file(path, 128, &length);
	if (!text) {
		say("SR_SECTION_%s=UNREADABLE\n", label);
		return;
	}
	while (length && (text[length - 1] == '\n' || text[length - 1] == '\r'))
		text[--length] = '\0';
	say("SR_SECTION_%s=%s\n", label, text);
	free(text);
}

static void report_sections(void)
{
	report_module_section(".text", "TEXT");
	report_module_section(".init.text", "INIT_TEXT");
	report_module_section(".exit.text", "EXIT_TEXT");
}

static int file_present(const char *path)
{
	return access(path, F_OK) == 0;
}

static void set_cpu_online(const char *value)
{
	const char *path = "/sys/devices/system/cpu/cpu1/online";
	char text[8];

	if (!file_present(path)) {
		say("SR_CPU1_ONLINE_PATH=absent\n");
		return;
	}
	snprintf(text, sizeof(text), "%s\n", value);
	errno = 0;
	if (write_text(path, text) < 0)
		say("SR_CPU1_WRITE value=%s errno=%d\n", value, errno);
	else
		say("SR_CPU1_WRITE value=%s ok=1\n", value);
}

int main(void)
{
	struct utsname uts;
	const char *result = "UNEXPECTED";
	long load_rc, unload_rc;
	int load_errno = 0, unload_errno = 0;
	int sysctl_present, was_present, present_after_load = 0;
	int present_after_unload;
	int trace_ok = 0;
	int module_fd;

	say("SR_PROBE_BEGIN\n");

	mount_filesystem("proc", "/proc", "proc");
	mount_filesystem("sysfs", "/sys", "sysfs");
	mount_filesystem("tracefs", "/trace", "tracefs");
	mount_filesystem("debugfs", "/debug", "debugfs");

	if (uname(&uts) == 0)
		say("SR_KERNEL=%s\n", uts.release);
	else
		say("SR_KERNEL=unknown\n");

	sysctl_present = file_present("/proc/sys");
	say("SR_PROC_SYS_EXISTS=%d\n", sysctl_present);

	was_present = module_present();
	say("SR_MODULE_BEFORE=%d\n", was_present);

	trace_dir = find_trace_dir();
	say("SR_TRACE_DIR=%s\n", trace_dir ? trace_dir : "NONE");
	if (trace_dir) {
		trace_ok = trace_setup() == 0;
		say("SR_TRACE_ARMED=%d\n", trace_ok);
	}

	module_fd = open("/rpcrdma.ko", O_RDONLY | O_CLOEXEC);
	if (module_fd < 0) {
		say("SR_MODULE_FILE_ERRNO=%d\n", errno);
		load_rc = -1;
		load_errno = errno;
	} else {
		if (trace_ok) {
			trace_clear();
			trace_on();
		}
		errno = 0;
		load_rc = syscall(SYS_finit_module, module_fd, "", 0);
		if (load_rc < 0)
			load_errno = errno;
		close(module_fd);
		if (trace_ok) {
			trace_off();
			report_trace("LOAD");
		}
	}
	say("SR_LOAD_RC=%ld\n", load_rc);
	say("SR_LOAD_ERRNO=%d\n", load_errno);

	present_after_load = module_present();
	say("SR_MODULE_AFTER_LOAD=%d\n", present_after_load);
	report_klog("LOAD");
	if (present_after_load)
		report_sections();

	unload_rc = 1;
	present_after_unload = present_after_load;
	if (load_rc == 0 && present_after_load) {
		if (trace_ok) {
			trace_clear();
			trace_on();
		}
		errno = 0;
		unload_rc = syscall(SYS_delete_module, "rpcrdma", O_NONBLOCK);
		if (unload_rc < 0)
			unload_errno = errno;
		if (trace_ok) {
			trace_off();
			report_trace("UNLOAD");
		}
		present_after_unload = module_present();
		say("SR_UNLOAD_RC=%ld\n", unload_rc);
		say("SR_UNLOAD_ERRNO=%d\n", unload_errno);
		say("SR_MODULE_AFTER_UNLOAD=%d\n", present_after_unload);
		report_klog("UNLOAD");
	} else {
		say("SR_UNLOAD_RC=SKIPPED\n");
		say("SR_MODULE_AFTER_UNLOAD=%d\n", present_after_unload);
	}

	/* Exercise a CPU hotplug transition after the module is gone. */
	say("SR_CPU1_ONLINE_BEFORE=%d\n",
	    file_present("/sys/devices/system/cpu/cpu1/online"));
	set_cpu_online("0");
	set_cpu_online("1");

	if (!sysctl_present && load_rc < 0 && load_errno == ENOMEM &&
	    !present_after_load)
		result = "MODULE_LOAD_FAILED_ENOMEM";
	else if (!sysctl_present && load_rc == 0 && present_after_load &&
		 unload_rc == 0 && !present_after_unload)
		result = "MODULE_LOADED_AND_UNLOADED";
	say("SR_RESULT=%s\n", result);
	say("SR_END\n");
	say("SR_EXIT\n");
	fflush(stdout);
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
	return 0;
}
