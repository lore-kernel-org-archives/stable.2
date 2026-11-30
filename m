Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045968;
	b=CBJm7p85vLdLOiXqa0OIncGdFhoYlPxYbZwIoo9ik8VY25I9p2od02fZ6ecwcBwjGl8M
	 Xs+y/glkPGgnRXOGVXDtT3plQaNqSgNAdr3JdD25DuCBgdKhfyYvszL4EiEOGx3xxNq8W
	 QdwkA3U+hTU9QnG8Tu3dFyomgy/1eVF6swRItshBnJE29ACFaya66PbT7VXVfaLdYAne8
	 DmL0NZ30zWiOAYtxcaC+fVlYgnccsZJypH8+XV3a8WtHITTNLmPNxrq21KvRqbbGqmNJg
	 IHJJCz3/NZbBskbduMX6cr17QcQCEvjh1G/0YSJQSes0Fvno4gKpIPu80TpLz8ZTPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aPvT1+C8JTJvX/ZqKbVgCvqNq/PMEeoxZ/HVOvNRcl4=;
	b=zmHNh8fpq0lEVzAOoHHjBvEOYu1gpFx7vu69D341fjSiLIBwVQ7N/nwOMt51aNLmt8Ze
	 V7GQ/C5S2gJOd83rwxkvyVpjEVrcYo/GerOEH5spvLXFi32FDnrYAkGV5t0uCnCsfW28v
	 dS2rQfjEp9xuSnZcMEfWnbovSJJSKz5/FPxMj5aiCUEMn23dNoa6EHW68P2mnLafRF8zE
	 5/PBzXC596SAA3CsWbCID2iCO/mwcd9+tHT0v14es97zv9vjbvCSN4/E+0p70ywBlyVtO
	 5R/VEUq293x6/YJW5D4eoe1CAi2vKo2YTsbMxtyH9/uuvYduIWjc/1NEszOlZ/sGAFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyGw0x7y;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9DE606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D9DE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyGw0x7y
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1874091c88.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045967; x=1796650767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPvT1+C8JTJvX/ZqKbVgCvqNq/PMEeoxZ/HVOvNRcl4=;
        b=OyGw0x7ya9qDA4NFXTFSaPCZ3sps/TrlUoRAGe46Fy9m+5ZmAA4pxuTz2T2bHP4+su
         OtLzs2GjNBIWUmC8u9tl5cKSIpbID81mxWnbHu4gJjuS73Uwj7zASJ+lwa6wYE5FWPkc
         2wOoYyxoNtqCT6EvKtwZwA8wnnuVlcgiQefBl/O4KjMyem/In5M2ZBZ1U0btaF7JOI3l
         XLumYLFMhFgXIwv4b28xHJXWLgFgWvjoSBI3lshcsQPr1tlSCYBla++M2XWkxfEjut1z
         dibHFO+OvDTvD8sE7eRCfLmcGH2LfW4QEbwYKja1hdX30VNyIfYZ7mQjL/vghcDV/MCA
         PxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045967; x=1796650767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPvT1+C8JTJvX/ZqKbVgCvqNq/PMEeoxZ/HVOvNRcl4=;
        b=DtA/S0PNZm5T0TQIgVgV8q7eRyX+38BuLZYpPQ15mablindEdsDNc2phAxLJ1juQlz
         rt+5udttptvRnxTVj0D0Z1yWkbFH+CFLj1YdZYdCJ44JG+Ffw8xVO0YkWBC/9RtM3mOh
         v0e6CVkth+HAEX4wbIL/tMDZ6xuD32a9KNJXuuhvJ3CDm3e1jIuSQ9Qn6cEVPJq+ipeP
         exftvINuG1TpU/YWECq7vHM8t3A/GzgU+LtPouC9t8I4e0ZGL8qqk52Yv5PZhc68kEwG
         8TLBRNaVGhfGzUkm5IJk3szTQlFBH+eKnJneu3XHq0nZm37vl078B6+scsGXc4zADYZC
         6gxg==
X-Gm-Message-State: APuU4Z/7KvU17xtlDT6KIvATu1lhrJ3SUW0Xk/Hn/RzI6e3PjIi7gEut
	fN+scVd4SddeHQahvoDxWlnKdRmFLh8SsMJl+kfQU2MLfu0tahhqATMPkP2dqWO5t+w=
X-Gm-Gg: AZFdTZeN0EjxodCHUl1zTlkplvL2xjI2XoZLTfdqrZf8Qcyq4EH8WxjVyD+Erj9mRRl
	vKDH8YcA7We+Hm1o5Ixc1KgGvIiIOPnoGE2SwoRuE4HM27olc50u7AgDaIYFBTkpBFpew8KBkEz
	P0+izw6m/tA95cvBk57U7CIwnaJ1BAaBbVQSrLc+KniYYuiOMEbbir5nXrZHByxSTqV0Or3bgsj
	hzgpOwH150MOMScSOUwAVFEuGbxHiLU4ePMELJC1OealmthVJ3WNyERj4iDJbIEtMRCDJGMc4RF
	ABUSC3ekxZQ5xjbn4RhlCcbRZjBrVNTQdAwdzYajEGCzOEbPEY48qq1mBnNYv+MnClUoFtPlQFX
	d6Tl049W0Ox/91lJ8SLAmFx/0aBIKoXo9AWlmkBJ7HxY3SU3EaDgI9O+3fWRnzBHC9YMHCjvXk4
	XArSEdvQwRUQwqmUXwNzRD7DzDVWd7DLTjEHw7LJpVIepShG6Z4cg34fvY/f2J+wmbmRwytFnPN
	a14sykZcuPHMOEi5rxgYwnPETwhO4cJMxcx9bVcEK4pySrwIWUJg/38JHWSaeDAfjFXPojGCncH
	AMBukf+VTOMBYWzx/XG4EZtJK6RY4TMECVTU1xYGPQaqfALl
X-Received: by 2002:a05:7022:f907:b0:1a7:979f:ecc0 with SMTP id a92af1059eb24-1b5568d8bd4mr28482033c88.27.1796045967058;
        Mon, 30 Nov 2026 05:39:27 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm70238974c88.11.2026.11.30.05.39.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:39:26 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	pkshih@realtek.com,
	phhuang@realtek.com,
	kvalo@kernel.org
Subject: [PATCH] wifi: rtw89: modify active scan rule for 6GHz band
Date: Mon, 30 Nov 2026 19:09:20 +0530
Message-ID: <20261130133920.36336-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026112429-chimp-relax-ebfa@gregkh>
References: <2026112429-chimp-relax-ebfa@gregkh>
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

From: Po-Hao Huang <phhuang@realtek.com>

[ Upstream commit 0788bad5d012b164e5eabf5da206dea4fa67db1c ]

Remove the cancellation of active scan with specific SSID when receiving
beacons/probe responses of that SSID. Per IEEE Std 802.11ax 26.17.2.3.3,
only active scan of direct BSSID should be cancelled. Previously the
cancellation causes hidden AP under same ESS couldn't be found.

Signed-off-by: Po-Hao Huang <phhuang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-5-pkshih@realtek.com
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 397ebbf..4ec6289 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -2571,7 +2571,6 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
 	struct list_head *pkt_list = rtwdev->scan_info.pkt_list;
 	struct rtw89_pktofld_info *info;
-	const u8 *ies = mgmt->u.beacon.variable, *ssid_ie;
 	bool queue_work = false;
 
 	if (rx_status->band != NL80211_BAND_6GHZ)
@@ -2582,21 +2581,10 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 		return;
 	}
 
-	ssid_ie = cfg80211_find_ie(WLAN_EID_SSID, ies, skb->len);
-
 	list_for_each_entry(info, &pkt_list[NL80211_BAND_6GHZ], list) {
 		if (ether_addr_equal(info->bssid, mgmt->bssid)) {
 			info->cancel = true;
 			queue_work = true;
-			continue;
-		}
-
-		if (!ssid_ie || ssid_ie[1] != info->ssid_len || info->ssid_len == 0)
-			continue;
-
-		if (memcmp(&ssid_ie[2], info->ssid, info->ssid_len) == 0) {
-			info->cancel = true;
-			queue_work = true;
 		}
 	}
 
-- 
2.43.0

