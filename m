Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527709;
	b=e9pRpMB7L4kAB8Zu6IYMT3invJqfZwD6iZ0hBmr/BMb9WiOxE4GSxImct8lECxGOM93D
	 rM1jvEqUaX3XezX+VGz7Hy492VmetI8H46qbW5JouxwcksnSQNftDOK74t1YImkNk+Ktn
	 pWE5rReKXkEcCBQaGXmtT1F248IRDFyAy/18K1MFLF4G/sELNQFrTprWfCPTFi2V4znZW
	 M9AQsDstF6O5WvwfbNu6EFua3BTmrJLHfNooNVkShfYeb3Tq6sfwriMJ5R1jmmcoyttvB
	 hrJgNVyIdzoecHHWns+tORp5+Hlh2mopV2tIHa8qAmQS8Z791D2MU3J0QOf0L+yedVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527709;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=ibcku4/MSSnlVcLmb8ECmQDnI4q2jNGW7ob0DfpSevg=;
	b=Sw7iAdTmK21sCbRTlHwVZ39UpUT4xCeaT+6JQJYLQjnvEUlR211gmEMBMFCNEQiS0wpk
	 GP+oGUNW92PJ8JgJdYrJ4TI5ePqICbBrVpctlr4QP6fGfTtnw+L5ZFIjSYmBUKUESIeU1
	 CtNdXapzPA4+h9Au5S26zSIvLzYJ2lPKu2D8P/J3ewXawKB+0b1R6P3TkDXQY4/MQ2GRa
	 f/9w3u2kIgfQH7jHsMnPHiRUMkVHyv0KSEKdMSCNPHeET3m9SdGqDARPBxwQDuMYWsE2l
	 Uo2NnOrGEe2Vu2dW13GADVButJ1dbokYokcxrRxMytWBGzqPDZzctK98ivnI3j+onlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE4F606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE4F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58c765b527bso4168376b6e.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:01:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527707; x=1799132507;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :in-reply-to:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibcku4/MSSnlVcLmb8ECmQDnI4q2jNGW7ob0DfpSevg=;
        b=wZnTTUY7gBj/1bGmz35ISd4DAP/N+dfvbQTUtgH65/iBnxYZmHZZpsP2N6x7JoBlQh
         Q6fEim/lLXRqSSbFqL17myFLxNTWfSz/BECxDzcujXBXSsxjSU2AAm18uQWfjmbaIYDC
         anoApLOr4fHHrm2vlGRb1Gr7XFFodLmxg+OQlRD+mmD/HC53wLbslXURM8xrwueiiHze
         5RrlAXILjzIllm6ciKEatKJ8V71VZlfyLFNdB4RegsyLQXShYX06Gal5rjex5YU/zeam
         QjON5Sn0yIKvn86qYXPus5tW4ZY9s/TzPpCuZsBFII9rorLNZJSEjXoLNegrkplUycuE
         qXPw==
X-Forwarded-Encrypted: i=1; AL+hErGrwhp75q4+2mXOFdgLZjl4gwFqB7bma+eqSMu31e2MwWjogH4HSrNXkrebsVnsRSMGV0vT1Ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnyS1/ZWgiRvucap7g6K0uLocMOYctRj89LbxDb94OhmUciMof
	Cq6ZYTCr14Er2caAv3g9jAwP6jRMnA0DJhSG4dDs7X8FtqSmpPGvzpH9+7r1O5w/XH+j9OofVWE
	wemM3hWxZBGUVELoB3PvO5MExKep0oQJO0jVWQuLTRqJcMyKvs7BuMA05bks=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6784:b0:593:ce6d:7e44 with SMTP id
 5614622812f47-593ce6d8d8amr4477810b6e.19.1798527707248; Mon, 28 Dec 2026
 23:01:47 -0800 (PST)
Date: Mon, 28 Dec 2026 23:01:47 -0800
In-Reply-To: <6af9824c.920b2b3a.148c65.0009.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b335adb.4c78ddbf.218105.001b.GAE@google.com>
Subject: Re: [syzbot] [net?] WARNING in devlink_free (2)
From: syzbot <syzbot+bbd81e1e2276c534dea1@syzkaller.appspotmail.com>
To: andrew@lunn.ch, davem@davemloft.net, dlinkin@nvidia.com, 
	edumazet@kernel.org, gaoxingwang1@huawei.com, horms@kernel.org, 
	huyizhen2@huawei.com, jiri@nvidia.com, jiri@resnulli.us, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev-bot@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, stable@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	vladbu@nvidia.com, willemb@google.com, xietangxin@h-partners.com, 
	xuanqiang.luo@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot has found a reproducer for the following issue on:

HEAD commit:    c6b69df66516 net/x25: keep the call when a signal interrup.=
.
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/davem/net.g=
it
console output: https://syzkaller.appspot.com/x/log.txt?x=3D10a2c87b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D3f83448d85e3891=
7
dashboard link: https://syzkaller.appspot.com/bug?extid=3Dbbd81e1e2276c534d=
ea1
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D14a2c87b580000

The issue was bisected by AI to:

commit 885226f5680e099ec54564332ea85412372b4958
Author: Dmytro Linkin <dlinkin@nvidia.com>
Date:   Wed Jun 2 12:17:26 2021 +0000

    netdevsim: Implement support for devlink rate nodes

reasoning:      https://syzkaller.appspot.com/ai_job?id=3De728e8cf-905e-448=
4-be75-dbfc181ea710

AI-generated root cause summary:
In netdevsim, switchdev eswitch mode can be enabled with zero VFs configure=
d,
allowing userspace to create devlink rate nodes via netlink. However, durin=
g
device teardown or reload in nsim_dev_reload_destroy(), the cleanup call to
nsim_esw_legacy_enable()=E2=80=94which invokes devl_rate_nodes_destroy()=E2=
=80=94is
conditionally guarded by if (nsim_dev_get_vfs(nsim_dev)). When VFs were nev=
er
configured (num_vfs =3D=3D 0), nsim_esw_legacy_enable() is bypassed, leavin=
g
devlink_rate nodes in devlink->rate_list and triggering the
WARN_ON(devlink_rates_check(devlink, NULL, NULL)) sanity check in
devlink_free().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Dbbd81e1e2=
276c534dea1

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+bbd81e1e2276c534dea1@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 885226f5680e ("netdevsim: Implement support for devlink rate nodes")

------------[ cut here ]------------
devlink_rates_check(devlink, NULL, NULL)
WARNING: net/devlink/core.c:557 at devlink_free+0x359/0x450 net/devlink/cor=
e.c:557, CPU#1: syz-executor512/6044
Modules linked in:
CPU: 1 UID: 0 PID: 6044 Comm: syz-executor512 Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
RIP: 0010:devlink_free+0x359/0x450 net/devlink/core.c:557
Code: 00 e8 5b 18 cb f6 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 =
46 18 cb f6 90 0f 0b 90 e9 02 fd ff ff e8 38 18 cb f6 90 <0f> 0b 90 e9 29 f=
d ff ff e8 2a 18 cb f6 90 0f 0b 90 e9 59 fd ff ff
RSP: 0018:ffffc9000205f8c8 EFLAGS: 00010293
RAX: ffffffff8affe248 RBX: ffff88807d1f5000 RCX: ffff88807c035e80
RDX: 0000000000000000 RSI: 00000000fffffff0 RDI: 0000000000000000
RBP: 00000000fffffff0 R08: ffffffff91ded07f R09: 1ffffffff23bda0f
R10: dffffc0000000000 R11: 0000000000000000 R12: dffffc0000000000
R13: 1ffff1100fa3ea00 R14: ffff88807d1f51f8 R15: ffff88807d1f53e0
FS:  0000555589789400(0000) GS:ffff888123273000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f6e4ad670a0 CR3: 0000000057872000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 nsim_drv_remove+0x146/0x170 drivers/net/netdevsim/dev.c:1739
 device_remove drivers/base/dd.c:618 [inline]
 __device_release_driver drivers/base/dd.c:1358 [inline]
 device_release_driver_internal+0x497/0x6b0 drivers/base/dd.c:1381
 bus_remove_device+0x444/0x560 drivers/base/bus.c:678
 device_del+0x524/0x8f0 drivers/base/core.c:3967
 device_unregister+0x21/0xf0 drivers/base/core.c:4008
 nsim_bus_dev_del drivers/net/netdevsim/bus.c:508 [inline]
 del_device_store+0x2b5/0x370 drivers/net/netdevsim/bus.c:255
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fdaabf72b37
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc =
74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 0=
0 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffef165f7b0 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 0000555589789400 RCX: 00007fdaabf72b37
RDX: 0000000000000002 RSI: 00007ffef165f800 RDI: 0000000000000004
RBP: 0000000000000003 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000004
R13: 0000000000000018 R14: 00007fdaabfac07b R15: 00007fdaabfac07f
 </TASK>
