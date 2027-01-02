Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798850253;
	b=qhGQ6+E9NjugigKh29fcPbeyK/OVkII7ndw0w0r9Zz0HhQiq8IpiigrvPnMIM9kiEfgx
	 o5udp+9dEKdRHF0wn9PJu+8XjpFB0SvH91W6gRw+KtGue35kn95yNGJpJbKTfMzuer5uP
	 xFZV2Ml9bRYyOq617bwZg40+CBK5b5InJzo5/fN7rpl4djsCVxKnXIOTOmmtuh3YS5qFC
	 7YGRugC/KmMhjq/dMOYTgpbojJSyWCEO7EJKOq2zvRWgsX9TgIzk/PAeVJy2Xarm/kRgp
	 v0mDe+7AtccdZgQqgdq58WEaMHwCS3yeWnF1yIW1l1b8Y3Grjas3q69YBxWdHdxelAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850253;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7xDek4BPmvE4mfK5cjNJllui9r4gGHGgGGCn7BKQIQg=;
	b=ABCC0IIem7yds5fNVx4157JmGOAmfDyx7SWevfmeocqLF8Hw9sQ1GG7t08eZ1AsrkEns
	 pYuU/R2sGCJy7yADl2LQtgCXwzQ4oEDn8N8idDJlnpsW8F6OVHXGiuvTkW7B/tdLd6lsO
	 t38vUr74hYTOfx+Zm+0vX5fEQs39QzykJ/EY7Jxe1m7sK9/z4AdeHRQ6y9ztif8CK78Qt
	 YzGaL6eamJZvU2P8PujP8AuOqfDFyape4uRQtloU31Lja0lgUQrODo6cwqK/ZUtajhjYs
	 gv453DX2ba+ryE3VKZ9RgXNzHjJzBkMF9CVl7LNFvrY67quhdk0Em3jhoE7iqdBzJxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs6k3+Nk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6378A606A686;
	Sat,  2 Jan 2027 00:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs6k3+Nk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798850253;
	b=pqtwr77cIriMTg6Eg5jHDCI8lLNhhOjpDknpI9BRrlNgGGve3z6fqYKZxSkc8Qq9wzau
	 Wdvo5TrJS0J7kqQDuMX4ROYeupFa+ZmEHoSVyHCbgmhYXDX2YXOYrNJhcLiZN8UvJ9IH9
	 bIHB19BzMZmen2Bz+jsS9o2F59ZwGg2gw3v3o0/AMAvSUrArV3YilnKdMASYNhLcYUgjk
	 CXZo0CcPouovmFDDZUkCgvMmjQV5Of8RISE5ibdArfZz+r+/b0ipN23qMrNcDW2ODhwKQ
	 n6Uvfai5p9gYh+/j+SFAJtrwYAaCWVuky7uDNV/Z4VLU/9VJbcTRmmQ0EqC9/vAo8pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798850253;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7xDek4BPmvE4mfK5cjNJllui9r4gGHGgGGCn7BKQIQg=;
	b=Ds0Zl0uLFRitAO/jsAa5UuzM6aSULO7rgCvPRu4B+SRY/GmK1keYaC2Hf9lmX9ZPrr8N
	 UN2Ubag63xat8R/t2QdIB9xV75T7ShWne1LNDVr9HQ849OZfmKUbf4cNGfVD7YdnCjSw0
	 yEmejxqzknejcu9rWEUCnJ1UGI3lcyxnW1G2zNLy8ypHj3TT4SUmAFzDq1Yi7o+Q7ECQw
	 NY7YNofecHWb3lmiuHvRhx53MnLxMFEgDYSO4MNTHr0Pp1/ewCT3v8RoRBNmQbT7boxvz
	 VciOJz09jHuD7m98WywEGPqZgV3TgLpACLZGKlGTgIoCpBpAbpqWkCApCtY+rf5Q+ng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4C071F000D0;
	Sat,  2 Jan 2027 00:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798850253;
	bh=7xDek4BPmvE4mfK5cjNJllui9r4gGHGgGGCn7BKQIQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rs6k3+NkDQAIxq3d+TopxKwj15Vn1FVhsqPRnaIgxeoHigLKObOjU60WUDayOFRYS
	 DgEiRDw2/tl233SblOxOeeJ6Ok2PnulY97Uq8OIaNMCPqqCSHucDLdKWl3fIwYUlPS
	 dPWMBSpBhkJrIoKShFo0GoZjc7WdYCWs4EeNUxhftV6zwiY1SiWKG4SpAGpWyByBo0
	 GhnoOuxeo/iJvPUxpXM4lmZxAceULRtBrmDEBxJ7k1Fak2DVjVrqyM7aNK3JSlJDo0
	 Du4ncfIF9naOzptfB7bLKpUIDwOBjj4o2CST6U0WGteqsQLt9t/Gr3JyQyWCzzFrPU
	 I+P9Q4QiiVtMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3AD24593B6;
	Sat,  2 Jan 2027 00:37:32 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sat, 02 Jan 2027 00:37:30 +0000
Subject: [PATCH wireless 2/2] wifi: mac80211: include EHT in maximum AQL
 aggregation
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
Message-Id: <20270102-mac80211-airtime-fixes-v1-2-0889005a77f7@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850250; l=1891;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=5FtKs1ElryAjw69KwkQCfu4RQdIT/jECh7pTEXItaP8=;
 b=PK6oQDe8gFHkQnrWXunkOQ4MBjxJFTS+mRO0zzRd+eu2+4/MCV0f+F6LUCW1/JEpHTPXB89nZ
 736iF8kuSkGC+15xzUCG8es1bLaZZhlwmD2JUQFiVAL8Uy0gs4X/LLY
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

ieee80211_rate_expected_tx_airtime() spreads the PHY overhead over an
assumed number of aggregated frames. For the fastest rates, where the
data of an average frame takes at most 20 us, it assumes 64 frames for
HE but only 32 for HT and VHT. EHT was added to the rate tables, but not
to this check, so it is handled like HT and VHT. EHT aggregates at least
as much as HE, so this doubles the overhead per frame for no reason.

For a 1024 byte frame with 2 streams and a 0.8 us guard interval, this
gives, in units of 1/1024 us:

                       data   overhead        total
  HE  160 MHz MCS 11   3495        704         4199
  EHT 160 MHz MCS 11   3495       1408 -> 704  4903 -> 4199
  EHT 320 MHz MCS 13   1455       1408 -> 704  2863 -> 2159

So the estimate for EHT is about 17% above HE at the same PHY rate, and
about 33% too high for the 320 MHz rate. AQL then lets fewer frames into
the hardware queues, and the expected throughput derived from this
estimate is about 14% and 25% too low.

Use the same aggregation size for EHT as for HE.

Fixes: 3702a33216e6 ("wifi: mac80211: introduce EHT rate support in AQL airtime")
Cc: stable@vger.kernel.org
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 net/mac80211/airtime.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index fb3cabbcff77f..595f125e5d116 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -817,7 +817,8 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 		agg_shift = 3;
 	else if (duration > 70 * 1024) /* <= VHT20 MCS5 2S */
 		agg_shift = 4;
-	else if (stat.encoding != RX_ENC_HE ||
+	else if ((stat.encoding != RX_ENC_HE &&
+		  stat.encoding != RX_ENC_EHT) ||
 		 duration > 20 * 1024) /* <= HE40 MCS6 2S */
 		agg_shift = 5;
 	else

-- 
2.47.3


