Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407980;
	b=exTTpUypu3xFSgde9woNRtYXOfHR8zaj5cZKenkTBQOYh3YnG8aajywnx21QrozXmLIw
	 eJYBsUhz+mSyAm0q8WpeJnauC4V3aXOxcTIND9EcGVpxNjK3Pmb0M6hz04uDc3szY6ecH
	 ahx8sYvPYN4tcq++5Zu6e6QjQXKZQhmVCpc1u9/Ng7TgvuGp1DWsbA3F+Mi5QEd4/sFDJ
	 Zj2lwfEOZNFY62/YSWZ/m6NYU5cIOP5FwGhs4/bH4f31xeNeepkB4NtpEtHdIy1NKSAuF
	 qw5zIaI6KtIEGN8BIbMbEcMRTjXE0sgZVSemmoMOVsX+wVjqxBI0jVHNQ7/dVUTv5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407980;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A4FswY+3CdgbRxBWXGesqZnw40OE09lcssAlgy7gy/w=;
	b=uUisnvHjooLAKUDbY0FkyGpmPI5O/WVhSG74c6GMfN9+BLDN9bPewUxX53k74GPNqd/L
	 V6LzNQ7lyAd6frSLbxGpBWErec3Mbxo+qtf9Y5j3mstnH/XeN4qtA5wOKTKioviwViOGm
	 8G2isHKb+NQrfM7RHXWLRsd9FI+zZ8cKMocf3vDqZpO6C7pk2TptNgvocFy5iXzo2ORC6
	 ITRNmI8xuJpsRAmN7YPAUK0x7x+jslDZa0yLjvaaIWQfcOReAfOULZ2faNKBOJAROrUt+
	 DMXd2DG/Dr7Il7jqlXNkKk3Py3EUUL1JoQAo38Ej879YojsJd4WWI3TMoymOSR6G6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NsNiAwh+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9365E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NsNiAwh+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8861F00936;
	Wed, 16 Dec 2026 07:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407980;
	bh=A4FswY+3CdgbRxBWXGesqZnw40OE09lcssAlgy7gy/w=;
	h=Subject:To:Cc:From:Date;
	b=NsNiAwh+1s8sFzuXn/ne329krVkVbhCeK/f0JdMnBwCq853JV+cy7AaVFXnFVDAXQ
	 /lg+tkTkHqSaO/3RilHw7AHzY1Mi3rMu7pwrl0bycTgvckzAqVJw6eiaU6LJ06zhTY
	 Rvc2OfXt5BM9/Ja8d6BVoeaBPSzGp4yD6YpbaT8o=
Subject: FAILED: patch "[PATCH] Input: stinger - zero-initialise driver state in" failed to apply to 6.6-stable tree
To: lee@kernel.org,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:18 +0100
Message-ID: <2026121618-appeasing-drier-6338@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 5c49f10c44a50c6dca6ba28ca1141e85525ea1f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121618-appeasing-drier-6338@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

