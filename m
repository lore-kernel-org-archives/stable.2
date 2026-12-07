Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610097;
	b=PmL6HOhM4taktpfP43iJ65mPYGRe2Od9Q3jCX3i8Q2RyGaxHvD1Sd8QTrjK/JDZX2KhJ
	 HVUChqFpJcIfTKbMhR1NglQFaBU0iv5xf2zAWovVHGtCZzYGoLdaNAU3vhG2n92zHLD6a
	 zyhHPb/Q3Jntu5L2EQqUDNI7HtkAPE+pZgXzgz3fPUtSSYc5RZ2i0eode8k//TRfmwZkr
	 uWToZ/joYke0bncp95hImVjbn/tQ0f15ovYBqpABSPe3Tg8ETwOhhdT0YoBSCFx63vJ3V
	 hgv0H5SanApjojcq1OrydLIgOSe3eIXuwy35PT9IsPqjJdsXrmy1icKjuSbAFLxfylg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WuQ4KK+2ujT1LkpKe+3cgJbNn4fMIFSlOCduqZ2VmII=;
	b=3X/gNoD4HfUi9rvtXf2pkmNKy2tMA56Z3crNlkA4xZtOzPpCWV+DEVAmS6QLuPWlaNPv
	 tMuqInQLx6cc85WsLj+o72yV1ehTuxQDuurAbG09BlZ9r+NWeX/zEvN12nsql2NRjUbcZ
	 j1OcmPTrdMKbVSimBQ85ur9n1qSnIqRvEwgRQXWFryr5CmM/LP2WIcbxXPRM99UYPRbeu
	 jyaOpjGm1jpgsiPDzd7AqPDTc683LtttUc8LE+n48b8cbZv2LLqP2XRES3GcoixA09Yis
	 z45PatsdzcQEmvLXY6G/8ndb66zSPVLcVuARaK7giUca/GyUAsxWUPtgB63O+ZAuKLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cDK4Nd/M";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD691606A333;
	Mon,  7 Dec 2026 02:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDK4Nd/M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610097;
	b=QPvUbBW2fdtDF/IsOWHpk70ZKUCWTSr3Kw64pYBSIK1zWQ6DFqL6mhF84Fsv4EKsGK8v
	 wBwNFfGNZnUor0z9dfiCpJmH5+sTrfpjIWaMXh0qfC/lZC7GeV1wbONS6K20uoiyQC2gS
	 wEaHEay5W1z3Swnsa954iu9s9GaIZICgUhLrMZodA6Py/jCa++qscJgIFfH6zK8M7m+s1
	 /RiY0TQLtUHjV82ctYLWTibUAtzSMSU2+rXMeaDtPoBKedv6q6Wh+/At5NexnchsLkEzX
	 Zq+Y1ngGyhaIpPO79gPkbYGr52LoqLouSSdIyZFlQZ87fzcegX3sR5X3Uemex6ADLAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WuQ4KK+2ujT1LkpKe+3cgJbNn4fMIFSlOCduqZ2VmII=;
	b=EvHAEGplY6hmKSdvoTUfyrbtWlNsFvQ5ZQDJzNJ3ujRc/WyTJ+6kZlAuax9y5d/uIoge
	 mHnP3o7hj3F5O7o3959Nkhii1kI3znsBmfLpzhs7uFRoFsaEif0Ac5ccKePRbOusOc+aZ
	 ZF7T4qx0SXm3paboWWaSzFuSZz+JgsqJXBih1+JJmXXMlrDpDXU0p2kcyviEoPCK2nRv7
	 Bd4SbeF4mC4D1Mn4hrVBfgk70XTkbJu48oWZUt+sh3gn2738OiE1BssD8QRiMNGzmSHhu
	 hCc0SZ62CltaXfdrxypMIoKITymxglXgRDwNvNyRAq7gbsXfxHJlg7MkMNS4TYDWsiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 714521F00A14;
	Mon,  7 Dec 2026 02:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610097;
	bh=WuQ4KK+2ujT1LkpKe+3cgJbNn4fMIFSlOCduqZ2VmII=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cDK4Nd/MksEvdylH8GS35UV4Y8QgATgFU8vkmoUTIwRmxmBxQMQRuLX4zUSmZ+D2T
	 FJjO4mfmU8DXYSy/s8GA0xW/X1za3LWsdRxq121zORcJ5vKCUy3ULqhSne/3l00fFo
	 QoJ5jRmemGuyeVEKtZ/OeRYX59nmGY6yMXdNXiDlAL3e7q78HrGgTUL4oen3zYc7tZ
	 pYJpjrIxcEafcnhgnPoxozIF4AO5SWcb5vhE2U2BDeIXfo9Ytgfh2n40oQPgrPkNfD
	 wlQUvD3wtTPZQ/JseHRiLagEr4wU27qkiWEcqyTtd1uD5m0KiEn6aMQKzETPSYAb6V
	 +ZrPqomg49DrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3F9C50A40;
	Mon,  7 Dec 2026 02:21:35 +0000 (UTC)
From: Leontii Maksimov via B4 Relay <devnull+leontii.maksimov.tuta.com@kernel.org>
Date: Mon, 07 Dec 2026 03:21:34 +0100
Subject: [PATCH] media: em28xx: fix list corruption on disconnect of
 dual-TS devices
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
Message-Id: <20261207-em28xx-fix-v1-1-aa6c332ed31d@tuta.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeJWSfo0EV6lWiRNtUEXdAKIXr3r
 JbfgfNf4MkxeaiSCxyd7HldIlSagB3bZSDBXTSgxEKhLAXNqEMQPQeBskWjbWbyzkI8bI7i/MX
 q5rc/zER2fwtw3w9jA7eabgAAAA==
X-Change-ID: 20261207-em28xx-fix-20a2b8c4b5dc
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Leontii Maksimov <leontii.maksimov@tuta.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610095; l=2951;
 i=leontii.maksimov@tuta.com; s=20261207; h=from:subject:message-id;
 bh=/lqv4I9e5iUaLu/fDMkUNy44Rbj8G51klIO+w4+qpPM=;
 b=Pcrhj4DwIV0VUFwZnu4ogF0x+2X6nNojTMCP8YlnT09De5yWgCPcXRu7BusFFPTWhnysMjdab
 BkdByvqiep+BEZFyI1Wrv7w34QhAFV6hpv8/qXcXDYWIUVUKEpFHp1N
X-Developer-Key: i=leontii.maksimov@tuta.com; a=ed25519;
 pk=B9JhJDRI0oSH4r3Epo13ucPf/+sUBcW6F+RAR5X+njs=
X-Endpoint-Received: by B4 Relay for leontii.maksimov@tuta.com/20261207
 with auth_id=1773
X-Original-From: Leontii Maksimov <leontii.maksimov@tuta.com>
Reply-To: leontii.maksimov@tuta.com
Content-Transfer-Encoding: 7bit

From: Leontii Maksimov <leontii.maksimov@tuta.com>

em28xx_close_extension() unconditionally removes dev->dev_next->devlist
from em28xx_devlist, but the secondary device of a dual-TS board is not
on that list. em28xx_init_extension() links only the primary device,
and since commit 95f76f51937f ("media: em28xx: defer audio-only
extension registration") no other path links the secondary either.

The secondary is created by em28xx_duplicate_dev() with kmemdup() of
the primary, at a time when the primary is not linked yet, so its
devlist node is all zeroes. Disconnecting any dual-TS device therefore
calls list_del() on a node whose next and prev pointers are NULL.

With CONFIG_DEBUG_LIST=y this is caught and the kernel hits a BUG:

  em28xx 1-1:0.13: Identified as Hauppauge WinTV-dualHD DVB (card=99)
  ...
  em28xx 1-1:0.13: Disconnecting em28xx #1
  em28xx 1-1:0.13: Disconnecting em28xx
  list_del corruption, ff1100003fbf8250->next is NULL
  kernel BUG at lib/list_debug.c:52!
  RIP: 0010:__list_del_entry_valid_or_report+0xf2/0x200
  Call Trace:
   em28xx_close_extension+0x147/0x460
   em28xx_usb_disconnect+0x1a0/0x5b0

Without CONFIG_DEBUG_LIST the same disconnect ends in a general
protection fault in em28xx_close_extension().

Initialize the secondary's devlist node in em28xx_duplicate_dev(), so
that it is a valid empty list entry instead of a copy of the primary's
node. Removing it in em28xx_close_extension() is then harmless when the
secondary was never linked, and still unlinks it in trees where the
audio-only path links the secondary, which is the case the offending
commit addressed.

Found with syzkaller USB fuzzing, using an AI-assisted loop to triage
the fuzzer reports. The crash was then reproduced and analysed by hand.

Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of dev_next->devlist on disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Leontii Maksimov <leontii.maksimov@tuta.com>
---
 drivers/media/usb/em28xx/em28xx-cards.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/usb/em28xx/em28xx-cards.c
index 1d4f30cba8..c40cf3efe8 100644
--- a/drivers/media/usb/em28xx/em28xx-cards.c
+++ b/drivers/media/usb/em28xx/em28xx-cards.c
@@ -4024,6 +4024,13 @@ static int em28xx_duplicate_dev(struct em28xx *dev)
 	sec_dev->devno = nr;
 	snprintf(sec_dev->name, 28, "em28xx #%d", nr);
 	sec_dev->dev_next = NULL;
+	/*
+	 * kmemdup() copied the primary's list node, which is not linked yet.
+	 * The secondary is reached through dev->dev_next and is not added to
+	 * em28xx_devlist, so give it a valid empty node that
+	 * em28xx_close_extension() can safely unlink.
+	 */
+	INIT_LIST_HEAD(&sec_dev->devlist);
 	dev->dev_next = sec_dev;
 	return 0;
 }

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-em28xx-fix-20a2b8c4b5dc

Best regards,
--  
Leontii Maksimov <leontii.maksimov@tuta.com>


