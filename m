Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306215;
	b=flnGRfTJNMOt9V6Vte5OZPW5rFn1mY/agt+l073HPTuKGaFjiuueAQ0HFoCJ+mAfNDZR
	 b5qa2RVui/bK60EJMko8Gou5z+aJKIy9SQcFtag3Hbfc7qe9isRVYHQ/5k6jmcTrV3e43
	 eJoNZIBcJwtWOwYe5GW9zfTUlzvE5QCQ2ModBNXHms+NkZ+qpnSUrAWXlLk4oak+LvBrE
	 fS6I6Gn3ixnVYa+UVV0QHY7xz7XJAoexxctBj/Da4/JQ63IooG4tQLmgnOLtyHx18cJn/
	 A05lFG9+M1AuS3v1Qie3UTvQ0vL2hUccAxShCV2r1+S/eTbY7TpaNxPn7El5M4L9xzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tm0Ssnse39be+u5cE7DIltiXSAXUJZZv+z0tgt9i/nw=;
	b=TER8Z2dfptrNr8LwTYLRfDiLkGuH/FE+tddrDsJF9PKTCGgVSUHu90k2CjCCXAvaH/23
	 kIcYVzLJ0Q2DYbaWZuBUdwFJhJsdhK36EGZjs5LJr5GlNYA9JtJimsXj5S5pb8hufDXhQ
	 3qoEG++mMQKfm14TYClMIHkgplMBZrcT9wF0eqTJA+ja/REvbKJgR3S0yjr9kpVMYvZGJ
	 wenIEzhch+Y+sU7RkF4iFiqMKIsi8SaOEbmaSWYEVO0gxqKt8s6PeslQ3nAaC6C/tQC78
	 qbpMlPv1DW23elyNK0PB9WjpklDck3fuLhVTMqB0HZ35O0R/9wTBS3uGPHx+aPimkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPuMQZHy;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4018606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4018606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPuMQZHy
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso6445699c88.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306214; x=1796911014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tm0Ssnse39be+u5cE7DIltiXSAXUJZZv+z0tgt9i/nw=;
        b=GPuMQZHy9mvmRFO1amkTx21PDp/NqDSCsgoVZ1LhwshBfBC2ltbxXYFvLrfVFCiTLR
         at6n0BUyM3DVhN8tF5P4MfeBWBwkUEucw5/hAx0iV7UEv2r69N8K+VMaH9XTdTyAaW0w
         yAowP5yJDnj8Rr85K0BAM+NLktY4iyHfU5KI3EcOK+GXh4W2o0fDJnZ+RzTHEj12o/h9
         zBwv3HJsG1HgfIRDXbQ75dh3h8cC47nSlACNWH9oqX6fVe7jY7r2PCphZVER2OOFObow
         yInMCfAVItWU7pXbRzq/UpWVmU2DbI2vNHh0ImLY6aK+PBHFAX7BbkcIss18I3OF6iqe
         nVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306214; x=1796911014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tm0Ssnse39be+u5cE7DIltiXSAXUJZZv+z0tgt9i/nw=;
        b=V0qbQWMysGS0mnr/c54OJX0m9CM2wgISNyOwq8UOsmHQNiYi2YAs4kSMzfueaki0Ms
         2o4BTav1LoeQv3ri2+zL4NgRqVaD+cQV5DBflDQ/IBfEyaiecRcmr38Z4da8a4gMzWHi
         Cv45Gm8c4TTrphsN7h1jQc1Cnz8h5Y6+hOCdGTpZBtBNPQUKwyJC9QvdtP8o1W0AYbND
         /v4/nELfhit55tqDi940VWqchRuD2mS1mfObid7UmWOmJQkrIeZD04OKtXWndgbVy7wv
         u3b3OzYDLZvdg097Imw7lkz7OgXVJ92auvQ5r/NkUtJWkXpDA5gQ1RdIOp53iRpeMsUv
         d+pg==
X-Gm-Message-State: APuU4Z+ZbmqsU6WYLAWhA8zxUwN0zpmxGg2HaG4UfuIfREDyl3XHH3AY
	Hj3BLOLupJJRdY8FEVm1++xJKqNxC7jF+wF7a0zMc9/wzcY1s/v1MBWQG7UjTEz+
X-Gm-Gg: AZFdTZcqVG2Nb0Et1RphI4uP31HRSTeTfSNMAx+ANRWjg9CPeJEfxUMgQaBnMYEtsw8
	ldz5eHkE9wUX7ZRwVZ864l0qA84f1f01KksN8oSsb9Ko7EVOBIwabuBMKBt0cbUzbDnpkI7I0Ej
	VueRyxX9b5ignUJqVg/L0mejrsnEVmTwV7gKtfuSk3/fxhVfIpAa4ZbmyMgvhntC2k70mXJRBUs
	j9ePavi29SR0JQ2PxBe5hUibgiFoSvdP5HdyYQFsdODCJJZWWiDfEZEEQRnklYiKdDXQTYSemZK
	2K4Qts3Uohcn/kvv9zApR7rVgnR5mzouKVkKOy8rHcVEjL/4UOaUwSdZ+U8RW936Bb4tnFQ5eQ4
	aFWaNi3KlkaqQLIo02Fb/FaUDY07+/lenn392f4Q+1CDdjY4Dj4MT35vwmbeoWdHed/dtCtefSP
	FxfsGT4Y2ShCFuQJ6eRK5IvBSDp/YM8iuooUttTOkakF5929A7kn790PiUrx7/TJYLl4P6ao9rW
	em/zCW2p8DVRne0Ja1f1dVL8XHTEfDQsigKNCYN1nOswfhu3EZw/Cgi6qVXys8p5l9zelTc4dEc
	itSppI1IG3fYGjGjVaE3MDFFJ+AfQ3khRPAtxJ9QaGq+
X-Received: by 2002:a05:7022:1587:b0:1b5:a243:198a with SMTP id a92af1059eb24-1b5a24319bamr21930273c88.18.1796306213776;
        Thu, 03 Dec 2026 05:56:53 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm99968858c88.3.2026.12.03.05.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:56:53 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: stable@vger.kernel.org
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1.y] gve: fix RX page refcount overflow from INT_MAX pagecnt_bias
Date: Thu,  3 Dec 2026 19:26:30 +0530
Message-ID: <20261203135630.637450-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <2026120250-sterility-identical-35f8@gregkh>
References: <2026120250-sterility-identical-35f8@gregkh>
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

commit 3946899dbeac2397fdd1727d74a3547d2b13caf3 upstream.

gve's GQI and DQO-QPL RX paths set every RX page's refcount to INT_MAX and
hand references to the stack by decrementing page_info->pagecnt_bias, to
avoid an atomic op per packet. This leaves no room for anyone else: while
a fresh page's buffer sits in an skb its refcount is already INT_MAX, so a
single get_page() from the stack overflows it to negative.

splice() of received TCP data into a pipe takes such a reference, and the
onward splice into a socket then fails: skb_splice_from_iter() sees
page_count() < 1, sendpage_ok() fails and the send returns -EIO (since
commit 2e910b95329c ("net: Add a function to splice pages into an
skbuff for MSG_SPLICE_PAGES")). tee() of the pipe fails with -EFAULT via
try_get_page(). On GQI the reuse check gve_rx_can_recycle_buffer() also
sees page_count() < pagecnt_bias, WARNs and calls gve_schedule_reset(),
so a task that merely pins a fresh RX page (e.g. holds spliced data in
an undrained tee() pipe) can reset the NIC.

Use USHRT_MAX in a u16, as igb, igc, ixgbe, i40e and hns3 do: the bias
only has to make the per-packet atomic rare, so a small value keeps
page_count() far below INT_MAX however many references the stack takes.
Refill by adding a fixed batch and setting the bias to it, which keeps
the rule `references = page_count() - bias` intact.

Refilling at 0 hands the driver's last reference to the consumer once
every USHRT_MAX handoffs rather than once every INT_MAX, which is only
safe because every consumer on these paths holds its reference until
the driver has recycled the buffer. The previous patch keeps it that
way by blocking XDP on DQO-QPL, so this one depends on it. Trees before
6.17, without commit d8a8ca14c937 ("gve: add XDP_TX and XDP_REDIRECT
support for DQ RDA"), still refuse XDP on every format but GQI-QPL in
verify_xdp_configuration(), so there this patch stands alone.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-8, 6.12) and in
DQO-RDA mode (GCE c3-standard-8, 6.12, where DQO-RDA still uses the
bias) with the help of relay.py -- a small splice(2) TCP proxy --
relaying a download while the RX ring is refilled with fresh pages:

  ethtool -G eth0 rx 512 && ethtool -G eth0 rx 1024   # fresh RX pages
  ./relay.py $HOST 8080 &                             # splice()s both ways
  for i in $(seq 200); do curl -so /dev/null \
      --connect-to $HOST:80:127.0.0.1:8080 http://$HOST/file; done

Most downloads failed with EIO before the fix (tee() with EFAULT) and
all completed after it. relay.py is at the Link below.

This bug was found and fixed with the help of an AI coding assistant
(Claude Code) over an interactive session; it read the driver and
splice/pipe code and ran the tests above.

Link: https://github.com/amaanc/kernel-bias
Fixes: 9b8dd5e5ea48 ("gve: DQO: Add RX path")
Fixes: 58401b2a46e7 ("gve: Add rx buffer pagecnt bias")
Fixes: 82fd151d38d9 ("gve: Reduce alloc and copy costs in the GQ rx path")
Cc: stable@vger.kernel.org
Reviewed-by: Harshitha Ramamurthy <hramamurthy@google.com>
Tested-by: Harshitha Ramamurthy <hramamurthy@google.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Tested-by on v2:
Link: https://patch.msgid.link/20261112091451.22969-3-amaan.cheval@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Amaan: Backport to 6.1.y: this tree predates the GQ QPL copy pool
  (82fd151d38d9) and DQO-QPL, so only gve_setup_rx_buffer() in gve_rx.c
  (used for both GQI raw addressing and GQI-QPL) and the DQO-RDA setup
  in gve_rx_dqo.c take the initial bias.
  struct gve_rx_slot_page_info has no netmem union or buf_size field.
  This tree has no XDP support in gve, so the XDP prerequisite (upstream
  92c569c28b63) is not needed. ]
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 drivers/net/ethernet/google/gve/gve.h        |  2 +-
 drivers/net/ethernet/google/gve/gve_rx.c     |  4 ++--
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 ++--
 drivers/net/ethernet/google/gve/gve_utils.c  | 12 ++++--------
 drivers/net/ethernet/google/gve/gve_utils.h  |  2 +-
 5 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 7de492b0d361..077f0fac7321 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -63,7 +63,7 @@ struct gve_rx_slot_page_info {
 	struct page *page;
 	void *page_address;
 	u32 page_offset; /* offset to write to in page */
-	int pagecnt_bias; /* expected pagecnt if only the driver has a ref */
+	u16 pagecnt_bias; /* expected pagecnt if only the driver has a ref */
 	u8 can_flip;
 };
 
diff --git a/drivers/net/ethernet/google/gve/gve_rx.c b/drivers/net/ethernet/google/gve/gve_rx.c
index 639eb6848c7d..447e8ccc5eba 100644
--- a/drivers/net/ethernet/google/gve/gve_rx.c
+++ b/drivers/net/ethernet/google/gve/gve_rx.c
@@ -74,8 +74,8 @@ static void gve_setup_rx_buffer(struct gve_rx_slot_page_info *page_info,
 	page_info->page_address = page_address(page);
 	*slot_addr = cpu_to_be64(addr);
 	/* The page already has 1 ref */
-	page_ref_add(page, INT_MAX - 1);
-	page_info->pagecnt_bias = INT_MAX;
+	page_ref_add(page, USHRT_MAX - 1);
+	page_info->pagecnt_bias = USHRT_MAX;
 }
 
 static int gve_rx_alloc_buffer(struct gve_priv *priv, struct device *dev,
diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index adae0f5181ea..8b88a775b977 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -177,8 +177,8 @@ static int gve_alloc_page_dqo(struct gve_priv *priv,
 	buf_state->last_single_ref_offset = 0;
 
 	/* The page already has 1 ref. */
-	page_ref_add(buf_state->page_info.page, INT_MAX - 1);
-	buf_state->page_info.pagecnt_bias = INT_MAX;
+	page_ref_add(buf_state->page_info.page, USHRT_MAX - 1);
+	buf_state->page_info.pagecnt_bias = USHRT_MAX;
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/google/gve/gve_utils.c b/drivers/net/ethernet/google/gve/gve_utils.c
index d57508bc4307..de116933973c 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.c
+++ b/drivers/net/ethernet/google/gve/gve_utils.c
@@ -86,14 +86,10 @@ void gve_dec_pagecnt_bias(struct gve_rx_slot_page_info *page_info)
 {
 	page_info->pagecnt_bias--;
 	if (page_info->pagecnt_bias == 0) {
-		int pagecount = page_count(page_info->page);
-
-		/* If we have run out of bias - set it back up to INT_MAX
-		 * minus the existing refs.
+		/* Out of bias: take another batch. USHRT_MAX keeps this rare
+		 * while leaving page_count() far below INT_MAX.
 		 */
-		page_info->pagecnt_bias = INT_MAX - pagecount;
-
-		/* Set pagecount back up to max. */
-		page_ref_add(page_info->page, INT_MAX - pagecount);
+		page_info->pagecnt_bias = USHRT_MAX;
+		page_ref_add(page_info->page, USHRT_MAX);
 	}
 }
diff --git a/drivers/net/ethernet/google/gve/gve_utils.h b/drivers/net/ethernet/google/gve/gve_utils.h
index 6d98e69fd3b8..8d77111e4a00 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.h
+++ b/drivers/net/ethernet/google/gve/gve_utils.h
@@ -21,7 +21,7 @@ struct sk_buff *gve_rx_copy(struct net_device *dev, struct napi_struct *napi,
 			    struct gve_rx_slot_page_info *page_info, u16 len,
 			    u16 pad, struct gve_rx_ctx *ctx);
 
-/* Decrement pagecnt_bias. Set it back to INT_MAX if it reached zero. */
+/* Decrement pagecnt_bias. Top it up by USHRT_MAX if it reached zero. */
 void gve_dec_pagecnt_bias(struct gve_rx_slot_page_info *page_info);
 
 #endif /* _GVE_UTILS_H */
-- 
2.47.3

