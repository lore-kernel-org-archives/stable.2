Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552486;
	b=xEYNI4fahwlEb52NPtDVu47GnDTv4oYz0LzKg7/AkPU2x6PULfqhZyeLGLdOs9b/LxwG
	 FKk4qT7yzbzMXSOk4iig3OiyAoUXUPgwrm3yKA2pnheSL9Rd/ey4umegcDNbSKVYsFAZ5
	 qEsSJ9ye7GIrRzxErhr14BRBm/rT+UaruY7LvdC7Lzpg3BEAFrs6T4e34Pj3wn5BlezjC
	 SkpOjP6gdPHt//pb9A8whxKTFII17P6QeBN2k6rQ7pIOnvDGnM7soUsBT0oPHN0pbRxx4
	 oxmFzQtjXAO8g2qZs8p9412cLVd0xL7OqPhv4/MazmPTAWCql7j24tt+NEHS5GDrW8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552486;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=1S1HiE/+PedJ1oeygyL727cT95btRSKhWBjs0nctQ6E=;
	b=gJLLAC6Ze9fVovgzSKinAZIsSDPN4iwzbNmibFIo49pfabNImQKjcT/5QY4ipU1CX0dw
	 v2udWRWYTM2HGhV1rFo7M7BAcm2CMuINa0A9PZ68CoKIzdlY+Z87ezOt7Bxn+KTc7o+SE
	 SK1oE1v5IFNlbUM+4PxmShlJAxtmj9bJgMwbUtl2MS7AbiBFwozWlK3FBBIcK0uyNsXlp
	 Lh16cOoPUEWe6/nL0jCnsCBFSYrTfMBMMYLCztRWUTf49uHbhyOzyNIwPXorwREtjHoU4
	 pHb52eloxupTgVTzk3YKMLu11WYnr+dmbEYoRz6WquegtdQyugjNyO/HjX4KzVKTPyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=Qg+KgoCC;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEE6606A31F;
	Tue, 29 Dec 2026 13:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=Qg+KgoCC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798552483; bh=kPov9DL5IXeWCZOSh0B7ybkKIBedl35HeSAPVG3cMqc=;
	h=From:To:Cc:Subject:Date:From;
	b=Qg+KgoCCtSXcfmoUvbJs6uoJmOlOyWVDAQ46dsgDHJmncsjv1rqcJIJrbvTaQR2ff
	 bs1IoPyov10tprwLHuNtYjq9Xt8cyo4qo8+lHEyETiSQlV1Xr8s78li+aDwflGXGNd
	 WLALJ/K64nu8X+8bRbQ+29BA0glPqWnaX7vBrIZYp8z3ShsThGQ6W13fkxYxKiGmnc
	 1FLypRn+SVT5fCKB/CaR70zTG3026F7+s98HMCIuXfkhFYn2e9lQfJiOkwJBgLLaqM
	 15ZC5RUjlTHf6F8QkqPT62C46qRbWNl/R1J20ZJyHz1cV3zuGKBsH51fWFGQS5hEtR
	 Sua+mJ7btT2RQ==
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jzF7l1FvCz8QxN;
	Tue, 29 Dec 2026 14:54:43 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jzF603Drgz4xN8;
	Tue, 29 Dec 2026 14:53:12 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzF601pbNz8sZS;
	Tue, 29 Dec 2026 14:53:11 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 39CBD8008F;
	Tue, 29 Dec 2026 14:53:10 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Courtney Cavin <courtney.cavin@sonymobile.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: qrtr: Don't let remote nodes change local services
Date: Tue, 29 Dec 2026 14:53:01 +0100
Message-ID: <20261229135304.454244-1-kernel@phwe.de>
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
X-PPP-Message-ID: <179855239059.3660770.8509901947850902918@mxe95c.netcup.net>
X-Rspamd-Queue-Id: 39CBD8008F
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: LDumG6OBgjQt20l9VKirCTwv0wssr8auIEIpU4sE6g==

A remote node can act as the local node in two ways. It can use the ID of
the local node as the source of a packet, or it can send NEW_SERVER and
DEL_SERVER with this ID in the payload. The name service then adds a
service to the local node, or removes the service of a local process, and
announces this to all other nodes.

qrtr_endpoint_post() has never checked the source. For the payload, the
name service had a check, but commit 87f547c108e4 ("net: qrtr: Allow
forwarded services") removed it, since a node can forward the services of
other nodes. This is not needed for the local node, which announces its
services itself.

Drop packets from remote nodes with the local node as the source. A remote
node can't use this ID anyway, since qrtr_sendmsg() delivers everything
that is sent to it locally. Reject NEW_SERVER and DEL_SERVER for the local
node if they come from a remote node. This check is in the name service,
since it takes the command from the payload, and the type in the header can
be a different one.

This was found while reviewing how QRTR handles BYE commands. It was
reproduced in QEMU with remote nodes that are simulated on /dev/qrtr-tun,
without changes to the QRTR code. With the fix, a remote node can't add or
remove a service of the local node anymore. Its own services and the ones
that it forwards work as before. Not tested on hardware. The kernel
selftests don't cover QRTR.

Fixes: bdabad3e363d ("net: Add Qualcomm IPC router")
Fixes: 87f547c108e4 ("net: qrtr: Allow forwarded services")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
Murali Krishna described this problem on the list and offered to fix it [1].
Murali, if you have already started on this, please let me know.

A remote node can still use the ID of another remote node. This patch
doesn't change that.

With the series that assigns unique node IDs to MHI endpoints [2], an
endpoint can have the same ID as the local node. The check of the source
then has to move behind the translation of the ID. Until then, such an
endpoint can't be used anyway.

[1] https://lore.kernel.org/netdev/20261206130812.245186-1-muralikrishna2444b@gmail.com/
[2] https://lore.kernel.org/netdev/20261216-qrtr-multi-ep-v7-1-b7634376bfe6@oss.qualcomm.com/

 net/qrtr/af_qrtr.c |    4 ++++
 net/qrtr/ns.c      |    6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
index 45cb8e8c36ca..7bc9049b57f9 100644
--- a/net/qrtr/af_qrtr.c
+++ b/net/qrtr/af_qrtr.c
@@ -531,6 +531,10 @@ int qrtr_endpoint_post(struct qrtr_endpoint *ep, const void *data, size_t len)
 	    cb->type != QRTR_TYPE_RESUME_TX)
 		goto err;
 
+	/* Only local sockets can use the ID of the local node */
+	if (cb->src_node == qrtr_local_nid)
+		goto err;
+
 	skb_put_data(skb, data + hdrlen, size);
 
 	qrtr_node_assign(node, cb->src_node);
diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
index 61310933fa1d..d925bb37f9d1 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -484,6 +484,9 @@ static int ctrl_cmd_new_server(struct sockaddr_qrtr *from,
 	if (from->sq_node == qrtr_ns.local_node) {
 		node_id = from->sq_node;
 		port = from->sq_port;
+	} else if (node_id == qrtr_ns.local_node) {
+		/* Remote nodes can't change the servers of the local node */
+		return -EINVAL;
 	}
 
 	srv = server_add(service, instance, node_id, port);
@@ -521,6 +524,9 @@ static int ctrl_cmd_del_server(struct sockaddr_qrtr *from,
 	if (from->sq_node == qrtr_ns.local_node) {
 		node_id = from->sq_node;
 		port = from->sq_port;
+	} else if (node_id == qrtr_ns.local_node) {
+		/* Remote nodes can't change the servers of the local node */
+		return -EINVAL;
 	}
 
 	/* Local servers may only unregister themselves */

base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.53.0

