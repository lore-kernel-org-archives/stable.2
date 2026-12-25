Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224344;
	b=jpzFu9VLku4LXdsQ94j7h5xx+uIntSpzBmTGx7z7TPSsuNcuz+uaUxVfLKqPnvFeMccM
	 9RmaLThRSBK72EddnX56EGEuIOeJQSGp+JOw0z80EsfypL2jrhbrIwSD3tDWpkh5NLlkg
	 Fte+j1/AYwWxek9nokAHvEGpaXMko3hnHUie7P1OXk529Gk/zRYPjmFXDdZ6XqI4CAb1s
	 cydUvQVLwg5NSTsLR46u2X6EwBZ4Gr78ch7bJ7vGHrBrd0O7xNwLsmbBSqRjX2HnAAuz2
	 ibAR97q1hBDcD9RCqn0ERbL9svilrbcM09q1YFFCyrT9yEvj9FhuLdh+w6xIvXM94ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JZ5ZGL3oBXfXIBRDUDfot2dlJSwKxdrOsATBNkBJmWQ=;
	b=uDnLqXQ95XGB7wsWWi1BKcpL2lzL0NCmSrboH9ms6LXHBC3UGeHptv5vLIyg3VbcsqKa
	 jtzrWp9dNsttIIq2emdCsNhHF1+zu07/wX7xx1l+8SxCkWe3IyTXibUeuY5i1e+O4n1bU
	 viFzvx8Za2j9MtnECV3Sde+F+cDE+9EkMmDwiy7c73hGxgNJKUYEE97YT5HAhZNOVXhpi
	 fphlZtaGgNmMAhokwp8sg+2ruBneGw6RS3/Hrd++whOqtJ2IixMsu50UUdbaLgNWJTHqD
	 2CbpDH3pbpJX6F3zqF+bshw96xl6OXVW8H/UdYO57aTF/Mz4Dp77GKDt12R4d31dzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzDxTPLA;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE5A606A327
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 18:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE5A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzDxTPLA
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so4990023eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224343; x=1798829143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JZ5ZGL3oBXfXIBRDUDfot2dlJSwKxdrOsATBNkBJmWQ=;
        b=zzDxTPLARANgn8mBjkp08oskZmHjBCX5QTfabeGVyFeef8xHe7pGajJY8ctGNraq+L
         B+MI2ozT6SqBbSnuEo8sxMTpaxSST/HwjXpsFU6DBK5Be3xHW2uZEPwxcImebwnLcjEI
         96oD3L62naay70MuLxnZ/fHDQzIHN/OUN75zRPLfTF/gjeRmlOVqx+McWIgA7370K6ix
         I5llERlFOaausvLTN4oryMjCHu7JO5KEzKkScUqFT8Vm7w14d3w1WTm8LYCsMgEFsaaI
         8gv0L6bCBSQGGEJvhPZqAhPaKRny/MQ8ie+OwjDu5cll3xpWnKieX2xuF5oywV27ZClG
         PaJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224343; x=1798829143;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5ZGL3oBXfXIBRDUDfot2dlJSwKxdrOsATBNkBJmWQ=;
        b=Q/xLmV47hMR9AEJZvDuikhqFjMx8cBUcLl2Zx9x/G7aFKvdqWZsSdT+LA4sE9c1S7s
         r8wwx6hGdBu3moVRAsDJ+ryu6pFitoWZjU0apNkUrXYvztYEqlQaf+F7nQz+nYbc1xaO
         47lcj0EUXwheRktojqIw4jPHKoaat53397xZfYG44GIVA4HextmlOJQicP599/t8tEmG
         hAOV5C/EiP1KGFaWnSDIe4eTATKuA5FxgrIDIjz3xNQx2n2mbjCJ5LA7oqDf/yxreIu4
         qUR7IiC3KJjYRspiXighzr7Cf0QRQ3h5rVkPbV1QnC+uz+Tqp1Q6I4hZz6mst3Teu1Sr
         srRQ==
X-Forwarded-Encrypted: i=1; AL+hErFVN6isMwl6/V6Xrw2HPCi2QY/VbwyL0AlARYDxvjawKAm2VLwAE5TsEbGT6Wukpg1FkbIA17o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxwZyIPOcFU5d7lkoGSoRZb+40zH/QAwKxiaLcOx+Agk25zggd
	aOCtclMhoEJmLsLV/8MTiY0D9aOjc/y/cc3wotTXU8MChCf5RJ9s9H8=
X-Gm-Gg: AZFdTZcVkTcAg/r/UKrZv1+75zESsr2U7GdZ6u3qbw1V6/afZsoYFnKh6cnIJFhF3K5
	dPd6fGtVn9VGrD9Gd03G8/CQfewVVSaewUPqD79cg6UQoO4npmAyvChyyMjaM9BgOgvnsUhe5X+
	6mwF7HSsWRNK9Z75OeVJ717Rox5dM0ebsDtxm7Ny2RpdX92KMCSYruzvbPr24OFZUOSfF9DEe0K
	VsMnZm2/GbAtTwSb1ol89Jtf4wA9AHfbEvSn4t8+gf7Lxv6a2C1ZbsNp4lgjx08WnoGbE+IEyDE
	EeMhSVpc4NuE2YjtboeQCvY+05BMDibAHp/ZlGhmDXR8zXK09WtFJsq6wj8LGucbQt2n6Ik1/xO
	TCiyWm2lrc6ROKOp/IdL88jMbsU+piXRTFq9+ANyjB5aPnSXvdff43tjujCcuoRbwWpeSwIGmP9
	C339qhC9yIQ9d7wRVNEqGjKrz35yszIgFiaQ5SA7/S9o/NBW6DB52tbZmM6tCO9s8xlOBB1v6WF
	FcaZaXUaMa2pRA14DdpNPvsA0F/s+lor1uLLkKFcWQ2eOzQJMVi3r+LGoZGDTJFEpLbUycIfjv+
	mg+ZyCIhgEtfgfQSu+MMLUDBsOpAU6X+TjbaYVdvsfqlIfU=
X-Received: by 2002:a05:7301:3c0c:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38b278d355cmr16042492eec.23.1798224342973;
        Fri, 25 Dec 2026 10:45:42 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm21425984eec.12.2026.12.25.10.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:42 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.5642-3-zeroxjacks@gmail.com>
In-Reply-To: <1798224336.9820-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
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

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader leaves through out_disabled with
that request still in the local, and printer_func_unbind() frees only
the requests it finds on a list.  The request and its buffer are lost,
and after q_len of them rx_reqs stays empty: setup_rx_reqs() has
nothing to queue, rx_complete() has nothing to complete, and reads stop
returning data.

Put the request back on rx_reqs where the copy loop can leave with it
held.  The wait before the loop cannot leave with a request in the
local: it is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not.

printer_func_unbind() does free dev->current_rx_req; what it misses is
the local, because printer_read() cleared the device's pointer when it
took the request over.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index e0df46e..59424ac 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -547,8 +547,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so current_rx_req is on no list.  Hand it back for
+		 * unbind to free, as the write side does above.
+		 */
+		if (dev->interface < 0) {
+			list_add(&current_rx_req->list, &dev->rx_reqs);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			mutex_unlock(&dev->lock_printer_io);
+			return -ENODEV;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;
-- 
2.34.1


