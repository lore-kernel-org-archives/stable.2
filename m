Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521085;
	b=J+ZBXCiVpEfQeUUgkSKZjOI3+hiMv97Yu3UA5RfSZa395wVCU+5+BJ93/YZBRoFa/gfd
	 NCdgJ08Jy7TMz9PsmUPtRWR0sZlV9acgi/wVcLOXn+RT3dfm7xNZkX1I0IzbZKpd2Odfz
	 9Bj732vAcWRX3Yrd2Ao3joGpYHa/6s4g8My6WJunYhzB3lNbFWOjj2g0DE8NPazgw1Xa/
	 wf2cFj5hGH5VMVzALDhlUOe8rNoeePiHwrTljvB/ivxzMnpQzwi4ifmkgP68kv6qcXOmm
	 PVd0pHtZKs0WU44XtGSXNSWWaow1gdCbGhmN6LMm4k3HJsupO0+joIYbAq1FBvrk9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R4qnsa3wDZ/J/RebYHinHgrw8TLVL5iyK/l8EHVkVPc=;
	b=Fud/Rc/+/4Cnxi9FeCPgHGcUyIKhDXg3so7MooumMqDOcR9YKYYrx4W+p78gS3iC2Unv
	 NxGZDNSjv8HFxKDMUqBkbscUl3I93XEciOKWNIOXnEN+tiIa9rWK0Tns3a54mQ9OqFr2u
	 XGFozsrXdt6l1/clP8WM6tbV7z7KIJZ/11+k55CSZ8whF+q+byp7+qBVIYu9IhJUN1tK4
	 2KisY5ZRNTfzzz+xTJnJaRkO7d1Cr9m9WF4wYfh435ihWT4LdJ/Ev+fjuJ/H/89Ougsce
	 E2gXYCiCx6kq9GZjpDxB9s7AQMEWmYZ2Ry22ZnSlIgXG6yfNlIk6CQKhsyYTVMpI7Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X3+uUM/s";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BE2606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3+uUM/s
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so9094085e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521084; x=1798125884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R4qnsa3wDZ/J/RebYHinHgrw8TLVL5iyK/l8EHVkVPc=;
        b=X3+uUM/s1ZLBFzQNgxWT9q+YCKf+pfOoG5D/C2FTDHIRM/BfXw3HtxVzQUU3m4l0wI
         kNOXKycelLHxQo9VGDVOmp1tM0l7pIIUoUdOZX9jZI01ACvumecTJL+DN/TGqo1s4ed5
         cQfBCOlwGaoE1l9Vj4WJ89Q8rzP9J2PNRWB03Im5SWUPm3BdqiGMPs4aSkCGK8cM2xy1
         ufmxcctihNzQ6zQdXIIOPujekuzACgXBRz32alhMQSJHdn7YgWPLcDfjN/p/pQuqaTsy
         rEVVlk0utDYn6b2sK8jwRCWzXc63i45E60P1kXrQz+WUaCzLtSiV3lOT2TVNwWg0eSVX
         5khw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521084; x=1798125884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4qnsa3wDZ/J/RebYHinHgrw8TLVL5iyK/l8EHVkVPc=;
        b=Stp0yUe7RSsPSXIWZk98mXFxhRa8QQWNBB79H+du3UFpaT9iEQi/YYicoYf7YgmUm1
         PxbsGr2JXUYTdcNYWXcoGfK4jyoPvqhtfpxX5Idz8LXtXhaTzhbY5Qx1k02UuYFbeHrw
         Zj0Rua/HXMQcXv86RJ858xKnL/FCnZDBNasYuFArSnhFFyOEYGbxEsm0vdBQnC9PKug1
         Ikm5kcZm4tp7uUF7TFPVv+3XCqbPmBpH6gchbDIH5XWai5bBH/dBuJIVWhMH4PE1TXJK
         gYwXoM9WNWAFtoBSdwbSEWQNhY6y5Twv/lLF6C/OMdKtZKcnGwd6nHaasVvQGe846qa2
         XkyQ==
X-Forwarded-Encrypted: i=1; AL+hErHdMx7oJ+PV/H21zcK+eHUF8b6r4PxvgQxrJ5YyTS2Q9Izon0gy7IekJMxXSP9WJiu/2FEtQJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0V+cKB363V9yVeKNreYC+h11Ol/IANNfaA3T17SA7GG+4J79p
	Bc2hmcqAOjOoLq+sk0WIh+D4jkm6Hc+45Hk1h3vbEE68KW5RcnSRfOA=
X-Gm-Gg: AZFdTZeC0zcht3Lh3ESCSCcgu8qF00Bs7KNYNb8MBxtLqAwbAqElN/L6TcKFptTBSwf
	fNbRiwmaHueDhzL1vWVmJ/1anhFPstg9l+Vs0TJ3qKp7wlyxc2vvgUyVmEMrNsB5sbBr7K2XVuR
	RFRPg3jkaQu73IEQ1YWnQ7QBHF1jRcWS1kV01kK2LMIGhxK5nRVlfEAgyMmiPp84vQD+h72Np2c
	hjXplmXpT0Qpfhz9w3rkMZV+xKN7JJd2Y9gGXOn/rCH7r/c7OZBRoSf1tnbKZlTKztx+DR12J80
	yVZGZUyvnKoyusxpmO1yuHCu4twTFf4zioAFBrWNXRo8x+T4dlQeSyBfPuBgeXP87th9o8fINAn
	hMfTL3hYixvVwPkIdeEgmh90QI0ZO/gE5GRn48ro/xKJdvF3OseWdZNrtdDP6svjRXjwo/SEna5
	rACcHc6ta2dSLhP3KP6dsbgqTkb1g3iY96lpPcfEsS2Fc0XujJ9bWxnnEFePm+QfrijNV4x2jRT
	NbTWIScIkwnEs/nF+gGXxNXgQe2RHtzfMAGZDj7j4/b6Gj/J59J8wiHNdPejRV+dKTPw+sjQUqi
	BrjaN/IYemJvJscAd1K+TXpurHgKh69Uezj+
X-Received: by 2002:a05:600c:198c:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd9e0dabdcmr42699235e9.29.1797521083587;
        Thu, 17 Dec 2026 07:24:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eade3d8b76sm11209791f8f.2.2026.12.17.07.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:24:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	maheshb@google.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Date: Thu, 17 Dec 2026 15:24:34 +0000
Message-ID: <20261217152434.3619277-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

On 32-bit x86, THREAD_SIZE is 8K and VMAP_STACK is not supported.
Virtual network devices (ipvlan, macvlan, bonding) combined with packet
forwarding configurations such as IPVS NAT create a legitimate xmit
recursion loop:

  __dev_queue_xmit -> dev_hard_start_xmit -> ipvlan_start_xmit
  -> ipvlan_queue_xmit -> ipvlan_process_outbound -> ip_local_out
  -> nf_hook (IPVS) -> ip_vs_in_hook -> ip_vs_nat_xmit -> ip_output
  -> ip_finish_output2 -> neigh_resolve_output -> __dev_queue_xmit

Each recursion level consumes ~1.4K of stack across the 17-function
xmit path.  XMIT_RECURSION_LIMIT is 8, so the check fires after 9
entries: 9 * 1.4K + ~2K initial chain = 14.6K, far exceeding the 8K
thread stack.  Without VMAP_STACK there is no guard page, so the
overflow silently corrupts adjacent memory.

An unprivileged user can trigger this from a user namespace with
CAP_NET_ADMIN by creating an ipvlan L3 device, adding an IPVS NAT
service, and sending a packet into the resulting routing loop.

Reduce XMIT_RECURSION_LIMIT to 4 when THREAD_SIZE is 8K or less.

Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 include/linux/netdevice.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6c0c38d8884a4..a2a9722a1a583 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3693,7 +3693,7 @@ struct page_pool_bh {
 };
 DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
 
-#ifdef CONFIG_KASAN
+#if defined(CONFIG_KASAN) || THREAD_SIZE <= 8192
 #define XMIT_RECURSION_LIMIT	4
 #else
 #define XMIT_RECURSION_LIMIT	8
-- 
2.47.3

