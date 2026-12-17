Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515407;
	b=KU3J8AdcJF+QwtRXlkCQ1GnwO+x+IeAgKe0zDs1LgW/likTW+15Yj9wOlOwbfSCpv09W
	 i8J3TT2Cqiauib2Y8RTgt40IT0r5YmtBCRLHIjwaWWdEe/gWOXn0GJBl/X/EIYsQLzabl
	 3/W1202al3PgWj+jsN+ROP6gWTfQVPfOdTP335BmfgHTtREt5Mxl4VYTgwp09ZNrOtnCz
	 lcA7LSzaEwlo8klJZa5sgGD4OPO19HjEKZF7yHcqNjiESUWftHe9V/5Cu6DSTgzXBYnMI
	 25ibMXky/OuMEmTvgtUE0chkIwIHBzTWxPNkAYHSAlvoJXeUT224m0/f+VhbyVyB2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rx39nEe8CGaHasSyPr4q7HNT5uznoUQbHXyntomkjp8=;
	b=BbIDG4oIqO7Igc3yuMW5oUxMy+1jd0A9eqpHW6s+YY/D0VaWweByB9UdjqNHiwU0Mnop
	 DzaDqHTMWHshZQf0KC+upOOI6G0d+bbezRCT+OHk6pxI8Y5xrWPU11diQaQwSNluQT6Mr
	 VeS2Vc3MTEpjVttO8H52/yRXUi76CDANITqZ1tNCSs7Sfz4pHkpTmn2IlwW+4hB9IH5MT
	 41X4J9X7Z9JZxAMDZa+Mut69arDMS0CJyoIZp06JlEjgxVRU4+u+4wuCFMGwOIO1f+Rpm
	 BtU9pA4lGTfay+66j6DZpf/q8kN2xcniR/Bn6VZxD6TkdkJzJH6SQjqqs1isEgcYrtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FjKuX/8a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4DE606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjKuX/8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00BD1F01564;
	Thu, 17 Dec 2026 13:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515407;
	bh=rx39nEe8CGaHasSyPr4q7HNT5uznoUQbHXyntomkjp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FjKuX/8aLpWJbqruu+rT4B4AzNzShOb2f0v5eu0N1IcFLZZ/9uW0Trfgx97Gn5TYr
	 Y8sLe9b3Lo2P65BFHz5a7xoS2zbKAmo+Oq5cYyQfVJsB5Ukfz3vZqE4c4J9MfmfzGo
	 uM6s/NVZfQt42vlgm0RO8weNDoB9zcitKf/CovzPewDZfpmL4yWUMiz/Zv70lRWBIN
	 kr1ESi/Cmi9eNPQyrdtsK35eDSaVEgctnO9/yuUFjBe1YiolxU9MwSufG/v1RjP+ax
	 3Lff3NoY/6hc2V9/dndpmLD3bHAjvfdxWThmEKWq2uuirHKjhPeJ6TRgrAQsRXcifZ
	 xaQ9oYkuAOf2g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] Input: stinger - zero-initialise driver state in stinger_connect()
Date: Thu, 17 Dec 2026 08:50:05 -0500
Message-ID: <20261217134902.2843028-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121618-active-scabbed-a464@gregkh>
References: <2026121618-active-scabbed-a464@gregkh>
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
[ sashal: Adjusted the patch to replace kmalloc(sizeof(*stinger), GFP_KERNEL) instead of kmalloc_obj(*stinger). ]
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

