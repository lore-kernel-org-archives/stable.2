Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782471;
	b=IaKdaJlsjIie/1iLwi6SnS8GbcUoZd/ybrkGt83qhNN1RdpBr3KaiFE8Anlxn5Bn84BH
	 v67SmzhrhmmGn/XORNVSCSZKk7Nfcn2S8AFBHFaeLm3wrtp88n92Ixlwu3KaPKknyR8hL
	 G55ple9RYPCaLCPXzK3adQv3rvCjjv+pWuNHd+u6FCTBmamON2C3Imue9ImiM1I1o4ei0
	 PKnR1CkQdar1m4zDz1gVBtWhr4NGPFcC/ZXUD1geeUr+0gXjRripqZGqZCmax67I6iDO0
	 uYXfodk5aMQoF7WgFVkDrYdBKnBRJ5AYtKXztUadI4bj4Z08jO8/LkBIqB9xGeR6J4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RGM4SHP+0wP/JS838Mw4r9d6lKPO7JvJIX0Hjdu+60Y=;
	b=rente1exvXMSO7mP48Ix7dGgTh3z3fD1SxnX1YkU33sMc9TkFQFFCXbj+oxSjaKgoB4s
	 PI1OF6xqtvdy/lofmxfezaUHBiRGpUsOTBzxxZn1Uo1CZ0CbvO1q33YoOKvhg6zGUfxgJ
	 UZ6SeIDzYDkukIthWQpGKPXvMEp3RST5nG/jwICEZbQZakldQZf4u/MBZc1bqGOBnKilK
	 sY+Ms2vyntRO+TPASo6rW/DMIdVJAI85qeM+Qkk666l+zrfhVbw601xNHrYrEWMrwEWfF
	 9wwJSRhrzgrj9qRbtO0qoUfYwWVE/o8ebhAN7GFfX0e28ZinsDUpv2i3e48nIdJLttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPJPrZL0;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC53606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 05:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPJPrZL0
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so6172019a91.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 21:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798782469; x=1799387269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGM4SHP+0wP/JS838Mw4r9d6lKPO7JvJIX0Hjdu+60Y=;
        b=YPJPrZL0HMc8BRu9hAVT8pPlTrlpIOD9d8hsjKJyRnDPoZXflSXTKz507wfguTvom3
         h9lcRC6aWXu2KcN9kyf2XrVKtcKBxUC+3VeyftwlB0LLE7bdf+K3jHO0BXHUg6sNKe2y
         J6T8owrgSfnUgK21fbByLQDEvqpX8aP7E6eMgkwSUP/+EHsMaY+e5H7Q7KUeL4tci6JW
         NKTnG9FRC2gObKrYQryAYeZHAo4pXL+lBCmm5zBcN7wfe6mlqobmv+5vmbFyus3oJv5d
         xveYq3m4Qdh49H2JCLTDSonJZPnTRSQxKeD5GHzEqQBCkhHM+crPz8TG0mOW7GGKw6W5
         hr1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782469; x=1799387269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGM4SHP+0wP/JS838Mw4r9d6lKPO7JvJIX0Hjdu+60Y=;
        b=jn3snxanvPYB7nUUqJPmu9mQyHdjVDjlIJSXGIBOwbJtm3y5qAvyxvqL4wfPaqQyUW
         zPI4DmapVoWpzfRtxFbbaxplEPcaxDs/9HA2/hwfTPJ09+ODAIzGk8LeM21IzzMy+yoU
         RlNk2pmSIigf35OwvCEUpnxfFU8czrw4ELAURxp2kkmmX7ALsgXMKOIId6qMOjM874H8
         p7hm1lIQos+qMAlbL0iTF0sFUaNVN/x9OS/rPe5tC1OjQd8kUnBgaScWVXkPBo0G6YNf
         B2gVtUN8lstSqlfjtkIlFWw55xXsibUoxvc/OotXvOGGWMHqEIjRqJFwXyL+y02c0Rok
         7+Eg==
X-Forwarded-Encrypted: i=1; AL+hErGWQPNOMa0NIrYwqAtLS55EbfBSO3HBNbr27WwVRXFEwAtOf9qYU7+pmL/s4RjxjMCX48rpfaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6+ea3j8jMYDNJHfVjvRpTAeDmgsQnRklMoFlr8nR5/OxcHUay
	nv2WjYy8asw+qr4gbl9GIXinF+mQTlQVv9Wzos1SWZNj3pc34ti3zKpecQ7ScgVUJEV9ac0j0d8
	=
X-Gm-Gg: AZFdTZfHVRR55wWfr+W9CBMmvsxlAwF3rN3h8+anKaT9E76ewXlY36sQBEvPM6LqstI
	LAvByWtJSNjol2IxRRv/yq87yAyCvnkV9aZ5XpubABDKiDd4O4LZlhhTq4BrgFviNzk7gS3cc0C
	n2tzWqxis9sA7+nOUTrhNfRfRR3MR9CCFtoiPHGw9Xdn51Ay29BsHxnqIRVh5iFLrYiSwv6UfOr
	xRY/IQNj/zXWzjhDNO64CY5p6S/uTbqxrpkmfecd9Y0SEDNgqqpVTjeFhYKdzw0OToH0UL0pqEl
	YQMsehakjx006D4J/yHVZAPy0Op6mTYWBfeAiPH9mJOqIvjgf9b/76wmXAkT5aG3u6eFfesrSfn
	5bKTSedkzl0BY+YnYSKQ5q8UnvbIdDmzqi+QtAbdlZ71cZwv5oqz/hh05ks+Sw5cRv+guzqH0dk
	HsEn2dVeTPAlxFAdwl9Qmj8w6rKOTf42R5WPiWdT9yCmNHcOm+5Q+rD+GOIKXeYbI4k3RMFa+C9
	op394so3WED2SoqLN+F0FtO/+69SQ9kisE2qgWvlhLaYMx0YbU0IdMFrt1YLgiccAi+bH/+6vCZ
	8PqAMWcGs2OQc//RX1DBRhbXYr6a9C4EU5ugRNsWNSg1b9IeIl4Ws9edZhc=
X-Received: by 2002:a17:90a:510:b0:3bb:ea0f:656e with SMTP id 98e67ed59e1d1-3bbea0f73a3mr16059478a91.39.1798782469084;
        Thu, 31 Dec 2026 21:47:49 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm33790433a91.2.2026.12.31.21.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:47:48 -0800 (PST)
From: l1za0.sec@gmail.com
To: trondmy@kernel.org
Cc: anna@kernel.org,
	yangerkun@huawei.com,
	jlayton@kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] NFS: allow delegation lock recalls through session draining
Date: Fri,  1 Jan 2027 13:47:42 +0800
Message-Id: <20270101054742.3775476-1-l1za0.sec@gmail.com>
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

Delegation recall holds nfsi->rwsem while issuing LOCK. An ordinary
LOCK can wait for session draining while recovery waits for that same
rwsem. Mark recall LOCK operations privileged without marking them as
reclaims, so they can finish while the session drains.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 4837fb36219e ("nfs: use nfsi->rwsem to protect traversal of the file lock list")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
(q35, 1 GiB RAM, two vCPUs, no disk, external network device, or host
share). The kernel enables the NFSv4.1 client, nfsd with NFSv4, SMP,
MODULES, KPROBES, KALLSYMS_ALL, DEBUG_FS and the hung-task detector.
KASAN/KCSAN/KMSAN and lockdep were not enabled. The stock NFS
client and nfsd ran over the guest's own loopback, with kernel nfsd and
nfs-utils 3.2.1 mountd/exportfs on a guest tmpfs export. The guest obtained
a POSIX lock on an NFSv4.1 file and then started a delegation return.

A test-only timing module observes the actual
nfs4_lock_delegation_recall() entry after nfsi->rwsem is held. It
delays the recall call, requests normal stateid recovery for the same
state through nfs4_schedule_stateid_recovery(), and resumes after the
normal state manager marks the NFSv4.1 slot table as draining. This
reproduces the race between delegation recall and stateid recovery.

On this configuration, before the patch, 5 fresh boots produced a
repeatable deadlock: hung-task reports showed one state-manager task
blocked in nfs4_do_reclaim (down_write on rwsem), while the task
holding rwsem waited as a non-privileged LOCK in
nfs4_lock_delegation_recall. Its LOCK call used recovery_type=0.

With the patch, 10 fresh boots completed the delegation return and
recovery without a hung-task report or new kernel warning. The same
recall path was observed with recovery_type=3 while the slot table was
draining.

 fs/nfs/nfs4_fs.h | 1 +
 fs/nfs/nfs4proc.c | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -134,6 +134,7 @@
 	NFS_OWNER_RECLAIM_NOGRACE
 };
 
+#define NFS_LOCK_DELEGATION	3
 #define NFS_LOCK_NEW		0
 #define NFS_LOCK_RECLAIM	1
 #define NFS_LOCK_EXPIRED	2
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -7878,7 +7878,7 @@
 	if (err != 0)
 		return err;
 	do {
-		err = _nfs4_do_setlk(state, F_SETLK, fl, NFS_LOCK_NEW);
+		err = _nfs4_do_setlk(state, F_SETLK, fl, NFS_LOCK_DELEGATION);
 		if (err != -NFS4ERR_DELAY && err != -NFS4ERR_GRACE)
 			break;
 		ssleep(1);

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0


===== init.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/reboot.h>
#include <net/if.h>
#include <sched.h>
#include <signal.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/prctl.h>
#include <sys/reboot.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define NFS_EXPORT "/export"
#define NFS_FILE "/export/victim"
#define NFS_MOUNT "/mnt"
#define NFS_HELPER "/nfs_recall_test.ko"
#define NFS_RECALL_COMM "nfsrecall"

static void say(const char *fmt, ...)
{
	char buf[2048];
	va_list ap;
	int n;

	va_start(ap, fmt);
	n = vsnprintf(buf, sizeof(buf), fmt, ap);
	va_end(ap);
	if (n < 0)
		return;
	if ((size_t)n >= sizeof(buf))
		n = sizeof(buf) - 1;
	(void)write(STDOUT_FILENO, buf, (size_t)n);
}

static unsigned long long mono_ms(void)
{
	struct timespec t;

	if (clock_gettime(CLOCK_MONOTONIC, &t))
		return 0;
	return (unsigned long long)t.tv_sec * 1000ULL + t.tv_nsec / 1000000ULL;
}

static int write_text(const char *path, const char *text)
{
	int fd = open(path, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644);
	size_t len = strlen(text), off = 0;

	if (fd < 0)
		return -errno;
	while (off < len) {
		ssize_t n = write(fd, text + off, len - off);

		if (n < 0) {
			int e = errno;

			close(fd);
			return -e;
		}
		off += (size_t)n;
	}
	return close(fd) ? -errno : 0;
}

static int write_proc(const char *path, const char *text)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	size_t len = strlen(text), off = 0;

	if (fd < 0)
		return -errno;
	while (off < len) {
		ssize_t n = write(fd, text + off, len - off);

		if (n < 0) {
			int e = errno;

			close(fd);
			return -e;
		}
		off += (size_t)n;
	}
	return close(fd) ? -errno : 0;
}

static int mkdir_p(const char *path, mode_t mode)
{
	char tmp[512];
	size_t i;
	int r;

	if (strlen(path) >= sizeof(tmp))
		return -ENAMETOOLONG;
	strcpy(tmp, path);
	for (i = 1; tmp[i]; i++) {
		if (tmp[i] != '/')
			continue;
		tmp[i] = '\0';
		r = mkdir(tmp, mode);
		if (r && errno != EEXIST)
			return -errno;
		tmp[i] = '/';
	}
	r = mkdir(tmp, mode);
	if (r && errno != EEXIST)
		return -errno;
	return 0;
}

static int do_mount(const char *src, const char *dst, const char *type,
		    unsigned long flags, const char *data)
{
	int r;

	errno = 0;
	r = mount(src, dst, type, flags, data);
	say("NFSDL_MOUNT type=%s src=%s dst=%s rc=%d errno=%d(%s)\n",
	    type, src, dst, r, r ? errno : 0, r ? strerror(errno) : "ok");
	return r;
}

static pid_t spawn(char *const argv[])
{
	pid_t p = fork();

	if (p != 0)
		return p;
	(void)execv(argv[0], argv);
	say("NFSDL_EXEC_FAIL prog=%s errno=%d(%s)\n", argv[0], errno,
	    strerror(errno));
	_exit(127);
}

static int wait_status(pid_t p, unsigned int max_ms, const char *what)
{
	unsigned long long end = mono_ms() + max_ms;

	for (;;) {
		int st;
		pid_t r = waitpid(p, &st, WNOHANG);

		if (r == p) {
			if (WIFEXITED(st))
				say("NFSDL_WAIT ok=%s pid=%d rc=%d\n", what, p,
				    WEXITSTATUS(st));
			else
				say("NFSDL_WAIT ok=%s pid=%d signal=%d\n", what,
				    p, WIFSIGNALED(st) ? WTERMSIG(st) : -1);
			return WIFEXITED(st) ? WEXITSTATUS(st) : -1;
		}
		if (r < 0) {
			say("NFSDL_WAIT_FAIL ok=%s pid=%d errno=%d\n", what,
			    p, errno);
			return -1;
		}
		if (mono_ms() >= end) {
			say("NFSDL_WAIT_TIMEOUT what=%s pid=%d\n", what, p);
			return -2;
		}
		usleep(20000);
	}
}

static int bring_up_loopback(void)
{
	int s = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
	struct ifreq ifr;

	if (s < 0)
		return -errno;
	memset(&ifr, 0, sizeof(ifr));
	strncpy(ifr.ifr_name, "lo", IFNAMSIZ - 1);
	if (ioctl(s, SIOCGIFFLAGS, &ifr) < 0) {
		int e = errno;

		close(s);
		return -e;
	}
	ifr.ifr_flags |= IFF_UP | IFF_RUNNING;
	if (ioctl(s, SIOCSIFFLAGS, &ifr) < 0) {
		int e = errno;

		close(s);
		return -e;
	}
	close(s);
	return 0;
}

static void dump_file(const char *path, int max_lines)
{
	int fd = open(path, O_RDONLY | O_CLOEXEC);
	char buf[4097];
	ssize_t n;
	int lines = 0;

	if (fd < 0) {
		say("NFSDL_DUMP_FAIL path=%s errno=%d\n", path, errno);
		return;
	}
	while ((n = read(fd, buf, sizeof(buf) - 1)) > 0) {
		char *p = buf;
		ssize_t i;

		buf[n] = '\0';
		for (i = 0; i < n && lines < max_lines; i++) {
			if (buf[i] != '\n')
				continue;
			buf[i] = '\0';
			say("NFSDL_DUMP %s: %s\n", path, p);
			p = buf + i + 1;
			lines++;
		}
		if (lines >= max_lines)
			break;
	}
	close(fd);
}

static void power_off(int code)
{
	say("NFSDL_POWEROFF code=%d\n", code);
	/* Do not sync here: the baseline has a live deadlocked NFS mount. */
	(void)reboot(LINUX_REBOOT_CMD_POWER_OFF);
	_exit(code);
}

static int child_recall_victim(void)
{
	int r;

	/* A synchronous delegation return is reached from the unlink path. */
	r = unlink(NFS_FILE);
	say("NFSDL_UNLINK_RETURN rc=%d errno=%d(%s)\n", r,
	    r ? errno : 0, r ? strerror(errno) : "ok");
	return r ? 2 : 0;
}

int main(void)
{
	cpu_set_t cpus;
	int fd, rc;
	pid_t unlink_pid;
	struct flock lock;

	say("NFSDL_BEGIN uptime_ms=%llu\n", mono_ms());
	(void)setsid();
	(void)mkdir_p("/proc", 0755);
	(void)mkdir_p("/sys", 0755);
	(void)mkdir_p("/dev", 0755);
	(void)do_mount("proc", "/proc", "proc", 0, NULL);
	(void)do_mount("sysfs", "/sys", "sysfs", 0, NULL);
	(void)do_mount("devtmpfs", "/dev", "devtmpfs", 0, NULL);
	(void)do_mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL);

	/* Keep userspace deterministic; the helper remains free to run on either CPU. */
	CPU_ZERO(&cpus);
	CPU_SET(0, &cpus);
	if (sched_setaffinity(0, sizeof(cpus), &cpus))
		say("NFSDL_AFFINITY_FAIL errno=%d\n", errno);
	say("NFSDL_CPUS=%ld\n", sysconf(_SC_NPROCESSORS_CONF));

	(void)mkdir_p("/export", 0777);
	(void)mkdir_p("/mnt", 0777);
	(void)mkdir_p("/proc/fs/nfsd", 0755);
	(void)mkdir_p("/var/lib/nfs/v4recovery", 0777);
	(void)mkdir_p("/var/lib/nfs/sm", 0777);
	(void)mkdir_p("/var/lib/nfs/statd", 0777);
	(void)mkdir_p("/run", 0755);
	write_text("/etc/passwd", "root:x:0:0:root:/:/sbin/sh\nnobody:x:65534:65534:nobody:/:/sbin/sh\n");
	write_text("/etc/group", "root:x:0:\nnogroup:x:65534:\n");
	say("NFSDL_LOOPBACK rc=%d\n", bring_up_loopback());

	/* Runtime diagnostic thresholds; these configure the stock detector. */
	write_proc("/proc/sys/kernel/hung_task_timeout_secs", "5\n");
	write_proc("/proc/sys/kernel/hung_task_check_interval_secs", "1\n");
	write_proc("/proc/sys/kernel/hung_task_all_cpu_backtrace", "0\n");

	rc = do_mount("tmpfs", "/export", "tmpfs", 0, "mode=0777");
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=export_tmpfs\n");
		power_off(31);
	}
	rc = write_text("/export/source_marker", "server-side export\n");
	say("NFSDL_SERVER_CONTENT_WRITE rc=%d\n", rc);
	rc = write_text("/export/victim", "delegation lock victim\n");
	say("NFSDL_SERVER_VICTIM_WRITE rc=%d\n", rc);
	rc = chmod(NFS_FILE, 0666);
	say("NFSDL_SERVER_VICTIM_CHMOD rc=%d\n", rc);

	/* Legacy client-tracking integration accepts an ephemeral dummy stub. */
	rc = write_text("/etc/exports",
		"/export 127.0.0.1(rw,sync,no_root_squash,no_subtree_check,fsid=0,insecure)\n");
	say("NFSDL_EXPORTS_WRITE rc=%d\n", rc);

	rc = do_mount("nfsd", "/proc/fs/nfsd", "nfsd", 0, NULL);
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=nfsd_fs\n");
		power_off(32);
	}
	rc = write_proc("/proc/fs/nfsd/nfsv4gracetime", "10\n");
	say("NFSDL_NFSD_GRACETIME_WRITE rc=%d\n", rc);
	rc = write_proc("/proc/fs/nfsd/nfsv4leasetime", "30\n");
	say("NFSDL_NFSD_LEASETIME_WRITE rc=%d\n", rc);
	rc = write_proc("/proc/fs/nfsd/versions", "-2 -3 +4\n");
	say("NFSDL_NFSD_VERSIONS_WRITE rc=%d\n", rc);
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=nfsd_versions\n");
		power_off(35);
	}

	{
		char *const av[] = { "/usr/sbin/rpc.mountd", "-F", "-L",
			"-N", "2", "-N", "3", "-p", "20048", "-s", "/var/lib/nfs",
			"-d", "all", NULL };
		pid_t p = spawn(av);

		if (p < 0) {
			say("NFSDL_RESULT=ENV_FAIL stage=mountd_fork\n");
			power_off(33);
		}
		say("NFSDL_MOUNTD_PID=%d\n", p);
		sleep(1);
	}
	{
		char *const av[] = { "/usr/sbin/exportfs", "-L", "-a", "-r",
			"-v", NULL };
		pid_t p = spawn(av);

		if (p < 0) {
			say("NFSDL_RESULT=ENV_FAIL stage=exportfs_fork\n");
			power_off(34);
		}
		rc = wait_status(p, 5000, "exportfs");
		if (rc != 0) {
			say("NFSDL_RESULT=ENV_FAIL stage=exportfs rc=%d\n", rc);
			power_off(35);
		}
	}
	rc = write_proc("/proc/fs/nfsd/portlist", "tcp 2049\n");
	say("NFSDL_NFSD_PORTLIST_WRITE rc=%d\n", rc);
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=nfsd_portlist\n");
		power_off(36);
	}
	rc = write_proc("/proc/fs/nfsd/threads", "4\n");
	say("NFSDL_NFSD_THREADS_WRITE rc=%d\n", rc);
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=nfsd_threads\n");
		power_off(36);
	}
	rc = write_proc("/proc/fs/nfsd/v4_end_grace", "Y\n");
	say("NFSDL_NFSD_END_GRACE_WRITE rc=%d\n", rc);
	sleep(1);

	/* fsid=0 makes the server export root the NFSv4 pseudo-root. */
	rc = do_mount("127.0.0.1:/", NFS_MOUNT, "nfs", 0,
		      "vers=4.1,minorversion=1,proto=tcp,addr=127.0.0.1,port=2049,timeo=200,retrans=1,sec=sys,noacl,nofsc");
	say("NFSDL_MOUNT_RC=%d errno=%d\n", rc, rc ? errno : 0);
	if (rc) {
		dump_file("/proc/mounts", 30);
		say("NFSDL_RESULT=ENV_FAIL stage=nfs_mount\n");
		power_off(37);
	}
	dump_file("/proc/mounts", 30);

	fd = open("/mnt/victim", O_RDWR | O_CLOEXEC);
	say("NFSDL_CLIENT_OPEN fd=%d errno=%d(%s)\n", fd, fd < 0 ? errno : 0,
	    fd < 0 ? strerror(errno) : "ok");
	if (fd < 0) {
		say("NFSDL_RESULT=ENV_FAIL stage=client_open\n");
		power_off(38);
	}
	{
		char b[32] = {0};
		ssize_t n = pread(fd, b, sizeof(b) - 1, 0);

		say("NFSDL_CLIENT_READ n=%zd data=%.24s\n", n, b);
	}
	{
		char b[] = "client-before-lock\n";
		ssize_t n = pwrite(fd, b, sizeof(b) - 1, 0);

		say("NFSDL_CLIENT_WRITE n=%zd errno=%d\n", n, n < 0 ? errno : 0);
	}
	memset(&lock, 0, sizeof(lock));
	lock.l_type = F_WRLCK;
	lock.l_whence = SEEK_SET;
	lock.l_start = 0;
	lock.l_len = 0;
	rc = fcntl(fd, F_SETLK, &lock);
	say("NFSDL_CLIENT_SETLK rc=%d errno=%d(%s)\n", rc, rc ? errno : 0,
	    rc ? strerror(errno) : "ok");
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=client_setlk\n");
		power_off(39);
	}
	sync_file_range(fd, 0, 0, SYNC_FILE_RANGE_WAIT_BEFORE |
			SYNC_FILE_RANGE_WRITE | SYNC_FILE_RANGE_WAIT_AFTER);
	/* Leave the write delegation alone while installing the probes. */
	fd = open(NFS_HELPER, O_RDONLY | O_CLOEXEC);
	if (fd < 0) {
		say("NFSDL_RESULT=ENV_FAIL stage=module_open errno=%d\n", errno);
		power_off(40);
	}
	rc = syscall(SYS_finit_module, fd, "", 0);
	say("NFSDL_MODULE_LOAD rc=%d errno=%d(%s)\n", rc, rc ? errno : 0,
	    rc ? strerror(errno) : "ok");
	close(fd);
	if (rc) {
		say("NFSDL_RESULT=ENV_FAIL stage=module_load\n");
		power_off(41);
	}

	say("NFSDL_TRIGGER_BEGIN uptime_ms=%llu\n", mono_ms());
	unlink_pid = fork();
	if (unlink_pid < 0) {
		say("NFSDL_RESULT=ENV_FAIL stage=trigger_fork\n");
		power_off(42);
	}
	if (unlink_pid == 0) {
		(void)sched_setaffinity(0, sizeof(cpus), &cpus);
		(void)prctl(PR_SET_NAME, NFS_RECALL_COMM, 0, 0, 0);
		_exit(child_recall_victim());
	}
	{
		unsigned long long start = mono_ms();
		unsigned long long end = start + 16000ULL;
		int st = 0;
		pid_t r;

		for (;;) {
			r = waitpid(unlink_pid, &st, WNOHANG);
			if (r == unlink_pid)
				break;
			if (mono_ms() >= end)
				break;
			usleep(20000);
		}
		if (r == unlink_pid) {
			int ok = WIFEXITED(st) && WEXITSTATUS(st) == 0;

			say("NFSDL_TRIGGER_RETURNED ok=%d status=%d elapsed_ms=%llu\n",
			    ok, st, mono_ms() - start);
			/* Give recovery a chance to complete and print its state. */
			sleep(3);
			say("NFSDL_RESULT=%s elapsed_ms=%llu\n",
			    ok ? "RECALL_COMPLETED_NO_DEADLOCK" : "UNLINK_FAILED",
			    mono_ms() - start);
			power_off(ok ? 0 : 43);
		}
		say("NFSDL_TRIGGER_STILL_BLOCKED elapsed_ms=%llu\n",
		    mono_ms() - start);
		dump_file("/proc/mounts", 10);
		say("NFSDL_RESULT=DEADLOCK_RECALL_UNLINK_DID_NOT_RETURN elapsed_ms=%llu\n",
		    mono_ms() - start);
		power_off(44);
	}
	return 0;
}

===== nfs_recall_test.c =====

#define pr_fmt(fmt) "NFSRECALL_PROBE: " fmt

#include <linux/atomic.h>
#include <linux/delay.h>
#include <linux/jiffies.h>
#include <linux/kallsyms.h>
#include <linux/kernel.h>
#include <linux/kprobes.h>
#include <linux/module.h>
#include <linux/nfs4.h>
#include <linux/nfs_fs.h>
#include <linux/nfs_xdr.h>
#include <linux/sched.h>
#include <linux/sched/task.h>
#include <linux/slab.h>
#include <linux/string.h>
#include <linux/types.h>
#include <linux/wait.h>

#include "nfs4_fs.h"
#include "nfs4session.h"

/* 0=idle, 1=recall interrupted and helper awakened, 2=recovery scheduled,
 * 3=regular state manager marked the fore channel draining, 4=timeout/fail.
 */
static int inject_stage;
static atomic_t recall_entries = ATOMIC_INIT(0);
static atomic_t setlk_type[4];
static struct nfs4_state *target_state;
static const struct nfs_server *target_server;
static struct nfs_client *target_client;
static struct task_struct *helper_task;
static DECLARE_WAIT_QUEUE_HEAD(helper_wait);

static void report_counts(const char *where)
{
	pr_info("COUNTS where=%s recall_entries=%d setlk_new=%d reclaim=%d expired=%d delegation=%d stage=%d\n",
		where, atomic_read(&recall_entries), atomic_read(&setlk_type[0]),
		atomic_read(&setlk_type[1]), atomic_read(&setlk_type[2]),
		atomic_read(&setlk_type[3]), READ_ONCE(inject_stage));
}

/* Observe the fourth argument used to initialize the real LOCK RPC. */
static int setlk_pre(struct kprobe *kp, struct pt_regs *regs)
{
	int type = (int)regs->cx;

	if (type >= 0 && type < ARRAY_SIZE(setlk_type)) {
		atomic_inc(&setlk_type[type]);
		pr_info("SETLK recovery_type=%d pid=%d comm=%s\n", type,
			current->pid, current->comm);
	} else {
		pr_info("SETLK unexpected recovery_type=%d\n", type);
	}
	return 0;
}

static int recall_pre(struct kprobe *kp, struct pt_regs *regs)
{
	struct nfs4_state *state = (struct nfs4_state *)regs->si;
	struct nfs_server *server;
	struct nfs_client *clp;
	unsigned long deadline;
	unsigned long start = jiffies;

	if (atomic_inc_return(&recall_entries) != 1) {
		pr_info("RECALL_EXTRA_ENTRY pid=%d\n", current->pid);
		return 0;
	}
	if (!state || !state->inode) {
		WRITE_ONCE(inject_stage, 4);
		pr_info("RECALL_INVALID state=%px\n", state);
		return 0;
	}
	server = NFS_SERVER(state->inode);
	clp = server->nfs_client;
	if (!clp || !clp->cl_session) {
		WRITE_ONCE(inject_stage, 4);
		pr_info("RECALL_NO_SESSION state=%px client=%px\n", state, clp);
		return 0;
	}
	WRITE_ONCE(target_state, state);
	WRITE_ONCE(target_server, server);
	WRITE_ONCE(target_client, clp);
	pr_info("RECALL_ENTRY state=%px inode=%llu minor=%u session=%px draining_before=%d cpu=%d pid=%d comm=%s\n",
		state, (unsigned long long)state->inode->i_ino,
		clp->cl_minorversion,
		clp->cl_session,
		test_bit(NFS4_SLOT_TBL_DRAINING,
			 &clp->cl_session->fc_slot_table.slot_tbl_state),
		raw_smp_processor_id(), current->pid, current->comm);
	WRITE_ONCE(inject_stage, 1);
	wake_up_process(helper_task);

	/* Atomic-context spin: let the other CPU run the normal helper and the
	 * normal state manager until the latter marks the table draining. */
	deadline = jiffies + 5 * HZ;
	while (READ_ONCE(inject_stage) < 3 &&
	       time_before(jiffies, deadline))
		cpu_relax();
	if (READ_ONCE(inject_stage) == 2)
		WRITE_ONCE(inject_stage, 4);
	pr_info("RECALL_RELEASE_AFTER_INJECT stage=%d elapsed_ms=%u drained=%d\n",
		READ_ONCE(inject_stage), jiffies_to_msecs(jiffies - start),
		test_bit(NFS4_SLOT_TBL_DRAINING,
			 &clp->cl_session->fc_slot_table.slot_tbl_state));
	return 0;
}

static int helper_thread(void *unused)
{
	unsigned long timeout;

	pr_info("HELPER_READY pid=%d cpu=%d\n", current->pid,
		raw_smp_processor_id());

	for (;;) {
		int rc;
		struct nfs_client *clp;
		struct nfs4_state *state;
		const struct nfs_server *server;

		if (wait_event_interruptible(helper_wait,
					     READ_ONCE(inject_stage) == 1 ||
					     kthread_should_stop()))
			break;
		if (kthread_should_stop())
			break;
		state = READ_ONCE(target_state);
		server = READ_ONCE(target_server);
		clp = READ_ONCE(target_client);
		pr_info("INJECT_BEGIN state=%px server=%px client=%px\n",
			state, server, clp);
		rc = nfs4_schedule_stateid_recovery(server, state);
		pr_info("INJECT_SCHEDULED rc=%d\n", rc);
		WRITE_ONCE(inject_stage, 2);
		if (rc) {
			WRITE_ONCE(inject_stage, 4);
			continue;
		}
		timeout = jiffies + 4 * HZ;
		while (time_before(jiffies, timeout)) {
			if (test_bit(NFS4_SLOT_TBL_DRAINING,
				     &clp->cl_session->fc_slot_table.slot_tbl_state)) {
				WRITE_ONCE(inject_stage, 3);
				pr_info("DRAINING_SEEN stage=3\n");
				break;
			}
			schedule_timeout_interruptible(msecs_to_jiffies(1));
		}
		if (READ_ONCE(inject_stage) != 3) {
			WRITE_ONCE(inject_stage, 4);
			pr_info("DRAINING_NOT_SEEN timeout\n");
		}
	}
	return 0;
}

static struct kprobe recall_kp = {
	.symbol_name = "nfs4_lock_delegation_recall",
	.pre_handler = recall_pre,
};
static struct kprobe setlk_kp = {
	.symbol_name = "_nfs4_do_setlk",
	.pre_handler = setlk_pre,
};

static int __init nfs_recall_test_init(void)
{
	int ret;

	memset(setlk_type, 0, sizeof(setlk_type));
	helper_task = kthread_run(helper_thread, NULL, "nfsrecall-helper");
	if (IS_ERR(helper_task)) {
		pr_err("HELPER_START_FAIL rc=%ld\n", PTR_ERR(helper_task));
		return PTR_ERR(helper_task);
	}
	ret = register_kprobe(&recall_kp);
	pr_info("RECALL_KPROBE_REGISTER rc=%d addr=%px\n", ret,
		ret ? NULL : recall_kp.addr);
	if (ret) {
		kthread_stop(helper_task);
		return ret;
	}
	ret = register_kprobe(&setlk_kp);
	pr_info("SETLK_KPROBE_REGISTER rc=%d addr=%px\n", ret,
		ret ? NULL : setlk_kp.addr);
	/* The LOCK argument observer is optional; the timing probe is required. */
	return 0;
}

static void __exit nfs_recall_test_exit(void)
{
	report_counts("exit");
	if (setlk_kp.addr)
		unregister_kprobe(&setlk_kp);
	unregister_kprobe(&recall_kp);
	if (helper_task)
		kthread_stop(helper_task);
}

module_init(nfs_recall_test_init);
module_exit(nfs_recall_test_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Test-only NFSv4.1 delegation recall timing and recovery injection");
