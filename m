Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515990;
	b=hUCSNHwRRB0nwn+mel5K8QYD8loG+PcYu7QLwLYdD+Ok5GIFzba1RFbG2wkQ9Zq/jpYF
	 PYA+q7KB0ttMJWHz6ea2+aCEdTfeFj03MQCv4QazkVmUi8dtyacxdPzPXPbgjR85oFOJ0
	 +Jl6RNRpbQDTo2lhMnTVZzAFW3cfJ+9PkBmgR/Cf7O56muvx89wJI6lpWr+wa+tBFMkGT
	 okKsGP1E5hRNIZGnbIPYVJM+rOfoZDWUXb5o+5AJhAGMii/jWiMXzdO+OktCJCxQcZsrR
	 zE7l/aHwM/0ahGY8oKqeWwUtlZfWMIh/9Xmm+eH6q39hruI7wqmWt/xAq0kNW0be0DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S+70fTyPuoTrvPo7tVFIn1PaeSbX+nskzhZr8gzbf6I=;
	b=sSUZmpprhBKnAgVLXsM5hS/uvixfs4t5ZOfJCIIYCjkh31eWBzF2WKyMney33dzBxdm3
	 olfIcuTnDT/rGC7AJxe8bJoYvfMC9fI1u5ceGDeW0oJhKNHux5OC/SARzgd5s7RpM7WN2
	 XPinbZPL2fZ4a8VxGKi5fNdqQtirOD4I2Rd2BobbJhfFQ1WI9WMgut4satOi3La3hfaAp
	 rwPO5tMmebL6Wxf27tzUpvLm/TOayaHCM4Wc5HE/ZW637dgL9wkup7vslRMlkQMhrQJ5s
	 GAzsEoCY0octKng8sRSaFkzwPBBcovVWCGJkCxFXhe3mAS5gEti1oZMYv2pdpz6tuxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ff8/x7nD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5936A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ff8/x7nD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38EC1F00936;
	Thu, 17 Dec 2026 13:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515990;
	bh=S+70fTyPuoTrvPo7tVFIn1PaeSbX+nskzhZr8gzbf6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ff8/x7nDpVeiiwUt8zB/6Dzy5KmpM+Ne4qTdQpu6ECpCvaKeICrQkdw/ZXrFb/8cG
	 fBRdLze5EAFuT1hX7BxGH0ZUUpuh9FhDNzOwv4aeCWUHkmyohClyhYHd/LlmSv0rh0
	 pK1eRWFYOWhlCyMIzcTK8fe4LGM6JkgWPHPlUlVV4wVSQ3v1i6y4UNmKZ9xpwBr9re
	 bK88o70CN3BOSL+Ki1R40vxFzsFMy+MIUsAThulthrzxiWtd6cHaqAUXBITeeToh44
	 zvyddynvmHRs+ntG8qdBa8uAjcq/xWr3AgpOy1daJmbnBoZ66PKuGEnXUvLJ8vGsfj
	 Yfpk4PgGzEzvg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] Input: stinger - zero-initialise driver state in stinger_connect()
Date: Thu, 17 Dec 2026 08:59:48 -0500
Message-ID: <20261217135910.2876914-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121618-ecology-snagged-f125@gregkh>
References: <2026121618-ecology-snagged-f125@gregkh>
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
[ sashal: Used kzalloc(sizeof(struct stinger), GFP_KERNEL) instead of kzalloc_obj(*stinger). ]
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

