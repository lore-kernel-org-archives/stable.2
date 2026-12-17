Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515177;
	b=smmOhYhs0wT9nSHJigt3ZWjwJHnhHnEVsKGOQylisT0PLWWJ3rhyQspmyEFN0FPNrNAW
	 E4lZoFdIjly3RVBuEfzxLAaEwuo7B5BQxiS03MuCx8W8bxOBSIUBRuzFJYswBi/wQSkG3
	 vOcA658H5ChoqFtuelnGzM7t9zvSy0YESOBd4MkMWELi4WEr7aJxQNqjA+xpdQUAthbCb
	 FIFbpiJ3fCJwh/Q1MI2hsy4uoIHUGwrqoKgPtV79IHJbfD1/p87wqjyyKs8/I8OBW5vRz
	 EYfih06IM4tZRqzBfXeJdPmZxyl1fdDhK+oDOXoSQRjsttTfEwJyKbNHnY9YuQ9rYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ll272oNkQQg92rvXOWmCDmr00EyjhMe2sT7L9CX4d0U=;
	b=X55jz9uilKs2pU/DnaY+WgmeJSJi4cpAxzas5ZzDH7o7aghuh5YRycmwVPoPodHpjnzq
	 LoSzreV66DRB6dUFlIz3i8/IabRHOWdmMv+OHDodKNE6nu4zivbMfHLfVLIEBknAe7Wgl
	 3W6E5ClJjQPEpB5KjYuMHEvlVxVXMTokZ+eWqPT5AeJe8/kWQQ+OasxRvF+IPgI2V6Otd
	 13FZnAWtCyYlHn9PsgBg6lzsFVZ4JSDgOuY8ikVyH3B3ATopB2UK61Z8dSIA2X5V90DCk
	 saSCKbRKvW4cP4I2E1af7bpk+7Vqr5JnmsIswFq5dcOV6RZhMJ/sIl43gWZ6PKU8v6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPWR6IeC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEB2606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPWR6IeC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279971F0156B;
	Thu, 17 Dec 2026 13:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515176;
	bh=ll272oNkQQg92rvXOWmCDmr00EyjhMe2sT7L9CX4d0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dPWR6IeClLfh9FGpBN7IEaf8H+3PufS7SqgBh5p7LBwD4hNa/zEwPBwti98GyLwVV
	 9JAr8YWjU6/3X7TlmH7jvpEz5McaUkUmRviOXAvRlg2JO46xGnaKYqDI7HdVpEvp4r
	 axzaNKxFYz3gsGTK6OPZY77E5m7ob6HcbwtecHAn7112KSPl2Yej7lIFaddjHuJQ5i
	 EyMg2H3YU6CeXIGgRGRRVoBQ9JwDCfeleERjYfBZ7x2lRNoU2Iup+CpblDmGuulM6p
	 taYw3sdQT57FlrwmNUmQ7n3I2fhkwNRTNcm8CRlFxBvtBJYk+Ryiej7IWU76jvcfzN
	 tK3KASkiE0ufg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] Input: stinger - zero-initialise driver state in stinger_connect()
Date: Thu, 17 Dec 2026 08:46:15 -0500
Message-ID: <20261217134543.2823144-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121617-gravitate-geology-acba@gregkh>
References: <2026121617-gravitate-geology-acba@gregkh>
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
[ sashal: Adjusted the patch context to match kmalloc(sizeof(*stinger), GFP_KERNEL) instead of kmalloc_obj(*stinger). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/stinger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/joystick/stinger.c b/drivers/input/joystick/stinger.c
index 1b24ea21aa304..021216f811c0a 100644
--- a/drivers/input/joystick/stinger.c
+++ b/drivers/input/joystick/stinger.c
@@ -118,7 +118,7 @@ static int stinger_connect(struct serio *serio, struct serio_driver *drv)
 	struct input_dev *input_dev;
 	int err = -ENOMEM;
 
-	stinger = kmalloc(sizeof(*stinger), GFP_KERNEL);
+	stinger = kzalloc_obj(*stinger);
 	input_dev = input_allocate_device();
 	if (!stinger || !input_dev)
 		goto fail1;
-- 
2.53.0

