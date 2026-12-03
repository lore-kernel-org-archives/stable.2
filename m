Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305198;
	b=g8N3wdD0MzRKxPass6XILeD6ps4WbzvagV6IoMuGW3K0pvQPZEUm9ltTR3K4xxVFK67/
	 hXBuAkg1IUa3vnljKdffSnEcCEDUA8uQFyZLRjqIZy5TY/xZqCNvpJ1hFyxp2aZ3Gl/U3
	 J7UqZAi7u9z0LT+KI4DeLCwTqMPidKH9VGGTTiF+lG+H/yr0CYBP1z9GydIeinr+J8YMK
	 chziMs0F4qVMZVepU4s8FkIygfvuLxQ03QxKccWQ6RyuIG4KWHaOOmzmT58OZsQD0vq43
	 eUw5w7Yk/HbGaNCkdjU5rupmEh9uKbkywdYvWkqVxgaPusEwPEgaXceILc7isTzd96A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305198;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=ZiFbSWX+jc1lhtWCmxilMkileHXDKXYp5wmxDnMEgc8=;
	b=ytUh/EfrKzd38RGvrjzqyQVQfVJP+z+p0GQk6/kQGNgEU/cZIFkWdWCkPTC67fPQy5nV
	 xG5KhDDO8bjBdlGmpV1FA5SbOjQ1wZSqymwL625uhGkeiluFGfPWGNOJEMh6QDcumil8A
	 r/tb/GrBZT/X3mhIe0R+y48Awj6Dc87W5XkE3Chikxdz7lp+4T+CdC0zDCKwTMEI3jU03
	 96k6fxaX3OCaSOIkWtPEA1GLKRtm8jyYOIqO5oK6eBFNTo1Vs6P2r5PhQSK6k6tj3lES8
	 eRwHPbGmCVwQtWrvRbQs5DWPgVVOAj87KWT0kvjCwrhRMWV3GW4qgbLk5TfqNAFr3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D67606A33C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D67606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8615cc92488so10523277a34.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:39:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305197; x=1796909997;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZiFbSWX+jc1lhtWCmxilMkileHXDKXYp5wmxDnMEgc8=;
        b=1ZqPL/KA3fogo5gh8H5/rTa7n1SCxz7YioBKV2eGAUxVsOOKgCTEV8+yDfoZXivpM6
         raaXSA81n1+kX64CGbXu86RN80EhO7P5tN07azdMV24d0UbN/pMyIqWFL4Iw1i13U52u
         PqCwZiZ58eoEAc9qxEFLkMm74Uk1nqm8yMfMvoEd82gY3xWzmAUsfSfvwW6kwRWyO09P
         hl11W6OFRsiCUNlOOCvoWDHEB7zgSnt3VBTZwqZ6ya19Eb44Y8ApFnA7eqav1gR4Qqxn
         jVN2n9pI4K2Qas0hvj8wTHU30WiD9L1QloOHT85BMeke6GNvWsagPkAUsGSoaObxg/6r
         yQrA==
X-Forwarded-Encrypted: i=1; AL+hErFR2AGHSUyPLuayyO3mCG6R2hhsPsWBfhCUVouDQ1TIfzVH3Nwd58r0xbZjioYy14R2/Wj8eX8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YSOLpTlK9Nu5EFCYhcyTGZlj8jgqlkl/+Q3Tqyi2eLd88axvM
	Xo2J1MLkKMghJUzT20Ked0nRG6ynqvo21ErgAPtaj54kLmOLAIhVXOdLUPeXnZrJxYc7W+TyvvM
	ETEHWXKCR5+nDkHy2jItc4eG9eQ892SWAmljf5sNl/y4vPR1+2hLCrpTp3FE=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:7094:10b0:71a:e389:925d with SMTP id
 006d021491bc7-71b3958da9fmr24741329eaf.74.1796305197375; Thu, 03 Dec 2026
 05:39:57 -0800 (PST)
Date: Thu, 03 Dec 2026 05:39:57 -0800
In-Reply-To: <20261127031053.3695758-1-zhanxusheng1024@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
Subject: [syzbot ci] Re: ntfs: trim the sizes after a short write
From: syzbot ci <syzbot+ci21b2d842c5457359@syzkaller.appspotmail.com>
To: ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v12] ntfs: trim the sizes after a short write
https://lore.kernel.org/all/20261127031053.3695758-1-zhanxusheng1024@gmail.com
* [PATCH v12] ntfs: trim the sizes after a short write

and found the following issue:
WARNING in iomap_iter

Full report is available here:
https://ci.syzbot.org/series/e9a896ef-5d0c-4800-ab40-719f4503c10a

***

WARNING in iomap_iter

tree:      torvalds
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux
base:      0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/a1ab6509-642b-4ccb-aaa7-76aab177bec7/config
syz repro: https://ci.syzbot.org/findings/87f90618-fd87-4cea-9211-3e100f96a1bd/syz_repro

------------[ cut here ]------------
iter->iomap.offset + iter->iomap.length <= iter->pos
WARNING: fs/iomap/iter.c:39 at iomap_iter_done fs/iomap/iter.c:39 [inline], CPU#1: syz.0.20/6344
WARNING: fs/iomap/iter.c:39 at iomap_iter+0x541/0xa80 fs/iomap/iter.c:125, CPU#1: syz.0.20/6344
Modules linked in:
CPU: 1 UID: 0 PID: 6344 Comm: syz.0.20 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:iomap_iter_done fs/iomap/iter.c:39 [inline]
RIP: 0010:iomap_iter+0x541/0xa80 fs/iomap/iter.c:125
Code: 0f 0b 90 e9 3b fb ff ff e8 2c 2c 4f ff 90 0f 0b 90 e9 30 fc ff ff e8 1e 2c 4f ff 90 0f 0b 90 e9 61 fc ff ff e8 10 2c 4f ff 90 <0f> 0b 90 e9 c9 fc ff ff e8 02 2c 4f ff 90 0f 0b 90 e9 fb fc ff ff
RSP: 0018:ffffc9000380eeb8 EFLAGS: 00010293
RAX: ffffffff827a33a0 RBX: ffffc9000380efa8 RCX: ffff888171c50000
RDX: 0000000000000000 RSI: 0000000000150000 RDI: 000000000013e000
RBP: 000000000013e000 R08: ffff88811d6f788f R09: 1ffff11023adef11
R10: dffffc0000000000 R11: ffffed1023adef12 R12: 1ffff92000701dfb
R13: 1ffff92000701df5 R14: ffffc9000380efa0 R15: 0000000000150000
FS:  00007fd630c3f6c0(0000) GS:ffff8882a77ed000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fbdec814440 CR3: 000000011f964000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 iomap_readahead+0x3e9/0xf20 fs/iomap/buffered-io.c:751
 ntfs_readahead+0x202/0x270 fs/ntfs/aops.c:251
 read_pages+0x193/0x5a0 mm/readahead.c:174
 page_cache_ra_unbounded+0x754/0x9d0 mm/readahead.c:315
 do_page_cache_ra mm/readahead.c:348 [inline]
 page_cache_ra_order+0xb47/0xee0 mm/readahead.c:558
 do_sync_mmap_readahead+0x74b/0x960 mm/filemap.c:3466
 filemap_fault+0x73d/0x12c0 mm/filemap.c:3620
 __do_fault+0x138/0x2a0 mm/memory.c:5693
 do_cow_fault mm/memory.c:6174 [inline]
 do_fault mm/memory.c:6280 [inline]
 do_pte_missing+0xfc9/0x3570 mm/memory.c:4800
 handle_pte_fault mm/memory.c:6697 [inline]
 __handle_mm_fault mm/memory.c:6849 [inline]
 handle_mm_fault+0x1807/0x2f80 mm/memory.c:7016
 faultin_page mm/gup.c:1140 [inline]
 __get_user_pages+0x102b/0x1e90 mm/gup.c:1442
 populate_vma_page_range+0x311/0x3f0 mm/gup.c:1878
 __mm_populate+0x25f/0x390 mm/gup.c:1981
 mm_populate include/linux/mm.h:4513 [inline]
 vm_mmap_pgoff+0x36e/0x520 mm/util.c:586
 ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd62fda9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fd630c3f028 EFLAGS: 00000246 ORIG_RAX: 0000000000000009
RAX: ffffffffffffffda RBX: 00007fd630035fa0 RCX: 00007fd62fda9b59
RDX: 000000000000000b RSI: 0000000000b36000 RDI: 0000200000000000
RBP: 00007fd62fe3a18b R08: 0000000000000005 R09: 0000000000000000
R10: 0000000000022852 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fd630036038 R14: 00007fd630035fa0 R15: 00007ffd16543888
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
