Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900045;
	b=tky77hKa+gFhy+QN8rtPdtVLu0tOgzmwQqHigUaB7TJ+B6am94tSmRNR0nm2ZFdZABp/
	 xDWLQ5L3gmdnAQtCBB9RbQ50YW0yEI43oRoJmBAd8h7nDJCRyaWR4h1vGvj5EFoz3Gy8v
	 +/HUBIo5B57og4S1WhXzCfDft1FWTMSeO3aY1q0Qq0iZa/G86+of6pFomYOUCAKZJkCa7
	 kniNIXmkVZGchxmmrAGXa9Mk75P9If0ALL4Et0znQqt8QkiOgJvTTCzyLYlGsmkL4RrOE
	 bMmSh7yctoUHm/ZGOChTTQFeXH+Wd+H68Gsj/CE0Ub8QvFEwgF6lKMXVvsOMfOQyecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900045;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=099AbnVgnUiupuuYHN/JugbYMvU2xuLttBVA1eP3NsI=;
	b=Tc99WPjVpyqx2WMWRcx9nKG5Rmispqq3A7FRTKprvQsjTecSe4BmLBxip87khCPN0ljL
	 v4oKrxV9hgSysCLlx1U2pfXgpuGkCNumUB8RI+yMiWj3X9I6VzBpjF4nAa/kBYx95LLOD
	 zwJrfGsRhiM3z+FoN94YSqOQFxO6hyagztdrHPh3amqn9kpWYJKA0R5+6Q9IQKj2Z+Hll
	 BduPCPpjG93wwUi/yGDryLdb7i0UQFBB/5YEuNuqT55c3RDjZL5EthKRJaweGRrQMzSui
	 PpBnb1z96G0W1b0lTJPezyqpxbgC7Oup9KmtqUtyS3Otp+mvtnKHNHdIGDHWv6jgwfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQYj8f6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE96606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQYj8f6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFDE1F000CA;
	Sat,  2 Jan 2027 14:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900045;
	bh=099AbnVgnUiupuuYHN/JugbYMvU2xuLttBVA1eP3NsI=;
	h=Subject:To:Cc:From:Date;
	b=EQYj8f6pO0nPFmaP2d57Mrb9HV11EqnV9U9UH9q5W3SEaKnuAg413DX5QqXpfcXNF
	 3OQ4dwPsMEOdbKBvWPc4WjBa6Vc8ku0L8rdYvk5XfoX1Ui60PfRpnTp991SbYQtVET
	 BsIj9K9kmt6OcBshmqHMSZX6zSV+3gPK+MPlOdFk=
Subject: FAILED: patch "[PATCH] net: re-notify tx_queue_len when a qdisc resize is rolled" failed to apply to 6.1-stable tree
To: jhs@mojatatu.com,adrianox@gmail.com,pabeni@redhat.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:27:49 +0100
Message-ID: <2027010249-salvaging-freefall-dc9d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ec6e0585553e6602e834ef3987dc5c4deda7cdfd
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010249-salvaging-freefall-dc9d@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ec6e0585553e6602e834ef3987dc5c4deda7cdfd Mon Sep 17 00:00:00 2001
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 21 Dec 2026 19:47:16 -0500
Subject: [PATCH] net: re-notify tx_queue_len when a qdisc resize is rolled
 back

The issue:
netif_change_tx_queue_len() notifies NETDEV_CHANGE_TX_QUEUE_LEN with the
requested length, then calls dev_qdisc_change_tx_queue_len(). When the
per-queue resize fails, err_rollback() restores dev->tx_queue_len but
does not notify again, so listeners keep the rejected length while the
device reports the original one.

tun, macvtap and ipvtap resize their rings to the rejected value, and the
rtnetlink NEWLINK reports it too.

The Fix:
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN on the qdisc-resize rollback path after
restoring the original length, as netif_set_mtu_ext() already does for MTU
rollbacks. Unlike the MTU path, NETDEV_CHANGE_TX_QUEUE_LEN has no
pre-change veto, so a rejection can arrive after listeners have been told
the new length. If the rollback notification is rejected, emit a warning:
the rollback cannot be undone, and listening notifiers may still hold the
rejected length.

A notification rejected by a listener only restores dev->tx_queue_len and
does not notify again. No tap ring has moved at that point -- the ring
resizes are all-or-nothing -- and a second notification would repeat the
allocation under the same memory pressure that caused the rejection, and
on success wake subqueues marked with IFF_BACKPRESSURE. The rtnetlink
NEWLINK broadcast of the rejected length on that path is pre-existing and
is left as it is.

Some context:
This regression was found while analyzing the per-queue partial-resize
rollback report (Link below); that per-queue rollback is a separate
net-next fix.

Conditions to recreate the bug:
- a multi-queue device whose per-queue qdisc is pfifo_fast (netdevsim
  with four queues works) brought up, and a process subscribed to
  RTNLGRP_LINK.
- a fault-injection kernel with CONFIG_FAILSLAB, CONFIG_FAULT_INJECTION,
  CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER; arm failslab over
  pfifo_fast_change_tx_queue_len() with ignore-gfp-wait=0.
- change txqueuelen: the resize fails with -ENOMEM, the listener sees
  one NEWLINK carrying the rejected value, and the device falls back to
  the original value without a second NEWLINK.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 7effaf06c3cd ("net: rollback orig value on failure of dev_qdisc_change_tx_queue_len")
Reported-by: Adriano Cordova <adrianox@gmail.com>
Link: https://lore.kernel.org/netdev/20260928142233.1131459-1-adrianox@gmail.com/
Cc: stable@vger.kernel.org
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Link: https://patch.msgid.link/CORE-ATNO.v4.r0.20261221191004-1@mojatatu.com
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..307c78b6cd80 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10265,7 +10265,8 @@ EXPORT_SYMBOL(netif_set_mtu);
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 {
 	unsigned int orig_len = dev->tx_queue_len;
-	int res;
+	bool notified = false;
+	int err, res;
 
 	if (new_len > S16_MAX)
 		return -ERANGE;
@@ -10276,6 +10277,7 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 		res = notifier_to_errno(res);
 		if (res)
 			goto err_rollback;
+		notified = true;
 		res = dev_qdisc_change_tx_queue_len(dev);
 		if (res)
 			goto err_rollback;
@@ -10286,6 +10288,12 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	if (!notified)
+		return res;
+	err = call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
+	err = notifier_to_errno(err);
+	if (err)
+		netdev_warn(dev, "tx_queue_len rollback notification failed\n");
 	return res;
 }
 

