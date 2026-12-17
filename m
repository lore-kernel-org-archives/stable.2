Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510963;
	b=UlsJ6c9riAWXZA0mcsLUGIdj0nO3e7rASFjqiJL+9N0Krx5LHPZf6rB8scb4R1Ltdir0
	 eFogLJ9lGBxIgNCMA5RfhH0Zd85H2Oq0ozGrEH12DcfVTshbsxKkfS2A6YWRmJTT6crQo
	 wZ6nnK6Ne4K2lYgJxVn8qgF9UYcazYoTRRXsPW2Ulahx0gs/6n4VourNMz4paw60WexBc
	 hyQoxVW5am8qLvHtbCrAAz39kR/kn1n6DLrqvUQETCDHH/1LKlH23MqcZBT7E/a1AZPuy
	 TMVDAPaSxWo4lXPON6nYhGD6vlUGm2J0wGC1bDCDgIuMknFXWAxOu6Nx3SK+EWwSKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKZP/2Zqwakg+JOgLx0DxhneSmBEG5E57rGwWQJdcVM=;
	b=eVtovC5L+GLmExMPsjbsiou9fnQbKKlz9wJvY3s/tkZWdgkty70A4UlSdMmyarIjHIFS
	 wrayGSK5GLZgv6dA97+00X6BPVQsFWy3WDdTfMsz5klcw524CnsqdsXfHowFCww6P34Uw
	 2lYVHrMCCqAxjkngqH8RyTUww1p+UVaJwXmtUkcRf5LO0ln6cBgUzaCynf9XX9dIjJVuM
	 3TLIIQIISloAZA1slnJ9BexD+IAKTQLHIk66vbYAXWVhmfC+mtczQOzEtXufPALHEZxld
	 tvIM5P9HrRiQz6KpiYoYWxH5c/ieYV68ht4Af+PjrvTrNCiX7KyRpxgBeo1v7whP9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwD6rXfD;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125C3606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125C3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwD6rXfD
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so481685b3a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510962; x=1798115762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKZP/2Zqwakg+JOgLx0DxhneSmBEG5E57rGwWQJdcVM=;
        b=IwD6rXfDKz1SoLHUgxRS8n9OSnpDJqYhT+hJqPKhEFXyfISGU0UJHAP9e85Ui31rQ8
         c9xOx/oCvgPUYZM+wiHfQT6FuZGf3su5Mjm9aOe8dvnJLVG8dMzBxKyZxjww8EbECmfp
         cRabtyiSFFn4/jrmCHUw1/nHCfGRR8YUPgQeHitExZIj0M4vnOwePdWtb/Eu8GhYSJLM
         Zrxh3fI/A9lEK8P+QVjBI52rvwLnIwwTXB+XomhanoPFEhmtBrppiAi91hQQ6lGYVD6V
         66blsocBq8j04xNQ+WPK7Vxv5ThXDY4ceYBaQa0gBZlNJgsYTXnkYjb6e1jLuWVKF7QB
         UCUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510962; x=1798115762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKZP/2Zqwakg+JOgLx0DxhneSmBEG5E57rGwWQJdcVM=;
        b=nR35XGHjZO5uPgDke2qg+9bUnTXLNu5Ek+ZZQPmtwlCYo2TkL7uJdD2Te++ynkhWsV
         QfZJjzAg7GDuu9XJaq2KOj0C8H9j4+Qxn3qBa1/Ywtl8YX+9VuFA3CsyafAdXb8qTb/d
         5H03HM1SMlqAlD1g0jjAiu41snmaszXfXpXgnp+aVp5Zuc6krGonKtjQaW/xGLm8JAyR
         7yFYwu9vyhyPDzyN1MiVWwap4di4b/dvYVb8v3lwtEqtynoP9zGshynRSqmXLAjG0kuT
         nIO9CYH8lxWwsdpWpwSH9US7cERnNNvp1mv7kFO3/cfDUure1djCtBywA1ZQo1NCBBbC
         XYKQ==
X-Forwarded-Encrypted: i=1; AL+hErHiKEfpPDzPvYyMZ88C+DRAn5/ZsDsk9WGtfTMdXQZDWeoRu4OP0+cQOi4KeCe5PSuFY+D8++A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg/eyxkc/SN910qXpnqeA8QSg3MSxT5Ow8XS1m0ogyhtG98Fw0
	tk3jKKK61vnZyoK8W4Xki8hnAxyTts0q5NHorXJxpt/bvjaqwziDwVl7
X-Gm-Gg: AZFdTZcSMxfHjBhVALgPDc75ge8XRFimoW9iHaPRxr6+jboH32/ITCQsOHa3PJxdoXN
	FoP3I1uzyJ6G6c48ACSsBLXYUyr1Jqm0Zj2I7yCCkgXmDubdXkK/hLrb2PFp0j95VTbyiHMb7eS
	xzidPlh4FSXPHgLrgUvA8A9SvDpklbdED6xxyLy7IpEInWQwBTprSVSO27EHQdU/54/La46iSVn
	y/disSQ1x1hPyCOK+gsmyF7Lo3W4LbxT7v47/gZlZPzJDvqbKGq5hI1qoM9nlJTfAfXZAKG/8up
	rzALwuPkiebqo+SzaXY19bLYTSKdK4lJnSl7D5jg+TLV6qRI63EMIXdvX4UnmX0E1iLwG2S80Ct
	lP6w5FBLumI/hI7oa8WN7hSHOQVjHtbmE+afpElmRgajk1jgmuyZzhA7oWIIRs06Now8Ct5ssmm
	wwgiUpbKIV2xQcA0RBNQTPAYsyLg1/1fhEo+yj+mZEzzwZyAbLspZcoOv79WV9D8tEYwNmwpgYJ
	TnyByoHjlxFGx5vIKMt7uYBxYuM7yuObG8Dp/F71jtrhHrgaDyNW3HDOHLrX+AcLGlakVwuxnwB
	mhnD6zMiyTi+TM0/kSEPA6lTFuNZjxwFtxJGCPZVKo3Zm7rKYKInjLNY4ue/qB3GDlRh7u7swNR
	FOKKJs9HICd1/P0xVm1fr8ZqTWSqH
X-Received: by 2002:a05:6a00:14c5:b0:8ea:b12d:52d0 with SMTP id d2e1a72fcca58-8f213086590mr1470980b3a.49.1797510962251;
        Thu, 17 Dec 2026 04:36:02 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608bf89sm8221241b3a.1.2026.12.17.04.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:36:01 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: qrtr: don't flow control messages to the control port
Date: Thu, 17 Dec 2026 21:34:39 +0900
Message-Id: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Any local socket may send a datagram to {QRTR_NODE_BCAST, QRTR_PORT_CTRL}.
qrtr_bcast_enqueue() then calls qrtr_node_enqueue() for every node with
qrtr_node_lock held, and since the sender is not the control socket the
message has type QRTR_TYPE_DATA and goes through qrtr_tx_wait().

The flow is keyed by the destination the sender asked for, but for the
control port the header is rewritten to carry the node's own id, so a
RESUME_TX from the remote is accounted to a different key and the
pending count of the broadcast flow only ever grows. The 11th broadcast
from one or more unprivileged sockets therefore sleeps in qrtr_tx_wait()
with qrtr_node_lock held. Until that sender is killed, every other
sendmsg() to a remote node blocks uninterruptibly in qrtr_node_lookup(),
and so do endpoint registration and node release.

Skip flow control for the control port. Control messages sent by the
name service are already exempt because they are not QRTR_TYPE_DATA.

This was found by an AI code review agent (Claude) reading net/qrtr.
It was then triggered on an unmodified kernel in QEMU, with no fault
injection: root registers a node through /dev/qrtr-tun and completes
the hello exchange, an unprivileged user sends 11 broadcasts, and a
sendto() from a second user to that node stays in D state in
qrtr_node_lookup() until the first process is killed. It behaves the
same when the tun peer answers every confirm_rx with RESUME_TX. A real
modem or other hardware endpoint was not available for testing.

With the fix 40 broadcasts return immediately and the second user is
not delayed. Flow control to ordinary ports was compared before and
after: with a peer that sends RESUME_TX 25 of 25 sends complete, and
without it the 11th send still blocks. The reproducer and the ordinary
port test give the same results on 6.12.122 and 6.6.165 with this patch
applied.

Fixes: 5fdeb0d372ab ("net: qrtr: Implement outgoing flow control")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 net/qrtr/af_qrtr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
index 45cb8e8c36ca..a3c5917150a8 100644
--- a/net/qrtr/af_qrtr.c
+++ b/net/qrtr/af_qrtr.c
@@ -275,6 +275,14 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
 	if (type != QRTR_TYPE_DATA)
 		return 0;
 
+	/* The control port is not flow controlled. The header carries the
+	 * node's own id as the destination, so a RESUME_TX from the remote
+	 * could never be matched to a flow keyed by what the sender asked for,
+	 * and broadcasts get here with qrtr_node_lock held.
+	 */
+	if (dest_port == QRTR_PORT_CTRL)
+		return 0;
+
 	mutex_lock(&node->qrtr_tx_lock);
 	flow = xa_load(&node->qrtr_tx_flow, key);
 	if (!flow) {

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.34.1

