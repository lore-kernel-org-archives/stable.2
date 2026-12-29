Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549748;
	b=0IGS/RZJbHPz3FFGwRlQxDoP/xd85DNMatE1IDw1tCX+99BRQL4r+uQJCZ7be0OefOIA
	 FLEnuF9eudogzv1t5Fq7aQXxTv4BaK4mZu/pkcE2iUIvasAIgRYlM9jvFLzfwLAVC8NjO
	 1bOlH69jTJTTP33vflRaZfxMPHK0oAXCiqCN7qyXn76sAgHtWJ3ORSOi93lmauuGPPtHL
	 Sj3SZNmrCScjZtnOeTLljGx3M5ZNDXkKvEoqvldujMqMdb0SY3ChOJzy5+N+Uu9dmYAnS
	 WwVeEbZvmofVpxvjtu5PgQkpWGYDljJczUNGW1NYDwDp41DVM9bHdDlP4U6BpfqSbCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549748;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GiWbsPrVpmrtMXuiE+HVM6pB9aaUUr9nw/7Wc8m9QtM=;
	b=zp6i3SUX/1KZHKm9ncmvDHkb/NrZcViOipk9nCkwDZTsJR7KxLsdGWMPvH+gjie5NCHd
	 W/FQmzL7L+sHNnFVsf6EsuwsM+EmHfkIj2Zzh84Q7KKz0pl5dFiegpXvRz5ARjq+9kZDf
	 PrltVrcHKGGoqWuXbsye9chcauM1oxc1wOqXV1DQY6mywLOM5R2OhkhimoLjkE3ChRilV
	 mHrc5+xGMj1scJ2sbY6yqT2uA2BawO6/6GTxpAdAVHtMnnfK4bElfe2rUXPM2NFSrCLaW
	 ZkAQ1EaCg7GTxQ4BGHz+9BROMPY0qOpajvZBJ9NaDJ3sxgy6JenObm4oUN3vaQIDmVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cYU/J38F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EE6606A695;
	Tue, 29 Dec 2026 13:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYU/J38F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549748;
	b=TfhrZnqHrfu5tRvbegLwf4xON0m25dBAA+19kOL2uSeFh6MfEuxta4rb5kxHhYpWT/Ig
	 FBAWMI88RyQB8gzAwH93KW4qwzxzY2t+wA4dAghZ7ZKARW9eqSa/AvPioHG5ymMbWORdh
	 XjbgmNW7RuEFJdSd1DIuVYg5HS4bvLFKBNYfWgb+7CS9Ew+zs0Bpo1yltFfbJjzUoXNn6
	 UgJI/QJillU0Z7bdS7qHqzfUtkDnnUo1oS0Vd5O+ecVoldnQq1PWVryLsDDN+ns31r0lk
	 dmZOVLDLsDemCwPMLIKcB3A2iBNcsv3vNzCxEoB+piHQxmcWYq3MNIxjOTZtLqYzGbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549748;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GiWbsPrVpmrtMXuiE+HVM6pB9aaUUr9nw/7Wc8m9QtM=;
	b=kCNt+PLuQ/VaJilzENi/TdJh/ZBaEq8fJBnUcNNE1i9rON+Mo+Ou5UMpZ/U4X0pygp4G
	 UdNr2Zl1GE5vxnF26xq/AYmyztv8dms4K19oex2nnDNdisdb4GHpVv3H3+U3NVpNgN3lA
	 eaFZxq5JT9SdP8RQ5C+W/jdU5mETO0b53kFrrSNv+8vAFA5zLjrhVrZOiUkxBJn6wIckx
	 eHK8otgtbU9l2gk7ugSy+UVDCS3eBL/iBV+kZAaLDENyx0ia+qQewLMsKYtDk39rWh/Y8
	 pwsEWg/2ZSwDZ05ta6l2XpRmvTkpAkkHo0Lhtsqg8S4K4XhFuhZkjc1GQMaU+7RA3mA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C77591F000D9;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549748;
	bh=GiWbsPrVpmrtMXuiE+HVM6pB9aaUUr9nw/7Wc8m9QtM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cYU/J38FWopPz8TV2sit8G+1LPsZk2353zq+X7ZNWrVQBuLmBFI2Rn5veTw4x7+xk
	 9K9cxZ4ZUMHibyJgxtC5ckwJ1VckRGAnD21BUVk+K3EJWl27nGq7puBsv46UxNkIjl
	 7Mz56CZegjzE+q7PiqZw8EuJCR7r0XpeUstCKuxUYU534lHBNZ0niiJM70jFFbd9ZD
	 pWqQSt8yjulYrLLrfe1MOBcd5JS49QJaOWldsL3FgIbBdcknWKUHRU4g4ah2IZv/mu
	 7meWaldJFKogyl34qqSwek6IGvKfONPuD6RJ7NsKE7qdlnUWrrI0NGZkLUpnoA9XBX
	 5YKVDzKSg0eNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E2D4586BC;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:09:07 +0300
Subject: [PATCH rtw-next 3/5] wifi: rtw88: limit hw_scan to two SSIDs with
 4-page probe requests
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
Message-Id: <20261229-rtw88-hw-scan-fixes-v1-3-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549745; l=1963;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=x/5DpBY+SaazcrO5OxvXoX3iZ/pgKnxYqqjgdlW1ZLQ=;
 b=zUTFciV65CiUpUYm9NLxQiAPhhuzY/7K3LDBdXuidgXPoRyMWEyU+3EYQhGZRXBp/wOl/ELZP
 TDckNgmTf1ICcdPgosnMfumOM5BBh9I+YVtpR1hNyzd0/X93tO7FdfN
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

RTL8822C firmware 9.9.13 and newer uses 4 pages per probe request, and
every SSID needs one probe request per band. Only 24 pages are reserved
for them and the channel list. With four SSIDs the channel list is written
into the H2C queue, where H2C commands can overwrite it.

On RTL8822CE with the Fedora 7.3.10 kernel, "iw scan ssid" with four SSIDs
found nothing in 3 of 3 tries while not connected. The firmware reported
channel 255 and the driver warned in rtw_get_channel_group(). While
connected, four SSIDs worked in 3 of 3 tries. wpa_supplicant sends such a
scan when three hidden networks are saved.

Three SSIDs worked in my tests, but they need more than 24 pages too, so
allow two. nl80211 now rejects requests with more. wpa_supplicant reads
the limit and used two scans instead of one, without warnings.

Found with the help of an AI assistant.

Fixes: d2eb7cb97c7d ("wifi: rtw88: 8822c: extend supported probe request size")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/net/wireless/realtek/rtw88/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e..0f2026091 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2317,6 +2317,10 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 
 	hw->wiphy->features |= NL80211_FEATURE_SCAN_RANDOM_MAC_ADDR;
 	hw->wiphy->max_scan_ssids = RTW_SCAN_MAX_SSIDS;
+	/* the reserved pages only fit 4-page probe requests for two SSIDs */
+	if (rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_SCAN_OFFLOAD) &&
+	    !rtw_fw_feature_ext_check(&rtwdev->fw, FW_FEATURE_EXT_OLD_PAGE_NUM))
+		hw->wiphy->max_scan_ssids = 2;
 	hw->wiphy->max_scan_ie_len = rtw_get_max_scan_ie_len(rtwdev);
 
 	if (rtwdev->chip->id == RTW_CHIP_TYPE_8822C) {

-- 
2.56.1


