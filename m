Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606988;
	b=R1KcHICCtVqE1D3LLxLzhkTOFQ5xcbERG160dwMJ2Ab1tKAE9hB6ShGjQd3h7vMuC+jE
	 iWC7gYpeY6jD8rxIWGHxVzOut2jqx3Sj9frbASdOEUEn09nNOdJYnyf8M61LXOdkqvMp9
	 wXRmONabKuSKE2QOv6uaDO1hQvAxdiHM3XUTwuPz75H4+qWJIbxykiq/HyZe2FKZ+3scq
	 jKtG5ODGWHZOVY3qZTKeb4/EpIpQQ9ZAbjhalyQ3EP1whVSzkdqWKp8c8gTp2oU4QzsP9
	 kRLeWVhlffgCu13u1e30mDZeb4aHuOSkCaKN/UeBdB9mOnZoe13NNF4iMOLZPYEMuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
	b=s1K2EKRCbvWRKnF5MWXieDtSi9tPnYAyBCP9B/0gD0t7iH26gtesit89m+8lCXD3eAEi
	 SWJ9ziz97iHG+OLd/he7pcOw3/trDVOaKV/T+G4wh3rOGSR+W6KsNgwSYlJurmAcmkttf
	 uG6VwWUQ6Hv4aQQuJIXx7VyPsRYk0ioYZWkhYNAvDF3LEgWEtWdTEhMesA8ThFoJ00ijO
	 82lCsg9a5F2Tcy8yJNOc6wSYcwzdYM/96ZI4ZIVmbYbCb9ch4px8pAlLTpMhwazMvCtpl
	 BWB3JPhJteIc66cwaL7ETvWhr//5wVC4iskxDx8VBZZDXgQvAobjzIK4TN8hoeTu6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O13b8Hm/";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD09606A699
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD09606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O13b8Hm/
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86621a2b4b8so700125a34.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606981; x=1798211781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=O13b8Hm/zv3JN9EbwtfMUlUSG9lOCNvlhyU5wqFSoeG4Wo7q2JWsOnCs2ajZiv/rqI
         P/bleOCFSxOPxy1I8Ah1/4KNN5ET7suMPG83pFRBMEQxrHzws6B7M5oTeYa8rSIju4UA
         3PLdBjRcwyToErMnBeCQqxN5W/9vsSAEEmL6AeSkZ/NdqcP3DBxtg+vMFtvL2Wcs+g8Z
         B44oNOXXwqrLxxXILm7fmXl3RE40BzLCjiYlmuYMZU5S630l65kXLrdqptVJcJsA3x1D
         /TxaeOxQSrz66AKOMtn7xvAsm4rSV3mcw6p6rDtrwxZa9ZJPGWhxTFLugxl2QFJHBLHz
         kYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606981; x=1798211781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=tSZTXlfUqOhafQYFdD5Au9HYMfS1Uk/bc0SuO8VQ+1UQAoi90jDVrACDOAN752P2j6
         LeYQ/Zgavj00Ypb0wItxiqRCiN9dMU49MZwkE8HtkEaRi1LKOn2mg9yJTw11eCUrRi3v
         DXviqT6LwVEqGlsu7V2HFVwY/H1KBVXBOHS5dNpvdmpJ+vNBVQwZqvDnKVGmnHFgUoyI
         /sUUI9R2YUF0CcW2Qo8vlKiXlhHvPH6R6bv0RohLYnW6TMiepxiWGi3mD00eoJrjsKV3
         p2jaCvmzcAbEEm0eIxu77eLwjhkVSOu2wSsBnQzdxic8eX0OUBPRRfHBx97cao3M2Aq6
         xPFg==
X-Forwarded-Encrypted: i=1; AL+hErFbITo+nBy+x16p+rMPJWZ9YeF/OTbpkpfru/S0q95VpnayAsAdSy7t2bgSEhocpakhhuSwrpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfy3r99ZhLnutsZpXJXIj9lmrOseKIJkzd3UduW4tzFYziydQu
	jOWW5jMpj1v4ORn46ZTOVUYjAPD8HUldnn3fAf5wtQCOqNCYwHaUIFJx
X-Gm-Gg: AZFdTZf8Z1+/d+qlHONcdvDtShkIZsnfibJVFyUlLvCwqdas71LDwKu7UpgdsUwxuze
	CJz48TaOwaVP8/KBU1nfUZS0aiotzy/NtIm17qSAywCPCVZF1jYPNTcdFB6NvgXdvLtWYHbTAer
	+Xa71b2rExjtJ0Lewppt+u+te3tdB5jj46bl8rTqgMO2vytKx8gZDBgK5oT2uEYu4Mz1LL3Vmm/
	Ejhiwmz5TUnRKOGSWRKFh4mojd/NTtx9pmdUZuIN4sTThvOzL9TvIFN3AuyIInhXbhFOZcuaBaP
	Cs6EIrfoRmRgo3TYSUAD9mJd0rRPL5Go2hJd8Ssso9bcb8zTGpgn5G/lcniCUWM/CKt3ADEtPgk
	zoJ898iGe3Vt6LZcXrU+bZi5+QWT3xfY6JvvdnxWxZjZENDx/syyN84Urmizv6JgAPj1zv0NVfg
	q90RbHwTmiETNuFJ+z733iYjFSSz+6EhURyFVtpPepP+agjAXa1xEJkB3zXtp79fS2ylPmK2rF5
	XpCvIJwekD12wt2O3a/CjwJx2kNBABh7zmG7eh7xNn0ivUAeeLAoUjdaI4lzpeKg7eS8oYNB5il
	jPvvZmewX7eX5qqI+6cqemWpq/waus0mLHM1jEKazMJXpDK1JvYiwWhUF3r3Q74MgHJOJZ+vDg/
	NOKtvwrK6y8wrdJk7Z5viyzbDaW6ys5u5dL5mvPreKDpXY7pROJmvB+dR6uFUwqRiAip7EuSLUz
	fVYN/BOzv21T+dImcb8559DYVaK+IQ179KEz6GtYbnrsJX4bTx0DyiHRso4afb/w==
X-Received: by 2002:a05:6830:b14:b0:863:6bf9:dde8 with SMTP id 46e09a7af769-86630498be4mr3882670a34.21.1797606981123;
        Fri, 18 Dec 2026 07:16:21 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:20 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/7] ublk: pin ublk char device over the quiesce cancel
Date: Fri, 18 Dec 2026 16:24:32 +0100
Message-ID: <7df73023fbc3e86d76956cbc45a2e1db19f83de6.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

UBLK_U_CMD_QUIESCE_DEV cancels the io commands after dropping
ub->mutex, and nothing ties the cancel to the ublk server it is meant
for:

- on a device which isn't live, it returns 0 and still cancels. During
  user recovery that takes the FETCH commands of the new ublk server
  without setting ->canceling, so END_USER_RECOVERY goes on, and the
  next request for such a tag dereferences the NULL io->cmd in
  ublk_queue_cmd().

- after the unlock, ublk server may exit and a new one may attach
  before the cancel runs, with the same result.

Do as ublk_stop_dev() does: hold a reference of ublk char device,
taken under ub->mutex, over the cancel. Its release can't run, so no
new ublk server can attach. Cancel nothing if the device isn't open:
each command holds a reference of the file, so none is left.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 61a5b69d1910..f974b23d05a6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5488,6 +5488,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 {
 	/* zero means wait forever */
 	u64 timeout_ms = header->data[0];
+	struct file *file = NULL;
 	struct gendisk *disk;
 	int ret = -ENODEV;
 
@@ -5516,15 +5517,23 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
+	/* no release, so no new ublk server, until the cancel is done */
+	if (!ret)
+		file = ublk_get_ch_file(ub);
 
 put_disk:
 	ublk_put_disk(disk);
 unlock:
 	mutex_unlock(&ub->mutex);
 
-	/* Cancel pending uring_cmd */
-	if (!ret)
+	/*
+	 * Cancel pending uring_cmd, without ub->mutex: see ublk_stop_dev().
+	 * No ublk char device means no server, and nothing to cancel.
+	 */
+	if (file) {
 		ublk_cancel_dev(ub);
+		fput(file);
+	}
 	return ret;
 }
 
-- 
2.56.1

