Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061805;
	b=eoqoUxNwfZHcyPWGxjRwOZ3oeZSz5LXofQ50HNh98FR5ALA8+/YYziCIqL1ivv5q6Wdk
	 g0C/nV5C+iysNkcNpQ2IEjH4UQoB1oZkX510G/TrFAB6Hz31bXLEewwxZ6Ulf9QQbX2Rs
	 /b73vFHyOryyhATwDZ6NcD3pCWURexvH0g0SsdgYciSlZUyWYyiiDO9UbbA+Xl91wOUF4
	 EJwSSWenVROui3YI+Q1dSTPoCV8oiuYKJQmkrR377abxxwGSNuE+KrgH5lpHnlbJYWIoY
	 XlZyTSX2xLTYDSeJhTU8GyyFIMpzDQQOnM5S7BwLRVW4wzh9zTnI4hbtjtWFrHZfpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061805;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=+XJVO0ODWMyVecfTfSZ724lQJcCu4njzANReZ4+r2Gw=;
	b=zHJSCMZqcRhEC+bMLD1E+a/xQQ6oUlLIlg+ZEUonV8A5m2I3DxeR/AY3Ph/kr0iXst94
	 CGrLXQ4YvLR32gK82RLAtOcYt2pOihwk61mZ/h/nkFmK5/txlX3BYtCbnga/NMe+2EbJW
	 UJuagvU5YjhbFdFyHqq9egxhEYa0zYPtS8ZzkTrx1z4jVCu6uKKEg+St5O/IX0A5+laDM
	 y6XDFJltjSPZQKh6cB7TBgmeCGabHM03r8Rn2WYzfECn/lGnB4rvB7n1H0R0U/JojPSZW
	 CJpEpRpL2RIUUCTULBxLpI7KM7DZWA13v+yOaGEbDHcNuPIaTizqWtyRL/ltKKTwbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=guwolf.com;
	spf=pass smtp.mailfrom=guwolf.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E654B606A31D;
	Sat, 12 Dec 2026 07:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E654B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=guwolf.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=guwolf.com
X-QQ-mid: zesmtpip2t1797061740t619e866d
X-QQ-Originating-IP: ZoMIgjOKIhl0GXwe9xvi0zbeeDir394hRKpE+1B+1BE=
Received: from [127.0.1.1] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 15:48:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17215851225124504456
From: Hao Tan <guwolf@guwolf.com>
To: stable@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org
Subject: [PATCH 7.3.y] wifi: rtw89: coex: Disable pre-AGC for out-of-band links
Date: Sat, 12 Dec 2026 15:48:58 +0800
Message-ID: <01C5EC5290DB1ACE+179706173869.667014.605557767850584183@guwolf.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:guwolf.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OE2BWzPe+8Gtm7HkDDaagfRVrnFE7s/6C46/PukarysMSAe3P1ERZJ+H
	P3aojZc9C6RbUMOA8QsddU7bvXNTf4iTk4hiUPgeLyUfjvbpB0uu2ixVbTR1i9obf5nXBm5
	mghDiVPXoPtROeoqRYOV56TZQI+PRrp8ueyanEjtRGlxxVam4Pb6+tT/LyYKZ+I+kS3uDCG
	6RC8YzxMzfMl7iSLj0/C3AvIF6cp/nmrvQadHRjU8T8sUQw7hPpSHsFsfMPFsNslxOXM5A2
	nm0+lZ1KRAgBKZQTP3U2XFPqFJ4vZ81ggXk270zKhxGi5vjLfoKYlDTg4+UkudBJhYBAVv3
	tey9Y7up1J1Xv7KDKLkmkM8sbHA0uAePdzbG/js+67GP6nlhd+04aYnewj1oIFiBAe3ThwT
	AEdbMRVs+lKPYp+HWgcgz8xzpYDgFsvxpttfLjQqleCG2S35yy1dNWGzGcQEmzr5/Zy6T5T
	YUOnrqt0GspJTHrsjrkIAHPGI7xSn/J+Q4Tkmys9IHM5nzswyR71l3YAayuOWvuuAqHrTsS
	284PeZNoqnuBIcjDElSvVOSFVglbG3r42qD1W0Lre84uzmKU2pWz1GYl0UVq57leIqhLblz
	yGueEnbK6EY03duSPIJnEHxnlNHBopt59ZweUWm0iqsofexW+HXXPbo6x5P7lkEh3rydF97
	NZZTidJ6NqLpi0oL3vUo0I7Y0k0bncpev4c2WvXv9u5r3Q6n3rwzM3Oi+8kH9dE8l62o2X7
	rGGaIkpPeDLRxu5nq2Z6/OPHOfEvp+9jemQ8isgYJBbd5rCpivw0nKAmuis8p2SDfyvg0MD
	OWfv9+FQtZYE3CkhcouFTl0cjy74HJdz5I1jfR00l5wninmCingCHNqAxymWtxY4b5ZDd4b
	DA9t4QiHNHaaOa8MLfz5U90bkKiBrYqfXdlBIs3VCjQwLzv7pfUPVPYpMIKlR88BCd5Jh1C
	a8SxAGSKtNFT5gKEjb3LWZ8ZL1/ZCmjDANRIILd0D1rWHMlRRIXFJxaQmRvoV1KDMVWQnP2
	z0KQzRKQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

commit 685dc94d51ca427c0ae5983491916b1279617047 upstream.

When Wi-Fi and Bluetooth are on different RF bands, neither the TDD nor
the FDD binding has a band. _update_coex_bind() records that as
dm->out_of_band.

_set_wl_preagc_ctrl() disables pre-AGC when the TDD binding is 5 GHz, or
when the role is still NOLINK. After commit a76501e1d148 ("wifi: rtw89:
coex: Separate _ntfy_role_info into two function"), a 5 GHz-only STA is
no longer NOLINK. With Wi-Fi on 5 GHz and Bluetooth on 2.4 GHz, tdd_bind
is empty, so pre-AGC stays enabled. On RTL8851B this programs the
pre-AGC table, and a VHT80 link drops shortly after association.

Also disable pre-AGC when dm->out_of_band is set. Overlapping TDD and
FDD bindings are unchanged.

Tested on RTL8851BE (RFE 5, rtw8851b_fw-1.bin 0.29.41.5) with 5 GHz
Wi-Fi and 2.4 GHz Bluetooth.

Fixes: a76501e1d148 ("wifi: rtw89: coex: Separate _ntfy_role_info into two function")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-wireless/340ed206ff6a4680a46806e3bea5dbc5@realtek.com/
Signed-off-by: Hao Tan <guwolf@guwolf.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/E6568F470624C07E+179429427543.116514.14355630958613033614@guwolf.com
---
Backport of 685dc94d51ca42 for 7.3.y. One trailing context line differs:
rinfo->link_mode is not yet an array in 7.3.y, so the upstream commit does
not apply as-is. The change itself is identical and self-contained in
coex.c, with no prerequisites. Applies cleanly to v7.3.8 (verified with
git apply --check).

 drivers/net/wireless/realtek/rtw89/coex.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 12bd5539e8c6..eb009f810856 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -6271,7 +6271,8 @@ static void _set_wl_preagc_ctrl(struct rtw89_dev *rtwdev)
 
 	if (!(bt->run_patch_code && bt->enable.now)) {
 		is_preagc = BTC_PREAGC_DISABLE;
-	} else if (dm->tdd_bind.rf_band == BIT(RTW89_BAND_5G)) {
+	} else if (dm->out_of_band ||
+		   dm->tdd_bind.rf_band == BIT(RTW89_BAND_5G)) {
 		is_preagc = BTC_PREAGC_DISABLE;
 	} else if (rinfo->link_mode == BTC_WLINK_NOLINK ||
 		 btc->cx.bt0.link_info.link_cnt.now == 0) {
