Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253092;
	b=R/Fr09FFxa8SGfqeIdV2Fbdb8i/Q21wxhDHpHSvlhHlT194mdAuiVmN7J+CyH/d25oD3
	 vgh5Rd/1+s41eCfgCxptXWyMD8rlH5+bOnae8Mhg59MHTvNCcyVwjoCcyqHiTxwNplMmb
	 r3Sceu+TR1r5lTMN5+7150JvtDjKJT0XlnMA57l5NpL51PDFFlIRcTTtY50I/EyoROHh2
	 FfzLaMCm61afbW0X3JjWxYdQrRj1hYH0VI3Idm/DGVF2Ww+S1CoHhnrueycVBIQ3gSfBp
	 esgwiwUyOCscR1aLSAmxfhmG1oDYPkvZktzaobxoz2ZTEJuAhBfT6Pqq4lL60YmE1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
	b=KR3R54wC06NctPxhwGeTawF6sC3TtNsUUUz+1ZTgzfzAeJE9k+HBmp2MGTPk7OWYVXQ9
	 FARQd5qbFXkKrrwcUhAjrChpVaFqfjla976zaTEwgDrPjqYJi/vADCBYJVG+Z7eo9z5BU
	 7RUi+15levEP6dZsVLdKU+NI6pdWrIsRpjFjGtYHgxTJBM2gDs6Z9pE6gPlbvRKjPPeiD
	 x/F8BuJ2VYosPy1dS70WfngwLplRI/LCfTjGRghU/GQ7OiTvxyNwF0XZvyl7y1tJAupit
	 OiVpYd8+tbD9IOcJ0SV3+8R0xkdXUC3QmQUEfigMnjGupynLfkIN7CzErgmS26PSvrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsUFOXgp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED71606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED71606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsUFOXgp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1619289a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253092; x=1797857892; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
        b=QsUFOXgpwwQgmkcBHvJt0o0ZgA2ggETBPx1v3qNcTTLwIkGsCVe3GzKDV5RMi3b9am
         bNBm7zsfWqVeJMdRJDr2OWpG5IWjVTLZRVBd94R/dW29AHbMye088mks7mZX8QNaah9g
         eJObScgPxp2754p80Ztfbx9Xkxej04PaR1Kte2mv49TPdrU0z+AqvyfXcQOghvD6oRvY
         ssZCJfya4PLwLUfPQglk0n/OfsW7zNMIsfWny0o/mwr/3D48sAfyQB1wIIVP2246lU9g
         2f2AgEp1yi1YdTB/HCcECPxxmjGqfAPYs4CEBG68bY+U5HTddogHJ2m/31Y/101OxjU4
         NLBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253092; x=1797857892;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S7J4X4MiYmbNVVknn58n+Bw3EPSM+IxB2WhBRRG21qs=;
        b=j1TtbUQ3f7JRFgAeQqrnIMYCy2tJo1K9qVb4AsGT95X2j4oxZUHdVf317FPiDDHHrZ
         YPJLt1l/b9Y6FKqUFIu0vb94WVWI05FyMp3n7h521zLWeVoVADFcZNYBQsGMqieVeChN
         9/0xSwGhyeQOhL2hjY/ipcJLAXH/4Peex0Lxi3/mOOpQZ0hL8tcXOX/oHXKKSDtSN4jD
         3SfLna49Uatp35UYySQcZPQNsBhcJ8DZnMnjU3e29D97hFSXW3u/qsddwGOH67dYuyfs
         T02jlVtKr/lNAmkg1TeS/MPyuivxEVfIsaY/rtl2J5BjFRwCauoUDQPQMk94rteHiUbv
         muzg==
X-Forwarded-Encrypted: i=1; AL+hErHSMyeIQk6K5H6PxB9IZ+alB+1/ihHrUSUeMeI+e1bv7H3Ee734Y83B9H+nKq7xHjj0WbEkmLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0LKiPeeEnsEwWVF5r0upCvND6ly9DzK0wI+wRK0Z/q/ur1BII
	1OWhPR2+2WlplDSnshQmAoz7dUkRR+l0YjRm3vqP45W4nOvnlDp+C9Tz
X-Gm-Gg: AZFdTZdhnGmsoblJlRJB3VjtuyenMFR7DAgs8tU/U24UW3+Ga0nXZ2rY4WYkXHl3R3s
	lYJXq/5R9IdW4dT+AnS2qlYs1oZpWn4XPdBKXWLTeY56oXt3xahbAuzrCPtSAYLP3EBryGlQWJ2
	NzGHV7+XEhUeGglabMf/kV7k3eWp+fxFk8uXQQGlQtabkKCrpgQpCJGmD/GGIWPeScW14vXOSxl
	BfUIrYctnXanMsWjkADLUVZvvX6lGeeRIp+ApwbztC9Zi0qAo0OTT03fNNVGOcUrLrYRoK1SCuo
	3A/Il0BD75mT7PxFKAfnfajMQRtF+6vRiIBSCz89xTZ9QPKcwOtECgISqd6x+cB+FN3GKpm3B/J
	yGIzdzisDyMJtBvM4ic4NwrC2QZrvLhK8Se9uzD1DEExxTQJMl9foiPPZYU4AhoKqAYKhZ/ZbIu
	rS3QAoqg8YEHw8RKSY7T3xRUqPcHnquztLvAHgzqbNye06GOVubJm7nCaui1fn3nQvsR6bIe2zK
	054wby+klBE1nOLUPmzbAiCNWlkGjEwDxvzvorH9LBoIBNh2XM+ZTwF4KJli/rd1AFvbjUnhEzX
	I+mDmEFe8GObMmGb8ijWnwxjDAq2zGAcZKBOmwN9qOk068o=
X-Received: by 2002:a17:90b:55c4:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b8dd7ac7bbmr4120619a91.32.1797253091763;
        Mon, 14 Dec 2026 04:58:11 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm13795390a91.11.2026.12.14.04.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:11 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hch@infradead.org,
 cem@kernel.org, djwong@kernel.org, hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
 stable@vger.kernel.org
Subject: [PATCH v4 RESEND] xfs: fix slab-use-after-free in xrep_newbt_free()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 14 Dec 2026 20:58:02 +0800
Message-ID: <179725308284.18692.16181336781417994929@gmail.com>

Hi,

A failed deferred operation can shut down the filesystem and free
deferred items referenced by autoreaps. During repair unwind,
xrep_newbt_free() can then call xfs_alloc_commit_autoreap() on a stale
pointer from the junkit cleanup path, causing a slab-use-after-free.

Transaction teardown cancels any remaining deferred items, so remove the
autoreap commit from the junkit cleanup path.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v4:
- Resend the same fix with the missing context line restored; the
  previous v4 email contained a malformed hunk and did not apply.

 fs/xfs/scrub/newbt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..d7de07296edfa 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,11 @@ xrep_newbt_free(
 
 junkit:
 	/*
 	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * failed and the filesystem is about to go down.  Clean up the incore
+	 * reservations; transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
-- 
2.43.0
