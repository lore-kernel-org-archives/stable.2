Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798118442;
	b=lqBQYgGsxFhUv6/aYrwk1UVHznIXOIzbCo+AnrD1RmiP4HzLgyJgSsAH2sUwe+rKmwRv
	 KhQFbRF3ZIee5ZwEiTf2FjYZWC/VJfFELYCPrbqyJVW0uHnfPBwv6Cn4MMTBuXGFnhqpM
	 dyG67atxMY8CkPJLG2+D1yh/yMjz0JWN5rrqr0VQLilyBTI73myoBE2mntVvAbaD1V0JG
	 yWhtebb3t+0Xb2E0SGts/L4gerj0W5vYAfFRLfLNx6NaVIYNqF0WeXG/L7EFUV1sOcMYM
	 iCjM7rjBAghTwwyyltsRw/KqoqVy026tQzDTLK4ZkJ6fhISP0QjjCo7Eo2sROoAw9uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kLAUSkLY3fNwXwLG3JtwDqztNCRSaXR/s4SkEzYFD3w=;
	b=v/DZzDOgGngFy/FsxZbndzI3Qz8c+hBIfGNVbYU33i9qf+G+8Ey1Jio+LtORLdOYCSL4
	 bplNuRGpCOLMIM8Amo8OidDgfS30oYLsH5mJPHXXjBSLplm1EnPsJdsKdbp7w0yUjtXRb
	 jHnYLQ5V/Yxfmm7wuxpfpYBx6qES/BO7aes/sGrbg9sdjr1AvPYXgUoZ2QRehCHGpo8At
	 i/SxGEoA0I3cTfz23raaH0ZyvT9tG74N3BkOPcKWCoYyxKPqu/1nJBefks++cAbPFO+JV
	 u50Dgk865vhjoruxfNfRSsFGzQM/KVTgnfiIGOYZmwJOWAKI/HqbrWu6l3h763TOJPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECfuo6am;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A0C606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECfuo6am
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c022939aso1775205e87.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:20:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798118441; cv=none;
        d=google.com; s=arc-20260327;
        b=HYiTd3kjISNqAdxgDUTACnoBsrOyulf3xgZYV+brxAEeDpwRflAGRbz8m4KDTQvAod
         UzZXGy3NgRuECs4JWf7K/gYZbDqYBmvFw4ZtCT1AKDXGefG2l2BkyZoH90w2LtoDbzO9
         VXNuF4uJZiTtCSqnrgxzjKIVZXXb2JybNJ2D9dGqXh2LrkYn1wQSwRD1ALgslx5ZQ+Bb
         xaTU4V6x1IEwvtoDI2s5+Deo9h8eDvccYmfza8TNAVhukYdl6jQor7zYbuJhgsAy8nkh
         VfD8g1qFNb8rsc84X7Wy5h79tCr8cz0xg7ul8RFf0Rj/R+l3fKE1BNTgHZh/DmNb9u5P
         V5Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kLAUSkLY3fNwXwLG3JtwDqztNCRSaXR/s4SkEzYFD3w=;
        fh=R/MQbxJj0ekc3Jn1/Dk2QMVyj285I7sZXA+WFHFTwMs=;
        b=KGlcfrPnRqEQlzotTyiyr5wZIGqq3mVQrEYC0nPVvL8X03gw7AhwNtOGsLNgzE8Apf
         8yp7zBFXWOnyH3V8QQbo0ltwJtZ5ekEMleDGzrk1OELeCXexlr0cycOml/u5fTf6L/cK
         nsibzIJA0RwLYjMkvGSYhaTc5guKtBPNV/PXq3VShVZlmoQBRpTnlBKr9XpgUhNYuSbg
         IpnJMMmc/QTllOK1IjzvgcV3+dqQ01URlFyoZXw94Bu6xu0RoKIZa2uTyEyUv1k/uBo2
         Z+tGCASxOUInZlQw1iYLmSJ6ObM3b6PpcHbOsIFacWw0xHrRsGUTE/PyfrqsjmkzKtQV
         qudg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118441; x=1798723241; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLAUSkLY3fNwXwLG3JtwDqztNCRSaXR/s4SkEzYFD3w=;
        b=ECfuo6am+ZvJ/hZ4dl+rECvdstA8iCzP7Euvrq+W9frdb/dymWDEFGv1yt3u7hMHuF
         CLhFAwwgD5clEGSibICQWKb9aTFgQ/DXCTue+4mg58/eiUuzDEJY1d3tkZ/1Ztx/VBkP
         VLkaHVZ+UfTP4WkiARSPD7UZjY8daoXdwC5WO4fCHkMJZc2dsXcU4xYAHWGxPClDNMaU
         n6aLMzkH0hHJ8gu/FQvEsuKtFde3zmdetVwuSvPUE3IaC8cb3PceB59YI3eFayVVwHr5
         mU3DrKO6jKKUUxijIL781u5U6nEC49Uu36c9GQ0UNhTpU+cJ9c57xGosXjLmP02/KEpL
         SyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118441; x=1798723241;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kLAUSkLY3fNwXwLG3JtwDqztNCRSaXR/s4SkEzYFD3w=;
        b=BWqNuLoieKtHVeq9uINmgcTcl5Dx2WVyeN+aIzTxa9BYiSg9vLr/rwk3Wzh0CPoBcs
         stPdpdhj4Qfz6uJ2ZGdAPgcYzxIA0XcBZ+t8h1BjCYpsYfWjHKiXXR1DLqyCbb9F0nIQ
         o7/I8NivOpSHsF5qaiobagevBWPYswViBQ68hVDjTH4xhdbBVa1UgIY6iKldu/voNYD6
         x0K+mYYDOGw/gVPp1+ZzvbjmnRc2cY1cvWixQXvZiVxRKRqQykfmO2ZM4ve0rHT0EPJ8
         aYCWkjLIORlKi+bdrXGZr6xPQf52QpO8kn+BhBSFKLy4qFYX3fneJokFFu//n/RSBYyF
         4zXA==
X-Forwarded-Encrypted: i=1; AL+hErFDLHqp10DiL3UQeWKSqFfFIBAYkuWvIhFIGjxd+CH5/nzpIAOUAN6gq/rNZsAlDpWqOkOYV/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG55OH3wShfbdJiTfuuirMt4I45sApAp7zB7n7Q+PPn+uNU7HW4
	kOShGQeo6M9qf/EWUW5jn7+063e2RfF8KTg6N9eLPLD7UcEKNP0g8GwV2kM61ypOT4XQA8+qfkM
	jYRRQWMEXQzfwJ+rFG2DlDZSViT2zmGs=
X-Gm-Gg: AZFdTZeQuS4DZF83qGnLdfXKu97DaPL2zoJthHqSsteGNdt/WMtt9dknPVLcVrUKsF2
	4OPkx6HfKCz+Wokn4MLNj4hbYokJ+QQdJ7lJuGFXU5Z0QjIr/C5UgRwMYU9OKq3IFxlBQONo7vZ
	j6/O9LIYg2G8aRpjW6PJz2PwNEHW3T+xBlvXT5Yo8Tt3SqYZC7Yla/MRYs9OfTQPqRnyjFcPbCu
	wifvmgucfsiuE5ugnGxofcotjEhwszXl4i5sTNrK3Qog+MX9rB4UOWcB2bFp7H71/32Qwegr6aR
	+yv0y7JYh0fKOBk4o860yUuvKYz4D8uCkPYJqlccGOzK0gNqhRfBCAgZwZo39lF8XrvPFYt2XsO
	dl5bRPqR37Yhdz2pTGwI9Zy1XNZd0W1Frskhw8G6cjTiY2kVcNx9AL7L/tphlrWRTOL2cfxZ6Cx
	POpI5To0H1PPYQj6tAxsb6okmswXdAc+O0ihYJy+0vVopWTf4eqvf92diiivKrQk5CjYpw7ubh6
	f/MoAqooFEDkjY8vtcWb/IS3KDp67nOpTKYGPNd5m3Tu+Vj7EFyf6f0HteWJLFFP/UG/SXPc2GO
	5A==
X-Received: by 2002:a05:6512:1307:b0:5c3:b41f:8d6b with SMTP id
 2adb3069b0e04-5c5c3851b03mr1536380e87.0.1798118440392; Thu, 24 Dec 2026
 05:20:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hadi Khan <hadikhan31415@gmail.com>
Date: Thu, 24 Dec 2026 13:20:29 +0000
X-Gm-Features: Aa3M54rJGXiWs6mFOr4kczyvfLOD-IgNJxWAWtfMcZchkgJvkNmMgF26O3jDlt0
Message-ID: <CANkcRSy3bxEJSy2VghGj4TWnBK0R0Gm__G-17RcOaPaWRtweuQ@mail.gmail.com>
Subject: amd_pmf: NPU metrics query lets SMU write to the wrong physical
 address (panic); please expedite f2101e0f5d68 for stable
To: Shyam-sundar.S-k@amd.com, ilpo.jarvinen@linux.intel.com, 
	awal.nova@gmail.com
Cc: hansg@kernel.org, lizhi.hou@amd.com, platform-driver-x86@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The bug fixed by f2101e0f5d68 ("platform/x86/amd/pmf: Fix memory leak in
NPU metrics query") is more serious than the leak it describes. It can
also make the SMU write the metrics table to an unrelated physical
address. On my laptop that overwrote two live dentries, and the kernel
later panicked in __d_lookup_rcu().

The commit is tagged for stable, but v7.3.11 and v7.4 still have the
bug. Could it be picked up soon for 7.3.y and 7.4.y? It applies cleanly
to v7.3.11 (dry run only; I have not tested a patched kernel).

System
------
HP ZBook Ultra G1a 14, BIOS X89 01.06.02
Ryzen AI MAX+ PRO 395 (family 1Ah model 70h, root complex 1022:1507)
Kernel 7.2.6 (Ubuntu mainline build), booted with iommu=pt
Taint OE: VirtualBox and AMD uProf modules were loaded
Uptime at the panic: about 6 days

Cause
-----
In 7.2.6, amd_pmf_get_smu_metrics() calls amd_pmf_set_dram_addr(dev,
true) for every NPU metrics query. That allocates a new buffer and sends
its address to the SMU in two separate commands, high half first.
metrics_mutex is held, but amd_pmf_get_smu_info(), which runs from the
Smart PC worker, sends SET_TRANSFER_TABLE without taking it. dev->lock
only covers a single command. This interleaving is therefore possible:

  NPU metrics query                    Smart PC worker
  -----------------                    ---------------
  dev->buf = new buffer
  SET_DRAM_ADDR_HIGH (new)
                                       SET_TRANSFER_TABLE
                                         SMU writes to new high:old low
  SET_DRAM_ADDR_LOW (new)

Evidence from the vmcore
------------------------
Physical addresses of the 512-byte devres allocations (the table starts
at +0x38), with the 32-bit counter found at +0x104 in each:

  old buffer      0x4_34adc200    counter 82592925
  new buffer      0x7_90539400    page not saved in the dump
  stray write     0x7_34adc200    counter 82592927
  next buffer     0x3_bea13400    counter 82592928

The stray address is the new buffer's high half with the old buffer's
low half. The devres list confirms the order: old->next and next->prev
both point to the new buffer.

The stray write landed in a page of the dentry slab cache. It has no
devres header; only the table contents were written. The 272 bytes from
0x734adc238 cover the dentries at 0x734adc240 and 0x734adc300. The other
dentries in that page look intact.

The oops registers match the second one:

  R11 = 0x04ec449f    overwritten d_seq (the counter above)
  RAX = 0x04f303e8    overwritten d_hash.next, then dereferenced

The page holding the first dentry in that hash chain was not saved, so
I could not follow the chain itself to the damaged entry.

The saved pages contain 741,539 of these tables. All are in kmalloc-512
except the stray one. User, page cache and free pages were excluded from
the dump, so it cannot rule out other stray writes there.

If the counter ticks every 2 ms, which fits the uptime, the write
happened about four days before the panic. Affected systems may
therefore crash long after the write, in unrelated code.

What the fix does and does not cover
------------------------------------
As I read it, f2101e0f5d68 also closes this hole: with one buffer, both
halves of the address stay the same.

amd_pmf_get_smu_info() in current mainline still uses dev->buf and sends
SET_TRANSFER_TABLE without metrics_mutex on these platforms. That no
longer looks able to misdirect the write, but a query and the worker can
still clear or refill the buffer while the other is copying it. Taking
metrics_mutex there, as amd_pmf_get_smu_info_v2() already does, would
close that too.

Reproducing
-----------
I have no reproducer. It needs something polling NPU sensors through
DRM_IOCTL_AMDXDNA_GET_INFO while Smart PC is active. I have not
identified which program was polling here. The machine also panicked on
8 and 12 December, but those dumps are gone, so I cannot say whether the
cause was the same.

I still have the vmcore and can extract more from it. I would rather not
post it publicly, as it contains kernel memory from my machine.

The dump analysis and this report were prepared with the help of an AI
assistant (Claude).

Oops
----
BUG: unable to handle page fault for address: 0000000004f303e4
#PF: supervisor read access in kernel mode
#PF: error_code(0x0000) - not-present page
Oops: Oops: 0000 [#1] SMP NOPTI
CPU: 3 UID: 1000 PID: 837436 Comm: python3.14 Kdump: loaded Tainted: G
          OE       7.2.6-070206-generic #202609141300 PREEMPT(lazy)
Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
Hardware name: HP HP ZBook Ultra G1a 14 inch Mobile Workstation
PC/8D01, BIOS X89 Ver. 01.06.02 08/26/2026
RIP: 0010:__d_lookup_rcu+0x57/0x130
RSP: 0018:ffffd446affafb98 EFLAGS: 00010206
RAX: 0000000004f303e8 RBX: 0000000b1752adcb RCX: 0000000000000000
RDX: ffff8e233d200000 RSI: ffffd446affafc40 RDI: ffff8e078dc186c0
RBP: ffffd446affafbb0 R08: 0000000000000000 R09: 0000000000000000
R10: ffff8e078dc186c0 R11: 0000000004ec449f R12: ffffd446affafc74
R13: ffff8e05c42a02a7 R14: ffffd446affafd70 R15: ffffd446affafc30
CR2: 0000000004f303e4 CR3: 00000007c75cd000 CR4: 0000000000f50ef0
Call Trace:
 <TASK>
 lookup_fast+0x32/0x170
 path_lookupat+0xf9/0x2b0
 filename_lookup+0xf3/0x210
 ? __check_object_size+0x86/0xf0
 vfs_statx+0x79/0x160
 __do_sys_newstat+0x61/0xc0
 __x64_sys_newstat+0x16/0x20
 x64_sys_call+0x11e8/0x2390
 do_syscall_64+0xde/0x580
 ? do_syscall_64+0x95/0x580
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
 </TASK>

Thanks,
Hadi Khan
