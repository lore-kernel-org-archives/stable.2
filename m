Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483414;
	b=ViLzoWeYXtPLt5PihmL3uxjOCr1kM5/zjeMRazRAeQpoccxCycgzUC9ObWay5aoTHqxT
	 V1gKrdD7e91uuAEtVkh/U40xgW4K+/gsL5Zo1MoXYNvVGXbZnm0gNG2F6XMhCcjOGzOcO
	 NwBrKoInHaLyvKaoFA+xM3GG7nWitUywDWM1jSRcQhPDOSj8V5w1XbciLqB5mM3MO3gmN
	 fK4DZnyttFPzklxmxQWGLJJK5KVXkGLNtDVmewCY/bK+mUnpPtJ3cmcT644rBmJNdTeP/
	 qsRm+pEwBMmeml2pQy6fKf3pep5zBt1i51WYAdKt9bHFE/YSNzTfWfyzwlDZgfncGGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zEsx01FKMAVOQfsuSVFe+LENrPnvZSRVuM3ekNIdfxE=;
	b=OUFX+927QcT4z7PlBZX8X2BgcIfmFZUhHiAA5j5LztOHaz30wmeUUnYvTKia3xRomj4B
	 D/PhX6YBNPCdvnPMYtEkFMUgChV0GSn3cYVShzy1gEQgZbk4Mae/tz+6nChR16vr3cocP
	 /AE3ZaOgM1nW2MaJ3N/DboBh6y1AjI4iI6aWhjIIqAte9Cf/LryfL2hHyuy9AeZZpQuy3
	 hjJTDHjNKmOL7hibOkdgGg2KBp3iVXDgcVgrn13hXm8UnmZ0f0PkjgNryBMtfFIFCwtmC
	 bYszJTHcTkeAD4n6jASaDClqw+sogoTWvP+9h/Fei8q5r2UJXMIos1LjWlyQ5Ps4M+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B9voDGr9;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74E5606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B9voDGr9
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so420520c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797483413; x=1798088213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEsx01FKMAVOQfsuSVFe+LENrPnvZSRVuM3ekNIdfxE=;
        b=B9voDGr9i1qyn9GFMrTWkiVozpdcWJM7LOVKG1ebPz8SJuhFVJMlAzMsgVETIMlaFH
         R+KMxr57IGZZ9wTjuUkyME6TERV27DguYpf435bJt+nY0D4Mf9FXhAlUlW6scRwURr2y
         CBofkQ+LR6BW6aA05ybE7WwQ71z2581zru1i3JYYIyk2fiDFFdeZ/noSb8gZoM4bVcbT
         PdUePDBIFXHWESTvvSiRfXMgXBqL2Nl0yLC2P0g9G+vLZJjcVIQhtnbWW+Q9QRCvUWFm
         hDeS1sBcZNhN8iWKYqiE5lMvCovAYhTde2JgbTROR+mXTm5PHk9Su7iq0oYRIzpDK5pO
         SBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483413; x=1798088213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEsx01FKMAVOQfsuSVFe+LENrPnvZSRVuM3ekNIdfxE=;
        b=mCa8QwSx53KF7kvB0IN7imrmxvIsEImsK3YLMCK4oAamgHXdLbnt93S6NWET8CZoWo
         MAua0Hf1cuAilC2dP5koYk0dBpDMEk/Rsh85mVElzPKOIcDVMvwDFpCHxIthlfGAE7JA
         /x6Fvnqc8uFWQ59Mt2F4BJpXPzajo+GRQkr8qmcWRYiK1ojWvt3sMOKsUBcI56hYGPJf
         MADerGOTxJkx1V2FDxXsDfp4d2K9nFYxP7hDaksR9ZCz4iv3wICq32utokefGhhriM7b
         fVFMYBtQYJw0diTWr8UWHNugScbjwo3nyczf/bNCpo6a+FFVCQWOEVOzbt/uJAx8mT9y
         CYZQ==
X-Forwarded-Encrypted: i=1; AL+hErF5AYySIWCVSgJ+wocTsHggjmfHAvehaXOYFSEB+tH/UgWiO54BpEIEscmSNrvMOxOM4ziQuRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7BQl2IaWKoqDx+48S0gkkfVEGqCKR8M5gJ43N6rtdEY/e4I7b
	8jwkF25Ro2aQ2rCJtp3bMYPTTwC/BTogQrGdoTdNu+TZwuHSrDj8vxySrczvImuj98k=
X-Gm-Gg: AZFdTZcaLkLVsOQprPioT9a927/opl81sI491aIyOHzYkN8pIInN02HfOf9OVcshEY0
	uFC09BmmeHM+jyxJfES8ajMgAITJUu4w7iBCnff7eh3Ija9e3VVoVwp3U5kn2DpABnUrnXZ0Rw3
	evTbhI9MsabnYZiVZ5E6ppTiSI+T9mmSGwS6cGNRuAEc/UvgBxvaDt99VPY2cdX2bgo2IfjjSQS
	3fPtOk1LNXO1Y3BqEFNmJI8Gjf5EsoSVXa8HYs3GRpwMLWBn8lhjQaDPdhoeWmNhHE7U00POvke
	LmtzAfKwyZmXSqqzwK9AcnCloHprRA58THfDZ6jMc4y/ope66g6eKZvkcva2j49uLoI6mKSFsJT
	iF7ciPpxUdbmSPkB5kYH7kaXmCPJopzOduFvjYPbIw0qZSjh2FK13l0KvNhNQ9O+/uNq/PDO+jf
	++m2qfepiEfZ/JXEg2krCO+JyXFRmPyuL3xlRLxZDSlngdOlAUfcUzYYJpAC1enPbsKXNA1HElJ
	3zJzb2UsBaPlsMt2JK/VTSGGEsLrS6QNayYbuluv7ERMenZjnCRlpFihqoyJWHYS+oB92rQwVKA
	5nEuTiUmt1+3Vpk11+kwPKFk7xEbEci3tm0K/ry6DYG1qg0j0ezV+QEXf6TNhEt4d0KNxPkz40H
	uVEpvWzYIDLTNn+fV0RhrMxA=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7637:250a with SMTP id a92af1059eb24-1bc0788f60bmr599636c88.8.1797483412689;
        Wed, 16 Dec 2026 20:56:52 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm15636314c88.14.2026.12.16.20.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:56:52 -0800 (PST)
From: 78syh <choam2426@78researchlab.com>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: v9fs@lists.linux.dev,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] 9p/trans_virtio: fix request refcount underflow on interrupted ring wait
Date: Thu, 17 Dec 2026 13:56:21 +0900
Message-ID: <20261217045621.287964-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

From: Yonghun Shin <choam2426@78researchlab.com>

p9_virtio_zc_request() marks the request REQ_STATUS_SENT before it
tries to add it to the virtqueue. If the ring is full, it sleeps in
io_wait_event_killable() waiting for ring space. When that wait is
interrupted by a fatal signal, the request was never queued, so the
error path drops the transport's ("reply") reference because no reply
will ever come.

The caller, p9_client_zc_rpc(), then sees -ERESTARTSYS on a connected
client and calls p9_client_flush(). Since the status is still
REQ_STATUS_SENT, p9_client_flush() calls p9_virtio_cancelled(), which
drops the same reply reference a second time. The caller finally drops
its own reference in the reterr path, so the request takes three puts
for two references:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:37 at refcount_warn_saturate+0xad/0xe0
  Call Trace:
   p9_req_put+0x18a/0x1f0
   p9_client_zc_rpc.constprop.0+0x32d/0x810
   ...

The second put frees the request back to p9_req_cache, so the last put
runs on a freed object. If the object was reallocated for a new request
in between, the stale put drops a reference of that new request and
frees it while it is still in flight.

No special privilege is needed: an unprivileged user with read access
to a virtio 9p mount can fill the ring with concurrent zero-copy reads
from many threads and SIGKILL threads waiting for ring space.

Only mark the request as sent once it has actually been added to the
virtqueue. This is done under chan->lock, which req_done() also takes,
so a reply cannot be processed before the status is set. An
interrupted ring wait now leaves the status at REQ_STATUS_ALLOC, so
p9_client_flush() does not call ->cancelled() and the reply reference
is dropped exactly once, by the error path in p9_virtio_zc_request().

Tested on current mainline (7.4-rc7+) with KASAN and a QEMU 10.0
virtio-9p share, running the reproducer as uid 1000. Without this patch
the refcount underflow warning triggered in 2 out of 2 runs. With it,
3 runs (1300 kill rounds in total) produced no warning and every
reader exited.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: 728356dedeff ("9p: Add refcount to p9_req_t")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 net/9p/trans_virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3eb..efd642c6b 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -467,7 +467,6 @@ p9_virtio_zc_request(struct p9_client *client, struct p9_req_t *req,
 			inlen = n;
 		}
 	}
-	WRITE_ONCE(req->status, REQ_STATUS_SENT);
 req_retry_pinned:
 	spin_lock_irqsave(&chan->lock, flags);
 
@@ -526,6 +525,7 @@ p9_virtio_zc_request(struct p9_client *client, struct p9_req_t *req,
 			goto err_out;
 		}
 	}
+	WRITE_ONCE(req->status, REQ_STATUS_SENT);
 	virtqueue_kick(chan->vq);
 	spin_unlock_irqrestore(&chan->lock, flags);
 	kicked = 1;
-- 
2.47.3

