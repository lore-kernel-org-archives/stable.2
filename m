Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278389;
	b=iFLymIdZ1F7fj8q9K9ZV2zQqcz8MoCPf6BR1/jfgId8XjO2xJvo0A7JlgA40pN47pHm8
	 HtfDNCDfQgQwDBfHSAI4lGM8JAa5ap/LzU9aeKIKh1grJLbu5gwuQN2xmmCAjK/JBjI9l
	 g0ZwiZOaBHQtz+KxfIxzNza51Cl8qAdovCQf8TDIhD5wj9qF3DSHOKO/th2LKlUIBo0iu
	 Ura3rBAbRdE8v/K2S61+jjm5oHCvnVMFbH9FqY+C83Pu8AenHYA/YxEWagEfkIo34+5DC
	 QaolIxqx6drobE6qmq4ysIEcCYlatPiCMCXRMeikSXSLSCg6nPKGGAiRo/adepNZnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gDJf1oW8egxByI9Fu3P2b64OpG52ymIdMqH8X5R850o=;
	b=aWzv6YhN69twvfkA3xPmYAfz1+8peyKrMI7Qws9VDMSg1tpWqbgyL2zNk8t/DPQmnSVb
	 9goIatplhJ1LdFLaeDcf0/bwtYrjJHQrhxw8eSTvgWMkO3bUt+offdxYJEp2h5Ejgus8n
	 BEIYesBT2r5A1g206bIJpEJVWvjwj2KILvaeuk0H7vQXZRmmgNEOsZS9cLoD/RVT42sG7
	 e8UZ5xev6A554zBw2JrhoRczlBIOycX59I1daDr4ZQheTl3+OSZUwpUH8G9tzJYmZNfln
	 eCGfn6Rz3TPmzUuafpPjtlvFrqwvQJ6tCM3NF+EplssO+JhH+gEO/wH2Q1xHIF9FbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wCse+s/e";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D650606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D650606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCse+s/e
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso7891eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796278388; x=1796883188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDJf1oW8egxByI9Fu3P2b64OpG52ymIdMqH8X5R850o=;
        b=wCse+s/emPDO0Ad90hXSw0gA0zujaxWf7W9M3aiS14lmSBHT/4TSiALnWgCEYLeoyD
         9t4SIMOblDZJC11qIDMYeWYFcDhg5hCw/nBCEJLkxxv5eFZGR9Sz4t0tdjPKf49XbHYx
         tNVzhsidwKsa8J7t8hGULY7ZdBgOMDuQvANKgmNvhJwAIuhh1ofHn2FpFj0+Deg1asA0
         sr2yTIGKRqdodhDLOPl1MrgGxnkcsWNL5JoTjwV2o+jlf5OBDXF2jFitLdfaX7qF+fUc
         jyIob1nRhrd6QC8mfnMXKMULJpAyGj7GIKeiP8+aiT18r/fDgSm/zD/8i1yG87D2d0y+
         d7iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278388; x=1796883188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gDJf1oW8egxByI9Fu3P2b64OpG52ymIdMqH8X5R850o=;
        b=XYKX3PCydOOozm1rQIFwwBt5VlB1UABXdBXbRUCcOYkxG/8/6ndvXf62ExtydXV26z
         JI9HtwuA+crqaLAXwegUU9SxiTh/RKj9eEsYkfxYNTZU3SjyzmaijErNHHesASASExyQ
         iPbX7d/RfQqp/atcbJkxMIKDq9UgDR+iu0EnYy8o+1/RrjkG5+LE4vdDIBkiF9CNS9Fo
         BxQBuD6+IYhECMcX4Wvy/umkIBSfQrX2zkQFenNzH2oIeayOUKahOky04Bos81StMdw/
         3RZIdWRy97QymTU4YWdD+mSbD64lTOsd3Ca2MS56tWeUDz9tkTpC16klT5k18NKkjUDF
         SKPw==
X-Forwarded-Encrypted: i=1; AL+hErHrNA1WbmfD+3SbJWiujvumqpPFdRu9iwDTfLg4xQ2NFacz7diztKNtpPb0jGZ3A/2nmfdOyVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9c7XYKuG5hB7YVq5htgEFjTRetHUQfuPxBAnYK98a3VFZIzfTV
	oby0vLWQ3odzon/GFUNl1Wf5pNY7s/vVFBQx2z1jFEZQeX1MeXTdvBat
X-Gm-Gg: AZFdTZfBGOJDKTm7PhFuueUxqtBFha2n4pbyOFlTSlIRLsJ+U+DR7dJv06GXHzsduTE
	XUI+cW0sllRW+vjU8EHHelZ4kbxHHIo2CW4mFveCVuskxNIE3douHYeKT/XsJ+enoimn33Qv/UC
	Hm45nYczEf4CbDPLrdsCEAtLATWCSg3FtHxPBrQyLoBEjSep2MKz0p4DPGakhO99Yqvw2H7BOz4
	BNgSx7o/aQF8+NkU3PoyFW5WF0HD5xkyj7bQgYIQomdvViobSwokzp8UwQpnAYYlChmrYIpGD9n
	hUal/WmfoTz2pF3USOp+J9Z+DYQzSlMcIn/AReoRzj8j7CheQfOITbTKFtQZTiGim8a09GHWKaw
	ZGJbbqn/LNs7sGjDXKlCA8JXLfB8NKEULhu6+Nq/8W12CoXUZ+dWfWjaKDl7fsp+LY8cfX48mGU
	TJTlAcWsJHToLCzGkg+R6ifPG+hT3X1pu3PkGwihT42I0I092k0ihQSAXxYDqxgDp/LQ4T4LAqt
	44pfAzMb4rwDTywxIbwzXH6CidIZI8hgpNDyqwfP5ifcvvSiOFMwES9X6Xe9VouPXlAI6kb+zfU
	WXTVmHc2RoROOOktICZz35GgLooCRByrVseWa0nVoO71
X-Received: by 2002:a05:7300:d508:b0:387:3f07:4869 with SMTP id 5a478bee46e88-3873f075a3dmr2803768eec.37.1796278388119;
        Wed, 02 Dec 2026 22:13:08 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm12074437eec.24.2026.12.02.22.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:13:07 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	willemb@google.com,
	jeroendb@google.com,
	pkaligineedi@google.com,
	nktgrg@google.com,
	jordanrhee@google.com,
	przemyslaw.kitszel@intel.com,
	debarghyak@google.com,
	treapking@google.com,
	Amaan Cheval <amaan.cheval@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 2/2] gve: do not pass extack to the XDP check on XSK pool setup
Date: Thu,  3 Dec 2026 11:42:15 +0530
Message-ID: <20261203061215.487858-3-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203061215.487858-1-amaan.cheval@gmail.com>
References: <20261203061215.487858-1-amaan.cheval@gmail.com>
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

struct netdev_bpf only carries an extack for XDP_SETUP_PROG. For
XDP_SETUP_XSK_POOL, xp_assign_dev() fills in command, xsk.pool and
xsk.queue_id of an on-stack struct and nothing else, so xdp->extack is
whatever was on the stack.

Since commit 091a3b6ff2b9 ("gve: Use extack to log xdp config
verification errors") gve passes that pointer to
gve_verify_xdp_configuration(), which stores an error message through
it whenever the configuration is refused, for example when a zero-copy
socket is bound while the RX and TX queue counts do not allow XDP. With
CONFIG_INIT_STACK_ALL_ZERO the pointer is NULL and the message is
skipped; otherwise the driver writes to wherever the uninitialized
pointer points.

xp_disable_drv_zc() passes the same kind of struct when a pool is
disabled. gve ran the check on that path too until the commit "gve: do
not verify the XDP configuration on program or pool removal" removed
it, so a refused disable could also write through the pointer.

Pass NULL. The queue count refusal is still logged through
netdev_warn(); the other refusals are silent on this path.

Zeroing the struct in xp_assign_dev() and xp_disable_drv_zc() would
also fix this, and would cover idpf_xsk_pool_setup(), which reads
extack from it too. This patch fixes gve on its own so that the fix
does not depend on a change to the XSK core.

This was discovered by an AI code review agent reading gve_xdp() while
preparing "gve: do not verify the XDP configuration on program or pool
removal". It was reproduced, with that fix applied, on gVNIC in GQI-QPL
mode (GCE n2-standard-4) on net at commit ef3e21c61baa ("net/tcp-ao: fix
reset key lookup for IPv4 segments on IPv6 listeners"), built with
CONFIG_INIT_STACK_ALL_PATTERN, by binding a zero-copy AF_XDP socket at
the default queue counts and MTU 1460 with repro/xsk/xsk_trigger.c from
the Link below:

  # ./xsk_trigger eth0 0

  Oops: general protection fault, probably for non-canonical address 0xfefefefefefefefe: 0000 [#1] SMP NOPTI
  RIP: 0010:gve_verify_xdp_configuration.cold+0x1d/0x2e [gve]
  Call Trace:
   gve_xdp+0x47/0x4d0 [gve]
   xp_assign_dev+0x2c8/0x350
   xsk_bind+0x1ba/0x4e0

With this patch the same bind is refused with -EINVAL and no fault.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 091a3b6ff2b9 ("gve: Use extack to log xdp config verification errors")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 5156259232b2..26b66a2c64b3 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1868,7 +1868,8 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 		if (!xdp->xsk.pool)
 			return gve_xsk_pool_disable(dev, xdp->xsk.queue_id);
 
-		err = gve_verify_xdp_configuration(dev, xdp->extack);
+		/* xdp->extack is only valid for XDP_SETUP_PROG */
+		err = gve_verify_xdp_configuration(dev, NULL);
 		if (err)
 			return err;
 		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
-- 
2.47.3

