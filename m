Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412201;
	b=xR+6HXTgSDy5vMdCY6WXiz8Aoh50EP6gdWEVw/L5WqbRa58hmXawxbVl+DxWbu+RrwZg
	 3gaQMKW5BmkSDA7cesA8ewpbGz0eL8UpyK5PYaNqxJVtVAcEscRzO5cCkK+1TL6fHh9LV
	 Lg46XUYoFJs//m5vC+QuaKO8bVvhpDnvg1jvAH3Fh4rrNXoGEJxVPKeSJSknv8PYBsznk
	 yEaLjNgtX6I7YhFWYD90Eoco9IXnZkScavBdvQjkefTru8kU9YERHDGlKCeSLlHgS+PEx
	 KRJB5tsWSSjvtD8wBRhCq4lRNiFsSqW8x/W9ZI+Ujryd3Tx6H8M5uTbX3V5pCZfIrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Imh07Zky13b4/VW1SUk9T0fRuCNibpripC1Vi2R2xC0=;
	b=gtZfm7SM04k4OB8PBjRmOST6JHhIANDLDOHfrkV9IdLVg4cEgPV/XTnPJ1JrFuz9aYIj
	 sH0SJls9hULx8M0nl+SIwHgkf/FnzO4M2NOgzRwIAUVepqXyHOgzpbWkFqzzwFpv4yiTL
	 tPAK1HUZqApwF3RQtN5JWNNi+PnzxcF8fed3VANnKylrrGFINouwAjGCOXTF7lvNdSbGT
	 M44moRsFnqdQObDecvjoHloxHLQNjCvfduT/FQKLibkHpIGfH8AkqbYqVpqT+irS5DKIx
	 RAaF3idr+IC5zK4ZPO5Ecc5JbrKrIDbU5ynJUlW7c4WCjGohx8WtEX9zqliU4rv7ENA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViLtlY2l;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3189D606A33C
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3189D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViLtlY2l
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f717c964faso38280555ad.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412200; x=1799017000; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Imh07Zky13b4/VW1SUk9T0fRuCNibpripC1Vi2R2xC0=;
        b=ViLtlY2l0Jia9flYhnLijJ5dEfgnMs3GXnvs4A4Sxo9dDr7HIYvSBDw0vNvMgb4Yg3
         bqTASIqoA6W15U3+PZ4e3tG2CgvD3htjDNMjDvl0TTTnM7Y/lcVbh1dS7a8Cb+HHBaRH
         PJzM0AVo95W1Bfag0Arpcz2FsO8Y+gQ5a08zjUjeGsvPNkc3n1w10CzSqTkETzi0kw+L
         bIxrC586sJfDzP4Dkc4SmEV94yYrHkcj+ZzRJbKtP34jKufo1aFtRzfn3y/iaFV111bB
         kjlJQjjNj/SS+juDlMxhkh7D3yXu4HOB4lLXyuXToVng9n+HWITDtBCHrHsyyPQpE0d1
         x73A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412200; x=1799017000;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Imh07Zky13b4/VW1SUk9T0fRuCNibpripC1Vi2R2xC0=;
        b=JF7J1Bs/o55bOdJ3Wa/aGPA4g7oTLqjYJQ9OlAGKlIw3hY2P17KJ1elwlyFl1Nygah
         ymS0vK17QnYFUDGu4IPN/gnNB8uR2eQ/+bw4t4r6yqKjybqsTXAyzyEQWjbqZ5iJY4O5
         OOIQIQ3eQhSmK6CFVloOqb+nWwloVuHjgT4YVtJ0zcizb+tYEfmk6Ijj47LKoCsERmpd
         psIuogwq13cU6T8GHPkFN+QQaebpylJ802IaohDnjZVqrxIvY89TZkSJyINis1waTpwy
         wTN7uWLtffRgR9wQWAKqyixHqss41sfJGTNbgOiNH7KGU6eklQI2uZmjWyq040G+WpXd
         xq0A==
X-Forwarded-Encrypted: i=1; AL+hErHDuSk+Rx7W3jEV6ywVOdfpFKxGJrPTEOL+O5J18O1fJ/M6lVacwP16Ug0bw9if2T2N5rXvE/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj1CQdF/0Rw4lZGX1KvtYKhikZJ7o8Fzr/sNFODF30LJZBgYPf
	dnRyNzn4bBsDbIzB7ExfaFkp4A7oGSXaiL+uwwaNc7elHIJQ/IF93Kb50FciTc0u+mjm
X-Gm-Gg: AZFdTZcRTNmcQ5foAg0oIT2lUMREgIDQ4HyCKOsXC73bbSfeioDnvUbU/Q2JPhomNZx
	xWGKAut8HhHsovhw293e43KSLTnzPBFABw75ty0mzZ9pEg2R9ZrfP1oWJ8H+5gstRzIqLTu4x+2
	FpSnTc01qMPBoLV3Fsxc0bkHvd8HWrpgvlYBLndefghdP9xWp64+YXjR1cw1UWs/qyiO6Oaq5Uw
	4KpBYpDPzpdHmoTBnn/MZ37jxci0gtP0GdhvhNxgw9Kk6tmUyhKtNXfaR8DiyCqGJmt8A2wiQ/a
	CNZNu7aOvOiCUF2iaBpSOMlHXgPkF+i05JwkjvFJlf8PCW0BNQk7+tr2b8sjpaB1/T85V1Se4XR
	mwJt9epf0pOCy0vaB1FbQ7aBcQjGke3g1Df7zwFEdVSW44HK+x+TI6+kvzXeR7dV5ycCnQdHYLI
	QWxPoZCutnREfNNL4Scx2E3AieWMt157DKCbrw0lYGeQEFslbOniJt6SrpjZrC9QW7syz5+gcCo
	GF1RRhkyfq6hX0jB+vBYMPU6Cas9CA0Q6V0yVa5cFmSwnk5A5U9qX+K2mJXtGT/uofzRZeQDSzT
	+rRA3LNwuGWzVUcy1S5da8PyKTCjhd2rTcKBCWOOsXkA0YJ0JpKR6C/Rv60VxZdHBj0Q
X-Received: by 2002:a17:903:46cb:b0:2f7:39e5:48d2 with SMTP id d9443c01a7336-2f7722f972bmr142125675ad.13.1798412200407;
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: [PATCH v10 3/4] usb: gadget: f_printer: clear the receive request
 that unbind frees
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219813.1023.2540624832321129463@gmail.com>
In-Reply-To: <179841219812.1023.10450969136779101254@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

printer_func_unbind() frees dev->current_rx_req but leaves the pointer,
dev->current_rx_bytes and dev->current_rx_buf in the printer_dev, and
configfs keeps that structure across an unbind for the next bind.  A
read that stops with data left in the buffer, on a short copy or at the
end of the loop, leaves all three set, so the first read after a rebind
takes the freed request and the stale count, finds data that no longer
exists, and copies to userspace from the freed buffer before adding the
freed request to rx_reqs.

Clear all three where the request is freed, under dev->lock as
printer_read() reads them.

The three fields and the free that does not clear them came in with the
driver itself, and moved into this file unchanged when the function was
factored out.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
drivers/usb/gadget/function/f_printer.c | 10 +++++++---

Note for review: the receive side is where the use-after-free is shown.
With usblp on the host side and the gadget bound, a priming O_NONBLOCK
read on /dev/g_printer0 returns -EAGAIN, which is needed because
setup_rx_reqs() only runs from printer_read() and printer_poll(); the
host then writes 256 bytes, and the gadget reads 64 of them, which leaves
current_rx_req set with data still pending.  Unbinding the UDC frees that
request in printer_func_unbind().  Rebinding and reading again, on the
same kernel without the series, gives a KASAN slab-use-after-free in
_copy_to_user() from printer_read+0x387, with the object allocated by
printer_req_alloc() from printer_func_bind() and freed by kfree() from
printer_func_unbind().  With the series the same sequence is clean, with
no KASAN, no BUG and no WARNING, and the read after the rebind returns
-EAGAIN.

That run had all four patches applied, not this one on its own, because
this patch depends on the unbind rewrite in patch 1.  It is the only patch
that touches current_rx_req, current_rx_bytes and current_rx_buf, so the
result is attributable to it, but the run does not isolate it.

Runtime, on this text: none.  The run quoted above was made on the v7 and
v9 texts; in v10 the three fields are still cleared in the same dev->lock
section, which now also splices dev->rx_copy, and that was not run.
 drivers/usb/gadget/function/f_printer.c | 10 ++++++++++
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1671,7 +1671,7 @@
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1728,6 +1728,10 @@
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
 	list_splice_init(&dev->rx_copy, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1735,8 +1739,8 @@
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	if (cur)
+		printer_req_free(dev->out_ep, cur);
 
 	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);

-- 
2.43.0
