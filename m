Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537119;
	b=uTTMEX7/1PHWMeYC7/v1Mz+QcJGCm3NyU2F+MrLCPZ2vk683G+7oVadpqwjvOIQ1rOhj
	 JFJ49Rs1y296ssMo9yaKEQGLRzee9eIcIX4mGXseacus6m2V0ozSz5aP6TUKvZry0gCz0
	 FZZBnc1McTlylK2LkjwAVZXpDVEOg/uGbDFn/ngFc28Eowr2halDCvJFTeuFRMaEeedhz
	 1+KuWSoVCa1bPuj0kVUZyrw71yEQYOWwTeg0Kxiul+73leuPYquysVgj+j2HMfEJzJn3h
	 c2Bkbzha8cj6ID9DLrI69MNE6gd49aXEk/JKwmdJvF3YC4bLvOnbuCL+eLSTdnZ+vtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
	b=bK+pOTwFW+2ge8dYrOXJDCJr7iyyUtqtcVxYGlrEsV86v7lV7+oDbGQzFf7B20jrMPuA
	 xJ+zSrZZh8WBThoqtUFFX1Gc84Bla9Y8qQbqbnad39KGug1CP7VvlNv3iEd3yTYBgvHlr
	 uc9F/RCxD7ni+IbRdbGUXPVxcWEEAZkocvB6WVKGQXYPgXfGlZ2hIpzBbJtvyofYdMjW8
	 YkcPchraphQNhK/d2roukObEdx3qQ8DLAa/YNkyEnNz2H68h2BnED+fmqGhivUqlkPYjN
	 Gj8SMsK74pnbsv5tuMPpFM92nG8JwfXklAnD+GNPcmc/ECUWSKLfshM4DTfAWlcED0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQLfYtlU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07D1606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07D1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQLfYtlU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so729779f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797537117; x=1798141917; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
        b=NQLfYtlUDZ6VPi1i9NPCLMvj+ub8mkfqJjA1B3SY92HhD34f9iW1r2Sw1kGTI0wSv6
         +nBP0N74+ptvSLx4osc3gW/CpMOv0vHrNdXp0U9BKJUOCSZ4hn1LJ0HQu3wlXQpMKf2l
         SCB1bClr3xb5EF8H6DsLJbDaLnR7zKK6bJAgZEE5oUc8eP+K86TptZzYoKeLVg77E4FI
         wkZsl3FCawzHvt5gM47t7JhYv/YWrpz7d+KSi62h3EOrjjM7sRWLLH6cnO9pd5oDW2fv
         EZ6cb01jBp9X4Dj5I7L5M4gCPqYoNsugDH5VSvnJ01NNP/6V7r6yA4OZTHTMFUo9EaM9
         pLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537117; x=1798141917;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
        b=uliIpgTTZobrTvIxPpuccRo4doAfNsZmfWZHGfQ+FUO9ewS2yZgWSWzHx6NiAuFadG
         xJcMJx0wTVyRsfjnILZAA9ajLXyui9mljhlJneBH7Dg0FQRtJxaZAoMSMAC43ZSw/7gK
         gt4k5A6be55D1wi7OhgEujoxZulRZswrXugjdvQAvMm7u/ulzQrdy6cIxo4LZnu91I9f
         Nh24aipxpK1hghxXTWrVuNOWgyYdjM/oe6lnuFhu0ewDkQICr70KyUOLV0LEEG9UbU8K
         QTQfjmyo7LlavikbhLboqSJCLOYzxRPcyvn05YdlBcrRWOt1Tgvrhdv0+XwvCChoQnhA
         klcw==
X-Forwarded-Encrypted: i=1; AL+hErG6GsHxOHYR5muMErWnU8PMu7bZa+LGaPKI7Hi0Wk2NhEolGx8wdTYziuFd573oPF95lY/fsck=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5KA6AE79YHS4rJ9+T4OTnJD1+xV1aARQXB8ojEInj7yp/CtwN
	3q3ZWToX5B7nmvF3bN1c2pGYd7YpF5BNckXCRPCVLGnP5ObfHKoDNdWopt/wN8gaF4RPhu2D5YF
	xnddlsRt0
X-Gm-Gg: AZFdTZdps8cQBaDIviXIj48J/PN05k3QvOf7W7AZjbAY1nCUu28rBSMfGgqrBmiYA9S
	83BpAtHTAY985JsXQ6VvdaToY/R+FJ9bdB5LirW/JCFr3ZP7W3VAOK5F7Jdikr5NW4M/ematsi4
	8bkWRvOi3Dxx9zcJivoNy+Scc41AbDX9qBYmBCoJCUMdUplcHd9N9+7/oC8+4gJb4LkHWjwHYTA
	IIeAMB030tSWyvLLObKcieeyoBG7ZeXCMKtamsydIJvHoZfNqLxhO2utfKe/nowaqcuFZ6VVkOK
	CCEsyEAv6Mn9FIBuksqiaFeMTUSEzh7iChlU0QF3QqR3rbt1gf86TaFugqFAnYTm9R08kO9gcEC
	U7n4ztZnNbqCB59cMIbbuybA4l0NmAbSNTnA8QKYhDbHZ9UttRfH3zVKGQMhQExoWcwRrqEC+oS
	mYrNBUto9YGD0TXi0w/lWx6hrIFS8LE+sj77lkkOfUDlFJFjpYxH3ZScGwPvh3hFYkk8Alnx1xE
	PG/ukcfQre+moWfo/XSU0yNUa/luPaWftKXgvWP/1UHNu1rGugx87xEuqEWzQFG9QdVKW3rGggg
	qds6qA2jCB/5AOw+juiynQ2qI4CtXQYSV2356KCatcGZjSVvT25JIMDLBqxx3q4k7iBjRGvNmGT
	xKepZClmwelYhOSrshHOp87R28KryNYMxCsiACbtpvxgNOGv/e8mCgCjZ3EDXT2a6rKAxraLk2O
	8=
X-Received: by 2002:a05:6000:2502:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4ec1f1ac011mr5413452f8f.39.1797537116710;
        Thu, 17 Dec 2026 11:51:56 -0800 (PST)
Received: from [192.168.0.173] (2a02-1810-950a-eb00-a90e-161c-9ea3-63c9.ip6.access.telenet.be. [2a02:1810:950a:eb00:a90e:161c:9ea3:63c9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm14706871f8f.30.2026.12.17.11.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:51:56 -0800 (PST)
From: Daan De Meyer <daan@amutable.com>
Date: Thu, 17 Dec 2026 20:51:54 +0100
Subject: [PATCH v5] nbd: drop stale partitions on NBD_CLEAR_SOCK
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43O32rDIBQG8FcpXs+hJsa0V3uPsYtz9HRxJDGoD
 Rsl7z7tYJRRyC6/8+fHd2WJoqfETocri7T65MNcgn46MDvA/E7cu5KZEqoTveg4tnwMYeEzOp4
 yjMQXiNnn8pe4clKQIyNBASvEEunsP2/869tPThf8IJurWS8QEnGMMNuhjiZImWJdDD7lEL9ux
 VZZgX92WCUXvDOIRkPvDNILTJcMONKzDROrNVZ156l2x1PFO/ZSgzbGEroHXvPrSaHUjtcUz1j
 dkwXsjrZ/4LX3XrPjtcVTCGehqUVl8Y+3bds3LWcvMOYBAAA=
X-Change-ID: 20260806-b4-loop-nbd-stale-partitions-2d10ede71a2a
To: Jens Axboe <axboe@kernel.dk>, Christian Brauner <brauner@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nbd@other.debian.org, Christoph Hellwig <hch@infradead.org>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, Daan De Meyer <daan@amutable.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797537115; l=4347;
 i=daan@amutable.com; s=20260712; h=from:subject:message-id;
 bh=8HKW28kgHjo/72XiJMJsuhoYqBwhZt05am5SVPjj0fE=;
 b=5qfuFHG6A+URN8MjRomqhHg9h9buREMiSteEdjV6gF1QIc9qUFnJIXjGEEjXOwMO9AHU+sVdT
 OudDPT3JpHGCLraLtDYedB0wjIL71pcvrrWSZhpuaoIFy8pEte2Vi7p
X-Developer-Key: i=daan@amutable.com; a=ed25519;
 pk=I1l+WwrtmzRgofA5SQ1wTuJi18fjh91w+f5uRkFeZEA=

Commit 267ec4d7223a ("loop: fix partition scan race between udev and
loop_reread_partitions()") stopped disk_force_media_change() from
setting GD_NEED_PART_SCAN. Besides requesting a rescan, that bit was what
removed stale partitions on the next open, as bdev_disk_changed() drops
all partitions before it consults disk_has_partscan().

nbd_clear_sock_ioctl() relied on that. It zeroes the capacity through
nbd_bdev_reset(), but no longer sets GD_NEED_PART_SCAN. With a nonzero
max_part this doesn't matter, as nbd_open() sets the bit for a
disconnected device and the next open drops the partitions. With
max_part=0 nothing sets it, so the partitions of the disconnected device
are never removed, even though nbd does not set GENHD_FL_NO_PART and
partitions can therefore still be added with BLKPG.

Set GD_NEED_PART_SCAN in nbd_clear_sock_ioctl() so the partitions are
dropped on the next open. Calling bdev_disk_changed() directly is not an
option as it needs open_mutex. nbd_open() acquires config_lock under
open_mutex, and nbd_clear_sock_ioctl() runs with config_lock held.
Taking open_mutex in nbd_clear_sock_ioctl() would invert that lock order.

Fixes: 267ec4d7223a ("loop: fix partition scan race between udev and loop_reread_partitions()")
Cc: stable@vger.kernel.org
Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Tested-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Acked-by: Josef Bacik <josef@bacik.io>
Signed-off-by: Daan De Meyer <daan@amutable.com>
---
Commit c4f4c0fc551c ("loop: remove manually added partitions on detach")
fixed the same partition leak for loop detach after it was reported as loop
devices picking up partition devices from a previously built image:

  https://bugs.debian.org/1141434

A regression test has been submitted to blktests:

  https://github.com/linux-blktests/blktests/pull/260
---
Changes in v5:
- Drop the loop patch. LOOP_CHANGE_FD is removed in linux-next by
  d4fabede1da0 ("loop: remove support for swapping loop fds").
- nbd: Fix the commit message. With a nonzero max_part, nbd_open() already
  drops the stale partitions on the next open. Only max_part=0 leaks them
  (Josef Bacik).
- Link to v4: https://patch.msgid.link/20261023-b4-loop-nbd-stale-partitions-v4-0-2baf05e4b2cb@amutable.com

Changes in v4:
- nbd: Fix the lock order described in the comment and commit message.
  nbd_open() takes config_lock under open_mutex, not the other way
  around.
- No functional change, so the review and test tags from v3 were carried
  over.
- Link to v3: https://patch.msgid.link/20261022-b4-loop-nbd-stale-partitions-v3-0-7c58ecab69c8@amutable.com

Changes in v3:
- Rebase onto current mainline.
- No functional changes.
- Link to v2: https://patch.msgid.link/20260824-b4-loop-nbd-stale-partitions-v2-0-9815a577cebd@amutable.com

Changes in v2:
- Rewrap the comments added by both patches so they fit in 80 columns
  (Christoph Hellwig).
- No functional change, so the review and test tags from v1 were carried
  over.
- Link to v1: https://patch.msgid.link/20260806-b4-loop-nbd-stale-partitions-v1-0-67bb75a8d7be@amutable.com
---
 drivers/block/nbd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf008..322dbd16dc93 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1616,6 +1616,15 @@ static void nbd_clear_sock_ioctl(struct nbd_device *nbd)
 	nbd_clear_sock(nbd);
 	disk_force_media_change(nbd->disk);
 	nbd_bdev_reset(nbd);
+	/*
+	 * Drop the partitions of the disconnected device on the next open.
+	 * They can exist even with max_part zero as they may have been added
+	 * manually with BLKPG. Dropping them here would need open_mutex.
+	 * nbd_open() acquires config_lock under open_mutex, and we hold
+	 * config_lock here. Taking open_mutex here can deadlock against
+	 * nbd_open().
+	 */
+	set_bit(GD_NEED_PART_SCAN, &nbd->disk->state);
 	if (test_and_clear_bit(NBD_RT_HAS_CONFIG_REF,
 			       &nbd->config->runtime_flags))
 		nbd_config_put(nbd);

---
base-commit: 7be4bc52fd9e0e55dc9a2e0232b89427d2c4b614
change-id: 20260806-b4-loop-nbd-stale-partitions-2d10ede71a2a

Best regards,
--  
Daan De Meyer <daan@amutable.com>

