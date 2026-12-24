Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123240;
	b=iW9RAw2UI6sqcomC8sBRMSFMaiFgJxOiR8HSdvVmnBlb2EXoS3caR/lFTs5e7w0/bviE
	 TetO36a2J1H8rEHo9nHMaIUrD/I/l7M3ewDcYKktTtsTmMMMafudXONX7md3aOnmyYRjn
	 yifJsuWcjbwAN/UnjnnnwfKraJbfiEElN+g3oJqsMrc+2LBAnUHAYJ0upgwq0dYAUMRTI
	 zKCOWY8bf+xzc0YTMWN0Qm/pgsqlB8j8JPPjNQmkxrqbmLflENy+qgziVXd8YN2TAADek
	 XpIAwi2NYbgMDayDEuPQqRCDTftAf5B7+QcmFblCbzDR1GR3B5O6+2/W4Vljo9XaAIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+l7FA55oJ2egPFBJlMA8JKFLUqoCbrybkbcFwlLBisY=;
	b=b5Wnem4aY6BsHyfVBGdv7niaLMBaCi0chqb+m2tvkZAvdQLlWp+E0a6vZtHt0QwFPM4S
	 CMwL63v3+iERVH6uKFuk/Y8z8V/BvbaDqOjFieDVFlrYFg2ql3+5zSkeA1lqHgLwmsest
	 NfRFbHe08hARb1J4loolSQaPzTyxQGIQFEsNaRsLWwWA3Pn/7sODrIJb9+xFjwreEqnC+
	 XxY0/33BrfQjtS6pzEiUwcI5yRSNgFpiZPgoKHhSFLeECr/lQFpDTcVJCcT7vrfcjY7yq
	 XmhfXqJQuOXUT+Ap9iA8oogAxSEIBdAoG2s5G/iDL5gMx8vovcyEVRviTxIR7q0mVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4QA5gRk;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABC5606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4QA5gRk
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so3259082c88.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798123239; x=1798728039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l7FA55oJ2egPFBJlMA8JKFLUqoCbrybkbcFwlLBisY=;
        b=g4QA5gRkkwr90ux5abuAbWTDsTxKIjnj/qdl0jygQ7nmcDPyw7JXRUDVf5Vk+RXUEj
         xwE8LS1JgAvT3+aAWh31ajqtNAaUypL+OhepFtDLxY56/yH65sxJt9K9yude8SgLRWCX
         wbTy4tRl8Z1l+CNomUnJ0rLCzZZp9YjdXWX92aKzJrFq5oqhDQ8BgoE9q+GXjc1+s2DZ
         Fx6JPn/lQzFbYKvbIf+XL0NeDKSIga+cfgqw6Iu1wZoDKyx+QAC7XN1VyUwuZKtRz8lX
         4uwjkFhHk95wrpxy3S0/qzegMYV5pEXCxVd8uigryDhNH54lk02EYoB0F3p+hvSh7M/v
         UebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798123239; x=1798728039;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l7FA55oJ2egPFBJlMA8JKFLUqoCbrybkbcFwlLBisY=;
        b=BPGnAvBTQGuM5/1u1udwq+rfG5+lvh4veBSuVzJMi3kV2XjX24mkexlrghY3/5Khtq
         LPjnNG7y5KzTIa9kKABxRzsOefw+Mni4zODqHYf6d/n5cRrdMiw8FuwUA1H98j/nSaIl
         0A/diIrcGgw2lASFbyOKlKSpfZjxrPCqXYkEbMHiR+h5rc+Aege/996P44yxUwelnvOh
         BxbHe/BKmLQkutHzKbN5IUWCjkJGOwsUFIDkTl021fQJwXQQ/hnZkgpwbCpjQc7FFM4l
         Efqt9OBvaZUMqsbLMc+RmaaRPevguwnNnFSpjztIWdq/xw8N2hXOImMoNMXLcGdG5bXh
         nfzw==
X-Forwarded-Encrypted: i=1; AL+hErGn1ENpZ3ZkLs+uxUfdBffhnN3c2Nz/jHjmCJS8Lsvu6fMHAWQWU9LpnYg3maks9p0KhBDWeg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpLNgga02vqLhhnELVY5EfYpNZsdgiFC9sJ7n9frKwkdsCq4Zt
	V5RECI5wdfhJkvw0MDLtpkVzwP0tPPUkW566zZ/cn2OGh9XSd44bTN1i/8KCQZzZ7rns
X-Gm-Gg: AZFdTZcbooN5FGVrEXCGSP6J4+ZNRPGfx/evuhCvu+I7wJCtuqq4yNvD7LXdtObUcrt
	Ej+T8BGSJWgbIo2Kb9lN9/HVf400jQ1ZgbXV9tQYM5i8MifRag127HC+MsZACY00BdrDu6ITiHr
	hDblY3z2tAiFdq9CXRtOJgVpMqH/GdGeJSjvzZWp29sZOgKKm0C8ksvpHBLJ6u77kJDHD7w7qe9
	vsN9bpRyW5IUuVLLwsL1pwPsr+PK/tib47QzKaZDW5+V0MJ/7etHPdbA7p22m51KY3uspMC3GZu
	WCNIL17CnRKwkhKoKvJYDZdvEe2EDgOXoizj1J1uT07nyGtWDh3K3Vk2J3UcwlSMKV/ZZTJgSaT
	O2uixOTnsVBaW8IW4djRhoaYaNnrVC6ZAF3fHhvpS/5nm32J9ZkSLJb2UhykJTQbEedTvBiRoYg
	2+HeKcrKS2zIk/vBDb+UilPu/KKZlpwnC8fF4yQlgE7Ar7HXjZMBX3uszO83WcMIlRCTT4WVf4d
	RGAIIhpXMxvEPSXBSRUdsuQXomRa/9KPxxVgukA+ZT0aRc7Fw4tWqle+IBJ6aeS8BOGdSlzxbrM
	K1QjdXsmIvDbqBWjSMjOYZtBUshfH5JtXxYGDUhfCjI8btrt7lstrU095wvC
X-Received: by 2002:a05:701a:cc9b:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1c9b6885de6mr8940977c88.17.1798123238416;
        Thu, 24 Dec 2026 06:40:38 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.124])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49401498c88.13.2026.12.24.06.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:40:38 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_printer: return the request to the free list on disable
Date: Thu, 24 Dec 2026 16:40:37 +0200
Message-Id: <20261224144037.1312-1-zeroxjacks@gmail.com>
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

printer_write() removes a request from dev->tx_reqs, drops dev->lock,
and copies data to it. If the interface goes away during the copy,
printer_reset_interface() sets dev->interface to -1 and the writer
jumps to out_disabled. The request is then on neither tx_reqs nor
tx_reqs_active, so no completion can reach it and
printer_func_unbind() frees only requests it finds on a list.

After q_len such losses, tx_reqs is empty and later blocking writes
cannot obtain a request. Reinsert the request into tx_reqs in the
disabled-interface branch before returning -ENODEV.

The disabled state is set by printer_func_disable() and by
set_interface() from printer_func_set_alt() during alt-setting
changes. A soft reset is separate: printer_soft_reset() sets
reset_printer, which the earlier check handles by returning the
request.

This change only covers the disabled-interface branch.
printer_func_unbind() does not take dev->lock or lock_printer_io while
draining tx_reqs, so an in-flight writer can reinsert its request after
the sweep; that interleaving can still leak the request. An open file
keeps dev alive with its kref until release, so this window does not
free dev under the writer.

Testing used commit 36727e33dc6a ("myri10ge: fix arm64 build error")
with KASAN and DEBUG_LIST on dummy_hcd. A 20 ms delay injected between
20 ms delay injected between the copy and lock reacquisition produced
10 abandoned requests without the change. With it, the requeue branch
ran 245 times, every request returned, and writes kept completing. The
unbind interleaving was not tested, and no physical UDC was tested.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

---

When printer_write() loses the interface during user-copy, the request
has left tx_reqs but has not entered tx_reqs_active. This change
requeues it when the writer sees dev->interface < 0. The targeted
KASAN/DEBUG_LIST dummy_hcd test found 10 abandoned requests unpatched
and returned 245 in patched runs. The unbind sweep remains outside this
fix, and no physical UDC test was run.

 drivers/usb/gadget/function/f_printer.c | 4 +++-
 3 insertions(+), 1 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..7981d9e 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -684,8 +684,10 @@
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
+		if (dev->interface < 0) {
+			list_add(&req->list, &dev->tx_reqs);
 			goto out_disabled;
+		}
 
 		list_add(&req->list, &dev->tx_reqs_active);
 
-- 
2.34.1
