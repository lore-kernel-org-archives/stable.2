Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385025;
	b=2cbfQruqE4hN75jZCpQV1Kwk4ve1W2tY9cJ7fKo61O63O2N5A7GlRIN5JYrm/7W67Xlh
	 661yjFaXG5B30PhyJ1PL18t0nYM35miokdu2D76UqgU79qVBlxb/VZKkv0ELoX4YEayiy
	 EBx3wxyFYjdX4LUbhonEOtlSCJ2ptpDXJrlID019GuIZMmm5ikdOYzm842KOtFLoZU/Mi
	 khdIxDlnbakyg0UUqyg2H6CRsuaKXcdxrbWjR05qUi76C2mOBAf2o1lb0pqry3tQAy4SB
	 yx807QDY7i0ZnEwK0IJXO6b+yuqop23YdDrnrpMOkNOzqANAdJSaYeOmUWUkTR/5CsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tlUMDZ8rqhXpSBqw3GzIgWesBJlyqEW3qM40JrAQAN0=;
	b=wbsN+he+jKa3QWpW7rE4vx9qmNPywIvT+sG8nNPX/XOaLtgYHALpODvHVthHN8yzIZnl
	 9s5rWHr/yVsJfAQr6uHnaJ4a7WUKFHx3NXuzhtaueKXKNH1k4lVmeKL0zoonJSDrNAn0E
	 rN7uGOIA89NNBBlWst11LpTckXe7bXUmzsKRVI8Ly20jRjlYa4MjqCXW9GoyySoMLwux2
	 hGcRAf0ma+99Iqlp+vV2xDNExZXpQG1wpab/F10DwQBsvcDF/AIvo/OTaaUlG6bNBGIL1
	 dpoknxhAl4cOOpOgZtJ4cwS6J457U/kDTWO+99V7pB8ahPLx/SQV+4l2zZsQlcsr7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI9zHpYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B44606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI9zHpYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919D71F00937;
	Fri,  4 Dec 2026 11:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385025;
	bh=tlUMDZ8rqhXpSBqw3GzIgWesBJlyqEW3qM40JrAQAN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HI9zHpYj/WNt8gq1Idsk2qTJQ+BA4PBYvVnND70DiQ1eQtSFivNFDvh7uy4rwKCSx
	 2px518XCddoLxX8+pX+PzFmGaDv+BYNUUU+5wj2lybmT/E735LbAMd08fGDUYShS6U
	 N+4NOGZE1Z2M5+hf9tWBe2uWBc3I9/EMdvFW3a8a34LSA6vtvn3A2PcpgX589Bt0Bp
	 sORY0ilerZTVuelf6nx72QzXuXxr4iobi6KY/kY0/A+wCvOganfcyT0YGWGvOhWjq9
	 iQG3ljxSQ/+SbUuHCKW2AxAZYGFTs1vxA50HWmZJeGFVwYan8JVQggxGjNLbnQyipt
	 BxMT34eitUcag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Suyuan Wang <stevewong@hust.edu.cn>,
	Daniel Birtwhistle <daniel.birtwhistle@gehealthcare.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] smb: client: fail SMB2 responses with a bad signature
Date: Fri,  4 Dec 2026 06:50:23 -0500
Message-ID: <20261204114957.2855089-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120233-yearning-glare-104e@gregkh>
References: <2026120233-yearning-glare-104e@gregkh>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit 2a5bd7a2bbb787483cd69ecf099e2b591e3633b2 ]

smb2_check_receive() checks the response signature when signing is on,
but a failed check is only logged:

    rc = smb2_verify_signature(&rqst, server);
    if (rc)
            cifs_server_dbg(VFS, "SMB signature verification returned ...",
                            rc);
    ...
    return map_smb2_to_linux_error(mid->resp_buf, log_error);

The status from the response is returned as usual, and the caller goes
on to use a response whose signature is wrong. This is the path for
synchronous and compound requests and for smb2_writev_callback(). On a
signed but unencrypted connection, anyone who can modify the traffic
can change e.g. a directory listing or file attributes, and the client
accepts it.

Return the verification error instead. That alone is not enough for
compound_send_recv(), which still hands the response buffer to the
caller after check_receive() fails. smb2_compound_op() then maps the
status from that buffer again and copies the payload out, and other
callers look at the buffer on error too, e.g. smb2_open_file() parses
a symlink target out of a STATUS_STOPPED_ON_SYMLINK response. So also
mark the mid MID_RESPONSE_MALFORMED, and have compound_send_recv() handle
it like a mid in a bad state: mark the earlier mids cancelled, so that a
CREATE which did succeed gets its handle closed, and don't pass any
response on.

Unlike the SMB1 fix in commit dc96f01d54cc ("smb: client: terminate
session upon failed client required signing"), don't reconnect: this
runs in the thread that sent the request, and only cifsd should call
cifs_reconnect(). And fail the request whichever side required signing,
since a response with a bad signature can't be trusted either way.

Found with a static analysis tool and checked by hand.

Reported-by: Daniel Birtwhistle <daniel.birtwhistle@gehealthcare.com>
Closes: https://lore.kernel.org/linux-cifs/SN4PR22MB28883DAF57E0B4D4BFB1C22AEEC42@SN4PR22MB2888.namprd22.prod.outlook.com/
Fixes: 3c1bf7e48e9e ("CIFS: Enable signing in SMB2")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2transport.c | 7 +++++--
 fs/smb/client/transport.c     | 8 ++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2transport.c b/fs/smb/client/smb2transport.c
index e90d934e1460f..49f4bbf1b72d6 100644
--- a/fs/smb/client/smb2transport.c
+++ b/fs/smb/client/smb2transport.c
@@ -887,9 +887,12 @@ smb2_check_receive(struct mid_q_entry *mid, struct TCP_Server_Info *server,
 		int rc;
 
 		rc = smb2_verify_signature(&rqst, server);
-		if (rc)
+		if (rc) {
 			cifs_server_dbg(VFS, "SMB signature verification returned error = %d\n",
-				 rc);
+					rc);
+			mid->mid_state = MID_RESPONSE_MALFORMED;
+			return rc;
+		}
 	}
 
 	return map_smb2_to_linux_error(mid->resp_buf, log_error);
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index bba259cebc4ca..c5156c1796aec 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1290,6 +1290,14 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 
 		rc = server->ops->check_receive(midQ[i], server,
 						     flags & CIFS_LOG_ERROR);
+		if (midQ[i]->mid_state != MID_RESPONSE_READY) {
+			spin_lock(&server->mid_lock);
+			for (j = 0; j < i; j++)
+				midQ[j]->mid_flags |= MID_WAIT_CANCELLED;
+			spin_unlock(&server->mid_lock);
+			num_processed = 0;
+			goto out;
+		}
 		num_processed = i + 1;
 	}
 
-- 
2.53.0

