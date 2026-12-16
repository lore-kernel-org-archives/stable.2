Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407986;
	b=bqsDEJJLhmgq7p4CcoCymB5VxTgkvP14wD4EJKYWF9/EZ+as991rWoXx9yBlJwLUrC5D
	 cYwrmYGPGG6RSAwZyICEW9WA0ybdgJ2h8EFE0pbn+nWkB0nE8ZGoKs5bfGKiFOXdWJdaJ
	 oD4o5inK1f2Rjty0QaEVpBkqcjTKecO4TmYODfbZinkdzYcoJAhLdRgqh8nk6riM2VRG6
	 qBecOl4eKIRv/0ggpWejLRiT7LKSp5COyvp4YZlIRPU0OaDvl7RpsLV5Kk5mAj03rTK3w
	 56oXE8uC2B4bfSXPPgjxgBcM7K3debkCVZVE+dI8hPGfruccX3t/rHPEFinI5ybshXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407986;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=v8FRgibdHSFljD1HbcA4snEBUNKRIcSaQfM1CKeZvz8=;
	b=P7pzoc3OQQ1Rr3rrz20qeC0EDMTFEW5vB8VJ5oSM9FOJWVaLrp0wySeRmYJiEPo+a6QV
	 VPPbV4F8QepDYW4pIpKk6JcglUVtDK6joeGY2q/r9tt4wcHJxP8nGtrsaoWWXzUxO5YBN
	 Oc7inFibGCefu99sznAvMq2Axvilqiuu7JT+oF3DrHdafcSM2jivmJ93i1BnDG6or7LH1
	 Gyqfwewf/Cx2qgUV3z8w0KrYLeouoyy2qIO5YFPiD5dx+Baw/bryYK8XIPJUA874VzkGC
	 o5x7M+wO1sjnqRAxjdo2YYdLpeD0jgrHwjrxy2bzI+Y68jhdKykiDXYxaCxkrBR33Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lV1lXaaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1B6606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lV1lXaaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1FB51F00936;
	Wed, 16 Dec 2026 07:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407986;
	bh=v8FRgibdHSFljD1HbcA4snEBUNKRIcSaQfM1CKeZvz8=;
	h=Subject:To:Cc:From:Date;
	b=lV1lXaaJjG2pq+WJ99HlI0abbK6Zz+iIdZBIsM2jZLEhhvLY2c63YxzmwZMZt5k3q
	 uFd36dX8p6K0HgLz4q1yLrF+NPY9xA21aCSXxU6ij1XpSAZ8B2uscETAwr0Y+EnvkK
	 NEvvsp5JVcE/o8zza97RLWSx/MVkR61223raTxDk=
Subject: FAILED: patch "[PATCH] Input: stinger - zero-initialise driver state in" failed to apply to 6.12-stable tree
To: lee@kernel.org,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:18 +0100
Message-ID: <2026121618-active-scabbed-a464@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 5c49f10c44a50c6dca6ba28ca1141e85525ea1f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121618-active-scabbed-a464@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5c49f10c44a50c6dca6ba28ca1141e85525ea1f9 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Mon, 23 Nov 2026 18:31:11 +0000
Subject: [PATCH] Input: stinger - zero-initialise driver state in
 stinger_connect()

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

diff --git a/drivers/input/joystick/stinger.c b/drivers/input/joystick/stinger.c
index 011f9b137dca..021216f811c0 100644
--- a/drivers/input/joystick/stinger.c
+++ b/drivers/input/joystick/stinger.c
@@ -118,7 +118,7 @@ static int stinger_connect(struct serio *serio, struct serio_driver *drv)
 	struct input_dev *input_dev;
 	int err = -ENOMEM;
 
-	stinger = kmalloc_obj(*stinger);
+	stinger = kzalloc_obj(*stinger);
 	input_dev = input_allocate_device();
 	if (!stinger || !input_dev)
 		goto fail1;

