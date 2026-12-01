Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108434;
	b=S2TLMB1IusIMWO35gplsqbvSWcytRRNM+2dmCAUzGArr8sJmJtjDYV2iRUsu4Vx6up2B
	 gjGjQFs+IA3AWuH8cMhuYxfR29NJ+AsiM/jgqIeNKLXScCdRhNGtRizwQCBKjygazBZZI
	 KnBQvtsj699E4h90k6ts8OOFQdG2bLBA+Bh7+beui9ecJdx8HEy+s9tyd577JwWN+yC/2
	 v3bieI9oMv2AJ8OL6FsUsHNDtqSqgyL/ZE0JD6koBXVj5l/X3o7Qjzu+wOahGSykvNouf
	 fj/JKvpAiYJnjMoEXhAhLHdRU/c4eG06crTURPdjCRGCgH0ekX/U0GsiIlureXIeQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MBtQ6yWkR1apqck8cVJk/uTLKAt5sJ62L9jMNGTAiAI=;
	b=RFaRcejuOHQEmVo72k+ieGMHOz9jVgv2MJjcTFutlsB/NEulnkrjt+jmIsh2CfpVowxJ
	 bnoj1nHyUQeZZc6QQ3ZU5a3nRMkFEuE6iSBzR0RF2ziP5xVnb1RU3ZQ6EAPF5pAgOu3Gv
	 R1h0aZ/alZW+TXliRGuojZokx82e0ACZLf2pWGE+nYokqNQgQ0OOpcuNIxWLNCC6JiMPW
	 6lUk2Dn5RgIcuOA/j0QZEBY2+1FWhJMVFGtgVpUEXZxZgvZpKuqeEvqqIUOHCS9fSYmsC
	 1RJ4tWcvzYD2ABlzQswnkiMe2qeOWAN8cYSc/I/3VWjLHFyfmwR9tQZ08US8riqAyqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGdt44Dr;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A9D606A6B2
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A9D606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGdt44Dr
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53664b4860bso123841501cf.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108432; x=1796713232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MBtQ6yWkR1apqck8cVJk/uTLKAt5sJ62L9jMNGTAiAI=;
        b=pGdt44Drd41h/nehFMMczTKMUPkheMjUHlqAlKv6NNb+O8mrHiJaxYTq64kPk1liyg
         p3Qas1au2ZJjlXeimMdxT+dFMSORl45+iSSuI8rb+frHtJQIhkLUt6/urBIwEp+fP9a5
         nnBOygw45I1vup19EisD/RS0KItCFfgpIKK5Cgx37VlwWDpK3lRPFhimh0mHeJhjLwI3
         q5EAY8s/sD9w8IbfXq+eQAtM+YRuvI0vkb18pSvCep6BLfCNR0U2cl4qTmwiAb8A1qs5
         ZwmmMoIrokqCQApokNAj49FVwd3o+QOZMcpfTBWB/hUdxl5IzP/t/XKTHGyQfsx3dCKI
         cqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108432; x=1796713232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MBtQ6yWkR1apqck8cVJk/uTLKAt5sJ62L9jMNGTAiAI=;
        b=TA8VSaqSBejB3+zFB66Avi26H+HHBRNiQ0lKKlMR30cRRbtdU3YpDOVlhOaL6eTzwF
         0bKpiVioKLO6/XjjvlTlkChbqaPjcNa3dcH9W9HQSOlQf/A4JLKlKs8WdBlEVddTNhxf
         UGgav7amriPAp8KuZWTjUOhgI3DaXr4KxicfqZ/ZVgRy5NAokgcBAVQpv6NDTpd2+lnm
         MWqjfm8tzcEob4VWJ4vYIwTQw8UVs+xxcfsTdG3kbV/7SSjmJAvh6LG3KJaVrbyzqphd
         JER8AqKjF1XAzzSpI/JZ9OAxHD9115In7h9AMsX50afgnG3jgVag+d1eWHjmfKIFq2TS
         k0/Q==
X-Forwarded-Encrypted: i=1; AL+hErGl2GO1IcQOkA+99BvV9mcQt2nYbPy/lMsIZBBqCwQEdTpctTxHZSwoEXLszbpRzzaoZr0K9NU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pKsPAkpqHoWcg2Wy3Jis3Fw2AejjzCHXHj7LgsRTWHDHEvEs7
	R7rvPBXkR3UOA9FxbPckSQFJgrFTqXXGf2SRyf4NS046+nwZ5nAhDshAbPlXOy/0
X-Gm-Gg: AZFdTZfj55bOYRfoCugK+um36rJ1N+pgvLobB7cbCZEWouw056VYIpxLPvmlqVuzfxp
	uIYtvmMe5mAg1U4gkj8dotLdU2hHuoi6r6vXcAC6iweTJkNZgkG6MzAk62QmUNjz6ixPKen/KYW
	Bz2Rib+ajlGLjVoML1uEb7ABetZlax7jfrwFrgAg47IPczxpuIvymqcPw57PLUHNDNvMixglY58
	4YClrE7zDQip/TJtDgF3EVdEv0uRI8LQ12/y0384++1OSBwDJUDHBJ15P8cm1CNSVQG4AxHyooM
	o8kNrh2Ky3D5nZf+X8q01MUsnhp4Fb44uq90oGxW6aO020MnZBZC6peEKwbTQGV0bOQAFfYdQwS
	92+mkBQ0J9zWcbwNWvBqGQtMunoi6TbXzBE9fNbolHCs7aHKpjIXI9OGICCZDqieOfxriNS3no8
	+y2m7aaxM6kkoW9r2g8eYWL6em+QM0o/cIKaqlZe5anmY/X8/AICFjWq+bZQnOcTmVYILPKlrtz
	zfe4s/6y+2Temn8aLeSp4uUu+Oca8cG4QhGPqgE4OI+ckReHysBR6nyb6oFvsaAleddUxBUlPXv
	UoIM4mV7Gg/GQT44duxtGFYvmp9m5WZfSTGdjwNLebsVqaNNvvcMc2msEZo9RRV9W4UgZesptTc
	gApigoJoyCfyxNGhOyFHtHV/qTUuk4Bg=
X-Received: by 2002:a05:622a:1aaa:b0:536:6586:4f93 with SMTP id d75a77b69052e-55d76a624efmr658286071cf.42.1796108432004;
        Mon, 30 Nov 2026 23:00:32 -0800 (PST)
Received: from Apollo.mynetworksettings.com ([2600:4040:a89a:c500:ff86:5e4e:eb13:93a7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm306483811cf.2.2026.11.30.23.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:00:26 -0800 (PST)
From: Enjan Chou <zhouer@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Siwei Zhang <oss@fourdim.xyz>,
	linux-kernel@vger.kernel.org,
	Enjan Chou <zhouer@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command
Date: Tue,  1 Dec 2026 01:59:27 -0500
Message-ID: <20261201065927.1189739-1-zhouer@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When hci_cancel_connect_sync() dequeues a create connection command,
hci_abort_conn() returns without queuing abort_conn_sync(). Nothing else
cleans up the hci_conn, so it is left behind with abort_reason set and
can no longer be aborted.

If an LE connection made through L2CAP is left like this, the next
create command for it connects in the controller, but
hci_conn_set_handle() refuses the handle because abort_reason is set.
The hci_conn then stays in BT_CONNECT and blocks all other LE connection
attempts until the adapter is powered off.

Commit 881559af5f5c ("Bluetooth: hci_sync: Attempt to dequeue connection
attempt") added the early return when only BT_OPEN connections were
dequeued. Commit 12917f591cea ("Bluetooth: hci_conn: Fix null ptr deref
in hci_abort_conn()") dropped that state check, so LE connections in
BT_CONNECT hit it too.

Always queue abort_conn_sync(). If nothing reached the controller
(BT_OPEN, or LE still scanning), it sends no HCI command and just fails
the connection.

hci_conn_timeout() calls hci_abort_conn() without hdev->lock, so a new
connect() can still reuse the hci_conn and queue a create command ahead
of abort_conn_sync(). If the peer accepts, the handle is refused and
nothing disconnects the link. Make the ACL and LE create callbacks
return -ECANCELED when abort_reason is set. It is set before the dequeue
takes cmd_sync_work_lock, so a create command queued after that always
sees it.

Tested on bluetooth.git (0b70f26a31f3) with an RTL8761BU in a KVM guest:
the hci_conn was left behind in all 6 LE and 3 ACL rounds without this
patch, and in none of 42 LE and 5 ACL rounds with it. With an emulated
controller and a test-only sleep after the dequeue, connecting again
during the sleep left a link in all 10 rounds without the abort_reason
checks, and in none of 10 with them.

An AI coding assistant (Claude) helped find and analyse the problem,
write the reproducer, and draft this patch and message.

Fixes: 881559af5f5c ("Bluetooth: hci_sync: Attempt to dequeue connection attempt")
Fixes: 12917f591cea ("Bluetooth: hci_conn: Fix null ptr deref in hci_abort_conn()")
Cc: stable@vger.kernel.org
Signed-off-by: Enjan Chou <zhouer@gmail.com>
---
v2:
- Return -ECANCELED from hci_acl_create_conn_sync() and
  hci_le_create_conn_sync() when abort_reason is set, to close the
  window Sashiko found between the dequeue and queuing
  abort_conn_sync(). Describe and test that window.
- Shorten the commit message and move the test details below.
- Rebase on bluetooth.git master (0b70f26a31f3).

v1: https://lore.kernel.org/linux-bluetooth/20261126234701.215190-1-zhouer@gmail.com/

Found on a desktop running Ubuntu's 7.0.0-44 kernel, which carries
12917f591cea: after repeated failed connection attempts to a BLE device
the adapter could not make any LE connection (noticed when a BLE scale
stopped connecting) until it was powered off. What kept the cmd_sync
worker busy at that moment was not captured; the reproducer uses a page
instead. The same reproducer also leaves the stale hci_conn on that
kernel, and does not with v1 of this patch.

hci_cancel_connect_sync()'s return value is now unused (hci_abort_conn()
is its only caller). I left it as is to keep the fix small for stable.

A create callback that has passed the abort_reason check but has not set
HCI_CONN_CREATE yet when hci_abort_conn() runs can still leave such a
link. That window was there before this patch and I did not change it.

Test details:
- RTL8761BU, passed through to the guest, without bluetoothd: an L2CAP
  ATT socket connects to an advertising LE peer while a BR/EDR connect
  to a non-existent address keeps the cmd_sync worker busy paging, and
  the LE socket is closed before the page times out. The LE create
  command was dequeued in every round, with or without discovery
  running, and LE connections kept working with the patch. For ACL, a
  second BR/EDR connect queued behind the page is closed.
- Emulated controller (VHCI): the sleep was one second, between the
  dequeue and queuing abort_conn_sync(), with 5 ACL and 5 LE rounds per
  kernel. For LE, connect() can only reuse the hci_conn in that window
  while HCI_ADVERTISING is set.
- KASAN, lockdep, DEBUG_LIST and DEBUG_OBJECTS reported nothing in any
  of these tests.

Reproducer:

  # Reproducer for hci_abort_conn() leaking an hci_conn whose create command
  # was dequeued.  Python >= 3.14 (LE L2CAP addresses), run as a normal user.
  # Needs an advertising LE peer; bluetoothd and discovery are not required.
  import socket, subprocess, time

  PEER = "E1:E9:83:B4:21:65"      # advertising LE peer (random address)
  NOBODY = "02:00:00:00:00:01"    # BR/EDR address that does not exist

  le = socket.socket(socket.AF_BLUETOOTH, socket.SOCK_SEQPACKET,
                     socket.BTPROTO_L2CAP)
  le.bind(("00:00:00:00:00:00", 0, 4, socket.BDADDR_LE_PUBLIC))
  le.setblocking(False)
  page = socket.socket(socket.AF_BLUETOOTH, socket.SOCK_SEQPACKET,
                       socket.BTPROTO_L2CAP)
  page.setblocking(False)

  le.connect_ex((PEER, 0, 4, socket.BDADDR_LE_RANDOM))
  page.connect_ex((NOBODY, 1))    # pages ~5.12 s, keeping cmd_sync busy
  time.sleep(3.5)                 # peer's advertising queues the LE create
  le.close()                      # hci_abort_conn() dequeues it
  time.sleep(3)
  page.close()
  time.sleep(30)
  # Without the fix the LE connection to PEER is still listed (state 5).
  print(subprocess.run(["hcitool", "con"], capture_output=True,
                       text=True).stdout)

 net/bluetooth/hci_conn.c |  9 +++++----
 net/bluetooth/hci_sync.c | 10 ++++++++--
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index e86b7a310a..3b172e8f13 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -3311,11 +3311,12 @@ int hci_abort_conn(struct hci_conn *conn, u8 reason)
 
 	conn->abort_reason = reason;
 
-	/* Cancel the connect attempt. A return of 0 means the create command
-	 * was still queued and got dequeued, so there is nothing to disconnect.
+	/* Cancel the connect attempt. If the create command was still queued
+	 * and got dequeued, nothing reached the controller, but the connection
+	 * still has to be failed: abort_conn_sync() does that without sending
+	 * any HCI command.
 	 */
-	if (!hci_cancel_connect_sync(hdev, conn))
-		return 0;
+	hci_cancel_connect_sync(hdev, conn);
 
 	/* Run immediately if on cmd_sync_work since this may be called
 	 * as a result to MGMT_OP_DISCONNECT/MGMT_OP_UNPAIR which does
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 23e151cbd9..184549764b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -7368,7 +7368,10 @@ static int hci_le_create_conn_sync(struct hci_dev *hdev, void *data)
 	int err;
 	struct hci_conn *conn = data;
 
-	if (!hci_conn_valid(hdev, conn))
+	/* Nothing to do if the connection is gone or is being aborted. In the
+	 * latter case abort_conn_sync() takes care of cleaning it up.
+	 */
+	if (!hci_conn_valid(hdev, conn) || conn->abort_reason)
 		return -ECANCELED;
 
 	bt_dev_dbg(hdev, "conn %p", conn);
@@ -7712,7 +7715,10 @@ static int hci_acl_create_conn_sync(struct hci_dev *hdev, void *data)
 	struct hci_cp_create_conn cp;
 	int err;
 
-	if (!hci_conn_valid(hdev, conn))
+	/* Nothing to do if the connection is gone or is being aborted. In the
+	 * latter case abort_conn_sync() takes care of cleaning it up.
+	 */
+	if (!hci_conn_valid(hdev, conn) || conn->abort_reason)
 		return -ECANCELED;
 
 	/* Many controllers disallow HCI Create Connection while it is doing
-- 
2.53.0

