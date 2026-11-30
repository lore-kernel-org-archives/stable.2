Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051536;
	b=TYVmy8J3tmDP0IdYQcU0WUBdOdS0CtW/JiAAmXs7kHiELcvg2tXPLKwtZSWvapgKLc4X
	 vUl1ejTDXVsarytYDjrAoioGagQZpL0+Jatm4p/eR4l8ASKW0lcgwXClqkRI/ittNBGX0
	 EAdefFTCCHgWdowRPqnpIq5JGMJrhnox7HSEfrFwANAELc2MPsm9jlyyFsAIoDQvqL9hz
	 gBzF3nt1aMWmFDM9lnZCHOT3H7qo+lqin00VVdNeqQ56Hqlya4TGp1InK6R3Emg30L0bb
	 0bWys7r0a6JZ32qHh6A+3ekKIBD3n8/iS5AqPuMfxJvWNXZ9QjUhrs04VEN8IMV7L3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051536;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=V99pj409228wa9iY3d40Oz6zXYb87p44gEzYdGyZX5U=;
	b=RnRl9VSy726TiRraVyAWdFQtILczEqXENsChvdk3Ix3OUggpEtY7xjK/ggBpI4tVwY6s
	 yTW1LefLT4n+UFpo5Pirgb332RDkAE35Tp6T36vuyT28Uc+uOzHqXS6xsJyXMQ+OWWUz7
	 tyt4m+cF2vTHE0rbv4CV+Frtu3j4CZYubGWTn9WpNPkLOGWn4fAIA9Txsy0ijOooSnZwu
	 1pmvwNe8fJoB4barzbrcHUKGhajsEQoVXE4csfl37CVvLZeuyhvKGg1fHv6u6O7UcTBgu
	 JrtLcg7854CT7OA3KWJMs7hYsigSHpFiXQIdbH8tSzMgjjznWdMc/0dBkka+1tk128A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mtM9SHBP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+6+zyh8c;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A50606A329;
	Mon, 30 Nov 2026 15:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A50606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mtM9SHBP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+6+zyh8c
Date: Mon, 30 Nov 2026 15:12:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051534;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=V99pj409228wa9iY3d40Oz6zXYb87p44gEzYdGyZX5U=;
	b=mtM9SHBPPvPTwCTRIJlWnamI1sk33i489MNiehGzr7vedvM606FQ2uXcFuRjeLGQSkGUrA
	adGPJZRi6HW8THsxkVG1gPxbs6e4ny7nRniy/OR0HUBCsSfqrNan4drzNx9F+q152kC4pz
	+XuhZk9+U2vMCJVS4sx+adAlVOrFKOx5Pp6vagrB+MWZYsogcUfNkKdonzNrfvyykDjLzb
	DLP2tlyVvDA+UnJYRK9QOtaQZ1twQotIwwnSWOUJGVhTkNa7Ays9sfkQcfVoEsgICLPrCX
	jipMmKjaJuO5lAApgqgnTVOiOzsK+4vBly431sSUh9A20kHYB2Hu6oYzhzDUrw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051534;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=V99pj409228wa9iY3d40Oz6zXYb87p44gEzYdGyZX5U=;
	b=+6+zyh8chlahd/Ck2IzAVd5wNtr1/qRG2tmRV5gMYkrn6Vvi4+YtP3IFm84bZlzwTQ53bp
	ovA4yfRS3C9eCgDw==
From: "tip-bot2 for Haoli Zhang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] posix-clock: Initialize cdev state before publishing
Cc: syzbot+667788430769ef9ddf25@syzkaller.appspotmail.com,
 Jinning Zhang <25031212117@stu.xidian.edu.cn>, Bin Yu <byu@xidian.edu.cn>,
 Haoli Zhang <26031212468@stu.xidian.edu.cn>,
 Thomas Gleixner <tglx@kernel.org>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261116032853.825-1-26031212468@stu.xidian.edu.cn>
References: <20261116032853.825-1-26031212468@stu.xidian.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605153282.1190409.4479735883798617116.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     8db547d3ecd3a1ca528839c43a37371330835eea
Gitweb:        https://git.kernel.org/tip/8db547d3ecd3a1ca528839c43a373713308=
35eea
Author:        Haoli Zhang <26031212468@stu.xidian.edu.cn>
AuthorDate:    Mon, 16 Nov 2026 11:28:53 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:42 +01:00

posix-clock: Initialize cdev state before publishing

cdev_device_add() may expose the cdev before it returns. Initialize
clk->cdev.owner and clk->dev before calling it, so an open racing with
registration takes the matching module and device references.

If cdev_device_add() fails after cdev_add() made the cdev available,
open files may still exist. Mark the clock as a zombie under rwsem before
returning the error, so subsequent read, poll, ioctl, and dynamic clock
operations on those files fail while the caller tears down registration
state. Keep clk->dev valid so the release path can drop any reference
acquired by a successful open.

Fixes: a33121e5487b ("ptp: fix the race between the release of ptp_clock and =
cdev")
Reported-by: syzbot+667788430769ef9ddf25@syzkaller.appspotmail.com
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261116032853.825-1-26031212468@stu.xidian.ed=
u.cn
Closes: https://syzbot.org/bug?extid=3D667788430769ef9ddf25
---
 kernel/time/posix-clock.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index dab3729..0874a66 100644
--- a/kernel/time/posix-clock.c
+++ b/kernel/time/posix-clock.c
@@ -164,14 +164,18 @@ int posix_clock_register(struct posix_clock *clk, struc=
t device *dev)
 	init_rwsem(&clk->rwsem);
=20
 	cdev_init(&clk->cdev, &posix_clock_file_operations);
+	/* cdev_device_add() can expose the cdev before it returns. */
+	clk->cdev.owner =3D clk->ops.owner;
+	clk->dev =3D dev;
 	err =3D cdev_device_add(&clk->cdev, dev);
 	if (err) {
 		pr_err("%s unable to add device %d:%d\n",
 			dev_name(dev), MAJOR(dev->devt), MINOR(dev->devt));
+		down_write(&clk->rwsem);
+		clk->zombie =3D true;
+		up_write(&clk->rwsem);
 		return err;
 	}
-	clk->cdev.owner =3D clk->ops.owner;
-	clk->dev =3D dev;
=20
 	return 0;
 }
