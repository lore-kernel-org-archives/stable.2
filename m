Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570294;
	b=ig1TV/wSt2mr/MW8MuvOs7/NUiDqiBlIHtXJP8JF5aqlzjzB8VOLM64aMHT2LUC3Plca
	 5GB0/LLCbqVG77LqjKLSiJOpFf7pykbg5ZXgEBGtAStMMXnFozvRszrHs3+Zk/7auhfYa
	 Cu6AClouLFWPVe4U75lmDqW9dKdbN94DBTgHkZ5k+2kyEjQVp48L+sLoFyhFBBGqy0GsW
	 nDT96QRGDRcCiNJz1FKM9tNNtY8jkL8uBz0feofPlqt4+4vQZd1jx+Vyfms7kSMXsEfEt
	 WkWnO0mcRIGKo33UkjBZO3/oXNGmhuIF1ZvGBA4jkXocz3vkItrAL3BQVgwwXESKJNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570294;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Sd9ym6T6P2wVC4a0Q571Opd+erOZcRpF9hzePvR0po=;
	b=siSoQKgP/UcTJhL6qCkz3vgLqJ+sQTFSQj0SLEyKpxQ9NRertAq8vZ6pWZTMxuwJQPGo
	 ll67TIz7gtnkCP5bbEfPaIml94EWBGa02YYJWBMZUXO7EPw5aewF5fUIUxRPE6n4eywas
	 0RpZ4TVbOeu4BQOFvRhaltnzqA0Nndyf0r1nXGPwGguQcH4nEguw7+ByvN7J4nX5ifgJi
	 EyJmUOpp2TdHn3P087GiBMLC3kMvNQJi1f5YlNKD/xRQONvW3A3CmKJbeKQwrIvYZpX5t
	 w/FBUQTdwFfCbpQY+6bvRy7M5uP4WzPpsAAKeBFOzj9S2m736Ihzs9i8DN0iNsKhVXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmCtVk9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBAD606A321;
	Sun,  6 Dec 2026 15:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmCtVk9q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796570294;
	b=tKLe1ra4l/58ZtMvFyBAzEjJUyZzPxe8sBSmJV9vO9+5lck4ezUz8OkogvTY1JfgZ03Q
	 sz8mmXLNPWDnfzHp+kHY0bbOxX/0RzMgBX//RG7Ehmi4ndT2IygSaqWf2CehmMJp0z2D0
	 GQepPyHNeWtwMZnXlKtc9AJd4doj1nIX8KZ+cgH9CmNSuWleDBHe1iBXsn9kYVTQqYw0E
	 iZLqqfcirwDUrp90fioo+/FopKO12IB6lQ60wScBlxAwH7U/+iOdAftV/4Jsqza+WDs3j
	 iPToQNGoptueEKaC4xQypwTjThtwuekGc+qdp6WIq5wYlhLPsKCacorBeYXXRM5ZTeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Sd9ym6T6P2wVC4a0Q571Opd+erOZcRpF9hzePvR0po=;
	b=iVO2eZK8qLZpxMs/fcZ5EHRWO2gm9FWTMLHZg5lOvpctGfd6OCxKM5tw6dzq7zGfejnR
	 B0xtWitbbSmkIX+0VpYxgVdf3Qz18BfnJ1yt2GiEY4DmznLZb7e3YL+54ePsGzcwFDDzi
	 zF9uykZqi+r7MnJ4JAeRfkfKotdcRyCaBp20BPc9bVBTT6ffzAf6P623kj1CKEDO4fkn8
	 ackJKl/PqrHTE3S+mQkbVdO6B15NijDA5ACUIja6AzTfEZucBJFRqkbvfeWo9tzpDH4Hj
	 gjXTQ/4J5apQbzRGbpJerJb+P/knJIFsRX9cQwi1QQ25hOBllDGMMelg5dvUHYSEWPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 003AF1F0093B;
	Sun,  6 Dec 2026 15:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570294;
	bh=+Sd9ym6T6P2wVC4a0Q571Opd+erOZcRpF9hzePvR0po=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WmCtVk9q8bcH2J8ZH5na1WHz2css65uNdQDMsgbjr34a9hRzXMwBUShn2uChy6QaQ
	 oNFLgYy+AMBxSXF9Y3jlD4SZ9HyhgldBe/SgmGD47lQF2mRI6gE+HYhKXuTEFk+h7T
	 dt2h9Qv3bOobHxKlhk6oMeC2Qxc5SRgMPsw5nmJbqVdtooMfJhD3g9Mwox2MUF+h7N
	 cZeK+GagkRTSN48b1KQa48r/p3gIrNEzZtoDvNxO/iA9SwcTlWyGppsUuGnhN1vs/m
	 CnW1dRejTfFYTihr8k/r47EYRzD0fIKghHxQbyOsJkRaT7dfhBl6qJKpzilDM3UqzU
	 u5tm0iobcmpcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6ABB8507CA;
	Sun,  6 Dec 2026 15:18:13 +0000 (UTC)
From: Ruidong Han via B4 Relay <devnull+rdhan.smu.edu.sg@kernel.org>
Date: Sun, 06 Dec 2026 23:18:13 +0800
Subject: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on
 detach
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
Message-Id: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
X-B4-Tracking: v=1; b=H4sIALR8FWsC/yWMQQ6CMBQFr0Le2t/QVhr0KsYFLR/9JqBplUBI7
 07V5UwysyFxFE44Vxsiz5LkORXQhwrh3k03JukLw9TGaVM78jGMw9gFcqSpsb49Nf3RtNaiJK/
 Igyy/3QVOabXi+tfp4x8c3t8Vct4BGqGruHcAAAA=
X-Change-ID: 20261206-brcmfmac-6-1-53b895d42833
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org, brcm80211-dev-list.pdl@broadcom.com, 
 SHA-cyfmac-dev-list@infineon.com, aspriel@gmail.com, 
 franky.lin@broadcom.com, hante.meuleman@broadcom.com, duoming@zju.edu.cn, 
 rob_garcia@163.com, Ruidong Han <rdhan@smu.edu.sg>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796570292; l=2124;
 i=rdhan@smu.edu.sg; s=20261206; h=from:subject:message-id;
 bh=5vL9vkI2z8k5VkndCm0Orb+dv7fGcxVyWHXdSMwVp4I=;
 b=G14MY+YZhVsaWIDwXnBng2kmjXixTtNi2Cl7kh5wQmCmFbgQseY4nrJ+P/26ai1xoPwv/h5oq
 glYUFRV0H++C/oCoQ1+i1K2l1+VfFQnV+xkwtP6l4VeEbwSXuMvQYjT
X-Developer-Key: i=rdhan@smu.edu.sg; a=ed25519;
 pk=fIIMTvwLojwKL077x9p9rc5yWTqMT45WhfJMPkjDiSk=
X-Endpoint-Received: by B4 Relay for rdhan@smu.edu.sg/20261206 with
 auth_id=1766
X-Original-From: Ruidong Han <rdhan@smu.edu.sg>
Reply-To: rdhan@smu.edu.sg
Content-Transfer-Encoding: 7bit

From: Ruidong Han <rdhan@smu.edu.sg>

[ Upstream commit 9cb83d4be0b9b697eae93d321e0da999f9cdfcfc ]

This patch targets linux-6.1.y. The detach path in v6.6.164 and
v6.12.121 already uses timer_shutdown_sync().

The 6.1.y backport made timer deletion unconditional in
brcmf_btcoex_detach(), but kept del_timer_sync(). This waits for the
timer callback to finish but does not prevent a concurrently running
brcmf_btcoex_handler() worker from rearming the timer with mod_timer()
before cancel_work_sync() returns, leaving the timer pending after
kfree(cfg->btcoex) and causing a use-after-free. Clearing timer_on
does not prevent the worker from calling mod_timer().

Use timer_shutdown_sync() before cancel_work_sync(), matching the
upstream teardown. The timer shutdown API has been available in 6.1.y
since commit 59b82a2e0c168 ("timers: Provide timer_shutdown[_sync]()").

The difference was identified by comparing the upstream and 6.1.y
implementations.

Build-tested before and after the change on v6.1.194 with W=1:
x86-64 (GCC 13, built-in brcmfmac), arm64 (Clang 18, brcmfmac.o), and
i386 (GCC 13, btcoex.o and timer.o).

Fixes: ae58f70bde04 ("wifi: brcmfmac: fix use-after-free when rescheduling brcmf_btcoex_info work")
Signed-off-by: Ruidong Han <rdhan@smu.edu.sg>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/btcoex.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/btcoex.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/btcoex.c
index f46e40900..8a3141693 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/btcoex.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/btcoex.c
@@ -392,7 +392,7 @@ void brcmf_btcoex_detach(struct brcmf_cfg80211_info *cfg)
 	if (!cfg->btcoex)
 		return;
 
-	del_timer_sync(&cfg->btcoex->timer);
+	timer_shutdown_sync(&cfg->btcoex->timer);
 	cfg->btcoex->timer_on = false;
 
 	cancel_work_sync(&cfg->btcoex->work);

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261206-brcmfmac-6-1-53b895d42833

Best regards,
--  
Ruidong Han <rdhan@smu.edu.sg>


