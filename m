Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515800;
	b=qqNay9RrO97AymLmP+nOxwbUH7TelyM97Pl9brByNhesimMDQjbpCN8svV6v+LRebaRT
	 Sy1475i/MZlZQMW2W/5RIO+eeP0YEh8JbstKJgrKlD26hRNyvR1Voqhv7/M2KgXGGjw4v
	 jSdcZ2FeydCLNjnrMk9BA5CncpVCxh6e4AHF7fqT8idKBeGYLicaM19ZVdoqT7FKimQV0
	 /os9iwNNBwY9t87IduIcel//RQUadZSc5q0gfyxqE0tewBtesbbbiFE/70/1L1WeFTnHW
	 SYXffrD12XhVXNPDALXdt4ohyLpKNZf9cCjaxC77WYRPHG/M2CMoZ5SCTVfp0jxzrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=a7tHtGsKYlK5Jcsv5zbvSK0XyxSS31j//bTZgpX3SnM=;
	b=1XJRMlYP3p+AvAm2iogSW2H8QgHbhoTXX3a014P4V1weRq56Mqh06pElbEt3VZpKHdP0
	 An+ozQaKyAZ8XFsQCzeQi03xVZdUmgwiML/zfCJIQjGJC2uSe5Ua9tGECX86lS4RDkia8
	 udnuj80eO8snd7Sh/OIMZkrSbRwr5MDbhK3eh1XKAhhMvhf0Cgt5RszfAeh7686751QbI
	 MvfoehU3Seax6cgzNMTx89D2SxwsItPlubm6GNiLLWZJEd0uO6hy/B+M6zIaTS9t8akO8
	 GLHK2IfPdUKmfYJQFgVBKXJpGvxIEMDaYlIQZzvIDeiE6UQMNn09oD3WvPRiq+C6iTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7PS+E5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A71606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7PS+E5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F4C1F00936;
	Thu, 17 Dec 2026 13:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515800;
	bh=a7tHtGsKYlK5Jcsv5zbvSK0XyxSS31j//bTZgpX3SnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L7PS+E5rM6qHsJS+e04TWlnRn44XuapFPmpnwx4d07//gZDlCSIW3G7Oee22R0yPV
	 dCwGNGrQ9OkzfQKnke+rFrqnjxfJHbsQigV5DwgZXfjNbuBK6np/Z6miOyo+aYI72m
	 WN/+PRIe/I0LF9bpD0EdasVCe+KayxQo2YiPQ5UuaiwpkFRJyJnnC32H6vLiV1z8mP
	 Ssv0c8EHW3OucQbiykKzvx+u4KyCN/6/YL143V80A0Z/rUIK74xgpPXkscJ2sk4RwV
	 wmk06Cm7fi8h9DijmWVfGa4quHiBNYNvpSJmtHUio/bCMr12rJiETtZ4Yu0iT8SCMh
	 utHEAStTjgKLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] Input: stinger - zero-initialise driver state in stinger_connect()
Date: Thu, 17 Dec 2026 08:56:38 -0500
Message-ID: <20261217135603.2849077-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121618-appeasing-drier-6338@gregkh>
References: <2026121618-appeasing-drier-6338@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 5c49f10c44a50c6dca6ba28ca1141e85525ea1f9 ]

stinger_connect() allocates struct stinger with kmalloc_obj() without
initialising the signed packet index stinger->idx.

When serial bytes arrive in stinger_interrupt(), negative values of
stinger->idx pass the stinger->idx < STINGER_MAX_LENGTH check and cause
stinger->data[stinger->idx++] to write before the start of stinger->data
on the heap, corrupting stinger->dev or adjacent slab memory.  Initial
values of 4 or greater never match the stinger->idx == 4 reset check and
permanently wedge packet assembly.

Allocate struct stinger with kzalloc_obj() so stinger->idx and the
packet buffer start zeroed.

Fixes: 17dd3f0f7aa7 ("[PATCH] drivers/input/joystick: convert to dynamic input_dev allocation")
Closes: https://sashiko.dev/#/bug/linux-bad333c0-5b62-4ca5-ad93-204400bcba3a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-6-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Used kzalloc(sizeof(struct stinger), GFP_KERNEL) because kzalloc_obj() is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/stinger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/joystick/stinger.c b/drivers/input/joystick/stinger.c
index 530de468cb617..d3a245aa9fb64 100644
--- a/drivers/input/joystick/stinger.c
+++ b/drivers/input/joystick/stinger.c
@@ -118,7 +118,7 @@ static int stinger_connect(struct serio *serio, struct serio_driver *drv)
 	struct input_dev *input_dev;
 	int err = -ENOMEM;
 
-	stinger = kmalloc(sizeof(struct stinger), GFP_KERNEL);
+	stinger = kzalloc(sizeof(struct stinger), GFP_KERNEL);
 	input_dev = input_allocate_device();
 	if (!stinger || !input_dev)
 		goto fail1;
-- 
2.53.0

