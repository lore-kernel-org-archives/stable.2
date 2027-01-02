Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798850253;
	b=zVki19h+4FLKI7ET2Ht/qu8eXL+KpYTVALp9UZXfxZDysLCkbb0XqrgswsPLmBaXoAnE
	 krg38oHe5lZSw3RM1+hQihqW/cn5O9bIEQnJR2Ek5mZIMiaGVknY6ltbYTKwkjvQUpfYR
	 Nnmn3xNpL7uz9FSsTTWnpAMv8r0usFT8vWuXrut7OE4IvECHTCHiKgRzsPXUkVpxgru5g
	 76sLcU2ccR1sw55fD8pDQun0uHDNRvNwyehRCc8IEPxb1ktgKNVKyHP9pfONcE2uhhRSD
	 wCH3avXHuATxCUMNOPpUYtq/JHMhg/CLfQaznqYwiDjjwLdkPEl/OXMYDwYsyYNPlVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850253;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DI7TVadcqOh5z+8kWEYPbiE9AemP3uqz84lQKygBNbE=;
	b=i9V8r/8upjjZnuJmcKETnTpvBcrAU1jPaDbOWX3zlPmG170M+BjnRsD91wfipnKtOgnF
	 +C7hXTcKNirpBxX7ebC8BAaRyw9SzWVnKhS+Y1VUQqgrdmS7KjfZO73QYtTi/O8pbLfDg
	 Pgf8YdkvtOK0EwtuqBLyGR9IyIT7F9ufeL42mS1H/KTwXnaZDjO829HOdz/fAZA/hxiPE
	 cTZhIPndsMYMd59UooOs7g19g9WAL2P9Omfx+b/M32/7CTyV//iZ+8nBBQkuKI5OQ3O4j
	 NQ2oqf5WX2NODUj2P/jkwhutX9fPjzHQF/DKWfeiWkYvl5hTrBYB9M8XanR0knMR/RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SL1UYX/m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE89606A685;
	Sat,  2 Jan 2027 00:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SL1UYX/m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798850253;
	b=Dh97YKGTVmPAAHj4j9OqnwBYTQ7Hn+Js9dZcoz9AwNcjMtE6+x0QwGL+3+BjRCZEyqFY
	 TH5fi0sNToTmtiqGuqetpgELVzGTA1z8CqXatthldRZU/8yL4D2t5Uiv0NvoObu/8Xerz
	 Hg4o2kyQ6aAUlHNG/eJmtv5BSIcHqRnHy4VgfXui5LGnrut8rFKLdbomhCo7aMit/BzgM
	 185pmFpXUAPaCiN2hFAazpjKW4FYGe1Tvk/PJknmOPEX21bGBebcFrICC3pE6IesSIdhD
	 OZKyI2acj4BOs0uK8Qw51EW0x55fIU2VjNOFhXE4kj11qdKtcpbCyFBIFcFTLQtLjlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798850253;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DI7TVadcqOh5z+8kWEYPbiE9AemP3uqz84lQKygBNbE=;
	b=vmNrfLqlUulPoIS0ALMf0cPEWJEtKeybop5xjuFPcNLUvLMYSF2atZCozaJXtUiG27qu
	 gM5ympyAPB8i5YMnLeWHRHc4YsdChw6ZEl9U1AwgLDjrdLOYaWc6u9jQDIBNMoqJZ90ij
	 vdB24GkxswEpSWLOiDfProkuzXDd1V1ontCSpXbE3btXLN3r3tUZtQ01LZvmXsYBogs69
	 ULVG7q+HJXk/oijB1xuvBBW8NMzn5eHVsZDoMdcAnaAIhBddqsI8sw80HRz5JQh/ftuod
	 ef5bU9h+e3Pykoe+ymIuRrbomDRt4FGXnr9mRrkDwh4NnPoG+Wl/3CkTnAZaRTubUCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E1B91F000C4;
	Sat,  2 Jan 2027 00:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798850253;
	bh=DI7TVadcqOh5z+8kWEYPbiE9AemP3uqz84lQKygBNbE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SL1UYX/m02sEj7+7pwt/71V6nRx4EnvogPv9dpjMpl7x1VG1rcCjCiUfLunlnCcxN
	 HPtV7apevxoCVAzhWG9x7IduLw2b2kJpNNOfT00ixsmUmdH2Io1t+sLGSXxuxE7cpz
	 6m0cFy9MQRajGozki+6OdvE/O111jt1Pe6FCO/VToqYx/H1P2mOR055UKgBIKrKR1+
	 G1ez86SD873UHWJNQvgda22aSKXH1fUdBetxP0HpU88bdjTXdFn0Hqb7O2RTVFF8K8
	 ZtMVqz0T2S4njRWFAi4PcYvThH4UoaADpUOcXSt+i4z/Ry8aq2P3NiOj+TzolJ3KMB
	 9Fad5bhNAJNZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9BAD593B3;
	Sat,  2 Jan 2027 00:37:31 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sat, 02 Jan 2027 00:37:29 +0000
Subject: [PATCH wireless 1/2] wifi: mac80211: validate NSS, bandwidth and
 HE GI in ieee80211_get_rate_duration()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mac80211-airtime-fixes-v1-1-0889005a77f7@wizle.tech>
References: <20270102-mac80211-airtime-fixes-v1-0-0889005a77f7@wizle.tech>
In-Reply-To: <20270102-mac80211-airtime-fixes-v1-0-0889005a77f7@wizle.tech>
To: Johannes Berg <johannes@sipsolutions.net>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>, 
 Deren Wu <deren.wu@mediatek.com>, 
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, Bo Jiao <Bo.Jiao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
 stable@vger.kernel.org, Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850250; l=3326;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=l3gOLpd3LYBpwep/2v/VPaqLjAT8av6nN+qpQsAZU+o=;
 b=x7XUqYqEFVYaEoZU6UGwu9zUDNaRQ03iO8hXHRxv8jB1j+cm34XPT1S6nnOKsBewYJW4AwhMe
 XXyaES31zcDD8GsJBghCbsRAETfXbxUTqVlrHxa46+8xyS7PYUpPJxd
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

ieee80211_get_rate_duration() computes an index into airtime_mcs_groups
from the stream count, guard interval and bandwidth of a rate. The table
holds the groups of all encodings back to back: HT in 0-15, VHT in
16-47, HE in 48-143 and EHT in 144-263. A value that the encoding does
not support selects a group of another rate, often of another encoding,
and gives a plausible but wrong duration:

- HE guard interval 3 selects the next wider bandwidth with a 0.8 us
  guard interval. At 160 MHz, it selects EHT 20 MHz (groups 144-151).
- No streams selects the group before the intended one. With the first
  guard interval at 20 MHz, that is HT40 (group 15) for VHT, VHT 160 MHz
  (group 47) for HE and HE 160 MHz (group 143) for EHT. Otherwise, it is
  the group with the most streams of the previous guard interval or
  bandwidth.
- HT at 80, 160 or 320 MHz selects VHT at 20, 40 or 80 MHz (groups
  16-39), VHT at 320 MHz selects HE at 20 MHz (groups 48-55), and HE at
  320 MHz selects EHT at 20 MHz (groups 144-167).

All of these stay within the table, so this is not an out-of-bounds
read, unlike the EHT guard interval fixed by commit 582edbdbc5d2 ("wifi:
mac80211: reject invalid EHT guard intervals in airtime estimates").

mt7915, mt7921 and mt7925 copy the 2-bit guard interval field of the
hardware rate table to he_gi without a check. ath11k and ath12k fall back
to the NSS known from the association if they have no better value, and
do not check that it is set. The TX status validation does not look at
HE and EHT rates, so both can reach this function. I do not know of a
driver that reports an unsupported bandwidth, but the exported
ieee80211_calc_rx_airtime() does not rule it out either.

Return 0 in all of these cases, as for an invalid EHT guard interval.
Do not warn, as the values come from the hardware or the firmware.

Found by code inspection.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: 3702a33216e6 ("wifi: mac80211: introduce EHT rate support in AQL airtime")
Cc: stable@vger.kernel.org
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 net/mac80211/airtime.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index c31540ff42e0c..fb3cabbcff77f 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -535,16 +535,23 @@ static u32 ieee80211_get_rate_duration(struct ieee80211_hw *hw,
 
 	switch (status->encoding) {
 	case RX_ENC_VHT:
+		if (bw > BW_160)
+			return 0;
 		streams = status->nss;
 		idx = status->rate_idx;
 		group = VHT_GROUP_IDX(streams, sgi, bw);
 		break;
 	case RX_ENC_HT:
+		if (bw > BW_40)
+			return 0;
 		streams = ((status->rate_idx >> 3) & 3) + 1;
 		idx = status->rate_idx & 7;
 		group = HT_GROUP_IDX(streams, sgi, bw);
 		break;
 	case RX_ENC_HE:
+		if (bw > BW_160 ||
+		    status->he_gi > NL80211_RATE_INFO_HE_GI_3_2)
+			return 0;
 		streams = status->nss;
 		idx = status->rate_idx;
 		group = HE_GROUP_IDX(streams, status->he_gi, bw);
@@ -561,6 +568,9 @@ static u32 ieee80211_get_rate_duration(struct ieee80211_hw *hw,
 		return 0;
 	}
 
+	if (!streams)
+		return 0;
+
 	switch (status->encoding) {
 	case RX_ENC_EHT:
 	case RX_ENC_HE:

-- 
2.47.3


