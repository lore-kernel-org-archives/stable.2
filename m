Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099526;
	b=xho4guq4axMdng9FEF+2oQrBPHrmx+07/TBdrdBu5+W5nCRhwtFkrT+2I6GeJt5uUMqA
	 V8536HQ2y4f2H9SBVSJ2mUjUeGX6ZXfyt8UtG+T0BQHnbtwxqZCOywrUZU81voPnrqt2c
	 L9BTx3QX+IbzWMOwASR4+Q6C7/5+dh8BOU5WQBx2L0AdFg9nQwkPjARYYioHYqaKFZtqX
	 +ZMSb3IHnxaNATrQQO+F+GNIb1bI88jeLR5bE7AuUg0TgB2PmOCajukJvCZt3bJ7Q0vKs
	 6HUSRhCjvGDj6P3+yY7FFgqIzr+bz3nruJbTCF4oYXTQrfHhblvGPWRYbJmuzCnz1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HwE/vm/iS3ry8+NUmgQNmZ7/xgZLHn7PhlNtQvOSQZ8=;
	b=XmY04A81NPjxvC6ZEimQko+vT3MdHhnaXFZNfsftyeeHCmdOZQrffEX5cv6UaTcRVuz3
	 h6U/SZzNAmviYccTjrv5qDDUfOFxDv/KxsPIDHU4Ko2SPZUcalawGoGyiJ+UKPEPTxq+k
	 Uh1rSkjFtMMVcjh9I9vNVEUOxqLJK4//Gxb68yeUVmtyRaJrnbSDkXx1ES5bRLEw3034R
	 yHnUmOVIRPf3ofAIf6x8vsUhSI6vXrFT7yBpj+Nv5GphGlS3G1vjtCc+LE+JBG8QFQkE8
	 Ua14EvHykC0weoSi01R5kzNSs7zAWGCt4EemNJcJWVV4Yx9TnlYj3M1EQNiIEMr0fsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of3Pz9XN;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355F9606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of3Pz9XN
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1256522b3a.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099524; x=1797704324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HwE/vm/iS3ry8+NUmgQNmZ7/xgZLHn7PhlNtQvOSQZ8=;
        b=of3Pz9XNeJa3CNFNmRBKofEOVEjIkUtGECjTPRg0ky1YPd2zok50a5lNULrAzk/FLs
         LY7Qkzsu0fGG1IregMf69Zm+wIzJi0d4cP8hEQrGIvINJQcz9II6XkQhfAo1KztgtEIE
         HIqvXr54KG3iIINCebPE+6TjUON0y9oiY2tlsEU0nxl0ajggpZTBPPhTq1Fa9NaJfjSv
         1bZU7m2aAWetwjVCh8XcK3pCLOXPvCp45wO579YbrXEf2gKJb+0TTKrc3EGJ6eVH64va
         tAqMHeP9MXeRTb1SMuuFn1o1HC8x9EIJNVMlx6mW7FTQLW2/Uua9Wl4h7UWKImWoYIvM
         I3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099524; x=1797704324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwE/vm/iS3ry8+NUmgQNmZ7/xgZLHn7PhlNtQvOSQZ8=;
        b=mmaNlEIB83JOqEBq6Ldr0QH7BQZLSOUr0ZSfxXUDliWh7ux0Wr1LGnMpGxajPaTFbZ
         LpIsMs0MMnjWxYp0UKT0jMsJybJpBpkhKmFReot/ap8rxkQf6v2aaQWahP7FIHIIR6bM
         AhFijzFRM8TBLUjd/aLxhx/8Vq+D5GH+W3dhrhm4C9bOnA3WrORcOejE80z5APXefogz
         eThtjugfIsEoVoeBVscL90POPRlZeFBU6dxAQdn5OsWjIPDD4KjUI1L3GNuSqCVVx6m2
         fw54V+W952CtpNT2viE1WBinBa/FRh0sWyIF4DU6pfA4lob/+ZVVSVc9sY6bzjvvrOLD
         dy3A==
X-Gm-Message-State: AB4q+uHE+HCr1gIvobUEFxZCYZXw+eSvucn5LmUhzqFiB4q6seLQrGMJ
	4y9UTbiMLj7q/Zoa4qaqZqDYJeozSCa5mm3Ormzw52fOGZYdOOk7E/lCndYdlEu0
X-Gm-Gg: AZFdTZchVnDPaZNhO4f4IK3JFIfR5foqtqr9gpyD1D0Iin3yFMQ4lfNra9M3mPQYvsX
	dp04otSWDn92YeUW0sTcGoCDCooaJJa3kX4A2AjwEYWzvp2jB4rGNSkdg/S0+hZPl/AjVdOMA6z
	52RUdzovNN/9lWJTd0XmE9r4iGmxx4cMRNVh/DyuIjq0RmaMZvGTixqdT16kmQudMRLmkzVHNjx
	qhHh7AWk0WnOCsQvOpub6OhVfIbhavuBrZJ4niv3plyU0P4wg8/E1K8XONKSrgX6eSCucmgJ6+n
	OKANw+Tcsn8ZfX8cl7C/uA7kjGKuLURLgwWl201FKJHcMkaEvKQsS/2tiglPiEKh1PpQgUoxKvB
	upA/t2Qi7ccI/U0EA9oiw31Miw21rjOLlt8/0x7aHSXNPHkPAe94OZmzKEK94FuOZ5CNMm6ArxE
	sXGPj2rYgUnZYkj90nmAtqb2TjppPKD7bSMCaLISRwsiCwfBAL5dBIHuPmCdHlnbIVHarw1ufDn
	3O1LBTfoWlHx4imo/w39O+T4qrZ4dyqVhjvY3wOESjvDSDw2PobzoxJ1rbAee70Itu7UB+Oke3j
	ocdkwz8kaH8nyLLZxsdu40zv86H+c85aLKQC04T2kWFYpWXDCyIVO5yhlz/hdYUh2FNZDGFA5hR
	Ph0/C7g3hl9koHjeM3p+dXQ0nZ15GOxH5sxV0dSdGEThKQNhCE/Un+4k=
X-Received: by 2002:a05:6a00:4c1b:b0:8e2:bb9c:e932 with SMTP id d2e1a72fcca58-8e984bdc0f7mr1779977b3a.49.1797099524479;
        Sat, 12 Dec 2026 10:18:44 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad748sm501728b3a.18.2026.12.12.10.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:42 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	Yuchao Zhang <ndaugoing@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] wifi: mac80211: drop oversized fragments to avoid extra_len overflow
Date: Sun, 13 Dec 2026 01:18:31 +0700
Message-ID: <20261212181831.59352-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Yuchao Zhang <ndaugoing@gmail.com>

commit 5e4f3509793b4db2c0835340224743db680e861f upstream.

In ieee80211_rx_h_defragment(), fragment payloads are accumulated into
entry->extra_len as subsequent fragments arrive:

        entry->extra_len += rx->skb->len;

When the final fragment arrives, the head fragment is dequeued, and
pskb_expand_head() is called with entry->extra_len to ensure sufficient
tailroom for all queued fragments before copying:

        if (skb_tailroom(rx->skb) < entry->extra_len) {
                if (unlikely(pskb_expand_head(rx->skb, 0, entry->extra_len,
                                              GFP_ATOMIC))) {
                        ...
                }
        }
        while ((skb = __skb_dequeue(&entry->skb_list))) {
                skb_put_data(rx->skb, skb->data, skb->len);
                dev_kfree_skb(skb);
        }

In commit 69f132236827 ("mac80211: shrink struct
ieee80211_fragment_entry"), entry->extra_len was narrowed from unsigned
int to u16 in order to reduce structure memory footprint.

However, an IEEE 802.11 frame sequence can contain up to 16 fragments
(frag numbers 0..15). If a sequence of large fragments arrives (e.g. from
a malicious peer or rogue AP), the sum of fragment lengths can exceed
65535 bytes (for example, 15 fragments of 4400 bytes total 66000 bytes).
Because extra_len is a u16, this addition overflows and wraps around
modulo 65536 (e.g. 66000 wraps to 464).

Consequently, pskb_expand_head() allocates only the truncated amount of
tailroom (or is skipped entirely if the head fragment already has >= 464
bytes of tailroom). When skb_put_data() subsequently iterates through the
queued skb list, it appends the full payload into the undersized buffer,
causing skb_put() to trigger skb_over_panic() and crash the kernel in
softirq context.

A legitimate MSDU in IEEE 802.11 is at most 2304 bytes (or up to 7935/11454
bytes for A-MSDU, which is not fragmented), well below U16_MAX.

Fix this without increasing the size of struct ieee80211_fragment_entry by
checking whether adding the incoming fragment length would exceed U16_MAX.
If so, purge the queued fragments and drop the frame.

Fixes: 69f132236827 ("mac80211: shrink struct ieee80211_fragment_entry")
Signed-off-by: Yuchao Zhang <ndaugoing@gmail.com>
Link: https://patch.msgid.link/20260918034004.85078-2-ndaugoing@gmail.com
[assign a separate drop reason]
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ Backport: RX_DROP_U_NO_LINK does not exist in 6.6.y, append RX_DROP_U_DEFRAG_OVERFLOW at the end of the RX_DROP_U list instead. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/mac80211/rx.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/mac80211/drop.h | 1 +
 net/mac80211/rx.c   | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index 725a07a5b61..957865ed82d 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -53,6 +53,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_SHORT_CMAC)			\
 	R(RX_DROP_U_SHORT_CMAC256)		\
 	R(RX_DROP_U_SHORT_GMAC)			\
+	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 9ebbcb54d1c..1d79f57b2b3 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2352,6 +2352,12 @@ ieee80211_rx_h_defragment(struct ieee80211_rx_data *rx)
 	}
 
 	skb_pull(rx->skb, ieee80211_hdrlen(fc));
+	if (unlikely((u32)entry->extra_len + rx->skb->len > U16_MAX)) {
+		I802_DEBUG_INC(rx->local->rx_handlers_drop_defrag);
+		__skb_queue_purge(&entry->skb_list);
+		return RX_DROP_U_DEFRAG_OVERFLOW;
+	}
+
 	__skb_queue_tail(&entry->skb_list, rx->skb);
 	entry->last_frag = frag;
 	entry->extra_len += rx->skb->len;
-- 
2.53.0

