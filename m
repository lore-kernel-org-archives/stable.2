Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334031;
	b=3y0VtK+K8LKXL15jH99dr3FMCDFC8AF/2GGUxKS3jJtNwP8b/0FArJYt/lSDjQ+rRKE7
	 2sEkJRv3OYgiLsqEz1uaAyDFEGxQ0WTy2io6rZFXE3eGNcDBIiFI/1+VZohxtDzD+9YJh
	 a+3rqkd74+4tufXqKyaRYGMYmG+zavPlzEOFgYHYGJpee1pxh+LUpYF6Scd8da2IQqcJr
	 Q0vx5mspoLiSolz84aoJHYHz6ElpYGTxBorOWNrlI9MUjaqcfN+8+sibhGTt00fdJ+m4c
	 w6vg24wAvR4tvfF9EHT+AmN5xinb3mjCNAd1TiroqnHRU/OTrt9mz9w24Yr6Gw8VRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334031;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6Uktou2V6PbtsTXi6d0eZjkEXhFCsMG65OSzoRdw2KA=;
	b=Rrtj/7iQTH9GyncPG30J6zIghJ5igUH65/n8rX/EN3c1C1HXs6T3VEvIl/6ckf0gMvkp
	 OlDGl0jpw2yBpV2GXUXJa+/FbVeZ6OfXQIfT/Z4GCwB+RC6Jz1y9Rd1DZSuGamrxfZxtk
	 Bdx0XLxEQWcgMwiTNyE4fz0Nh4f44ejX0iJemTMLwWMYtKUXFMtFlbHocK6EZ1ketl7Hl
	 FfPU5H6m2BnzroK73f10zpzr9RWl7t5fveM9cu0ehDPNG8l1vG8KkAtQXlRIZqogT0gun
	 tiYJui0gPgt/5GUoon8Yp6Ow2zHrmuA1dLJCVOZBDrJ+qakRvrA4H4fK98vkwWTqsBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="nIg/orHl";
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1267606A31D;
	Tue, 15 Dec 2026 11:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1267606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nIg/orHl
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6Uktou2V6PbtsTXi6d0eZjkEXhFCsMG65OSzoRdw2KA=;
	b=nIg/orHlaimyovEVosRy6HVHLwWKeKARuJMv4C4V/k19GcTXPPeEjekp0C/N1xnyc7klgIhdK
	Xhjrt75/B9Z7OeJPQOZnlffcjtI/SEV8TP+8t4Cje7djjzc336oblw7q5O3AjO5yAZ17jYe4ly6
	DacRjHS41V0vODFutfQ2AWs=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jpZTz49n7z1prLp;
	Tue, 15 Dec 2026 19:25:27 +0800 (CST)
Received: from dggpemr100006.china.huawei.com (unknown [7.185.36.155])
	by mail.maildlp.com (Postfix) with ESMTPS id 65E6C4057D;
	Tue, 15 Dec 2026 19:26:59 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100006.china.huawei.com (7.185.36.155) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:26:59 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:26:58 +0800
Message-ID: <d80d98a4-4563-469e-9a88-ee970797e74a@huawei.com>
Date: Tue, 15 Dec 2026 19:26:57 +0800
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
Subject: Re: [PATCH] ubifs: stop background thread and timers before freeing
 mount resources
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261215080713.363876-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261215080713.363876-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/15 16:07, Ziheng Wei 写道:
> Hi Zhihao,
> 
> On Tue, Dec 15, 2026 at 11:37:31 +0800, Zhihao Cheng wrote:
>> Hi Ziheng,
>> I think the problem can theoretically happen in ubifs authentication
>> mode, and there is only one place ('ubifs_recover_size(c, false)') could
>> trigger aysnc journal write. And I hope you can provide a reproducer to
>> verify it.
> 
> Thanks for confirming the exact authenticated-mode path and reviewing!
> 
> I verified this in QEMU (KASAN + LOCKDEP + DEBUG_OBJECTS) using a 64 MiB
> nandsim device (writesize=2048 so wbuf->no_timer is 0), mounted with
> auth_key=ubifs:testkey,auth_hash_name=sha512,compr=none:
> 
> 1. Create 3 files, fsync + sync(), append 8192 bytes of incompressible data
>     to each, and flush only their data pages with sync_file_range() without
>     calling fsync(), leaving the DATA_NODEs on flash while the on-flash
>     INO_NODEs remain at size 0 until unclean unmount/detach.
> 2. Snapshot the MTD flash image, restore it on each iteration, and mount
>     the authenticated UBIFS volume under failslab
>     (task-filter=Y, ignore-gfp-wait=N, times=1, fail-nth=310..430).
> 
> During recovery mount, ubifs_recover_size(c, false) fixes inode 65 via
> ubifs_jnl_write_inode() (arming the BASEHD wbuf.timer) and then
> ubifs_iget() fails with -ENOMEM on inode 66. On an unpatched kernel,
> free_wbufs() triggers:
> 
>    UBIFS error (ubi0:0 pid 82): ubifs_iget: failed to read inode 66, error -12
>    UBIFS (ubi0:0): background thread "ubifs_bgt0_0" stops
>    ------------[ cut here ]------------
>    ODEBUG: free active (active state 0) object: ... object type: hrtimer hint: wbuf_timer_callback_nolock+0x0/0x150
>    WARNING: lib/debugobjects.c:629 at debug_print_object+0x189/0x2a0, CPU#0: test_ubifs/82
>    ...
>    free_wbufs.part.0+0x16c/0x250

Good, thanks for providing that.>
> While testing, failslab also hit ubifs_iget(UBIFS_ROOT_INO) (-12) in
> ubifs_fill_super() right after mount_ubifs() succeeded, which tears down
> through ubifs_umount() -> free_wbufs() and hit the same active hrtimer
> warning until ubifs_umount() was covered as well.
> 
> Below is the standalone reproducer (test_ubifs.c).
> 
> Required kernel options:
>    CONFIG_UBIFS_FS_AUTHENTICATION=y
>    CONFIG_CRYPTO_SHA512=y
>    CONFIG_MTD_NAND_NANDSIM=y
>    CONFIG_FAILSLAB=y
>    CONFIG_FAULT_INJECTION_DEBUG_FS=y
>    CONFIG_DEBUG_OBJECTS_TIMERS=y
>    CONFIG_DEBUG_OBJECTS_FREE=y
> 
> Build and run in QEMU with a 64 MiB nandsim kernel cmdline:
>    gcc -O2 -static test_ubifs.c -o test_ubifs
>    nandsim.first_id_byte=0x20 nandsim.second_id_byte=0xa2 \
>      nandsim.third_id_byte=0x00 nandsim.fourth_id_byte=0x15
> 
> --- test_ubifs.c ---
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <linux/keyctl.h>
> #include <mtd/mtd-user.h>
> #include <mtd/ubi-user.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/ioctl.h>
> #include <sys/mount.h>
> #include <sys/stat.h>
> #include <sys/syscall.h>
> #include <unistd.h>
> 
> static char g_mtd_path[32];
> static int g_mtd_num = -1;
> 
> static int write_str(const char *path, const char *s)
> {
> 	int fd = open(path, O_WRONLY);
> 	if (fd < 0)
> 		return -1;
> 	int n = write(fd, s, strlen(s));
> 	close(fd);
> 	return n < 0 ? -1 : 0;
> }
> 
> static int ubi_attach(int mtd_num)
> {
> 	int fd = open("/dev/ubi_ctrl", O_RDWR);
> 	if (fd < 0)
> 		return -1;
> 	struct ubi_attach_req req = { .ubi_num = 0, .mtd_num = mtd_num };
> 	int rc = ioctl(fd, UBI_IOCATT, &req);
> 	close(fd);
> 	return rc;
> }
> 
> static int ubi_detach(void)
> {
> 	int fd = open("/dev/ubi_ctrl", O_RDWR);
> 	int32_t num = 0;
> 	if (fd < 0)
> 		return -1;
> 	int rc = ioctl(fd, UBI_IOCDET, &num);
> 	close(fd);
> 	return rc;
> }
> 
> static int ubi_mkvol(void)
> {
> 	int fd = open("/dev/ubi0", O_RDWR);
> 	if (fd < 0)
> 		return -1;
> 	struct ubi_mkvol_req req;
> 	memset(&req, 0, sizeof(req));
> 	req.vol_id = 0;
> 	req.alignment = 1;
> 	req.bytes = 16LL * 1024 * 1024;
> 	req.vol_type = UBI_DYNAMIC_VOLUME;
> 	strcpy(req.name, "vol0");
> 	req.name_len = strlen(req.name);
> 	int rc = ioctl(fd, UBI_IOCMKVOL, &req);
> 	close(fd);
> 	return rc;
> }
> 
> static int restore_mtd(const uint8_t *img, size_t total_sz, uint32_t erasesize, uint32_t writesize)
> {
> 	int fd = open(g_mtd_path, O_RDWR);
> 	if (fd < 0)
> 		return -1;
> 	for (uint32_t off = 0; off < total_sz; off += erasesize) {
> 		struct erase_info_user ei = { .start = off, .length = erasesize };
> 		if (ioctl(fd, MEMERASE, &ei) < 0) {
> 			close(fd);
> 			return -1;
> 		}
> 	}
> 	for (size_t off = 0; off < total_sz; off += writesize) {
> 		int nonzero = 0;
> 		for (uint32_t i = 0; i < writesize; i++) {
> 			if (img[off + i] != 0xff) {
> 				nonzero = 1;
> 				break;
> 			}
> 		}
> 		if (nonzero) {
> 			if (pwrite(fd, img + off, writesize, off) != (ssize_t)writesize) {
> 				close(fd);
> 				return -1;
> 			}
> 		}
> 	}
> 	close(fd);
> 	return 0;
> }
> 
> int main(void)
> {
> 	mkdir("/mnt", 0755);
> 	mkdir("/sys/kernel/debug", 0755);
> 	mount("none", "/sys/kernel/debug", "debugfs", 0, NULL);
> 
> 	write_str("/proc/sys/vm/dirty_writeback_centisecs", "6000");
> 
> 	struct mtd_info_user mi;
> 	int mfd = -1;
> 	for (int i = 0; i < 4; i++) {
> 		char path[32];
> 		snprintf(path, sizeof(path), "/dev/mtd%d", i);
> 		int fd = open(path, O_RDONLY);
> 		if (fd < 0)
> 			continue;
> 		if (ioctl(fd, MEMGETINFO, &mi) == 0 && mi.writesize >= 512 && mi.size >= 32U * 1024 * 1024) {
> 			mfd = fd;
> 			g_mtd_num = i;
> 			strcpy(g_mtd_path, path);
> 			break;
> 		}
> 		close(fd);
> 	}
> 	if (mfd < 0)
> 		return 1;
> 	printf("Using %s size=%u erasesize=%u writesize=%u\n", g_mtd_path, mi.size, mi.erasesize, mi.writesize);
> 
> 	uint8_t key[64];
> 	memset(key, 0x42, sizeof(key));
> 	if (syscall(__NR_add_key, "logon", "ubifs:testkey", key, sizeof(key),
> 		    KEY_SPEC_SESSION_KEYRING) < 0) {
> 		perror("add_key");
> 		return 1;
> 	}
> 
> 	if (ubi_attach(g_mtd_num) < 0 || ubi_mkvol() < 0)
> 		return 1;
> 
> 	const char *opts = "auth_key=ubifs:testkey,auth_hash_name=sha512,compr=none";
> 	if (mount("ubi0:vol0", "/mnt", "ubifs", 0, opts) < 0) {
> 		perror("initial auth mount");
> 		return 1;
> 	}
> 
> 	const int NFILES = 3;
> 	int fds[3];
> 	for (int i = 0; i < NFILES; i++) {
> 		char fn[32];
> 		snprintf(fn, sizeof(fn), "/mnt/f%d", i);
> 		fds[i] = open(fn, O_CREAT | O_RDWR, 0644);
> 		if (fds[i] < 0)
> 			return 1;
> 		fsync(fds[i]);
> 	}
> 	sync();
> 
> 	static uint8_t buf[8192];
> 	uint32_t x = 0x12345678;
> 	for (size_t j = 0; j < sizeof(buf); j++) { x ^= x << 13; x ^= x >> 17; x ^= x << 5; buf[j] = (uint8_t)x; }
> 	for (int i = 0; i < NFILES; i++) {
> 		if (write(fds[i], buf, sizeof(buf)) != sizeof(buf))
> 			return 1;
> 		sync_file_range(fds[i], 0, sizeof(buf),
> 				SYNC_FILE_RANGE_WAIT_BEFORE | SYNC_FILE_RANGE_WRITE | SYNC_FILE_RANGE_WAIT_AFTER);
> 	}
> 
> 	uint8_t *snap = malloc(mi.size);
> 	size_t got = 0;
> 	lseek(mfd, 0, SEEK_SET);
> 	while (got < mi.size) {
> 		ssize_t r = read(mfd, snap + got, mi.size - got);
> 		if (r <= 0)
> 			break;
> 		got += r;
> 	}
> 	close(mfd);
> 	for (int i = 0; i < NFILES; i++)
> 		close(fds[i]);
> 	printf("Snapshot captured %zu bytes\n", got);
> 
> 	umount("/mnt");
> 	ubi_detach();
> 
> 	write_str("/proc/sys/vm/dirty_writeback_centisecs", "10");
> 	write_str("/sys/kernel/debug/failslab/task-filter", "Y");
> 	write_str("/sys/kernel/debug/failslab/ignore-gfp-wait", "N");
> 	write_str("/sys/kernel/debug/failslab/probability", "100");
> 	write_str("/sys/kernel/debug/failslab/verbose", "0");
> 
> 	int consec_ok = 0;
> 	for (int nth = 310; nth <= 430; nth++) {
> 		if (restore_mtd(snap, mi.size, mi.erasesize, mi.writesize) < 0)
> 			return 1;
> 		if (ubi_attach(g_mtd_num) < 0)
> 			return 1;
> 		write_str("/sys/kernel/debug/failslab/times", "1");
> 		char nbuf[32];
> 		snprintf(nbuf, sizeof(nbuf), "%d", nth);
> 		write_str("/proc/self/fail-nth", nbuf);
> 		int rc = mount("ubi0:vol0", "/mnt", "ubifs", 0, opts);
> 		int saved = errno;
> 		write_str("/proc/self/fail-nth", "0");
> 		if (rc == 0) {
> 			consec_ok++;
> 			printf("nth=%d mount SUCCEEDED (consec=%d)\n", nth, consec_ok);
> 			umount("/mnt");
> 			ubi_detach();
> 			if (nth > 400 && consec_ok >= 15)
> 				break;
> 		} else {
> 			consec_ok = 0;
> 			printf("nth=%d mount failed errno=%d\n", nth, saved);
> 			ubi_detach();
> 			usleep(180000);
> 		}
> 	}
> 	free(snap);
> 	return 0;
> }
> --- end test_ubifs.c ---
> 
>> I think a better solution looks like the error handling path in
>> ubifs_bg_wbufs_sync, how do you think?
>> diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
>> index 38972786817e..7f4a64ae800b 100644
>> --- a/fs/ubifs/super.c
>> +++ b/fs/ubifs/super.c
>> @@ -1198,7 +1198,7 @@ static int check_free_space(struct ubifs_info *c)
>>     */
>>    static int mount_ubifs(struct ubifs_info *c)
>>    {
>> -       int err;
>> +       int err, i;
>>           long long x, y;
>>           size_t sz;
>>
>> @@ -1578,6 +1578,13 @@ static int mount_ubifs(struct ubifs_info *c)
>>    out_master:
>>           kfree(c->mst_node);
>>           kfree(c->rcvrd_mst_node);
>> +       for (i = 0; i < c->jhead_cnt; i++) {
>> +               struct ubifs_wbuf *wbuf = &c->jheads[i].wbuf;
>> +
>> +               mutex_lock_nested(&wbuf->io_mutex, wbuf->jhead);
>> +               cancel_wbuf_timer_nolock(wbuf);
>> +               mutex_unlock(&wbuf->io_mutex);
>> +       }
>>           if (c->bgt)
>>                   kthread_stop(c->bgt);
>>    out_wbufs:
> 
> Agreed — locking wbuf->io_mutex and calling cancel_wbuf_timer_nolock()
> is much cleaner. Note that if mount_ubifs() fails at out_orphans: or
> ubifs_remount_rw() fails at out: (the authenticated ubifs_recover_size()
> error paths), c->bgt should stop before freeing mount/LPT state, because
> an already-woken c->bgt or wbuf timer sync can run bud_wbuf_callback() ->
> ubifs_update_one_lp() on freed LPT state. In addition, ubifs_umount()
> (for post-mount_ubifs() failures in ubifs_fill_super()) already stops
> c->bgt first, but still needs wbuf timers canceled before free_wbufs().
> 
Agree.
> I extracted ubifs_cancel_wbuf_timers() from ubifs_bg_wbufs_sync()'s
> out_timers path and called it before kthread_stop(c->bgt) at
> out_orphans:, in ubifs_umount(), and at ubifs_remount_rw() out:.
> Re-running the same QEMU failslab test (including -12 on inodes 65, 66,
> 67, and root inode 1) passed with zero ODEBUG, KASAN, or LOCKDEP
> warnings.
> 
> I will send v2 shortly with the updated fix and corrected Fixes tag.
> 
> Thanks,
> Ziheng

