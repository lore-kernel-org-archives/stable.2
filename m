Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466032;
	b=oYJHEC6jlcMWGCrOB+3Zi6VlgZqszRhRpwLDse2vYb3bMT/3r3bYiE1W7961AQTIxjNO
	 GCJ+IYBPlzvTuzkokpEhCZYVA8Jz0f2M8A3yBUezVjcuTvxS9OZYHZISjRRYXOkrGMKHb
	 AkWjxczkdbRU63zRFSxayymDBHBgyVaX/Asp0q+7Zm+xx5ykSlatar/8TeUngCNEj+R9C
	 k+vHvxjcMF2VLTVAiT/LHkr8EoKZQkW2hZyePqJlpT8zNPUXfrsQNE2Q9+4KCbwdBfVVg
	 DMwo0tQYS15wLIfZTz/WiNRbyjjKm1J9OacYjKpwuNt63eCjWsDpu97ncFsGCs+DBCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJ3aLZzEJ2NeB42EIVnoieL4DA+eqZ4+zr1S6J8dw+A=;
	b=Rv/v1L3msC+g+Xf5hoofLrDAYCrhL0UjvP/qF8Tb+aplVIYPFctilpIRqgtfUMJa2Qmz
	 2nB9X3fvCTvZHy/M9bechITFR7DAOnFUvgmGq1+LEbnW/AKaZj5Mr7npylxOEj/nBgYGj
	 2PKsWcPnKVkUjOQBCdxcuPrK32vpsJ3urf3R7Zl6Bn9np1OUpX4HtoxbeJ+19YIPb0yuv
	 o/6OzcUtGL50hg8XT86HCdFm4VfrX0u1gzz/zyziOSq2WFDwa/qFtnjfYPmXfI3t1RewY
	 ehV7m/U0UE4UbGaTuqOme5ba/Qq8cWlHM37qu3serhbQDx5Lw1jXLHpvbd5hjKbxqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtNMEuaM;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646F2606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtNMEuaM
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53dbe9b8d6eso3679719b6e.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466031; x=1799070831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ3aLZzEJ2NeB42EIVnoieL4DA+eqZ4+zr1S6J8dw+A=;
        b=LtNMEuaMTDsTh38vvRPtpkJaWV3bozUxLnQbtZTMgHQrqFfQ0uU/KDlt81eUtZ7Rjn
         J/bLfPVaNdcx/fzGuY58fbhBRfpeLLjrvARX0wbkiJH6WOF/XOer3omLcAqFSdMuHiVI
         Yudo+fDeSxo4waTEb0vnz4+VsGX6BWaDzjtzSK9OK66i8wB8ORoMkyUP6/kl1JoycHpN
         I4jZyhiohhL6da1/5TI3DnDQrENXXLWg64OFb55yN9GjocPtzNIyGah3DjmpZKlKz52b
         tpYeV12UXaLI4+L0l++SNmDuUXWD2i6V0s3vPb9SwaAMmSMl9UaeJZWQ2mUSHR+QPCO7
         jrjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466031; x=1799070831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ3aLZzEJ2NeB42EIVnoieL4DA+eqZ4+zr1S6J8dw+A=;
        b=wpzlvzjsddNFT8xw68CpQVgavQQTizqQLaX5KtSLlUq7kb3e2PyIlGeeol48jgh7dQ
         +MtuE7AhGPMO7wvFPoFpfy/V522N6Zny1oxv0VS48mNT/xqA/MeQPH90r0cZcn977Ivq
         qivCl+iDS4XjFjeJJhVBWBJ98K9hFA+itBbtNLfmEb2ru7ko/JNpS73vVhHlF/nJY7pR
         ZLMHAWz0nn/LSG/1G37MXtyP75rxg4VzCU4ZHbZXHrIy1D/JN93l2OrSDt1NJwzSDerP
         en9e+ZTip9KC9waCohveI+D6CeVrwZjp9fbeScMEtT7fXiJQ4hXALYAHusxWEsEN0uc9
         fu9Q==
X-Gm-Message-State: AB4q+uHAP/strlP+zxOzwAuW+35Aujhm0ldsHxN4Z6/zb4xoNHybyQa1
	HJPk7xOXIL1SkU3HpncKjczQJQiVbvKwOjbwyrMWUwjAOELfk/eYJBWU5yESsF0FPF4=
X-Gm-Gg: AZFdTZfzLkGSfr94IqF6IUCGUqaeMxbNxOAzj4KyDWRumLUL2jRi3c5O/va9Z78Cgqi
	pkdvHjsnw9CN+rXhVwwXfdQLaolQuSzY0dhewL44g60iveGqjdTCSQWHZ66tC4A+F6/1XRDAOuO
	nrfqA/H1WO1zJpIsjdRPRPlMvc6Z9gURbGNDjYnIOjdJ+ziDExyRrG3np9UuWd49FPzc7SYs7VF
	9Yz6uWqVpg7c/KoXZr9V3n+yfjtz6WZpZVJ0hjoD922bw1Ppnjd6b1BI1fQT2yaPNN8yswdmzq3
	VsukXEdiMFbKfj21k7JCqURPGGa6qvGS1N6LiiOQbAwVoMol73PKZp4CzuWtk2MXQATtEKjto7p
	acxkQ1P0EI0C7aGqIFdZH1GktGdZSxpN4nUWK7Ip1pkngchZ1WtCT1AnPjEMLoAnxDLWYZRNw9r
	+LcLa5r59N9xeXw72+RJHdwit5L1OhaLCypbhueclZ50k8E0ED4qoFZLeKyn9BxqC4yN0x4dN2O
	qKz/WIUt6S37s3T91BP0uG9gJRbiUoLzAiatJNO48Qpz16CN0EVb/R0wsqasTDnpmsBsE/Mhu86
	DXhUiZ2hd05GqslmimcyETjmnWQpi63rhuHQOe7oA7yYsyskImCZWohnuEycBH/FabZFQeuvirT
	iNY7s0uFE3Du/SatUwaNCX0HFEcQxLKPKwysRpcRgfuIFLFz9/qR3pRxZi4dksG5hbxIOk8ii1v
	soysCZHuIQCXbCaZtuirmYHRlvgogzD+Oh3TcqbAE=
X-Received: by 2002:a05:6809:20c5:20b0:4f1:a3ac:a637 with SMTP id 5614622812f47-589a396deb6mr8331420b6e.27.1798466031341;
        Mon, 28 Dec 2026 05:53:51 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:51 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 03/15] ublk: don't issue uring_cmd from fallback task work
Date: Mon, 28 Dec 2026 21:53:11 +0800
Message-ID: <20261228135323.3014430-4-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Jens Axboe <axboe@kernel.dk>

[ Upstream commit 845db023a8aeba8b14315a846dcfba31ee727fb1 ]

When ublk_ch_uring_cmd_cb() runs as fallback task work (e.g., because
the submitting task is exiting), the command should not be issued as
current is a kworker, not the daemon task. This can cause io->task
to capture the wrong task in __ublk_fetch(), leading to a task
mismatch warning in ublk_uring_cmd_cancel_fn().

Check tw.cancel and return -ECANCELED instead of issuing the command
from fallback context.

[ Ming: adapted: 6.12.y has no tw.cancel, its task work callback gets
  IO_URING_F_TASK_DEAD in issue_flags instead. It has no io->task and no
  __ublk_fetch() either: there, ublk_mark_io_ready() captures the wrong
  task in ubq->ubq_daemon. ]

Fixes: 3421c7f68bba ("ublk: make sure io cmd handled in submitter task context")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260501112312.947327-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 1deaf88260bc..e455af5a5c16 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2023,8 +2023,10 @@ static inline int ublk_ch_uring_cmd_local(struct io_uring_cmd *cmd,
 static void ublk_ch_uring_cmd_cb(struct io_uring_cmd *cmd,
 		unsigned int issue_flags)
 {
-	int ret = ublk_ch_uring_cmd_local(cmd, issue_flags);
+	int ret = -ECANCELED;
 
+	if (!(issue_flags & IO_URING_F_TASK_DEAD))
+		ret = ublk_ch_uring_cmd_local(cmd, issue_flags);
 	if (ret != -EIOCBQUEUED)
 		io_uring_cmd_done(cmd, ret, 0, issue_flags);
 }
-- 
2.56.1

