Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076201;
	b=gJ8cuCtScTKvinD3OPlzrrS8EZuLmp4tBNbQNIG09xBTBYy5FWdTZhy0TqCH9eoW6IUH
	 wNAhPLqdv2ca82VonoCQ/hCb/XBQS5bQQOstqGIEKtt//Nt/RpGv3Sw8APqY7IcniYzyX
	 zNO4bjUhiFApimx2vJWL6t5dZG+ojmGz7eZsw33H/l0LHwg31LlNQ6qBHBWlh95Iy/Fkd
	 cSu5pjXch5/Alb0jbSuKv4WsC13TdnkXFJ+kyxO9jtM/PLhsiCMTfMmEM/3ddQ7YsvDVV
	 nJ3g/M39Cm8bX1zc9k/WUCdx8QyDQtnDKukoRqcMMmZ1kEEtNYMaWeEwnSG2Ai3xFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IQvKeMXBrMOVEHh1BAFHV1VddIiRcUz3S/b2Bs4Nq7U=;
	b=xwI1z0UTagzVly1tpKE0+8D9JbULOFU0gmFUNZv584P1gGsZbOqH8f5k92C08MrMzZvy
	 2k8YEyfWWpHik+frWnIbuIPHBzYcQ7Fjdz54NWrElgEMKtT9eDafpLcW5LpVS8apKDkij
	 9X8BMLVcsyBrV3+b3JsIHayHoniGf3pmEtKFWQqgapr9gNAMdJ6ZsMMJ0HCJM/E/b2vzE
	 +72lqqxVhG/Ap6EvWyRqLabwaF3iKQS10ACBdlJWU5fxEpCjRHzs6agG8Uk882r8/adCs
	 HnQBSY72Wi7rzrlglkXnuQIzX6iH93Vu1TKNnH4WXKTGTrxBQH+ovHcKOvHgFHvB08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="JRAakY9/";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12EC606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12EC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=JRAakY9/
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c71feeeaso8185793eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076200; x=1796681000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQvKeMXBrMOVEHh1BAFHV1VddIiRcUz3S/b2Bs4Nq7U=;
        b=JRAakY9/qfyrtnaaKPurVwEgKNFogpCHaSLxzIJ0ZLYZroRLHpiECE8iBwRxGZT9kW
         FZBF7UOu3hjJPemkA+BWbU0+vrUT/V6VEurKxx39VrXmw32CV2WRR8z15qAsQg7j+MsM
         NlaCGkHL2hgaW74RS+Vb2lv5jksJRgNI2Z4x2h7Wg+7e4FEg91psVgM1ojUOlM74Lw8m
         A9fWYASe7lmDzeO+r2pV5RKAOmknvk6VePF/H8as2UBjVyDnX6G6w4tNCdz/fN5yuE+Q
         apmqV9gxbJHcxZXA+Gi+gjZ/LL03F6r0k3T/Dohyr2kltdM4v4RedODGo3qANkvWg0oW
         zZ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076200; x=1796681000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQvKeMXBrMOVEHh1BAFHV1VddIiRcUz3S/b2Bs4Nq7U=;
        b=KvAG9SnL/eysmdFAo8/6+oB+ld7kep8bQ0G2vU0oL5QrwIIfXeSwEaQQ6dIdcJVTUH
         /Q4+YfeI6krZpfgpMd1jZ6Jd4CPEP/bV6PulKuVIFh1C9JE4j2ZfGTI92T62ckcXE/Ah
         NyMlq7QH9LWsoZ23CpIbFepOcEJwCEjEPOb5eGYU7eDm+131qR1wMMgXhrgUEud/xdUS
         TbGs0HR/NSzAaT9TTDmCZSSrSXOMtsnFR8My4YCT0Prv4z5OyJXRZj1h3EB+Rf1be37w
         MDjD5lgmZyNBR39i4xaW+0Zgcf/cG18oPcNGSpw5vZpV9lnAVoixlMxX3SU3fw9wE94t
         vNqw==
X-Forwarded-Encrypted: i=1; AL+hErFR1iT/aL7E0lMyy/PpJT+1jXL2p8PPxgtKBBMHlTNprW5YzqJhFFmSbHmsUl3Mt81iGzzEG1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tFWE/oEnYuuMXMUZGGWzxEjs4ux0YGopEGcIYNcqgNkF+O03R
	MJLKw2XH0i0PnpLf2kTljXxITd9SXlAZRfqX2Ciyexg6U9cl6sBUPQMpzt85Kebrhw==
X-Gm-Gg: AZFdTZfSQYvpQ1JOwm8fj/D7Ez6r3ypS8CV7haDZp1BzBipKP96+j3Fhydisct43Dxb
	4AGY0EQHi7dHSM0QmSojQheXhFBb/s2R+1+wMtpQi2cJRkFm/XFM+jJRlPpVP6ofuDM6Lw8Fk7P
	cQZLC2Q6U7DyJfBfnARxsrjixsybqcfWMAyT82mFL6eOM/FW9a1JvTu5vShbp814+X1aBsSe0SZ
	5EDJ+CZ8clgI9emU94Ctn/uBdH7fHjlgkbwECkkNCmQdzemJWwrT95zBmByPRfSniEJFCc/Fe7l
	2Nk4NzQEDtUecjy8pOORbkLpcWAPq4Z2/6JNoZ5EC6RMfRqvb14BFnsA85JZp9oE8dw6YLxKpav
	8AglLsa+PZE3nE2d3DyZAqr1XjfYmoZlfI9UN2lNAi4gp/ifNdV/AYQyOvVYT95FDD7LuCRuydE
	DeIUaU5YwWwpSKreo2OVWqVewvR1liZKvoBZHRKP4dAzLieOpWhWqQZ7ADE3fNfPfLnZwDWgksr
	rtUJ1XyAsVWWyQvFTH54xqUlPHmeLQjDlx3kds2kgGPkgZerch49OwpRDxZWqSh9cCfM1T9WYhP
	KveEFrFULSi2GtnmP7rYpo7tJwZ26hAYKCiOW3KNjwTPiXbrK/eVwxE3bdzzMBxukrs4
X-Received: by 2002:a05:7301:240a:b0:386:de41:be4e with SMTP id 5a478bee46e88-386de41bf8fmr14778805eec.27.1796076199854;
        Mon, 30 Nov 2026 14:03:19 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28885641eec.27.2026.11.30.14.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:03:19 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	co+86678873d3803945@bugs.sh,
	co+9a1ebd50dd939705@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] HID: core: release the HID-BPF event buffer on hid_connect()'s no-listeners exit
Date: Mon, 30 Nov 2026 15:03:14 -0700
Message-ID: <20261130220315.659533-2-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130220315.659533-1-xmei5@asu.edu>
References: <20261130220315.659533-1-xmei5@asu.edu>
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

hid_connect() allocates hdev->bpf.device_data in hid_bpf_connect_device(),
but its "device has no listeners" exit returns -ENODEV without freeing it.
hid_hw_start() then only calls ll_driver->stop(), so hid_disconnect(), the
sole caller of hid_bpf_disconnect_device(), never runs.  The stale buffer
and its allocated_data are reused by the next successful probe, since
hid_bpf_allocate_event_data() returns early when device_data is set, and
dispatch_hid_bpf_device_event() copies a full report into it unclamped.
A HID-BPF program with ->hid_rdesc_fixup and ->hid_device_event can do
this: attaching it reprobes with a small, listener-less descriptor (64-byte
buffer leaked), detaching reprobes with the original one, and a 1024-byte
UHID_INPUT2 overflows the buffer:

  BUG: KASAN: slab-out-of-bounds in dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
  Write of size 1024 at addr ffff88800a401480 by task exploit/87
  Call Trace:
   ...
   __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
   dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
   __hid_input_report (drivers/hid/hid-core.c:2150)
   hid_safe_input_report (drivers/hid/hid-core.c:2227)
   uhid_char_write (drivers/hid/uhid.c:609 drivers/hid/uhid.c:767)
   vfs_write (fs/read_write.c:665)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  ...
   which belongs to the cache kmalloc-64 of size 64
  ...
  Oops: general protection fault, probably for non-canonical address 0x4847464544434261: ...
  RIP: 0010:__refill_objects_node (mm/slub.c:584 mm/slub.c:597 mm/slub.c:7420)
  Call Trace:
   ...
   __kmalloc_noprof (mm/slub.c:4887 mm/slub.c:5021 mm/slub.c:5530 mm/slub.c:5556)
   __hid_bpf_allocate_data (... drivers/hid/bpf/hid_bpf_dispatch.c:254)
   hid_connect (drivers/hid/hid-core.c:2309)
   hid_hw_start (drivers/hid/hid-core.c:2436 drivers/hid/hid-core.c:2427)
   hid_device_probe (drivers/hid/hid-core.c:2839 drivers/hid/hid-core.c:2878)
   ...
   device_reprobe (drivers/base/bus.c:873 drivers/base/bus.c:907)
   hid_bpf_reg (drivers/hid/bpf/hid_bpf_struct_ops.c:239)
   bpf_struct_ops_map_update_elem (kernel/bpf/bpf_struct_ops.c:925)
   ...
   __sys_bpf (kernel/bpf/syscall.c:6443)
   ...
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Release the buffer on that exit.  hid_bpf_disconnect_device() also clears
device_data, so later paths through hid_disconnect() are unaffected.

Cc: stable@vger.kernel.org
Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260908202056.698371F00A3A@smtp.kernel.org/
Reported-by: co+86678873d3803945@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/hid/hid-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 4a47deb9d833..3f93b0d48537 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2339,6 +2339,7 @@ int hid_connect(struct hid_device *hdev, unsigned int connect_mask)
 	 * to any other listener. */
 	if (!hdev->claimed && !hdev->driver->raw_event) {
 		hid_err(hdev, "device has no listeners, quitting\n");
+		hid_bpf_disconnect_device(hdev);
 		return -ENODEV;
 	}
 
-- 
2.43.0

