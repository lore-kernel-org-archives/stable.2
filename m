Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109992;
	b=1za4NCNemqlJ9jVjHACyV5/IZfFSJXMKsrh+NzSntnFr2OWF8NCLZZ7yijrfKLsC+LC7
	 bK2JIdu/0HAejnLvK+IwyPpeCJBjyGiSNrZKwHwWQG2bf9+dVvir/eeST/z8QasT0Z8a1
	 QtyZts9mSfI6GshQuahwVCnxNDUOyyGe/ys7QtMk8nBydyfjpQgC1LDOeh/Yd0LY3pU3+
	 pWcfjkf6INpX18f2WpxvyInEV2BORthUEiPI8lZ3EWaJsBTfxJibrOzqa7vsd8fgnaP3f
	 nfbvPNlbysjA3jOgTvJl5U7I229TipgGAyPtxcyyH3DEsWhPEcO/mthXESBgV0+pqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GVUxDOsiR4Jsen4m8X/6AdHM+34n9as8wvfPBlGYt7k=;
	b=u3vNMgMwc4Wd/w5VYOe8weimik2Qpt2428gvuXOmoFs8qGw0nR2xEsZKAcxHQvltyhnp
	 0HnfZOc2H4X1+DcSfN0Wbs4h7Fe+HgM8vftunlwwTpubQ4/+XobcdA7qoXfG6DulmvWHm
	 H/VqxhRIKwSPeqBpjjRxcB5tq4klN4SNceWr+zQfGzblhFQanv8NOhNEJb87vNGYLaKnj
	 Ba1pIFI8HRLZnOPjbR750ONzW4y0CWz3mRZqunrLrlmRXplo8njSiq3g3wk3zpzyMO3o9
	 JzPVKkB0JMtej1OGCQt16+RIiGYKQN/gEuLqTiPvjDgyRB37s6BpqfpgumY5DfZD01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYzE1gr7;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0C4606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYzE1gr7
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so752534a91.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109991; x=1798714791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVUxDOsiR4Jsen4m8X/6AdHM+34n9as8wvfPBlGYt7k=;
        b=TYzE1gr7MFQZBfDbIOEgmFbShcL8akeC0nPj0SkwMKkaY/UEn/+XZ+PoKDgsP7OrFq
         0bAkP9i6PnB8xmYzICYnU8bI/gYaYh4wEp3aG08ZQMcwusItQIZLl7f2k6+FGTeY2Nex
         4kmKQZ/uP5m+aemHEqWulpQvcaGXjrl5d1mEYYG8vT/+YH0k9x58hbg1sGbiEattEkyX
         n29JC2DcUcN6vA1xNtfzAAXZGpU8643d2kwEU+ex38D2MgvY5DyUM7swRelzX1HtqeIf
         4ChyUmf1e4hBbIo3kiu/DmOoWgm4GGqqlKTrXHONtnA9ZdbG67+qUofoyzZ+jzul722x
         jYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109991; x=1798714791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVUxDOsiR4Jsen4m8X/6AdHM+34n9as8wvfPBlGYt7k=;
        b=conx87X+hJiHlVrKDoz8efi08yF3YRFUXIz8RqfsPVYB9pe5pq6+nz+D4TFuGzThr0
         p21w5MDH67tVyCLSK6x0+qv370Rn5aabAiORZSZ6KWANaPgYSgTpy0dkgv/JJNErS8pT
         HjQYrjKZ9CKHqc2bPk07o7PBY1Uu+2hzywsBQapPBSOad7tSnLXWIeyCR2p0nTOl52R2
         el8j+uUvVSC2uYdd1WoHmUCi11B87GbbL0wNujPglrsf+3HHbZJ0xRRGrn10RflIJcFX
         Tim2bNBtm8H/94bugYgNgXKktG8hygZE9tO7b58MZ77AbCQRprd61mRvn9d9NMvR1ucC
         Q6wQ==
X-Forwarded-Encrypted: i=1; AL+hErFGiZeFFDO/Ra3pE9DzGGAm5qeSHd8b/MjrDwVbAdAxE9cHnPE/X/sKqG1b4ofqgb3q/WSOum0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX9QpDBj6z5J8fOROjhZGmOWpV9VCTlJstzN4lrvkS0D+t+eEL
	cMsrqIWV19Nyw3QS7a8/oXo4txfScvepp9fEpx+xXSpnlsLmOYMXOHrk
X-Gm-Gg: AZFdTZdSk0K1mf26q964xXGxYbFNzmUQTD741q0Z8eS169YLGMIGq8wzVzT6oc/fA5v
	XDtYzFKCTiA0jdXwdukKOpkDco30G6I+mFh7A3Jrx46eCoeVw/TeF2RiVVor97u3NLSA/RAgUIP
	EppOBHqkfom8jFUZFJoaWuOxma7zes0dh1RxBi7kLtgBnlzhyDWiNvza28nbrpfdJw9qJEOkWh4
	iYC9IDqIx2G6dcxSDDZeex/ZOm5F7Dy8rSvWveCKknHFf6ZQnv7zarVLjVGDTtcdlKyvJw6Mrwy
	6SmAPWrx8vQySdcIYQTg7uNG+whgPQCbR06vjOM4P9H/gnywxtbVfyJfRu5JXTmNIlJwdGq/I5W
	kLp1TxPejlGSKo6To/tdd2wdaDlnqB1jsZ8t6ZStEImDDzVv3gVQNEM6VlWrYgxf4GOneD9nXzI
	2jh575wyJuYD2EP8p92wAdZTWZd+D4BIg3o1pnd1Ei0TpFrDZ3J4AwMrMtBoSu8mUvt4VwmBsg9
	FfNUdAXB2U4hxKl3WSV8IfityRgrSSJA6jFDbhN4FASfVbtFGfrz35QSIW2APN62EqESJGxLvU0
	Lyl75NHnAwXYvVpTI/+lN72JLag1Ptz8ruuuQt8RH2MNREVfDYGUfcAHsOA=
X-Received: by 2002:a17:90b:3841:b0:3b9:498f:a4c6 with SMTP id 98e67ed59e1d1-3bbbaed234fmr7669761a91.1.1798109990520;
        Thu, 24 Dec 2026 02:59:50 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe7c50692sm8527529a91.7.2026.12.24.02.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:59:50 -0800 (PST)
From: l1za0.sec@gmail.com
To: srinivas.pandruvada@linux.intel.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	l1zao@zju.edu.cn,
	stable@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: Re: [PATCH] platform/x86: ISST: validate CLOS only when setting association
Date: Thu, 24 Dec 2026 18:59:08 +0800
Message-Id: <20261224105908.1067144-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <CAAwbnpcXvj6ejsw7-VuUktHVwvLovQaY3Sbyb7boR7UStrBOyg@mail.gmail.com>
References: <CAAwbnpcXvj6ejsw7-VuUktHVwvLovQaY3Sbyb7boR7UStrBOyg@mail.gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

On Sun, Dec 20, 2026 at 3:24 PM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 4:21 PM <l1za0.sec@gmail.com> wrote:
> >
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > The CLOS field is output for get-association requests. Checking its
> > incoming value rejects callers that leave the output field uninitialized.
> > Restrict this validation to set requests.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clos id")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
> > diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> > --- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> > +++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> > @@ -762,7 +762,7 @@
> >                 if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
> >                         return -EFAULT;
> >
> > -               if (clos_assoc.clos > SST_MAX_CLOS)
> > +               if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
> >                         return -EINVAL;
> >
> >                 if (clos_assoc.socket_id >= topology_max_packages())
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0
>
> Please hold off on applying this patch for now. I need to properly reproduce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

I tested this patch with a runtime reproducer and confirmed that it fixes the issue
while preserving validation for set requests.

Validated on Linux 7.4.0-rc7 at commit 9e74372f2d5d53703018ea93805f0f3315399193
in a QEMU TCG x86_64 guest (q35, 1 GiB RAM, 2 vCPUs, SapphireRapids CPU model).

Since no physical TPMI hardware was available, I used a restricted synthetic hardware
model that provides one package, one power domain, and a software page representing
the SST MMIO register. The test uses the real ISST TPMI ioctl handler and
/dev/isst_interface; neither the driver source nor the ioctl dispatch path is modified or
replaced.

The reproducer issues a get-association request (get_set=0) with the output clos fields
pre-filled with 0xffff and 0xeeee, both exceeding the maximum supported CLOS value of 3.
Without the patch, the ioctl fails with ENOTTY (25), leaving the output fields unchanged.
With the patch, the ioctl succeeds and returns the expected CLOS values 2 and 3. A
zero-initialized get request succeeds on both kernels, while an invalid set request (clos=4)
is rejected on both, confirming that validation for set requests is preserved.

I repeated the test across five fresh baseline boots and ten fresh boots with the patch. All
five baseline runs reproduced the failure, while all ten patched runs succeeded. All 15 QEMU
runs exited with status 0, with no guest kernel BUG, WARNING, Oops, panic, or call trace.

Reproducer:

===== isst_clos_get_probe.c =====
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <linux/isst_if.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/utsname.h>
#include <unistd.h>

struct two_cmds {
	uint16_t cmd_count;
	uint16_t get_set;
	uint16_t punit_cpu_map;
	struct isst_if_clos_assoc assoc_info[2];
};

static void say(const char *fmt, ...)
{
	char buf[4096];
	va_list ap;
	int n;

	va_start(ap, fmt);
	n = vsnprintf(buf, sizeof(buf), fmt, ap);
	va_end(ap);
	if (n > 0) {
		if (n >= (int)sizeof(buf))
			n = sizeof(buf) - 1;
		(void)write(STDOUT_FILENO, buf, (size_t)n);
	}
}

static void power_off(void)
{
	fflush(NULL);
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

static unsigned long long find_symbol(const char *wanted)
{
	FILE *fp = fopen("/proc/kallsyms", "r");
	char line[1024];
	char name[512];
	char type;
	unsigned long long addr;

	if (!fp)
		return 0;
	while (fgets(line, sizeof(line), fp)) {
		if (sscanf(line, "%llx %c %511s", &addr, &type, name) == 3 &&
		    strcmp(name, wanted) == 0) {
			fclose(fp);
			return addr;
		}
	}
	fclose(fp);
	return 0;
}

static int poison_get_errno;

static int load_module(const char *path, const char *params)
{
	int fd = open(path, O_RDONLY | O_CLOEXEC);
	long rc;

	if (fd < 0)
		return -1;
	rc = syscall(SYS_finit_module, fd, params, 0);
	close(fd);
	return rc < 0 ? -1 : 0;
}

static int issue_get(int fd, unsigned long long *out0,
		     unsigned long long *out1)
{
	struct two_cmds c;
	int rc;

	memset(&c, 0, sizeof(c));
	c.cmd_count = 2;
	c.get_set = 0;
	c.punit_cpu_map = 1;
	c.assoc_info[0].socket_id = 0;
	c.assoc_info[0].power_domain_id = 0;
	c.assoc_info[0].logical_cpu = 0;
	c.assoc_info[0].clos = 0xffff;
	c.assoc_info[1].socket_id = 0;
	c.assoc_info[1].power_domain_id = 0;
	c.assoc_info[1].logical_cpu = 1;
	c.assoc_info[1].clos = 0xeeee;
	errno = 0;
	rc = ioctl(fd, ISST_IF_CLOS_ASSOC, &c);
	poison_get_errno = rc < 0 ? errno : 0;
	*out0 = c.assoc_info[0].clos;
	*out1 = c.assoc_info[1].clos;
	say("IP_POISON_GET_RC=%d\n", rc);
	say("IP_POISON_GET_ERRNO=%d\n", poison_get_errno);
	say("IP_POISON_GET_OUT0_CLOS=%llu\n", *out0);
	say("IP_POISON_GET_OUT1_CLOS=%llu\n", *out1);
	return rc < 0 ? -1 : 0;
}

static int issue_zero_get(int fd, unsigned long long *out0,
			  unsigned long long *out1)
{
	struct two_cmds c;
	int rc;

	memset(&c, 0, sizeof(c));
	c.cmd_count = 2;
	c.get_set = 0;
	c.punit_cpu_map = 1;
	c.assoc_info[0].socket_id = 0;
	c.assoc_info[0].power_domain_id = 0;
	c.assoc_info[0].logical_cpu = 0;
	c.assoc_info[1].socket_id = 0;
	c.assoc_info[1].power_domain_id = 0;
	c.assoc_info[1].logical_cpu = 1;
	errno = 0;
	rc = ioctl(fd, ISST_IF_CLOS_ASSOC, &c);
	*out0 = c.assoc_info[0].clos;
	*out1 = c.assoc_info[1].clos;
	say("IP_ZERO_GET_RC=%d\n", rc);
	say("IP_ZERO_GET_ERRNO=%d\n", rc < 0 ? errno : 0);
	say("IP_ZERO_GET_OUT0_CLOS=%llu\n", *out0);
	say("IP_ZERO_GET_OUT1_CLOS=%llu\n", *out1);
	return rc < 0 ? -1 : 0;
}

static int issue_invalid_set(int fd)
{
	struct isst_if_clos_assoc_cmds c;
	int rc;

	memset(&c, 0, sizeof(c));
	c.cmd_count = 1;
	c.get_set = 1;
	c.punit_cpu_map = 1;
	c.assoc_info[0].socket_id = 0;
	c.assoc_info[0].power_domain_id = 0;
	c.assoc_info[0].logical_cpu = 0;
	c.assoc_info[0].clos = 4;
	errno = 0;
	rc = ioctl(fd, ISST_IF_CLOS_ASSOC, &c);
	say("IP_INVALID_SET_RC=%d\n", rc);
	say("IP_INVALID_SET_ERRNO=%d\n", rc < 0 ? errno : 0);
	return rc < 0 ? -1 : 0;
}

int main(void)
{
	struct utsname uts;
	unsigned long long addr;
	char params[128];
	unsigned long long p0, p1, z0, z1;
	int fd;
	int mrc;
	int prc, zrc, src;
	int errors = 0;

	setvbuf(stdout, NULL, _IONBF, 0);
	say("IP_PROBE_BEGIN\n");
	if (uname(&uts) == 0)
		say("IP_KERNEL=%s %s %s %s\n", uts.sysname, uts.release,
		    uts.version, uts.machine);

	(void)mkdir("/proc", 0755);
	(void)mkdir("/sys", 0755);
	(void)mkdir("/dev", 0755);
	if (mount("proc", "/proc", "proc", 0, NULL) < 0 && errno != EBUSY)
		say("IP_MOUNT_PROC_ERRNO=%d\n", errno);
	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0 && errno != EBUSY)
		say("IP_MOUNT_SYSFS_ERRNO=%d\n", errno);
	if (mount("devtmpfs", "/dev", "devtmpfs", 0, NULL) < 0 && errno != EBUSY)
		say("IP_MOUNT_DEVTMPFS_ERRNO=%d\n", errno);

	addr = find_symbol("isst_common");
	say("IP_ISST_COMMON_ADDR=0x%llx\n", addr);
	if (!addr) {
		say("IP_RESULT=NO_ISST_COMMON_SYMBOL\n");
		goto done;
	}
	snprintf(params, sizeof(params), "isst_common_addr=0x%llx", addr);
	errno = 0;
	mrc = load_module("/isst_clos_probe.ko", params);
	say("IP_MODULE_LOAD_RC=%d\n", mrc);
	say("IP_MODULE_LOAD_ERRNO=%d\n", mrc < 0 ? errno : 0);
	if (mrc < 0) {
		say("IP_RESULT=MODULE_LOAD_FAILED\n");
		goto done;
	}

	for (int i = 0; i < 200; i++) {
		if (access("/dev/isst_interface", F_OK) == 0)
			break;
		usleep(5000);
	}
	errno = 0;
	fd = open("/dev/isst_interface", O_RDWR | O_CLOEXEC);
	say("IP_DEVICE_OPEN_RC=%d\n", fd);
	say("IP_DEVICE_OPEN_ERRNO=%d\n", fd < 0 ? errno : 0);
	say("IP_IOCTL_CMD=0x%lx\n", (unsigned long)ISST_IF_CLOS_ASSOC);
	if (fd < 0) {
		say("IP_RESULT=DEVICE_OPEN_FAILED\n");
		goto done;
	}

	prc = issue_get(fd, &p0, &p1);
	zrc = issue_zero_get(fd, &z0, &z1);
	src = issue_invalid_set(fd);
	close(fd);

	if (prc == 0 && p0 == 2 && p1 == 3 &&
	    zrc == 0 && z0 == 2 && z1 == 3 &&
	    src < 0)
		say("IP_RESULT=POISONED_GET_FILLED_FROM_MMIO\n");
	else if (prc < 0 && zrc == 0 && z0 == 2 && z1 == 3 &&
		 src < 0)
		say("IP_RESULT=POISONED_GET_REJECTED\n");
	else
		say("IP_RESULT=OTHER\n");

done:
	say("IP_ERRORS=%d\n", errors);
	say("IP_PROBE_END\n");
	power_off();
	return 0;
}

===== isst_clos_probe/isst_clos_probe.c =====
#include <linux/auxiliary_bus.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/mm.h>
#include <linux/module.h>
#include <linux/slab.h>

extern int tpmi_sst_init(void);
extern void tpmi_sst_exit(void);
MODULE_IMPORT_NS("INTEL_TPMI_SST");

/*
 * Private layouts copied from isst_tpmi_core.c at the pinned revision.
 * These are layouts, not a replacement of any driver function.
 */
struct sst_header {
	u8 interface_version;
	u8 cap_mask;
	u8 cp_offset;
	u8 pp_offset;
	u32 reserved;
} __packed;

struct cp_header {
	u64 feature_id :4;
	u64 feature_rev :8;
	u64 ratio_unit :2;
	u64 reserved :50;
} __packed;

struct pp_header {
	u64 feature_id :4;
	u64 feature_rev :8;
	u64 level_en_mask :8;
	u64 allowed_level_mask :8;
	u64 reserved0 :4;
	u64 ratio_unit :2;
	u64 block_size :8;
	u64 dynamic_switch :1;
	u64 memory_ratio_unit :2;
	u64 reserved1 :19;
} __packed;

struct feature_offset {
	u64 pp_offset :8;
	u64 bf_offset :8;
	u64 tf_offset :8;
	u64 reserved :40;
} __packed;

struct pp_control_offset {
	u64 perf_level :3;
	u64 perf_level_lock :1;
	u64 resvd0 :4;
	u64 current_state :8;
	u64 reserved :48;
} __packed;

struct pp_status_offset {
	u64 sst_pp_level :3;
	u64 sst_pp_lock :1;
	u64 error_type :4;
	u64 feature_state :8;
	u64 reserved0 :16;
	u64 feature_error_type :24;
	u64 reserved1 :8;
} __packed;

struct perf_level {
	int mmio_offset;
	int level;
};

struct tpmi_per_power_domain_info {
	int package_id;
	int power_domain_id;
	int max_level;
	int ratio_unit;
	int avx_levels;
	int pp_block_size;
	struct sst_header sst_header;
	struct cp_header cp_header;
	struct pp_header pp_header;
	struct perf_level *perf_levels;
	struct feature_offset feature_offsets;
	struct pp_control_offset control_offset;
	struct pp_status_offset status_offset;
	void __iomem *sst_base;
	struct auxiliary_device *auxdev;
	u64 saved_sst_cp_control;
	u64 saved_clos_configs[4];
	u64 saved_clos_assocs[4];
	u64 saved_pp_control;
	bool write_blocked;
};

struct tpmi_sst_struct {
	int package_id;
	struct tpmi_per_power_domain_info *power_domain_info[2];
	u16 cdie_mask[2];
	u8 number_of_power_domains[2];
	u8 io_dies[2];
	u8 partition_mask;
	u8 partition_mask_current;
};

struct tpmi_sst_common_struct {
	int max_index;
	struct tpmi_sst_struct **sst_inst;
};

static unsigned long isst_common_addr;
module_param(isst_common_addr, ulong, 0);
MODULE_PARM_DESC(isst_common_addr, "address of static isst_common from kallsyms");

static unsigned long fake_page;
static struct tpmi_per_power_domain_info *fake_pd;
static struct tpmi_sst_struct *fake_sst;
static struct tpmi_sst_common_struct *common;
static bool registered;

static int __init isst_clos_probe_init(void)
{
	int ret;

	if (!isst_common_addr)
		return -EINVAL;

	fake_page = __get_free_page(GFP_KERNEL);
	if (!fake_page)
		return -ENOMEM;

	/* SST-CP reg + CLOS_ASSOC_0(56) + cp_offset(8) = page + 64. */
	writeq(0x32, (void __iomem *)(fake_page + 64));

	fake_pd = kzalloc(sizeof(*fake_pd), GFP_KERNEL);
	fake_sst = kzalloc(sizeof(*fake_sst), GFP_KERNEL);
	if (!fake_pd || !fake_sst) {
		ret = -ENOMEM;
		goto err_free;
	}

	common = (struct tpmi_sst_common_struct *)isst_common_addr;
	fake_pd->package_id = 0;
	fake_pd->power_domain_id = 0;
	fake_pd->sst_header.cp_offset = 8;
	fake_pd->sst_base = (void __iomem *)fake_page;
	fake_pd->write_blocked = false;

	fake_sst->package_id = 0;
	fake_sst->power_domain_info[0] = fake_pd;
	fake_sst->number_of_power_domains[0] = 1;
	fake_sst->cdie_mask[0] = 0x1;
	fake_sst->io_dies[0] = 0;
	fake_sst->partition_mask = 0x1;
	fake_sst->partition_mask_current = 0x1;

	ret = tpmi_sst_init();
	if (ret)
		goto err_free;
	registered = true;

	if (!common->sst_inst) {
		ret = -ENODEV;
		goto err_unregister;
	}
	common->max_index = 0;
	common->sst_inst[0] = fake_sst;

	pr_info("isst_clos_probe: common=%px sst_inst=%px page=%px reg=0x%llx pd_size=%zu sst_size=%zu\n",
		common, common->sst_inst, (void *)fake_page,
		(unsigned long long)readq((void __iomem *)(fake_page + 64)),
		sizeof(*fake_pd), sizeof(*fake_sst));
	return 0;

err_unregister:
	tpmi_sst_exit();
err_free:
	kfree(fake_sst);
	kfree(fake_pd);
	if (fake_page)
		free_page(fake_page);
	return ret;
}

static void __exit isst_clos_probe_exit(void)
{
	if (registered) {
		common->sst_inst[0] = NULL;
		tpmi_sst_exit();
	}
	kfree(fake_sst);
	kfree(fake_pd);
	if (fake_page)
		free_page(fake_page);
}

module_init(isst_clos_probe_init);
module_exit(isst_clos_probe_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Restricted ISST TPMI CLOS association get probe");
