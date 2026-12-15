Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325852;
	b=g3HgkxJl51yt/TTdBoR0tnvyk9RAQwih9T8fXc9YeI3fQtr8SG2N8Ud7w/jIpBSEiG0O
	 a2Nx9t5bBmfQjPH83b5+VHFK1zJVSX/BYUMtAGWlTg1wudJhiaDjSVKEAw2IGHpKzslZf
	 OVlW5u5pSebPFVmgFHbLadFdWBW6W3F2N8mSKXIAEZ3LiWisvAI9/woj0ag9LmiU/q6BF
	 9S2uCaNp2NtqhHC+pIEKXJsRVV2iCqsZE8omiSYBJ2XLkEK3JNhF3ZiW6XhzUewFM2HM/
	 q+60UdWOFj9VhFudObP/wwCEs8I0exusmzcvj2G+lDLCswEp3hC1hPq1gUlSc8mReEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325852;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Sw3eczC3gPYlDAxtJ1xMmnSP1oODBIAIrPp0lY1IED4=;
	b=dMNgIortFCl+dBjLJzkeOogDYFkY6Q0kMPUxPUmx8+q5i194sNLNU6TmwOYf3rzer+pW
	 8cSZk3krZETj/9yVSp/PmL7hX3g4bDGFnJ/eC84rQQFdonZaLghKpQMqnXIXWxXRwxSt8
	 q8JBVBwiqt8wEfe51eX0EMpozX+yNCLrG++AvG9C6nduHEB5xhTNkLB+zDwWeL7q6dlmZ
	 k7eh7BLfSHd2myGGwTbr6B0M7BLuDyiGc4MiNQyz6DT0f08ENH608DAyQsEaNIIv0bC5d
	 LR1OOcckgDFCXsgH8iF2OB85KWv+asYrvBAljqMQYodz8Vs4PrKBSn9Y6n4I34+1gVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo528q0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598B4606A31F;
	Tue, 15 Dec 2026 09:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo528q0d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797325852;
	b=UdoukbHxI/rkJUHrzTHwl0DpAiGaopiRaqkYcuod55uTTAtFrihAmn58Q9LV5jQ0pK2K
	 9FXLqIStNQHUImrQM86l+ZvPObO5NpIupfzwe+IV88ni8AGMsa4UQXrvkXcuzDG73UM3g
	 /kb2PFfxx/f9Y6J4OZnwyYCtSAGSaUhIPNjb+TB4gjD0KF9RkLer9yEn0FDIwg3poA5ls
	 OTPae3Z9H86+kLlj42xYwUgjRX4XTjRxCSc/NTADJTzBLUjBPPVu4H5M9ooKOkZbbGcja
	 VlQ4XHc5Ph9dzLRrGeMwVLpti3XVNED0JeN457kLGEbEVp6AXW+/cBUqOYlNaSnswoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325852;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Sw3eczC3gPYlDAxtJ1xMmnSP1oODBIAIrPp0lY1IED4=;
	b=bLm8FRQm8EFghjwo+k7Dbz2r25BjHhNj55GyaxXY8CTMw9KTUjCj+hzaQ51Vxa6N0uzR
	 QPFm1+qBzXpOj1PCdR7XinFjhoPKQyOcL0kr6QuqcKMKNi6hQVDsLUM/16yMhQWQ+zlWX
	 NOmE/T2b2yAo+haEmRuRkuJxWj0RYpBCKU59S23Oyv6njWuJ+3K7crE/v/b/bT0SDxBA1
	 psMsFgWA/edPp4YWO3HyH3kNoqhQ+NWzgH0aMxElDJC9UlLOCDdXSQEX3UtY91OYyjvTJ
	 NpeEsNDbTkycxqU6rm69Oqeqm1yQMFkD5BmSIDI63oXnEbG/9umVKte+PbY7/gOjvTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74CB71F01564;
	Tue, 15 Dec 2026 09:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325851;
	bh=Sw3eczC3gPYlDAxtJ1xMmnSP1oODBIAIrPp0lY1IED4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bo528q0deU6FiGJZe9E+CKTlzlXosYSd4KbMTDrdtrLJ8BRO2Jb7Y7MdxEahstlpO
	 /2d7Q0hQ5kjtZXFluTlzHHjLE64PhHaY7DMG3oFp1ol+GuhmqtzCgSaUFr6+OUlJAO
	 tG1TDEl7U6RxDB3vve18BC/GK91mrkvmkRKVo7dd/pb6MI4yTcxEi15uniiMd4iMmj
	 dy7IIT4vAg9Ddpluhc/dJOiWzX8047DvKYh+fMbpA85Lt0fETri8OTg/x30fPwpUdq
	 XnekPs/qw42Q76LUdAepyjA1YuHpeNBLvaXuiIyh5hMo+cvP22WpvqGG7zQ1nJ1ieS
	 hGBMK3YkG19uA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6B885406D;
	Tue, 15 Dec 2026 09:10:50 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
Date: Tue, 15 Dec 2026 12:10:47 +0300
Message-Id: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWTtJwbRBr2JcFBjtaApkoKZJ0
 7sXdfkW/29QSJgKXNUGQh8unGKDPinw0xifhByawXRm0Eb3ONc3BpkxS3KESQIJ9mdrL0bbMQw
 WWpmFHrz+rrf732VxL/L1u4J9PwACvJHEdwAAAA==
X-Change-ID: 20261215-mtk-drm-probe-order-53889218ad68
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797325850; l=1854;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=ytv2DBlsQEpJU1x/JTSUsXptJvxfLstPzpBAgeY5zv0=;
 b=m37v/ly7pRlyr9j0jJWh2x7mGnrITOUaMksgKHxbs9TP12f8N7jsv76fIVtgy9IbnEeeZpakj
 +eM3G5ukbBgA+uwdTVOBZmlKQajKn7pnnjUh3xm0D39xmmdL10bO3cC
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com

Two crashes in mtk_drm_bind() and the crtc it creates, found while
bringing up the display of the Samsung Galaxy A13 (SM-A137F, MT6768),
whose bootloader keeps its splash screen up when it starts Linux:

1. The OVL interrupt is left as the bootloader set it until vblank is
   first enabled, while the vblank callback is already registered
   before the crtc is initialized.

2. The bind goes on when the mutex device exists, whether or not its
   driver has bound.

Both were in our tree for the phone on v7.3, where the display binds
from the bootloader's state. The OVL patch is the same code there. The
mutex check ran there together with a second check in mtk_mutex_get(),
which is not part of this series. The series is rebased onto
next-20261214, where it builds without new warnings with W=1 (arm64)
and passes checkpatch --strict.

The MT6768 display support itself will come as a separate series.

How these patches were made: the fixes come from my port of Linux to
this phone, whose code Claude (an AI coding assistant by Anthropic)
and I write together. I decided what to fix and how, and tested the
fixes on the phone. The versions posted here are Claude's work: Claude
brought them to upstream standards, rebased them onto linux-next,
checked when each problem came in and wrote these messages. I have
read the code and I am responsible for them.

---
Karp Arabachyan (2):
      drm/mediatek: ovl: Disable the interrupt at probe
      drm/mediatek: Wait for the mutex driver to bind

 drivers/gpu/drm/mediatek/mtk_disp_ovl.c | 8 ++++++++
 drivers/gpu/drm/mediatek/mtk_drm_drv.c  | 8 ++++++++
 2 files changed, 16 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-mtk-drm-probe-order-53889218ad68

Best regards,
--  
Karp Arabachyan <karpacho8@gmail.com>


