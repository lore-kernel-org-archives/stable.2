Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798850253;
	b=ytVnH7nrUB0pVnE8+HxM8kGXbc4NEybPXUOC+hoLtdw7nV7ig9T95/tiGogSlBc7uV4Y
	 Fj5/8U0BfNMO8nHoqHIOIWkUdkZAcchC9pQXjFA9GC0Jb3dIaEmKxYDUUMRoA2BFtmiTE
	 s/mYG8zz3+NIdLJhmApAk5jz9UAipdS252Pqw819fHF71arYGFgwmPG3ruRfBTtYJi3Tv
	 IcMHPZ5vmZ6KIeTIcT0aYRDABNwj6gihXIxzzwStRYldJv7bTjoJdquiZ8lzKhagXC19/
	 8bUZW4JDA4dK+iA/firv5kws5sZRwXEt/4tPt/1mx48/+lJpz9nsis9fwESbYVC9fmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850253;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IJKi9NoHKcWsHbOeMMJhWwNc5q5+ZS/zfKcPducyqDs=;
	b=p521xL6L/T2i4l7cYD2Q/0G+GHqX6zgXIWp2Wm3bzD6AaJYBWIOxG6glk5iCSIxRPqdF
	 BxVCHBg9hoiFmk5MQShkQvvq+6XNlWjzWGuExm68BYtvEwnGg0JJmFTnR9oLbBGU+wK+a
	 xY156N6D9h17b5ToXl4LyRbbcgpcclGaxzYH2/Ljf2xuIfcxw0I9M12fNj7nIftCVV2+R
	 FDHqN+7QhXZzVyMtZqxYK2q2C35gVKUDHD/17ihZAS3VNJTy+YlRx7ltb35dWTa0ONplo
	 o7IvFYfsCGbFiO1x72KO/h7sP0OiTpC4MWgAHGXQjh1XlaAZyqH/wMtHeBTUpprbY8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMWLeuut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D126606A31F;
	Sat,  2 Jan 2027 00:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMWLeuut
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798850252;
	b=LUqe4UMcnmylxH3YcauMW/t1ErFfyi2+T3fLFK3cqWV42MQdeRaMyYIHfqjHPsHR7fnv
	 vPFxsUeBIp6wA6JQGNYbvmuBbZPIVF9gdU0GPPez9cZvHjaRXmpG1E1OcOIMo6BsmcAB/
	 5RUbsVKri5wMxCHFkRdjk+ZvaS+Js0xACuUOk8jrzYk0taDaNNuU4nbMjbIzaLJLelN1o
	 sI+KQuGhvX6gVqNmAqc2RhnwUGewvH9g9ev2vyStkmu5Q3SqQl6QFKjg6WFF5G7APwnL/
	 271/LP2kLCiXR+TR8UJvyMWnaOncoeqTkypdX4LAb15Zjj3BJoRhUPr6IoPez72NSXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798850252;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IJKi9NoHKcWsHbOeMMJhWwNc5q5+ZS/zfKcPducyqDs=;
	b=gZYbyP64Q9fBN4Iht79Q7t1nN0bwLN1vys/gEOOQuEfkHzi+sOT7BYEoAAx9VUkIkdec
	 35ij7rxaNt6odw6IXZcfJWQ2qyXWp7jZiin0ulzk24K9Y2IxC+3cvwu/DVSlaJC1ElCqe
	 C6mp9qVj8Cf4JwQ0r5YtIKd0FgRa5EUNXNkwNtoUjK9hi+8RvAR0MZG/zcZ4n2lbyLmq/
	 Zuu0mjivdRMJOhFe2vEIvhQjcAmu4LVfuSl8UYd50NUb4DDfITnE4DHN/UWTn5epEXxke
	 Jw9cPttXTXTKXhqmNeZ6qhPHPuHSLZhY/jiZ6P+GDY3oxbhK/ueppXKj4icG1+nNF3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 318711F000CA;
	Sat,  2 Jan 2027 00:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798850252;
	bh=IJKi9NoHKcWsHbOeMMJhWwNc5q5+ZS/zfKcPducyqDs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eMWLeuutJ4BBMtwqsluAzfm73sP0La0Bk3xVk6sU5qLDzQ3NXBN8a+zHSe+SmSfaX
	 KvBCLTw7nlxIm/6q7C7rqAYHZawttEfe0Rm7onTTMJCOcZwyHZG7GD3lfPaKn+FfSp
	 eLFD04sWm+/ufGa+bdRYOjoFykVDwUscWI+zfEbLk9MQ/LgKJ5ztgV7t9j4Mk7aN09
	 IRnOutzS/m+vETOnRzO44Y3rpEqe8WQ6k6EAdM8qb/nWlAXZb5744vP60JASPfih6H
	 fNDxdIAsHh+YnsKz/vUm2Sjk/X1W0qmhC7GTiY0RLcN3YmDCv9Flvtksb4ZWMBFOIy
	 AxJJnq0Jbw/jA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7ED4F593AB;
	Sat,  2 Jan 2027 00:37:31 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH wireless 0/2] wifi: mac80211: airtime estimate fixes
Date: Sat, 02 Jan 2027 00:37:28 +0000
Message-Id: <20270102-mac80211-airtime-fixes-v1-0-0889005a77f7@wizle.tech>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMhGOGsC/zWMwQrCMBBEf6Xs2YUkCq3+inhI4tau2FR2Uy2U/
 ruJ4vHNzJsVlIRJ4dSsIPRi5SkVsLsG4uDTjZCvhcEZ1xprHI4+dsZZi54l80jY80KKrT/Q0UY
 XOrOHIj+FvkVxz/BmoQepwuXX6BzuFHP9rdvglTCIT3Go0X+N/SSYaMmwbR+g7U0LqAAAAA==
X-Change-ID: 20270102-mac80211-airtime-fixes-7a4e91c2b803
To: Johannes Berg <johannes@sipsolutions.net>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>, 
 Deren Wu <deren.wu@mediatek.com>, 
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, Bo Jiao <Bo.Jiao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
 stable@vger.kernel.org, Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850250; l=1793;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=v2x0USWp+K1f/CBrgSUEN0uyQJL/L6T04g5Ea+RIZYU=;
 b=q5itBQtLuyX2m6MLCiA89SeCKvPKHz3XZKB+14o2exXToH3Blz+gGqo9CT7DH1JBaanXzZMal
 oJWWPZHVl4KCvr1JByrHagXbldwXMt4viQsCwNsvSi2wF/1+Ll8w21S
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

Two small fixes for the airtime estimates in net/mac80211/airtime.c.

Patch 1 rejects rates whose stream count, bandwidth or HE guard interval
does not exist for their encoding. They select a group of another rate
in airtime_mcs_groups and give a wrong estimate. It follows the recent
fix for the EHT guard interval, commit 582edbdbc5d2 ("wifi: mac80211:
reject invalid EHT guard intervals in airtime estimates").

Patch 2 makes fast EHT rates use the same aggregation size as HE. They
still use the smaller one of HT and VHT, which makes the estimate up to
a third too high for the rates shown in the patch.

Julius Bairaktaris has a series for wireless-next that also changes this
file [1]: it does the multiplications in 64 bits and passes on the ampdu
argument of ieee80211_calc_expected_tx_airtime(). This series does not
touch either of these.

Tested with a local KUnit suite covering all 13 invalid rate combinations
(HT/VHT/HE oversized bandwidths, HE GI 3, and NSS 0 for VHT/HE/EHT) plus
the EHT 160 MHz and 320 MHz aggregation estimates on arm64 QEMU: all 15
cases fail on wireless/for-next (f6d1bb828be5) and all 15 pass with both
patches applied (alongside all 89 existing mac80211 KUnit tests, 104/104).

[1] https://lore.kernel.org/linux-wireless/20261222221535.3685834-1-julius@bairaktaris.de/

---
Anatoliy Oleinikov (2):
      wifi: mac80211: validate NSS, bandwidth and HE GI in ieee80211_get_rate_duration()
      wifi: mac80211: include EHT in maximum AQL aggregation

 net/mac80211/airtime.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)
---
base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
change-id: 20270102-mac80211-airtime-fixes-7a4e91c2b803

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


