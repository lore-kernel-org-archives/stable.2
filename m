Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477312;
	b=1FpZ6i6IAMdIVsevNFIXfJW/DHZkGrQW2HlZ1vx7yIb2bD9+E9KV1shgUWQVtDud5UTV
	 qHrjNI9u6iYqYKogp6NFCct7O4ob9ScFLFuZoiRwN3gcrOoEsfs/y5UUNcllDRiABz0Oa
	 eHVrsOjGQvHsyo+/KmuQwTSB4s6zW5qNm8r8u1Y60Lrg93m/mIcKDyPoWAlfUOhfSgotq
	 h80sm0VpryER8Yh0SivKPgGhuOIijZQ7xBlEwAr2OvGzDihGvrPs/Bs+UtXaVIit6oTxA
	 Xyvnu9u7QGeAmobinxX1+nvfn/3ZYpJZgCc2Lsq2cH2v+jlhx1zcVInyGgMN66/7gGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:Received:Received:Received:Received:
	 Received:From:X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
	b=aRZGnHlFUsrPlBZ3S769EyxYy5FgDmuyriLpzSGit/lGONTZu5JjJV7EHNXLfe+Ajwma
	 oj9uG2A0n1iCDl04uf4XPqEWP4sDO7ZkE+HGGRNodWq3zlOcBg5hVkXASklEaIsnGGOrF
	 Q8NMsiXLbUQDO90PNJZqA3+tH1rtGVmH2uwfEAODZr1BFbl+51IQ/QejJ5jlP2J0+XsjG
	 2G4XQITn2BXDXJD2nNLo6oXYZ6c+4vlezVbnYlsjCHNiM4KQtWs4/32Ysz5jP1G4Dm86/
	 LzQcMDvVb7XnLtp05xoqQfAmgJmMCRmbNheUgpJl9vWAjGdL7bfK013DMQXhtRFwdAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmAyFLFD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A01A606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A01A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmAyFLFD
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95275a6db79so563284985a.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:01:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477310; cv=none;
        d=google.com; s=arc-20260327;
        b=sgvrB3iPwTI6FzsGsBSbYLP1S8yzRHxoXbCrbl1gLXsL9w9owZ1QVRjy5Y0qfDCQuU
         hc8lJ0O3oaiQ0arElhuPM4oKD1acT7PTl+2nyuQHfJ2xgucoafjLwJ6ZF6DUmgfTHmT9
         fB1HQhhqKwo54s0UfDUqtS1zuMz/rErpSsVZlPLJiDo8NYJDaKpOJkRc99NxnoMk9Edz
         A88lApcSaxTUbFm/YVpb/+NQ2z7CH78QkzDwbKCIcbO8ilME9r4mqdhYe9Pvv+mULoph
         SepdAqDfzc3KdOAu2optapr8dZryvWrWIcisI4akKAdWTA12LEwBMTytCsSgUHD6mUTR
         uLeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        fh=wpOCF01j22+ARsKo8Es1b9PwioyL5Eb9V3U1bDZrn3g=;
        b=n+/9xwaS3gRvC0bJUWPmtnaVsKePpkpv91z3WgiE3dilOaeRrPGnwt3z2Son+n7DnG
         udmSU3uwC+DDSK/auwrbihQjJIHDrTvY1BnZZEMeUKrCXg18PZfIMaI/UDMwW4F7315R
         gVgi6zLkXVsB7F7EERAEFC60vpR9cW4EVL1UKPBUrwZfcsXljgxX53yz9omW+z6joxla
         UgDf0OVuxkqD38dF7eGC8IYJ41N9m8yF+S4ZgJBa2eJjVKPZCbDTOHgIAMozB7tZtBPa
         yGouzl3RwCleKFwyw6ivAaCmtFc9dwWglxPSKO+NGyAcdlOx4fXoVImVfPAeCEp1C0w5
         s7dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477310; x=1799082110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        b=QmAyFLFDmn8F1PyQ4vZB38ibzr99FxiZBEusKtyyc6Yig0uxAR6gDZLQBvt4fBKm6A
         NVadxl6JIrj9e2fDkZRgv6jbBMO9hBejO+OwtVoYBjpAZ8LqzA/Ede96HO0dKwvHEEbX
         QBRnU+RM2LPIdwtQ/odD1uJRfobasT+jOcU3dolqBq5GC+Gc9ZZ/FqYbN++jv/8BbFkD
         5iRvMHwhY0pFTKgZhXzm++IS4g2I2rtjeyi+jCeMGgZjsnQok0XyOpahnQ/Wr7rX9eOQ
         JKYYgYOQlNjZmxlepZHLpoMVrF/KqYNsucqqsyNP2zgMqnOLfjAIkebNSOmTSfH1rTkg
         k+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477310; x=1799082110;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        b=tXkYBebpJQfyQpAITNpPhsLYMe5jEzagCA/bh1vsWb41yzQMM/EG5gDH3DT0hlDWRz
         iR+iTngaOOW9mjCc2FHCu3g08ifxZnWggyDLvhIHE2adksMGyNqRJHn1GuzZcVXgKmo6
         HDnw7dQE4L9oKRwqfQS/wBsnUJyCBpQYotUFhVk0/n31RAlsldqKkWiHARUsJovJ69eP
         IDhzTOVkqGlfyDh2jlYlTeqBcGHOXwN7NE6wUIkVwy+YbT4eRg4AST6CSmYaVJRXjFq/
         dz0Z82zUtM3zr5P89O0QSyVDmkvvTu0OH0roiSMO9HUZJhNv4mey+6Tt8GNG/2yXincA
         55ow==
X-Gm-Message-State: AB4q+uFXRQ7W5S3muUqn9GdkCPQjD9tLvdyjPGhzH0U/J06h4TcQVUHx
	ulp5haPelES75NavOkchK4R/4xipaVo7Mkk/lxjoDjojNNMrZAH+D7TTsucxi3vlSlgM2iFX2pF
	A1yrQJiUBP3JozLWubAv7jfX+9+I5X02NnzN/SC6XKg==
X-Gm-Gg: AZFdTZeXht00NCEx8+bqyZ85dq5OU9LDU8WkjxAfAO2B0qJiRsrFHnYMm1RMSBt1kra
	aEGO351WXgJZNt8wnoMagfkScE/dI9u8alaRr3y6U/9yS+U04FJmTheIVkAI/ghs+ipp7li41Ou
	tvPZTPvUfFtiwYrMs6vj/wHmFYvdf0S69NxBjzcpb/YnOpD+bKM/2e57wLZuUOdc+J6Yjiuxba/
	XsC9ZCPAf3oNcqrrJwbXg/sfdilL79igXEUVEYrYoOQ9eJ01Zx3PWD8qpYJNWLgCIAxZBGdqXkE
	htYX8oDDornwo6SELSAcCh2M7m6bcC/f30kH6Chs+bgYguN9lB1LF7soTQOedxOtkPMaSDQMN8s
	qY6vp2s4Q7xkNNdXIBXnGsADEHEKld/LkAdnmFDVOL+2lfy94gerCeo1bxe7sjjQSPU43Xepl18
	bD46M=
X-Received: by 2002:a05:620a:c43:b0:958:d361:defd with SMTP id
 af79cd13be357-958d361e5aamr2554553485a.80.1798477309335; Mon, 28 Dec 2026
 09:01:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:18 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:42:26 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:41:07 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:39:02 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:18:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:35 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:45 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:21 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:55:42 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Uq_ng7uMHkxgJqP_rkNfXpjoLeNsjeSHdKx6WtA-cTEkVg02CwVl22ERGFY2HdwBtKAOUnxDbrMyBseRuuaRZjjPnySCwi4B9rab6PT_hUhwRam0veOs_hbDnLWPUP5fgL0DUKyQh405heopaS8fD2MBSgbF-MTJeLx4s_BZDqq5mRNKwS2hTgHuTjaP9LRYhyvgxzGZjdl1pJ8KkXyMjU6YhxANCeQKJIyWStkgz94mLe51tdF5yRbI-S8W9ojRw
Date: Mon, 28 Dec 2026 12:01:47 -0500
X-Gm-Features: Aa3M54oJLE65C3-F0s9E0dgwbzE8EmZeFEgyYL5s5owkmztKDh0RdfVQ2glaQQs
Message-ID: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
Subject: [PATCH 6.1.y] net: usb: ipheth: fix carrier_work UAF on disconnect
To: stable@vger.kernel.org
Cc: doruk@0sec.ai, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Doruk Tan Ozturk <doruk@0sec.ai>

[ Upstream commit fde39b8a521780391fb4e5bda2c0aa4928947f12 ]

ipheth_sndbulk_callback() re-arms the carrier-check work on any
non-zero URB status:

	else
		schedule_delayed_work(&dev->carrier_work, 0);

Nothing ties that to the interface being up, so the work can be armed
again after ipheth_close() has already drained it, and stay armed
until the netdev whose private area embeds it is freed.

On unplug with a TX URB in flight, ipheth_disconnect() drains the work
through unregister_netdev() -> ipheth_close() ->
cancel_delayed_work_sync() and only then calls ipheth_kill_urbs().
usb_kill_urb() completes the in-flight TX URB with -ENOENT, so
ipheth_sndbulk_callback() runs after the drain and re-arms
carrier_work.

The same completion also re-arms the work if the interface is only
brought down while a TX URB is in flight, and
ipheth_carrier_check_work() then keeps re-queueing itself once a
second. unregister_netdev() does not call ipheth_close() for an
already-down interface, so nothing drains it on the later unplug
either.

In both cases free_netdev() frees the netdev while carrier_work is
still pending, and ipheth_carrier_check_work() dereferences freed
memory.

Tie the work to the interface state instead of chasing the completion:
disable it in ipheth_close() and enable it in ipheth_open(), so a
schedule_delayed_work() from the URB completion is a no-op whenever
the interface is not up. disable_delayed_work_sync() also waits for a
running instance, so it fully replaces the cancel_delayed_work_sync()
it takes the place of. The work starts out disabled in ipheth_probe()
so the enable/disable counts balance from the first open.

Reproduced under KASAN on linux-next (next-20260731) with dummy_hcd and
raw-gadget standing in for the device, driving the second path above (the
interface is already down, so unregister_netdev() does not call
ipheth_close()): 15 of 15 unpatched boots report a slab-use-after-free in
__run_timers(), freed by ipheth_disconnect() and re-armed from
ipheth_sndbulk_callback() via queue_delayed_work_on(). The
same trigger on a kernel differing only by this patch reports 0 of 15,
and the carrier check still functions across open/close cycles.

The reproducer needs an attached USB device that stops draining bulk OUT,
plus a link down and unplug, driven as root. It is not a privilege
boundary crossing and no exploit primitive was developed.

Found by 0sec (https://0sec.ai).

Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when
device not ready")
Cc: stable@vger.kernel.org
Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
[ jiawen: Apply 6.6.y commit 4a3f0b22d947 to 6.1. Its lock and
  state flag replace disable_delayed_work_sync() on this branch. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1.196 dummy_hcd/raw-gadget QEMU test reproduced
ODEBUG: free active before the fix; the warning disappeared afterwards.
The test did not observe a later use-after-free read.

 drivers/net/usb/ipheth.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ipheth.c b/drivers/net/usb/ipheth.c
index 17844c07305c..38bffe69aafe 100644
--- a/drivers/net/usb/ipheth.c
+++ b/drivers/net/usb/ipheth.c
@@ -96,6 +96,8 @@ struct ipheth_device {
 	u8 bulk_in;
 	u8 bulk_out;
 	struct delayed_work carrier_work;
+	spinlock_t carrier_lock; /* protects carrier_work_enabled */
+	bool carrier_work_enabled;
 	bool confirmed_pairing;
 };

@@ -216,6 +218,7 @@ static void ipheth_rcvbulk_callback(struct urb *urb)
 static void ipheth_sndbulk_callback(struct urb *urb)
 {
 	struct ipheth_device *dev;
+	unsigned long flags;
 	int status = urb->status;

 	dev = urb->context;
@@ -229,11 +232,14 @@ static void ipheth_sndbulk_callback(struct urb *urb)
 		dev_err(&dev->intf->dev, "%s: urb status: %d\n",
 		__func__, status);

-	if (status == 0)
+	if (status == 0) {
 		netif_wake_queue(dev->net);
-	else
-		// on URB error, trigger immediate poll
-		schedule_delayed_work(&dev->carrier_work, 0);
+	} else {
+		spin_lock_irqsave(&dev->carrier_lock, flags);
+		if (dev->carrier_work_enabled)
+			schedule_delayed_work(&dev->carrier_work, 0);
+		spin_unlock_irqrestore(&dev->carrier_lock, flags);
+	}
 }

 static int ipheth_carrier_set(struct ipheth_device *dev)
@@ -334,6 +340,7 @@ static int ipheth_open(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
 	struct usb_device *udev = dev->udev;
+	unsigned long flags;
 	int retval = 0;

 	usb_set_interface(udev, IPHETH_INTFNUM, IPHETH_ALT_INTFNUM);
@@ -346,6 +353,9 @@ static int ipheth_open(struct net_device *net)
 	if (retval)
 		return retval;

+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = true;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	schedule_delayed_work(&dev->carrier_work, IPHETH_CARRIER_CHECK_TIMEOUT);
 	return retval;
 }
@@ -353,8 +363,12 @@ static int ipheth_open(struct net_device *net)
 static int ipheth_close(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
+	unsigned long flags;

 	netif_stop_queue(net);
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = false;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	cancel_delayed_work_sync(&dev->carrier_work);
 	return 0;
 }
@@ -482,6 +496,7 @@ static int ipheth_probe(struct usb_interface *intf,
 	if (retval)
 		goto err_get_macaddr;

+	spin_lock_init(&dev->carrier_lock);
 	INIT_DELAYED_WORK(&dev->carrier_work, ipheth_carrier_check_work);

 	retval = ipheth_alloc_urbs(dev);
