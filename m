Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762589;
	b=d433IknPthrYnqtV1/+BuH1yfm42TMTIoNZxkBUf/WlQohnOMwe9XsCC4aviVefW5cpI
	 cxIQcmjraKLHG0yjQMvzZyN2VGmPrqFITByLm0zPgSkkmP4BQTmD6BRNHWvAUPsNgAcjz
	 kHhE8rx7inlFlbctE1beXAEiS7a6H1K8psXkKadLF0h+OQpsEmVaSQ0yuzbG3VJJjmE0P
	 skG4ct6vKeg+uIrPboNKtaEkST3PtR2Q+E+TFlU/aR5v8Y5WtukJ7nR64ZeDBY1IA7Vtu
	 a/CfnEzwk584tGgA7XmnouvModk/qOJOyK3khBRueMKwvBTxSwJunYQ7k995v/2dbaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=l/Iw8bO11CgNlSw9O6kMTCHJqowAsMCWsFeSlQIAM04=;
	b=nhrKQFjgJBtIcNXIZ9cHF4VspyeFyVA22lzq8QMx0gw3gouBfGg8O+8eWaF7tAlhJeGV
	 X7q3m8+eYK4izyOD1u1muZsIG0QdEU6pJeSKWS0VsLCku0PevgZiVTDqfjqgkjm+qsOMU
	 9KPl0uTxKe/1sUO3X0y+Kl16QuZURE86jy5Ua7j+YLYA+VdkRNJEOzu1Ybbij/wHONSSt
	 rSzYj72/xZcgD9W8+Hy0LPC8+a04H5yPhNHeEbrj3wjrv98l0ZYc5Q/tmbxciCpMBKd0R
	 mjgKIgVLdVqWbHgMonJq+xy8usmXoNJOB5+gUrs5n2C39g5XrCnN8hFbl62STJ7KTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVRwdbXA;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B604606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B604606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVRwdbXA
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6179897f8f.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762587; x=1799367387; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l/Iw8bO11CgNlSw9O6kMTCHJqowAsMCWsFeSlQIAM04=;
        b=PVRwdbXAjNtA4fccD3+u4U3H/5G3eo5g/KOEERrL9yLu7BBTk3dPVhnyzj3ZoNu1/s
         QymH9UkbLVfCMLxZ+wbDd2NHk31hT4uc/Uypk6lT1R+eIYTfw/rAT4ojyx5636Edrv7X
         f5x9FwKtYvBNLkudTzhvyHkbCmRAlPHf2l3pmQ6bRHQq+JbsUeev4924G2N7q5HokGJl
         LHIQgTVXvB3Faaoc9Jp737uzKqPlPcBy/poKvbQtCYHxhL55E7IoPzRztUkEGX63n7ta
         x4TjJVtR6lC2t9ObnwKagU8GWUg30/EAx4MNcfuGP2rqYr1FTrjj5Vj+VvKLSmF4/8xf
         bqww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762587; x=1799367387;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l/Iw8bO11CgNlSw9O6kMTCHJqowAsMCWsFeSlQIAM04=;
        b=Vy8rIyMeYhXubTyu5RixsWqHeJXoNtx6OJyZxPe8XNgrgsMBV0zSKn0Cl93FF0vsVu
         6pHWAGvm5iE1mE/5GXV86Lbe13NIHXeaEMs+BrVjx57nApqAED7vYigSowPm7EpwnmtE
         SuP9kHtoJUhP1K5z+XMpEcvLCWijPMOM3vkN0nWAEJJiz3QWOyhcfCzELQTZC76JglNN
         2EgrJzqeW/XAWHNFpSLH+YImW0pBulkl5XdWvq4MCOnAI5eURGKvHxsxNUVMA8T0Lc3P
         owHg/LZJ90Rt6LHrbxnvGZk4etudH4a/TpwzMPYX91SMYTPa6CcJGIgVp3niKknFv+yJ
         8IdA==
X-Forwarded-Encrypted: i=1; AL+hErFCUx/QzAkNSOzr3o03wSMZHtvn6zxhlMsGJ+n6h/wPwVqRDVFFZQ/UJdTfFK6q5FpOna3XTko=@vger.kernel.org
X-Gm-Message-State: AB4q+uEypa0fBdgvPJpCk89lzPTgFGXuR2Gywq97R/a3v/LH9U82+SPg
	FONYTWCUNdOms22FeEYIJqevX782n5Voj+Z+EUQugNb2CzSrZVHPEC+93yOXGrh5
X-Gm-Gg: AZFdTZfWOb5ggf59vbH0atBFSg90EWhr9jU6wGXR3/h98lM2tJfNx3tc05vk59iSiLj
	mO3zk4QTd/0Ejpt1OkPWl9Pw8qiYcMU6TKBc7Ubbr1fdNpJz6xswGVxz8Y0VAHaOVi13E7d5+fL
	CT+YwuK2lZfKyu1xVAmiwo41tx1NaCVOaNhn/XBTVLD8pArJhJWDgsfo4MsgLAY672sxU59nWc/
	SYwrTxDOwct83OjuA1hUxqh/3gh1WzaGMvt1yyvuivZ5djsGmcBnSRK8vMgqXHo9DJBKY2clDvH
	RwoQTe+1PQxMZ5ZIqDbPcDgwTj2j0B9oibkx9ZwOj4EE4yzfo1NKXAynpLn3MA0g1AZbxEB/sGn
	zty4tdeQWCvbEW6WLqOar6ZJln2G4o1eHSdMrF2gtE2x13WJIv13daJTiw7Y8ZrVDN9jmFmzXdz
	Aidg6xbf/AxjCKHBL/cR0ao0lwsK0V9JoMnZSpuYt/ypGzI+8Oq7Oeuz3f2OuHZf/+y52yVrnrT
	fVGs7xxpwf2DN2ezi/c8mGpL+o1HeqifceQONkVWfrckCwriWESldqqianbYOWBYTAWjHOBZsfN
	f1tdibdv36M3mItek3gV6ltIwTXw39mB4zzRadcxpA4rYXP1LVKVcBwvAVg=
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id ffacd0b85a97d-4f00dbfff8dmr48857929f8f.23.1798762586698;
        Thu, 31 Dec 2026 16:16:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm81303039f8f.17.2026.12.31.16.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:20 +0300
Subject: [PATCH] ublk: don't walk the spliced batch fetch list without
 evts_lock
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-ublk-batch-cancel-uaf-v1-1-7edf6de478a9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtYWpjoq4iHNKYuOqq0qwhj7
 27djt/h/xcomk0LnLsFsn6s2Cs10KEDGTndFe3WDK53AznfYw3TEwPPMqJwEp2wckQlPhLJycf
 BQ2vfWaN9t+/lurvU8FCZ/zNY1x/dYL2MeQAAAA==
X-Change-ID: 20261230-ublk-batch-cancel-uaf-e1a711c93f63
To: Ming Lei <tom.leiming@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762585; l=2863;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=59xneHlspJA+aUfqvsDaaPUfA/2UjwCC8XAvg1g47Uo=;
 b=rdB2EdqfBHZSiqME/6HXK5ifkmHxzcbM/vATGiARKCa+XDyH9BlUSDEtjX7Ci8kB7SB7sxM8A
 MdbrLyK4i/1BsQWGe8lOsekFmMpSk/4Kjt4Oj5qNzgrD5q7a/drwAm3
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

ublk_batch_cancel_queue() splices fcmd_head onto a list on its stack,
drops evts_lock and then reads the first entry without the lock. At the
same time io_uring can cancel the same command from
ublk_batch_cancel_fn(), for example when the server exits while
STOP_DEV or QUIESCE_DEV runs. ublk_batch_cancel_cmd() then still sees
fcmd->node on the stack list, unlinks it, completes the command and
frees the fcmd. The stop path then passes the freed fcmd to
ublk_batch_cancel_cmd() and reads fcmd->node after the free.

Take each entry off the stack list under evts_lock before completing it.
ublk_batch_cancel_fn() then sees an unlinked node and leaves the command
alone, and io_uring_cmd_done() waits for any cancel that is already
running under uring_lock before the fcmd is freed.

Fixes: a4d883755399 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for batch I/O processing")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Based on current mainline (f69035c81d). The window is small: the stop
path has to be preempted between reading the entry and taking
evts_lock. No reproducer was run. Build-tested with LLVM=1 W=1 and
BLK_DEV_UBLK=m.

Josef's "[PATCH 8/9] ublk: claim commands under ub->mutex in
ublk_stop_dev()" from September took each fetch command off the list
under evts_lock as part of a larger rework. That series was superseded
by Ming's "ublk: don't dispatch to canceled io commands", which left
ublk_batch_cancel_queue() as it was, so this is the minimal version of
that hunk.
---
 drivers/block/ublk_drv.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 4f6a337b81..35f6e34079 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2956,10 +2956,23 @@ static void ublk_batch_cancel_queue(struct ublk_queue *ubq)
 		list_move(&fcmd->node, &ubq->fcmd_head);
 	spin_unlock(&ubq->evts_lock);
 
-	while (!list_empty(&fcmd_list)) {
-		fcmd = list_first_entry(&fcmd_list,
+	/*
+	 * ublk_batch_cancel_fn() may take entries off fcmd_list and free
+	 * them, so only look at the list under evts_lock.
+	 */
+	for (;;) {
+		spin_lock(&ubq->evts_lock);
+		fcmd = list_first_entry_or_null(&fcmd_list,
 				struct ublk_batch_fetch_cmd, node);
-		ublk_batch_cancel_cmd(ubq, fcmd, IO_URING_F_UNLOCKED);
+		if (fcmd)
+			list_del_init(&fcmd->node);
+		spin_unlock(&ubq->evts_lock);
+		if (!fcmd)
+			break;
+
+		io_uring_cmd_done(fcmd->cmd, UBLK_IO_RES_ABORT,
+				  IO_URING_F_UNLOCKED);
+		ublk_batch_free_fcmd(fcmd);
 	}
 }
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-ublk-batch-cancel-uaf-e1a711c93f63

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

