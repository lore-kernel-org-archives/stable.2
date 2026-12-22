Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944254;
	b=LA6PuHt2R2dN2jUJSI26aZsqTLBiMyjVFcC83WznpBSLkcIzUdAA8pO9pXYiB+BaXSXb
	 jcCtTEbOzMcSgI+aeRLG1hXrgD9aU8vI1a4dtH47b1qD5Ffa0j+Rq7TWC+EnX17iqpHNr
	 JvQwydA8UeIFG32aVNr65i22ZDpRcuBKZ2YyuAOM4J9NzKxnnRX0TWP5OQxP4TEhR0UBz
	 RcRqFnyvrdNCqnBa3MxI3ROO5yUlkoHBk7X0kt/OVq+JDxmme/I+oUIEsGm7iGGnmGfn1
	 YKZai6bOr/Yh/zAd0a4NkJJsNTbC+HvetpGyrEgEmGN3JZ4p3Yn1p7cLf9MG7XQ9veQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
	b=uIJQmXrFxLCjGxI8YviXLyTX0UHCDIo+EWCOQQ+WTIwR62EFpcXb5n0mkr7uDpTTCO5B
	 Zh9wMTG+4oN+ZeVNGfQc/GCxJbwBbqiPLUcHKx8Z1pRpkxT3MlYoy0iI6OimHvCpXOORh
	 7hldsZn9S8mt3D8X0wYEAqQxDJbiNdgtvAO56E9MHG8U4xVmG1VJg0DfcVFFa/pxvg/sV
	 NAFv63TkhBdPc4tDqWWXghSWQCr8KUDQ5BOsKaOdOZTp/58siMENBGCSukZmGkKP6dDUr
	 19ldZYfOTUgGHkCBR+tySv1VPfG23HIajBWB0rb54xniclJCQVRzuePtxO21BwVNU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QBp3rQ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E317E606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E317E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QBp3rQ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so340273a91.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944252; x=1798549052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=l7QBp3rQ21iKubyJNibGbHcWW8r4/BFXZrpMQJ4axiUrhO25Euq/jU51MUhJXRdojd
         HxqunhbQBzbGt2lQ1UGDVMck+ezItoWEUQcpscUZDBm9QXytMgSi+ORckhlFEp0dx7C0
         LipXvA24UJDEVg8+eRt5mp46/wv27KMj+kFxqr3Vht4OWz9OdVIj7Dq3W0+MYb5mxAqE
         6c03AuPHMTjhVQV6bzr8I4x3MfXWd+lHN7sjYF7nq4u+7ZQbler2hOScqfgSKuPflZgH
         9yNcSyXiVXIjKdqKykp8nldNLsYn8DJKQhM820Vr6DwKrlXvaKVp/sdpx/e/bI34o6zi
         Pvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944252; x=1798549052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=xrxiHTIenSUMHtDUMsjjBl7mdTR5JPg9xGPhq3Zq1eRsnEEWVQQWmJi/SEoZlai3iz
         pGiqaysPn1mZX7oZ3Fc+w85y02axD6v+2OKkcehaDEbZiNyZcot4QsiHQnqnHhiKp36Z
         lFbiGTERgpMM886MMO1v01KBeb24z1buPdLYWAnFAuVI6K6gXCgBVxzkkldCqDPB4usV
         XgTnOJn+wUasdbqURxu+usffjv6puAmeDeXAZ9BFAvtii7fAYoHJZPXHKfWeJbgJ4DNy
         NY1InYBG3hPLQHXUDnjq/FWWNS40HJswvr5Bu/z9i2nQWtoWqFAHdaGKKFPKcq9wF3Sc
         L0Pg==
X-Forwarded-Encrypted: i=1; AL+hErGoK2SR0D9FDjaegn1Urg/wgAiZXcGJCLu4/VWVyAeUmYLgovGTOfyhZJfrUHy/t+Yrb1FECpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm5BAP25+4NA1dZCb9nL8Sur8TrSrBXUynpeCzYZn+2yYtjQBE
	w7tmJ4S78HoBiwHrYAvgEB9efN++Ej5xMPic/iPVXSLM1QRr5ltw5Sw=
X-Gm-Gg: AZFdTZfk5JrhgM5tEP3K26RLkR6KnrCl6V96QGry696rW6BIfNdisyaGOwo7lHU3Jwo
	37UaKUei50fRMH2AwNXdrwNug4i40NlEBsZqMcWs5Uz9bFvuY2PVP88Y/7/60IPvKd1kAbHz0Xp
	BLZ8WW3wj6UBg5cEJa1NRi7k4ObN0EKXfPCNpwcj82lmLO8wNoKZDC0drO3CRWTBwdspkLshum+
	6jIeQN6o2QVKDi/p2Ecl27JMJvscby2ZsCXAIAzY6AqSl1tXpY+9BR5Pf+U7BS8wdZQYueCmy7C
	dxmOe8IAs8bmSueQsuAmLRhpqiW4d3KNrj3rKLelT9FWjjaDgBqH+DRFJznayy/XHprk4tv427T
	7altje9qehi2aOeBLNml2oG+01psrdHkOVc+GBYDyV8+21UwfX8DOuZdebfyCDnOI3lE86LymAW
	hE13AsYdJJn7qu21unOh5GByQbW3uYANNUTIa6Daszy2f+Ef8LH8ulo2ZvF3BWH11f2mvLVWuw5
	dsc6XZL4SsUdPGVXCUN9vF/3Ips2L+nxDbtHwZTt6efrG4EmCKy6n/16W8T248RN6/091tfQn3i
	STODH08et0miP8pof/bpKOa4ZSJwx2vJQXwVDtogS2DZlNkxLl/2FaMamCM6HaGWyPnWNt9mYc1
	y1AQ/UtEmuFQlD0lANBZmZ4aAGtAX2rrMRME=
X-Received: by 2002:a17:90b:2686:b0:3b9:8f72:7f03 with SMTP id 98e67ed59e1d1-3bbbbbc76e1mr1637190a91.56.1797944252090;
        Tue, 22 Dec 2026 04:57:32 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm16872084a91.16.2026.12.22.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:57:31 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: hvcs: check the tty_port_get() result in hvcs_get_by_index()
Date: Tue, 22 Dec 2026 20:57:26 +0800
Message-ID: <rc-900-20261210-vc-427-50f92d8d8a3a@gmail.com>
X-Mailer: git-send-email 2.50.1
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

hvcs_get_by_index() ignores the return value of tty_port_get(). An
hvcs_struct is unlinked from hvcs_structs only in hvcs_destruct_port(),
after its last port reference is gone, so an open that finds it in
that window takes no reference. hvcs_install() then uses the
hvcs_struct while hvcs_destruct_port() frees it, stores it in
tty->driver_data and later drops a reference it never took. Root can
hit this by removing a vty-server adapter (DLPAR or unbind) while
/dev/hvcsN with the same index is being opened.

Return the hvcs_struct only if tty_port_get() succeeded, so that
hvcs_install() fails with -ENODEV as it does for a missing adapter.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: powerpc64 (ppc64_defconfig), GCC 14.2, W=1, CONFIG_PPC64=y CONFIG_PPC_PSERIES=y CONFIG_HVC_CONSOLE=y CONFIG_HVCS=m (object only, no new warnings).
Not runtime-tested.
Trigger: an open of /dev/hvcsN racing the final tty_port_put() of the same hvcs_struct, e.g. root removing the vty-server adapter (DLPAR or unbind from hvcs); PowerVM LPARs hosting vty-server adapters only, narrow window, both sides normally need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/tty/hvc/hvcs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvcs.c b/drivers/tty/hvc/hvcs.c
index b94d59fa3627..43179072fb47 100644
--- a/drivers/tty/hvc/hvcs.c
+++ b/drivers/tty/hvc/hvcs.c
@@ -1037,16 +1037,21 @@ static int hvcs_enable_device(struct hvcs_struct *hvcsd, uint32_t unit_address,
 static struct hvcs_struct *hvcs_get_by_index(int index)
 {
 	struct hvcs_struct *hvcsd;
+	struct tty_port *port;
 	unsigned long flags;
 
 	spin_lock(&hvcs_structs_lock);
 	list_for_each_entry(hvcsd, &hvcs_structs, next) {
 		spin_lock_irqsave(&hvcsd->lock, flags);
 		if (hvcsd->index == index) {
-			tty_port_get(&hvcsd->port);
+			/*
+			 * hvcsd stays on hvcs_structs until hvcs_destruct_port(),
+			 * so its last reference may already be gone.
+			 */
+			port = tty_port_get(&hvcsd->port);
 			spin_unlock_irqrestore(&hvcsd->lock, flags);
 			spin_unlock(&hvcs_structs_lock);
-			return hvcsd;
+			return port ? hvcsd : NULL;
 		}
 		spin_unlock_irqrestore(&hvcsd->lock, flags);
 	}

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
