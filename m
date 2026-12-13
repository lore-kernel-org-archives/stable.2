Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177793;
	b=BSOkGYn8iw/1Ev2NcuiSAcHTR20HioK7HLjxoXB20hlMwFjd0e86mgvkkzxbxBq0DOCF
	 QBrvF+YDAgMjy24d3IB90w84Wak0D2flWoOuxGrKXRfRVQuWbR6K0TDA7Gv888j593uFM
	 Ko39sZYO/7Rk3tLMooFM2zIqUootNbG2XXqO0T9iY8WNBIsdbOMXTO6kD35KDqLxlJlp8
	 qpoRcZJzk5r9tqtVpDMPjceo2XMJW4X3JF+GkC+nxdR2UKpE4r3DZruVvmO5yE6mCpBME
	 rftlyH+mOYlFVz45jMMtPdgQ2bBu9D3MDjYYVoZCG2pB9hePCkJWvnH8TDjlXSaITJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N4Z2k35uzHLqdYFzdjKWdUl+Mj0hyQwkTggycSLutzY=;
	b=Nrq6d0Fh88E2/afCutb9C8qaRAYCR+61PW466L3ajVUX0cleJ5PTTJb0I5ZpHA1a7FMV
	 q4L8+2mpQwJVu7aemYSJGbKCqe7S4TmrEJ6lc0YB7VK5JPnGkxvu2bSZhMA7AxeJFw/eY
	 SNGMF8yzpnsGwolkSjOEA8p4DALus27jgQtQ/QKoQPDWTICS98kKyZ7BCvKswv1UWE3gD
	 WNGKNp2yU13zLbNwKUfl1A9xsq6niiVe0jCp5Qkbq6FXsKMmnTenVaofiC8WCfC6KuWt0
	 64s0UoWLK1P/kjNf8dldUJ84SaE2CYKiVtqa1yNRaAN9257ql7zAt7lrMaIG3UPMPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GaAVoGW+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE10606A31D;
	Sun, 13 Dec 2026 16:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GaAVoGW+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8281F00936;
	Sun, 13 Dec 2026 16:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177792;
	bh=N4Z2k35uzHLqdYFzdjKWdUl+Mj0hyQwkTggycSLutzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GaAVoGW+Xc786ae5VH6gm2z/bPHey7jS3fZ+JFmw1dqASsGQQp+0FmW7pCV+tbYW2
	 HASc9jgvTVsQRY1JSj6z2sZezg58XM2wYzJTARVD4Tg8mCedY0fQtLi5NZAwt8HUfR
	 0s1YAcJfoT5GjFCBPRUOV2A6s6CWTV0nXEOi7GvItEYuZdnZqyCngknoFVtG91hPjW
	 wDNnSfTChZqS9PXiaCl16qoIfXVUGAG3k59Oj7VPgMfV8J8hCYixpMT06dYSy7KKGm
	 g8IcLXxm53osSOtYgKwnd45On5u2N2j69+CoaF2vz+VzaZSYOXsQKZz8/3J8qswxnv
	 pRkYmJRoBcMqg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Nishanth Menon <nm@ti.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
Date: Sun, 13 Dec 2026 16:01:12 +0000
Message-ID: <20261213160241.3094679-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

ti_msgmgr_of_xlate() stores u32 Device Tree phandle arguments in signed
int variables req_qid and req_pid.  On Secure Proxy instances, a
malformed DT argument greater than INT_MAX becomes negative, bypasses
the upper-bound check, and indexes inst->qinsts[req_pid] out of bounds
before the start of the array.

Use u32 for req_qid and req_pid, validate req_pid against
inst->num_valid_queues, and update the error format specifiers to %u.

Fixes: a2b79838b891 ("mailbox: ti-msgmgr: Add support for Secure Proxy")
Closes: https://sashiko.dev/#/bug/linux-bc6deda6-efad-4f90-b213-85bb3fd21eca
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/ti-msgmgr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mailbox/ti-msgmgr.c b/drivers/mailbox/ti-msgmgr.c
index 7bca2aa049b1..f43e4e9adde4 100644
--- a/drivers/mailbox/ti-msgmgr.c
+++ b/drivers/mailbox/ti-msgmgr.c
@@ -596,7 +596,7 @@ static struct mbox_chan *ti_msgmgr_of_xlate(struct mbox_controller *mbox,
 					    const struct of_phandle_args *p)
 {
 	struct ti_msgmgr_inst *inst;
-	int req_qid, req_pid;
+	u32 req_qid, req_pid;
 	struct ti_queue_inst *qinst;
 	const struct ti_msgmgr_desc *d;
 	int i, ncells;
@@ -625,7 +625,7 @@ static struct mbox_chan *ti_msgmgr_of_xlate(struct mbox_controller *mbox,
 	}
 
 	if (d->is_sproxy) {
-		if (req_pid >= d->num_valid_queues)
+		if (req_pid >= inst->num_valid_queues)
 			goto err;
 		qinst = &inst->qinsts[req_pid];
 		return qinst->chan;
@@ -638,7 +638,7 @@ static struct mbox_chan *ti_msgmgr_of_xlate(struct mbox_controller *mbox,
 	}
 
 err:
-	dev_err(inst->dev, "Queue ID %d, Proxy ID %d is wrong on %pOFn\n",
+	dev_err(inst->dev, "Queue ID %u, Proxy ID %u is wrong on %pOFn\n",
 		req_qid, req_pid, p->np);
 	return ERR_PTR(-ENOENT);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

