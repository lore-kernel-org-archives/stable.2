Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530407;
	b=pzAWMZXskzvNis4ispN4TLTl9HTPeL6cjEUbWQOc6idCKAwc4GG4z0z5qYhIveOLLqjj
	 o2XrwhQD2cTKpgSnibFZymf1QqfhsVxfFq8+eQH0CIFjB5q5MrZFcYN9BwTYJk5+gAI1W
	 WdoKySxIb5MV+UPlxW1EsLpZtiCnwcRDcdRwAaWRb+iDkKOiMqS1BAZU4yfLgQySpnAee
	 53x+Y/PeLyZyBaUt6FbuX6dzpZ5jyqTuRM/K4zrapEvUNxNSW5pxCxp2vyYhF1hE/3edg
	 cLhfk9RKSFgHxT3WxrhV01u3dQdRHERenWv4fNU4uIzc+jIxMvSrCGmQfSJkqaAmVVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyiTC7zuqPpp/XCGOg6QpOu+1NmFXAjenCaIQl/GxDM=;
	b=p88GWEpy+PBdaZysQgGIg3M6rP3tJ2vyF6Ee92Eylw+ruPnaUepQl1Ly/PHoVlJZw1r0
	 gQhjwxIF/r5+zaLUw4FZQRnnBqUSwjETzq9VqpmPz/A+6uYMcm4nMieMfnJ3N2pjJzyKH
	 X9AdWbIHnSk4vflR+M73H4o9LQM6OcD4CosGQgUeI6z6fwdc0CdVyysPWs8ya/b9k1Afz
	 IsxWH8qOeIU+7RMODcsIGLP6WgjgxX30yz19Gz7nsnJ3+N0sbTRvK0WKKr0PhBkrhM/sp
	 J3PU+6sVxcmmKLJSiTydR5TAPazp5TdcA41OqqPDaGf7YR2hcTglcihMfAyKxHTE/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7Mbi0Ka;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF909606A339
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF909606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7Mbi0Ka
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b439e37813so605863a91.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530406; x=1798135206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyiTC7zuqPpp/XCGOg6QpOu+1NmFXAjenCaIQl/GxDM=;
        b=X7Mbi0KaHDSj/FzFLuJ3Y/oc7OWx5jLBxIYAg6qPQBPUH3RWezgINBzHvN32CakPUE
         fIk/3wZQkNneEMEhpypJqvF4q9yx2VObdtDGGqq1l0oYzMj0B1bcZFSMsUX0vG1yTshr
         zxvdiusm7QXH3i2iwE41AKJSdh+cwuTpFqoATpdNdpY1/bKz47FWSpe4l8OKo06aRunA
         +MVPRWPwB5fEfqBqazS2eRIIARu0sjV92aDsklz5BFn96C7UYzSyb/lw12tCMRToozo4
         lN96NDNeX2GrW11f2Y7gk5C96H2Eg12K8P+mpPx6A+4nBeSZBGc1HNyNJnYo9MQstCF2
         fpxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530406; x=1798135206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyiTC7zuqPpp/XCGOg6QpOu+1NmFXAjenCaIQl/GxDM=;
        b=v0kO5wZaU1okIpQNbrN5c7CIX6W6ylFs896BRVcxjADer33ID31BlQmQh6jE6yelXi
         KDqqZOvRaAGcokJSw4ZNTg5pYgpS5ClOZLtS1r5SnhxE0oPDCSN44c48/uj5mZRna+XG
         rfkI0DGHX0dRRTXss5fT1P1ksfqT4ceRYugiCOlaAcqQXZarSzT07Tb8b28TFx8Zkl9/
         8eY1RqkZGBjEQHDPFW/X5qy1orV9pwB/TaAXsYft0Se6F4qGMlTCbEVU5JFK+abI7AoK
         KlQAdIRAixD2/5aS5nTSLtMj4UVoH9unIY8G8qIU+K3rbPcCA39bkAh8IGUcf19eSQWK
         pqcQ==
X-Forwarded-Encrypted: i=1; AL+hErHDMjNFUxABRlEVW3ORaNWDQyxPhw719Rhs6WhsOfhhiSbXvKP7OnBZxuBdHLcLzcL6I0z4zw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+3VMJL1sSO2N548+p0FJeRGL8LWTIrwu5ky8rWm4QMHzNyGHI
	rFV18mBTgGcNACXsehxZOUBBSZNVO1CQLyzeTh1+khCVta/CmmaOhI9x
X-Gm-Gg: AZFdTZf55+qzJeQ5Jue/gKpwSE31uEezi4cxp7zICFiFfdg347iSkPmCyUiQJeew016
	tDU9rX/81Z5ZUC7dyb+lW68/jBaWcBvSPFIIivg1+q66ub+HqOsHhasUbwL2aggQt+9nynjQmvE
	ypuxfxWdbjreU6jf00WTpalQMOhf2pcRTSVJRIbHkGlDRjGndP0BoJuPNDMCSnlUiPxzUDsXZE1
	ohCCD64Tx9yBnzUdGClm/t+dOd+bhNT9I0cXzAe/BAnTlbL7VeReQPWeQkOtkJnQh3yyj1OqMxt
	vw6imJgB0xT4dODekC0xYv8G3RheijKyVNSOHpirf2Z+hIk/r0X1TXuMp1h3LUqTUNaTR0Gjghe
	dLyjfURBpx+RYKGtVw28PS9bXsBrulNYsq7b1adzwKvAM3LAxpb9HpMlo3E++33UsgxJZIOA03T
	SFi0d3G970MUHyIj7Qm0SwvkacqnxA/wcF7iFnKUvu9Vn4Z7xfejsPW5BaLVO5wwO4gYODebKqj
	yxeloMmPpTIkOYGNydZpSULCiLTlTFNcNoeQnqMjTEFmquAhX71WzMk3F9rv0d73GVfW4ohdIKP
	1YBDQmQlmp3HvuNN79y1G7OxRICXMRCVDHmJanA/YpHs417owcVxB5LDrNzsVA==
X-Received: by 2002:a17:90b:55cb:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b96ff9b10amr1922709a91.40.1797530406043;
        Thu, 17 Dec 2026 10:00:06 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11370852a91.1.2026.12.17.10.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] usb: gadget: f_hid: free the previous IN request on repeated set_alt
Date: Thu, 17 Dec 2026 17:59:38 +0000
Message-ID: <20261217175938.485373-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

hidg_set_alt() allocates a new IN request and stores it in hidg->req
without looking at the old one. composite_setup() calls ->set_alt()
directly for SET_INTERFACE, without ->disable() in between, so a host
that sends SET_INTERFACE for the HID interface again while the function
is active loses the previous request and its buffer. hidg_disable() is
the only place that frees hidg->req.

Free the old request before replacing it, under write_spinlock and with
the same condition hidg_disable() uses: not while write_pending is set,
because a writer may still own the request.

Fixes: 749494b6bdbb ("usb: gadget: f_hid: fix: Move IN request allocation to set_alt()")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN + kmemleak + lockdep) with a hid function bound to
    dummy_hcd (report_length 8, no_out_endpoint=1). The host side detaches usbhid and
    sends USBDEVFS_SETINTERFACE(interface 0, alt 0) 200 times in a row, then unbinds
    the UDC and scans kmemleak twice:
    
      before: 200 of 200 succeeded, 266 kmemleak reports with hidg_set_alt() in the
              backtrace (usb_request from dummy_alloc_request() and its buffer,
              both allocated by alloc_ep_req() in hidg_set_alt())
      after:  200 of 200 succeeded, 0 kmemleak reports, no KASAN, BUG or WARNING
              output, and a write to /dev/hidg0 after the SET_INTERFACE loop still
              succeeds (the new request is usable)
    
    Not covered: a SET_INTERFACE that arrives while a write() to /dev/hidg0 is in
    flight (write_pending set). That case is deliberately left alone, as in
    hidg_disable(), because the writer owns the request.

 drivers/usb/gadget/function/f_hid.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 8f8247ac69e95..dd6caf3e7cf9f 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1121,6 +1121,13 @@ static int hidg_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 
 	if (hidg->in_ep != NULL) {
 		spin_lock_irqsave(&hidg->write_spinlock, flags);
+		/*
+		 * A repeated SET_INTERFACE reaches us without hidg_disable()
+		 * in between, so the request from the previous call is still
+		 * here. Free it unless a writer owns it, like hidg_disable().
+		 */
+		if (hidg->req && !hidg->write_pending)
+			free_ep_req(hidg->in_ep, hidg->req);
 		hidg->req = req_in;
 		hidg->write_pending = 0;
 		spin_unlock_irqrestore(&hidg->write_spinlock, flags);
-- 
2.43.0

