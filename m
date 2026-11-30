Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796023258;
	b=p+yVn7Ohk4jZ+3Rk7pMBb/Z3C+xB5ksOqWaZBl467/h5fzmBJWeMQnEhNV6JNosrncAB
	 EQseSp8oloFvGYIGdYEyhtG+PdOXbuuUAp32W9WMLZOXJNGv8U9hnWyC1NkBfKFgZkher
	 diAmpuxzrPcqgjnlKmt4ZzviHGbftxacMUqAwxKos1VrUQFoAxB2SHnybRWoBuYcLv/w/
	 uwwPZwIXZbxwq6v2Re3whhxdn8xDxmw9vulvshJwd9MVXyo1fDAxmc27xoi9/JmdcUtI7
	 eXVRhhtjEXuBTnvlR1wflFSd7jmcS+ps1/zZPj4qrATzP0wb9XLUc+LXriiiiXGnthg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
	b=Phfq0tuEBPCU3CBfy1KqPSCMQPtu3Jf3QUs6guYsILqAw6Knw7wBWILA2IaesjdU88D+
	 Xi38yj6B4Vu3h7cxLV9RsEUDd0WyGP4lnJq9o5pSpVJ5/U4Idd2pQQAaQ8/RY0/xAOEmI
	 yf2n4K7LiSffafC1ougBgdBNY4dFxUakHfEiuTntjU7S9jW+I2uo96fdhCKPMPduh43tS
	 p+qbR6Lq067xJjgYNnWqYuvjQx9WSVseOjzP2E18D+w7ulvDMn4V9pmXXwhtvQ0vvVQ4n
	 WnVhIjq9p15q+73S2ig+P58aE+rEIFeb20pg2ibh3mfLwD8KH7ufYosIh5N4V7Sa4Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqCLb617;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77362606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77362606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqCLb617
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-843b6f8e2c7so9399424a34.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 23:20:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796023256; cv=none;
        d=google.com; s=arc-20260327;
        b=MEjbUEslWSL3+B00jxaqMQ9nuwc/7+aoUAdguOURvq7ApLEh0pnmy5J3no3j0/q2LL
         Udiy0WKPabcOFjsb4ClIXXTLPeIbQKxjSxp9kiVOiROMrbU1yTJyy0VXvXubXcgnsORD
         nYrVuYbk4ygHD1guLTMxhW+Xi5Y4m12JXB3eayn7/hl6v2UWah1iAlxeQyJqpRdtZPeU
         dZ8PIKSrtUgMGxCEu6zN5f18voI2zUrH7vVXQZsNmy5sOH2NZChpt2KiWDnVX8h+Ma/4
         IYHgVxPPrMmJnYNJphgkG84KcvdJ4qW4nc1zrOu/N1zc51ErYwA0cqdBZ8pm+MPyjTjq
         gHRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        fh=1X5DY/cmrSJ6EK0Iwup8njosiEZUVPocS6YilevQbig=;
        b=FiNRB5Fetk5rI/LVa2++UgNeCUYADLEYdDYocHa4vAm5Ue55ae0iG/BQRDLN4bvjUs
         WlpD8lcKQmogD/26Vb69z4Fr8LM2P+fOk0dOI/2UlDtoITCcm/Ah3phZMo654Tg3+f7B
         aPRa58SzcAngfnqs2xerLjHxUOJMrefVc0NoMHLLqgdQ8/XxLxPDuMN4EmvM0lQB2GZf
         7VYW0dxymG0smlPV0y+r4OGyPrx8gfY/p0Xb009BgNDIbqnPWqq+xNNFiAPII5BXQALd
         wmt8t2dyfosLIqb4XTVOQ9zeM0xz3NfoDg9HeBIuzKODLf03xYcMFhAP10wEJWYj49pZ
         BVDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023256; x=1796628056; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        b=kqCLb617nbcUgJtWwLY3pU8tXtufQHPcz2yli34FpyFIxjgTLqYYcT7/iPj6SBnYKC
         382/4qhcsJCZ9fA/5C58l5xG85CVEkluhXBARd2YBxxLjGaVo8vSBBqKrPpRrKYr32uY
         37w0jp40WLJ/St9S4KLEcZ0WZjio8YZZeQ901LZwxTzbZga2V6i+UTMRo2yYSPJ7DPi8
         HgEKdsSwzu6Oos+X8f4hjg88N55DOdYebLUw7Tv/+P5/JQ5tC0RTe578U34LSI05CnrU
         1FQjU9nlhL2FvRIJCY69S+/NENvz9FN0wb3lgeYd6qLTcMJedSN/MvXq+8NsZOxwTT1C
         CZfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023256; x=1796628056;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        b=OygRuuk8X4Ec1Qulhslc1iUDpUse86lM1Dik4n82VSLxLDP3Y01Zzz15zo5I2Di8xO
         0FpulNDmZjCuB7UVaVNPJYqCXhFsxIGQtaZAOrxFY3/OfnHmg4CfRuGHuT3NE99exZ86
         8me5yZQiRad+JqRpYtdwo7VQqcrl0z3hmhcyXQ/Z7cSKzGsiOrZO+zwiemfVZhrWAzQk
         kUUhzsLTWx504IZskk529vshVRT0Xv5JRN5FJvkOEoF+T+Hywj0QG7pG2qmMRJcDi6xI
         5t/4LTeSH73eY4GUM6MZkHlr7kzPypaRTVoiT4sWjhIWQR38SPJTHcK7U7I1/TlSdtLr
         fs8A==
X-Forwarded-Encrypted: i=1; AL+hErEn8mgfY1w0BCAmhp4gVkGzqG5YwaHrcifvVQoPTIYR9++U8IPLgqS9CIwYLeChfHAk+FCS/xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wQflHU6Mwn3/+GZlEZLOlZjQo6uNe/0SVH1v2XBC5x6j56z0w
	Y5Nq91V5JDABrA4tS37UOZMetpjIXXmxzIKFT7fILH02G2omGppw2kKgtG6XD4FJ3yc3g4db0wT
	CdV31kVU9l54WIYEk+NnkYsNr6aITahv3Li8u
X-Gm-Gg: AZFdTZcpJzifPXU8YmO5XGFwrzrrjPDcQer890GMqfsE1ZZkdcLAK9+0YxTN92s1gVy
	n0iMRp6mDl7lJubEHGMfo9dIlhOa/+yPP405y2XpB7+FdAfhmhfJAi+OFZ2uvZaIz6Rr5xpY94F
	SKylXJry6um8QRV6WCW+gEjGdcWkrUUs4W9rep2f5bC+MqBmA3JxuSkXqfR5vRZe/qcu8+p1JjM
	2TKhKMlY1s1mb4JXVAjSgyeSdvIzaUk5Gcv/UyeYhUX0V/urTeivZOXO6AUgP4xDMXdT5tY0gv8
	d56rnIOsuNl2My2g5/Cuu+VzpG0frI5AA4Y5AfPNOtbR2vW589oPTC6vxbaTsVwBq9H0wjKcq5x
	zk0lYclazNE++OZBR/H1++++bx/dhSCG8qIIDj2J8mNqtg8xdFQb5HaZJgioVjN2epn4=
X-Received: by 2002:a05:6830:44a2:b0:862:bda5:b88b with SMTP id
 46e09a7af769-86315a0c16cmr34519292a34.21.1796023256413; Sun, 29 Nov 2026
 23:20:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:20:23 +0800
X-Gm-Features: Aa3M54qvSUYRiIWgU4idayeZFUyjn9bqlJSSa9Whf-cGkbkuz-M-jBe8GlA34W4
Message-ID: <CA+_=DuStXtMT6dpV+qT8__WMKhHC0UgMhPvAbUB8SmXtXT9SDg@mail.gmail.com>
Subject: [PATCH] 9p: reject zero-count RWRITE replies
To: Eric Van Hensbergen <ericvh@kernel.org>, Latchesar Ionkov <lucho@ionkov.net>, 
	Dominique Martinet <asmadeus@codewreck.org>, Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: v9fs@lists.linux.dev, netfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

p9_client_write() loops until the input iterator is drained.  It
rejects a reply count larger than the request, but accepts a zero count
for a non-empty TWRITE.  With written == 0 the revert is a no-op,
total and offset do not change, and the loop sends the same TWRITE
again.  A 9p server that keeps returning RWRITE.count = 0 therefore
keeps the caller in the kernel without making progress.

The same zero-count reply is also accepted by
p9_client_write_subreq().  There it reaches
netfs_write_subrequest_terminated() as a successful zero-byte
transfer, which can make netfs reissue the write instead of failing
it.

The trigger is a userland 9p2000.L server plus a mount and a single
write(2).  It is transport independent: the loop is in the generic
client, so trans=fd, trans=tcp, trans=unix and virtio-9p all reach it.
This is a client-side denial of service.  No memory corruption or
privilege escalation is demonstrated.  While the server keeps
returning zero, the write syscall does not return and the task stays
runnable; signal delivery is delayed by the p9_client_rpc() signal
window, but the task is not claimed to be unconditionally unkillable.

Reject a zero count with -EIO in both RWRITE consumers.  -EIO matches
the existing oversize-reply handling, and the iterator is reverted by
the same amount used on the existing error path.  The subreq helper
also gets the matching check, plus a corrected format specifier and
debug argument.  The existing oversize guard is from 0f1db7dee200, but
that change did not add a zero-progress check to the write loop.

HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/poc.c
Init harness:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/init.c
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/fixed-console-output.txt

To reproduce, build the test kernel from the commit above with the
attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the PoC and the init harness, then create an initramfs:

    gcc -static -O2 -Wall -Wextra -Werror -o verify9p poc.c
    gcc -static -O2 -Wall -Wextra -o init init.c
    mkdir -p rootfs/bin rootfs/dev rootfs/proc rootfs/sys rootfs/tmp \
        rootfs/mnt/a rootfs/mnt/b rootfs/mnt/c rootfs/mnt/d
    cp verify9p init rootfs/
    chmod 0755 rootfs/init rootfs/verify9p
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs.cpio.gz

Boot the guest:

    qemu-system-x86_64 -machine q35 -cpu max -smp 2 -m 2048 \
        -kernel build/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0 loglevel=7 rdinit=/init panic=1 oops=panic' \
        -nographic -no-reboot -monitor none -display none

The init harness runs zero-kill, zero-fix, exact-count control and
oversize control.  The attached config enables CONFIG_NET_9P,
CONFIG_NET_9P_FD and CONFIG_9P_FS.

On the unmodified kernel the zero-kill run established 36 identical
TWRITEs and kept issuing them after SIGKILL: the log shows
SIGKILL_PENDING with the writer still alive and twrites growing from 38
to 4562.  The exact-count control completed with one TWRITE and a
4096-byte write; the oversize control returned EIO after one TWRITE.

With this patch the zero-count scenarios return EIO immediately
("bogus RWRITE count 0 for non-empty TWRITE"), while the exact-count
and oversize controls keep their previous results.

Fixes: 070b3656cf22 ("9p: switch p9_client_write() to passing it
struct iov_iter *")
Fixes: 5fb70e7275a6 ("netfs, 9p: Implement helpers for new write code")
Cc: stable@vger.kernel.org
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; zero-kill and zero-fix returned EIO, and the
exact-count and oversize controls passed.

diff --git a/net/9p/client.c b/net/9p/client.c
index e63e8c2a8..dd90490f8 100644
--- a/net/9p/client.c
+++ b/net/9p/client.c
@@ -1551,6 +1551,13 @@ p9_client_write(struct p9_fid *fid, u64 offset,
struct iov_iter *from, int *err)
  p9_req_put(clnt, req);
  break;
  }
+ if (!written) {
+ pr_err("bogus RWRITE count 0 for non-empty TWRITE\n");
+ *err = -EIO;
+ iov_iter_revert(from, count - iov_iter_count(from));
+ p9_req_put(clnt, req);
+ break;
+ }

  p9_debug(P9_DEBUG_9P, "<<< RWRITE count %u\n", written);

@@ -1600,11 +1607,14 @@ p9_client_write_subreq(struct
netfs_io_subrequest *subreq)
  }

  if (written > len) {
- pr_err("bogus RWRITE count (%d > %u)\n", written, len);
+ pr_err("bogus RWRITE count (%d > %d)\n", written, len);
+ written = -EIO;
+ } else if (len > 0 && written <= 0) {
+ pr_err("bogus RWRITE count %d for non-empty TWRITE\n", written);
  written = -EIO;
  }

- p9_debug(P9_DEBUG_9P, "<<< RWRITE count %d\n", len);
+ p9_debug(P9_DEBUG_9P, "<<< RWRITE count %d\n", written);

  p9_req_put(clnt, req);
  netfs_write_subrequest_terminated(subreq, written);

Thanks,

Forest Huang
