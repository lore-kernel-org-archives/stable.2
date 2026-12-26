Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284052;
	b=HsaR/sF6bbHnqCE036/SKUPE0wgAeBk23+vAg3yGB0+vHGeo5MdNeRH94JEgyu5kt6dh
	 nW5eMi8UMGaAKuWmdbdy4DP6DrrzOGq5UlqcuTrblQbaLkZ36V8g0phfvMzOPu65oXmaw
	 76144e0RtkdA0g+2BKJ8NpCH7tBmjCYROwYJ89wXkohgFKkzp76MNLV8EG2ZlRT2w+919
	 NG5/zlXR50zgcleDvSAD4uZD6oEPNCAiW4f5w4vANEPvo7MmJBomk7boYZwDBHsIb6uZZ
	 dQgroXvNn/tO7OU/2mIaow2+CXCXdfw7Vs7u/4bz9P4/RXWpvonM4yXEZiOMEeJWr+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mS0c6iLp/eSDAhP3qNZYL8Tr6/koIvoM4wu/SSP9dRk=;
	b=eSA+UhkKGV3O4BOzckmHokODPiYjuMGJyqb3PU6VLdvNQCoSni7S436kN+a6QE8NEsSB
	 zmRdiyyh09XcvcF+I5azMSY1Gi+S0HZ68LHt23fPNAWB0pA5ObRQKF0Y96X46GCPvkCRG
	 JroJ4de8diOgzYit+FCdQRNiVo5AiU37mzSijB8F8U6BtwjTodVoxH6tn/bZugR5flt9R
	 FniEkoqrqWGdR3d7xpbXocXrIHBDP46icuEIp915L3uyfCGaWGCtiAKbdzXlobIgZ4e3m
	 0q4Vk4yGDWO+Zm0Iy7pCIfnzAb5IxtSDTCHT4yfionUmPmt06M1oVBFYch3Nj2ayHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9gCpyj7;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B0606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9gCpyj7
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so2311545eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284051; x=1798888851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mS0c6iLp/eSDAhP3qNZYL8Tr6/koIvoM4wu/SSP9dRk=;
        b=F9gCpyj7S0fCQpmtX+pkoSnMWRkHPrJtqfJb0WhvGP+q41hMjCEA7ZHR/4tqVbVqHu
         fcN7pB4NlKGQ4R8g2hLxuJVtS/Rc6WyFWR8f5Y8lFchUslcyQ1+ER5HfhYBhjaNoiKqm
         KLPnGqw1mPijn18cgtd/+l2t8FBlyWf5N+QWLg3D0bGhxORlQUkXxqJy+e3/YEiYm0rl
         2WIv7em878e2sBAN6esZbQQzJINBHc5ORx1aAi1HYvUF9om0pw+pXdAkDcoCjUOTZqrZ
         MYI/C/LiFCx9EPHMU3HXeW5rP6KST1CvZcTpVIVzmXEganfaGho8a0rt0Pnv4J0elPS6
         nDwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284051; x=1798888851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mS0c6iLp/eSDAhP3qNZYL8Tr6/koIvoM4wu/SSP9dRk=;
        b=YyECzhOOvE6dWBQp3aFbhVM4Bo7UE2F7vZ5OxvQKqRH0o96KSzQqKYmGhGOnNsdLBd
         yEwSngfKMn9qtFCY/JXrFISMEfT2pAP6+I7ek7YDfu3TAIF44LNkD/H0O468GK90iTOa
         vgL/sY5AV9OXT6wXOm2ak09J1V6kmJgrGUExH+NgKvOstFn5BNOu5dnRbTpoZ3KDBFTZ
         /GK/7CAeUCyqkvjyav0L5d1Fa/ZIWXCQbI+2Yuqp6EecuxwnggtIH5c2qpBKWveNgCUd
         4jOOHvWCCwUB9rtcVh2LR9L0X7AE10uweqKPN+Z8p78O7xH5rcQMDxKlY3mTYUrRsQ7m
         BP1Q==
X-Forwarded-Encrypted: i=1; AL+hErGkiHhSa14MALgPZMuI/yV3RxQeD7dRcTLIUPxXSNZc1CyEp8c+GDlI9dfjSfSJ6ipePTpw2e8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4IcqDFJb6GKCiW9NvrceLdB2tm56r/GA2sYCXiS/YwsO14h3j
	9Nz+xgLr3Bm+6/0bLDM8nUQK5+6yb6ec2GQgkDuQ9MNG08ft+qYVMWo=
X-Gm-Gg: AZFdTZcrEVENuo1c1E54kojYZFGZ+fz+QRY6P87A++UeI9RaSRS229KmT+et53wXjUs
	7+nCE7+Adk/UPUs3E3zmf2q4yeWo2A/p466vO0xOA3twW4aIgAM3Tb7KCd71PZK9zOG3d3BOMMQ
	0OrplgM84fNZuokkDjfsrjZBX66jseDZXac3EdSJFu4I3LEjQV+2lLu+4HwsHFixNkP8wwj62kE
	LAd1hPEhwTRuabsTJXECSpCkmzemZpUf0cWuurJZtBUpshjA9tVUAYhsV6pjK+3iC9ZX1Yy48rr
	iNivKUBmcOE1WGMsNMmJQk0usT/MMPzAjNGYY/gYb9e7/1hphnKTy6D+F0z3sNWXrY76iVEaVzM
	jIIspFhnxfq2ykDxo6eBYhfJtZC0GHo6+/AKpQSE53Omao99sbJvB7hAKHUYwA0lgvWu3VP+9wp
	s1Q0XYwwpz+ytuvr5bycscGI32jAjcRiYB+qtdKHK+IJ6QoCUkOqsaZQtOYEJxJ3PwTA3/zJrdT
	Z4fkhv5s1WfwXLxiydQP8UbYsijEXWah9ha+st6/v/QB3WZYHvqdBbBsydG7/ECKVtdboPAQxDz
	KSna46mY9oLtGU2ETWkVrD/qfUj5Altli6MDdz1jdqLTlg==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr19968522eec.14.1798284051144;
        Sat, 26 Dec 2026 03:20:51 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm35858232eec.29.2026.12.26.03.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:50 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.9794-3-zeroxjacks@gmail.com>
In-Reply-To: <1798284044.7704-1-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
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
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 31e3469..8febe73 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -558,8 +558,17 @@ retry:
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so current_rx_req is on no list.  Hand it back for
+		 * unbind to free, the way printer_write() does.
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


