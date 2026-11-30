Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021811;
	b=qyd1sWABOJAIZ3Nw6XtaLvm/KOYTJ0yeXVg3bMaixSiEdOlWuvoFia6IL6tbwXtxvatg
	 +/3+LwpYehsFkl38sxG2+5rXEq5E7WfoQVDltylnuxzPu9cJ01DeyeB9KG4qreHlJyW37
	 PzNx/wGtHt7PJx19n8kwcDSuEi6sjSfU24QfHV13ekJv1RAZZFQMgRkCbMqEnZUdpR2s3
	 5rpPo1C/vh/DzSzQY6Jmjn8NoXl8g6DfsxfY2O6uLq16cZLmgqDLczjePfEKWznUITWrV
	 v10MvpnnMds0DqxjKLAT4OC2gOhI/GbO9VHGygaLl8w5XjTAVIvX6aEXddK7VWn23JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021811;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=S+KtcM9OSbC2sUsf2CQfK8shoDZIqWgsViIDWeqvJaI=;
	b=ObISDA0h96uUCIYdYPJEotZk2CeweeU4oRAw13fMrXf9WGSaQ2Xn7FCZyfH93MYTvezu
	 UIg4VqJdlEm2QZnGH93IZmL2/KR0iP9AzUCSoipZMjHRQChlZOSen6P+uP8G+oeCSyguz
	 9249lEbim6fc9Crkl6PC5MGFGnleA4nOz2TLuKC/0DD1UITDgvytTUCNfOD28RheTtRYs
	 ENfy/PTiGa4OuKbUbLwS0AyN1lXeeVdY6UllXRu0nguuqHa/Cfp5ey69TuqrztuR9SeGs
	 I4UdsiHleohUrmjy+vnO2RDBVuAtNSSHkEM9Ira6JBLKdBQmVJXhJzek3oQGFZcRTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Bb/lZkWI";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D327B606A31C;
	Mon, 30 Nov 2026 06:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D327B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bb/lZkWI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=S+
	KtcM9OSbC2sUsf2CQfK8shoDZIqWgsViIDWeqvJaI=; b=Bb/lZkWI5qYIa6i+z3
	25ntcqnj/yB6x+5mKQFoMTC01NtXFHMmdnOIYIGFMHTaNHq0JuAt/+eyW/ThQgp5
	4LrwcpaPPNiRx9IZc3TuzUJwCMM7Hv9YU02dNuercyWtwTV3AwyqVXZiCh7jjR8D
	YxIEJMOUtjeWaVEwkVHJGur1E=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3d9YUHg1rEpKeMA--.55966S2;
	Mon, 30 Nov 2026 14:56:21 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org
Cc: Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] exfat: skip FAT walk for out-of-range readdir offsets
Date: Mon, 30 Nov 2026 06:56:20 +0000
Message-Id: <20261130065620.2178115-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3d9YUHg1rEpKeMA--.55966S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JryrCF4Dur1xZF17Xry3CFg_yoWxArWxpF
	Z0gw13twn0qa1rtwn29FyUX3Wa93sYkayjkryUWw17ZrZIg3ZrZw1Ikw4YvFsrJw1kWrW2
	vFy0vF1UXan8uFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UKzuZUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RaquGsNHhb9nAAA36

Hello,

`exfat_readdir()` advances the FAT chain to the requested position before
checking `max_dentries`.  With 512-byte clusters, a seek to
`0x1fffffffe0` becomes dentry `0xffffffff` and a cluster offset of
`0x0fffffff` (268,435,455).  If the child directory's FAT entry points
to itself, every lookup succeeds and the initial `exfat_chain_advance()`
performs the full walk while `s_lock` is held.

This is a very large but finite walk, not an infinite loop.  In two
vulnerable QEMU TCG runs, the maximum-offset call timed out after 30
seconds.  At a smaller seek, a concurrent create on the same mount was
blocked for about 10.6 seconds.  The acyclic image and offset-zero
controls returned promptly.  With this patch, the same maximum-offset
call returns in 0 ms, the offset-zero case still returns 48 bytes, and
the concurrent create completes in 8 ms.

This requires a privileged mount of a crafted exFAT image; after the
mount, the trigger is an ordinary seek and `getdents64()`.  It causes a
local availability problem and does not demonstrate memory corruption,
information disclosure, or privilege escalation.

This is distinct from CVE-2024-57940, which stops a cycle in the normal
directory scan after an unused entry is reached.  This trigger occurs
before that scan, during the initial seek-to-cluster advance.  It is also
distinct from CVE-2025-38692, whose cycle checks cover other directory
chain scans.  The relevant change here is commit
8534eb11ac056 ("exfat: fix reading a directory whose FAT chain is longer
than its size"), which makes `exfat_chain_advance()` follow the FAT past
the recorded directory size.

Tested source revision:
HEAD commit:    7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Vulnerable cyclic-image output:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/b782f7cfce5adccf6fb27e8f77af681ae9a56bdf/vulnerable-cycle-console.txt
Acyclic control output:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/c2be5849d1d01d8b89e8bff5d4cccd60caf448cf/vulnerable-acyclic-control-console.txt
Offset-zero control output:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/499bed78177b3fb513c75fec7af5a61f77f3d7fd/vulnerable-offset-control-console.txt
Patched cyclic-image output:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/91bdaf1ea250fef11a6deb8d3096345165073a8d/fixed-cycle-console.txt
Patched lock-check output:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/cfe770f5a903913cfd36e1cb081a6dd7e73bb98a/fixed-lock-cycle-console.txt
Kernel config:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/82d5e04b73bb0fa00b43ffe100024197cfc46394/kernel-config.txt
Reproducer:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/7225d608a822e98e4ad9649d7a0565765517ffdf/poc.c
Image builder:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/9d1ebddf4ce0d134e35964e31c1e4f6d1e295bf0/make_image.py
Init program:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/e225e0f9f673792dcf1f0551da9c93964b21abb4/init.c
Initramfs builder:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/1c12184547861bf626757218d0a14a89c0ead7e7/build_initramfs.sh
QEMU runner:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/b5d490fc9b16b90011826cc4d69fefcc28793c1d/run_qemu.sh
Patch file:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/7391b06618e00360b66129d5dc905e411591f002/fix.patch
Related-cycle checks:
https://gist.githubusercontent.com/shaos26/d4b02e7959f89c86725e379c1abb6a96/raw/dab890b4c94021f8c6a7ea3321801d040720dd5e/duplicate-analysis.md

The Gist includes patched acyclic, offset-zero, and lock controls.  To
reproduce, run:

    work=$(mktemp -d /tmp/exfat-seek.XXXXXX)
    cd "$work"
    gist_id=d4b02e7959f89c86725e379c1abb6a96
    gist_revision=289ecee4fb5d9acfccb1e705fa517d1c78744f5c
    gist_base=https://gist.githubusercontent.com/shaos26
    gist=$gist_base/$gist_id/raw/$gist_revision
    for file in kernel-config.txt poc.c init.c make_image.py \
        build_initramfs.sh run_qemu.sh fix.patch; do
        curl -fL "$gist/$file" -o "$file"
    done
    git clone \
        https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
    cd linux
    git checkout 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
    mkdir build
    cp ../kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage
    cd ..
    sh ./build_initramfs.sh "$PWD/repro"
    sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
        repro/initramfs.cpio.gz cycle cycle.log
    sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
        repro/initramfs.cpio.gz acyclic acyclic.log

To verify the patch, run `git apply --check ../fix.patch` and
`git apply ../fix.patch` from the Linux source directory, rebuild, then
rerun with `cycle`, `offset0`, and `lock-cycle`.  The run scripts capture
the QEMU console in the specified log file.

Return before walking the FAT when the requested position exceeds the
maximum dentry count:

Fixes: 8534eb11ac05 ("exfat: fix reading a directory whose FAT chain is longer than its size")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/exfat/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13bebda..bdbbcd1465fb5 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -90,6 +90,10 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
 	max_dentries = (unsigned int)min_t(u64, MAX_EXFAT_DENTRIES,
 			exfat_cluster_to_dentries(sbi, sbi->num_clusters));
 
+	/* Don't walk the FAT beyond the maximum dentry count. */
+	if (dentry >= max_dentries)
+		goto out;
+
 	clu_offset = exfat_dentries_to_cluster(sbi, dentry);
 	exfat_chain_dup(&clu, &dir);
-- 
2.34.1

Thanks,
Shawn

