Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765221;
	b=iLplC4dc9VUsmTEh1boTqmxkhJgzu54r1KCAt7EyMLqVZvWQTQqJ98s1lzNdgBxnM86D
	 VHfyFJY69ipp/TMrTxXqXLPlUufHDjmgjOqvCk6t0Teo1SnX4t+UyWz1ruvQ7cPu69vry
	 bLepu3jjSs/w8rcpjtIAOpI4BF0bDneIZGuvCH8K3khTiAvwY1Pj+UoLft4VXGU8TUbt+
	 On90WmEzbD218CqUgjh5jROjtry6WRQrZoZemtKVnlSMlEhyXE7e9V4eZ+DZgppCMbfJ4
	 W5JeVzESGgyUbsP5X/dTooKdN8VKTZEXzT1S6gDOQPXXc7NO4rP1osWtdZmI+nZEUpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sHPKNTxHxAuKr5jEcrZFhSmgttFFuzIKgOvburPOYE0=;
	b=OG7NZiKNXsvtmrbDlTn1tFfpJ9GgKP/YIFwGwz+P88EiAFWeGJqa63ztP4OTcB/J3lrB
	 X9f4wnraIeHDdFpZGwJYRVIIsj7a7ehDG6q+FgXsv9DKg8mmrAhgHRt+JGOKynXRd493A
	 K37U7MpzByu96qWfFicJ2dsk6nmdhFrFe50NMwpSKH9iLaqzZsOk9+eZLDgzqgJMEqyGg
	 sdvrU7/GRz3VZ6U8eBvtVmlPTEcuQUrK1jW3ri3vDJMtcgr1j5riNmBGEqHbi1BmaBlGw
	 IESpam9LfaIG+mPrZkrgHEVNuTR7RjFLpeS5WfWB64EB1lzQXuHfHy22BiiLX/ou30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZCCuLqt;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE888606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 11:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE888606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZCCuLqt
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f55c95864aso3045555ad.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 03:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765220; x=1798370020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHPKNTxHxAuKr5jEcrZFhSmgttFFuzIKgOvburPOYE0=;
        b=UZCCuLqtk8NtmK/viFLcb1kXnUE569SCHaKHSTaorbS0HfOfD44Gqz9yfpuK6/RBIT
         rxcAKinxZrf4zoLbiic2kmHqK5BQIPLzk4Spnw0ASli76x1/HJ93vsd9nbCkGfQxtL+d
         y2gYxKHbWQJei1u/HoFAg6ZbaRdEUOLFzsTVeBFJHNWSRFo50IfwCjj0uR8ejw/hNSHR
         4FOD8q45uM1Z7l3d7h0zScXsGSdYxhlCAvS8uIFzxi4P62fgNLMSZKCdbPXlH2OXpyiF
         bIfwt7jpVLwp7Xoep4oaJ2HRV+N45a4Qe4GogUrJmrp8XDq8kdDjQ63Sx8P4G55fIHxS
         1Vhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765220; x=1798370020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHPKNTxHxAuKr5jEcrZFhSmgttFFuzIKgOvburPOYE0=;
        b=Uu+vzBx+tLnmbtNXNLx87Nc6ZdATqLFHQH8ltc+OHcZAxBTY9aboavVm26t9m8T1hA
         0m6IyWSZm8DOmdBfGE5WWSM0q52yThIg8QQJK1/Z6MePgNjmrU/OeGisOYae/Og+FM2Y
         nhoA/i4k6J9WSjfYdMoxe1CnmdJmkUPhXaNik58wfy7653HK+QlJpcjS08sDrgvxZrhF
         2jKZuTIoeAr4Wsfc9jmUJUw23RyvKJbiMxkwSAk627txuxl3rKHOUBmxKzmPHze1ceh9
         3SZCmD2A4yiMe6IZk6VS+XSSFS8IZLfETBtKQUvHDUlRewBxsPFlC0pCypLU/Z94iqek
         O/3A==
X-Forwarded-Encrypted: i=1; AL+hErGF3pJ4o93EPGEGVbXRGvuwB1zrR6ZpMirx7s8jJX9PKb95hM/CqeIgJIMp10r4tuGVzzBhVmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWbZjRXAEahPB+qvDFi/j7t3n1ri3ixT7ASr6mcrkQlDJSGkFZ
	YgrKJHJz6BAuGrF5L6CEMilxAoTu49DeiVibuAQLSt/mD/TPLXHLteNe
X-Gm-Gg: AZFdTZdyrjoiJFSuFfSIb67SNydvukEj1JnJR8X0LWyHLorHOpqlsIu7EuAfx4+4H3L
	A5otkrhUhfSosJVL+w47Mpz935QXseEB4mEVbPE5lu4RdlSY6RBOgGqw6wqACPeHRUPtmmA6HD/
	/rvCqri1UcwlZknsZc5aq1mO5FaSp/tm9y16tNbC43DmqeJmTV5JCriB+/tAvTVwP/5uN2WdUxh
	MDL2L80ISrOhLdtBg7J0kzvOQE+YQcmW4X171N0StIZ2OGubFMACoW8ddeCYe1Mp+vsoibGosWI
	FTdG8z2/DzXLm9TBB7Pc/o0LCrGDIqQvjv1MA9buTAARci2Wn9MLWJHWjnwwbDDPTmnohMIjmiL
	MDhfpk7ewYGxwd0bVmleP8u+sd8RpCnJ2R6smIffrd6Ss6Uc3lsJKGIGAymtNgo4TsBEkcYpRb/
	3cyt7dP7g4m/BshP42oef198sdc24YJT+a7MX37DWzuYBMpeW/XHSymCRN4UpPsvfR21IdevgJU
	EEJJiKrpmn/V4PJb2UsR6zViDYEzszFp7NPDMpDBxnOtrCg55IQQWSezQUh8inwxm7dgok3aqgd
	bYoTALWZBI/VIrLqtCypTmdmdmGGQm/XAncf4kT3oAnNLOmWcdVTt7rn7Xs=
X-Received: by 2002:a17:90b:1641:b0:3b9:59cf:170 with SMTP id 98e67ed59e1d1-3b9b421bb65mr1938840a91.35.1797765219881;
        Sun, 20 Dec 2026 03:13:39 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm2741177a91.17.2026.12.20.03.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:13:39 -0800 (PST)
From: l1za0.sec@gmail.com
To: Jeremy Kerr <jk@ozlabs.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: Anisse Astier <anisse@astier.eu>,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] efivarfs: initialize statfs ratelimit flags once
Date: Sun, 20 Dec 2026 19:13:25 +0800
Message-Id: <20261220111325.959067-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

Setting ratelimit flags after every rejected request clears the internal
initialization flag and replenishes the budget on the next call. Set the
message flag in the initializer to preserve the active rate window.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
v2:
- No code changes from v1. Add the runtime validation summary and complete
  reproducer below.

Testing:
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU x86_64 guest booted with
OVMF EFI firmware and CONFIG_EFIVAR_FS=y. The guest mounted efivarfs, checked
that the firmware's QueryVariableInfo() was available, and created a new
512-byte nonvolatile variable before each of 12 statfs() calls. The returned
f_bfree drops when statfs() obtains fresh data from firmware and stays at the
previous value when the rate limiter returns the cached value.

In five fresh boots before the patch, f_bfree refreshed in 10 of the 12
variable-creation samples, including six refreshes after the initial burst
of five quota units had been consumed. All samples completed in under one
second. With this patch applied, all ten fresh boots refreshed only the first
four samples and returned the cached value for the remaining eight; there
were no refreshes after the burst was consumed, and each run again completed
in under one second. The reproducer below is self-contained and is not part
of the commit.

 fs/efivarfs/super.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
--- a/fs/efivarfs/super.c
+++ b/fs/efivarfs/super.c
@@ -96,12 +96,13 @@
 	storage_space = remaining_space = 0;
 	if (!sfi->mount_opts.nostatfs &&
 	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
-		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
+		static struct ratelimit_state _rs =
+			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
+						   RATELIMIT_MSG_ON_RELEASE);
 		static u64 storage, remaining;
 		static DEFINE_SPINLOCK(lock);
 
 		if (!__ratelimit(&_rs)) {
-			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
 
 			spin_lock(&lock);
 			storage_space = storage;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.51.0

Reproducer (poc.c, complete and not part of the commit):

/*
 * efivarfs statfs() rate-limit reproducer.
 *
 * Runs as the static init process of a disposable EFI-booted guest.  A new
 * non-volatile EFI variable is written before each statfs() call.  A fresh
 * firmware query therefore returns a lower free-space value, while a denied
 * statfs() call returns only the previously cached value.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/vfs.h>
#include <time.h>
#include <unistd.h>

#define EFIVARS "/efivars"
#define VARIABLE_GUID "12345678-1234-5678-9abc-def012345678"
#define VARIABLE_DATA_SIZE 512
#define VARIABLE_SAMPLES 12

static void say(const char *format, ...)
{
	char buffer[1024];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length < 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void mount_filesystem(const char *source, const char *target,
			     const char *type)
{
	int result;

	(void)mkdir(target, 0755);
	errno = 0;
	result = mount(source, target, type, 0, NULL);
	say("POC_MOUNT type=%s rc=%d errno=%d\n",
	    type, result, result < 0 ? errno : 0);
}

static int64_t elapsed_ms(const struct timespec *start)
{
	struct timespec now;
	int64_t seconds, nanoseconds;

	(void)clock_gettime(CLOCK_MONOTONIC, &now);
	seconds = (int64_t)now.tv_sec - start->tv_sec;
	nanoseconds = (int64_t)now.tv_nsec - start->tv_nsec;
	return (seconds * 1000000000LL + nanoseconds) / 1000000LL;
}

static int create_variable(unsigned int index)
{
	char path[512];
	unsigned char value[4 + VARIABLE_DATA_SIZE];
	uint32_t attributes = 0x7; /* NV | BS | RT */
	int fd;
	size_t done = 0;
	size_t total = sizeof(value);

	snprintf(path, sizeof(path), EFIVARS "/StatfsProbe_%02u-" VARIABLE_GUID,
		 index);
	memcpy(value, &attributes, sizeof(attributes));
	memset(value + sizeof(attributes), 'A' + index, VARIABLE_DATA_SIZE);
	fd = open(path, O_WRONLY | O_CREAT | O_CLOEXEC, 0600);
	if (fd < 0)
		return -errno;
	while (done < total) {
		ssize_t result = write(fd, value + done, total - done);

		if (result < 0) {
			int saved = errno;

			if (saved == EINTR)
				continue;
			close(fd);
			return -saved;
		}
		if (result == 0) {
			close(fd);
			return -EIO;
		}
		done += (size_t)result;
	}
	if (close(fd) < 0)
		return -errno;
	return 0;
}

static void power_off(void)
{
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

int main(void)
{
	struct timespec start;
	struct statfs st;
	uint64_t previous_free = 0;
	unsigned int refreshed = 0, cached = 0, invalid = 0;
	unsigned int post_burst = 0;
	int64_t sample_ms;
	int result;
	unsigned int index;

	setvbuf(stdout, NULL, _IONBF, 0);
	say("POC_BEGIN reproducer=efivarfs-statfs\n");
	mount_filesystem("proc", "/proc", "proc");
	mount_filesystem("sysfs", "/sys", "sysfs");
	mount_filesystem("efivarfs", EFIVARS, "efivarfs");
	(void)clock_gettime(CLOCK_MONOTONIC, &start);

	errno = 0;
	result = statfs(EFIVARS, &st);
	sample_ms = elapsed_ms(&start);
	say("POC_SAMPLE index=00 ms=%" PRId64 " rc=%d errno=%d blocks=%" PRIu64
	    " free=%" PRIu64 "\n",
	    sample_ms, result, result < 0 ? errno : 0,
	    result == 0 ? (uint64_t)st.f_blocks : 0,
	    result == 0 ? (uint64_t)st.f_bfree : 0);
	if (result < 0)
		goto out;
	previous_free = (uint64_t)st.f_bfree;

	for (index = 1; index <= VARIABLE_SAMPLES; index++) {
		int create_result = create_variable(index);

		errno = 0;
		result = statfs(EFIVARS, &st);
		sample_ms = elapsed_ms(&start);
		if (create_result == 0 && result == 0) {
			if ((uint64_t)st.f_bfree < previous_free) {
				refreshed++;
				if (index >= 6)
					post_burst++;
				previous_free = (uint64_t)st.f_bfree;
			} else if ((uint64_t)st.f_bfree == previous_free) {
				cached++;
			} else {
				invalid++;
			}
		} else {
			invalid++;
		}
		say("POC_SAMPLE index=%02u ms=%" PRId64 " create=%d rc=%d errno=%d "
		    "blocks=%" PRIu64 " free=%" PRIu64 "\n",
		    index, sample_ms, create_result, result,
		    result < 0 ? errno : 0,
		    result == 0 ? (uint64_t)st.f_blocks : 0,
		    result == 0 ? (uint64_t)st.f_bfree : 0);
		if (result < 0)
			goto out;
	}
	sample_ms = elapsed_ms(&start);
	say("POC_SUMMARY samples=%u refreshed=%u cached=%u invalid=%u "
	    "post_burst_refreshed=%u elapsed_ms=%" PRId64 " within_window=%d\n",
	    VARIABLE_SAMPLES, refreshed, cached, invalid, post_burst, sample_ms,
	    sample_ms >= 0 && sample_ms < 2000);
	if (invalid || sample_ms < 0 || sample_ms >= 2000)
		say("POC_RESULT=INCONCLUSIVE\n");
	else if (post_burst)
		say("POC_RESULT=RATE_LIMIT_BYPASS_OBSERVED "
		    "refreshed=%u post_burst=%u\n", refreshed, post_burst);
	else if (refreshed == 4 && cached == 8)
		say("POC_RESULT=RATE_LIMITED refreshed=%u cached=%u\n",
		    refreshed, cached);
	else
		say("POC_RESULT=INCONCLUSIVE\n");

out:
	say("POC_END\n");
	power_off();
	return 0;
}
