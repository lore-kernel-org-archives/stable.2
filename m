Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379117;
	b=uiPqxNvtqY8vv0PFCjDHmN34hbTN2KsNlu5JxTAtm3zmGkEhgoT/i+597Q0m4zwqHjPk
	 ROncx4YtE3rftfdtfvqlZyvDx8JIjbVnp3sEg+xTFr+MKz+P0jlD4zXTi1Juip1rAAc70
	 ZZAh8xWCLXKoc9wT996uMagcQJJnxn14EZRN3LaU8B2uzB5xiQwwn3MTrxmTJ/42vAxwX
	 LEo3za3uU1x7q7ICHCziSunsD6v2U5D43WMSoW0f5Gj2r1GJjIZPuvcNAUrzNqM4yzs9g
	 BeeTH5FpTyWM+tOT3My1vBc/W5ttpMSXg8K/B53soQtkuV4oylOb8jy108juS7rDJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
	b=iAW2rAYYBlsq8Zx28q/pMgQs6xhgSbmLMAnloZzSsDRghit0PVImaxPFNPoCjy3xouWu
	 monslWlFyjZWt26sFgjPFTUZX8BTtYlaZg1uu4l+zAiXxEXqD+7FZc87me5wyDO62KHT1
	 zyLDpCfUS/RjGId/gz9qHAgMGkuj0xwjiVSs5yJFG0+tdTLlwfdC4150fVqW1M2trEN5g
	 Qi3up/Y3WPUxfVywDgO2iru07T2oLloAp+hcxMtZ/50g/EgFXb4xrIDe9f+S3lS2OQr+P
	 xdyJFKheSYc1FobsI7dfRnlZpJ/BsQ4jwoJGYXDyXz7IUVD+zKdS2fb5npmCK4Mz8Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=HFvnVrG3;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4387606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4387606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=HFvnVrG3
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso2442507c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379116; x=1797983916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
        b=HFvnVrG3H064zBlzVFQn/1uWBBYl4vx4lpE2j3RsTEi9wdZ2VUFh7M1Hroy+zTfWot
         ayUopRTbU5NkHrUMvYue09x1bCD5uRP69/+nnLo+tAgndH/TtADxEcVwa5f6EFiNtF/B
         CYrgXgHkUoggrB4nuytuXuq2/iCBjWd7snxpslqv7jt0nHn27ck+mE77jNw7rWAxSvr1
         YPjBGlf+Hl7LaH5jBCnhewaqe07QOQ56JIguLBMAgSl3QMmyko1tl6kL5ltZbvr3/sVx
         3g68xjyxmbwXtZY3XV1CedI2BTe7n6HXHB8FT0E34Lq0v1VxXo9DEupTJRjpT4iKrNDI
         0oQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379116; x=1797983916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M2q0sL9LUm7v8sK0fC/IW0M0vCBUTFHAyCN4X1rbV8=;
        b=nA1k65B3ZYe5C8877NUN3iuialTMGOnQKV1kMTRqXJuvXJJ2AhDRkqPHXuWS9kCO/Q
         lQPcFOaMUnF+g8L1A0iOqv8DFeBtD08MEkSVu1LK42blVm7/Rrc86mwnEw7JmGKlz1ik
         rQ6BVP33s03AsQk92OhkFMyu+kvVotQw9V1sVPMNy/DT9PoDh+FFnzbx8RHY2nf0Zn0o
         +o+kN2OOLDVpn3WicAIepEDLX2I0BIPDwkcR63fw5jI9ctMgd6OKX+jOHqn2zGf/Fmu4
         GBFaj1LQOWcIz65eWePUvLb3kTy93ajiBz7efO9BMtvELL86GUlhiUROilZ2SgxMEZLC
         eyaw==
X-Forwarded-Encrypted: i=1; AL+hErFOsaRGXl80Zl+eilLit1/XJmcL5iSk9DInZJ9SozA3IVgqxEIJf6Xpf57ctr6E4a50nZOS33o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFABILpSC3k2KnCZTSdfCX8WujX3QjY24CinB0GbAasjynsKU3I
	eOPWKBmCLtAdYZig0bGPvuKEYtRhO3QDsWUFGpUmjnbTocl482wIn6QwtnvX4TLlKEPxNuDjV56
	Txo4C0ww=
X-Gm-Gg: AZFdTZe7YfgzZlMRI0B+qSPUtO/1vt5TleJh3cwKpu9TZwid+SavwBYx28sdiBezjOa
	kxbhSFyo/CCLO9aYL7M2UU+rUeUbu1bKlY7tAPxfoocxRxZKQsfle67F/cWqkpt5SgJ0kFnQdfG
	lKkNKpE5uoguKAv+GP/AHY6emUI0C3Hl1EPd1uVsy1cvScWsazSAcxMqi+qzjju+pAsYbXFHaai
	yQJzf9kqJqjtUY5Fg/9GOSuc/HPtOnSiZu5wc8nmiTq0LRxuShx0zG5mLpq9KAjKjp2qFyD0/aT
	YjZ0rSguyY6NWnmsS7UpxNWauLhPKnRM3VLQSFaiJCZGQkEcpZIS5ZDyxCzIwvvJ7cj/iUEg4fT
	e0KLNKpynNtXsRQlh7BgWcC9Zu04mE7QJEC8pbGu6ul6jC+ILT1FTQXzs3r4ZdXfRZa+WMgRYqb
	Lgf756l0o6fO9LOXy7tiZtdttbi4icgWEbxwFfpT5y63EbxMwACFuerjzH7v4ciVFBXS2Df2YPK
	XJhj6SvBDtzMeZKc63SuaUAKOhKyetycX8PXiO0wt3yESGd9FK0MoqH3QF5dp6/Sfv2aOckDs5A
	onECZKb/p8dR8lQ4elq+Qa33CDctav+2M+FsWZQ3RYJuKmm/ZPo/CdXOSm56NuiSptLpf36ATA/
	7tAw=
X-Received: by 2002:a05:7300:4352:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a546f0b49mr1268262eec.28.1797379113984;
        Tue, 15 Dec 2026 15:58:33 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:33 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] NFSv4/pNFS: defer LAYOUTRETURN after an unsuccessful OLD_STATEID refresh
Date: Tue, 15 Dec 2026 23:58:17 +0000
Message-Id: <20261215235817.1045228-4-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215235817.1045228-1-lubao@everpuredata.com>
References: <20261215235817.1045228-1-lubao@everpuredata.com>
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

Commit c16467dc03db ("pnfs: Fix handling of NFS4ERR_OLD_STATEID replies
to layoutreturn") made stateid refresh fail while newer layout segments
remain busy. The standalone LAYOUTRETURN handler still treats this as a
completed return, potentially discarding a pending LAYOUTCOMMIT.

Set rpc_status to -EAGAIN before the existing completion handling so the
release callback defers the return for a live inode. Leave successful
refreshes and inode-teardown behavior unchanged.

On 6.8.0, this change applies without commit bbbff6d5edd1 ("NFSv4/pNFS:
Retry the layout return later in case of a timeout or reboot"), but that
commit and its prerequisites are required for the deferred-release
behavior.

Fixes: c16467dc03db ("pnfs: Fix handling of NFS4ERR_OLD_STATEID replies to layoutreturn")
Cc: stable@vger.kernel.org # See commit message for prerequisites
Signed-off-by: Lucheng Bao <lubao@everpuredata.com>
---

Notes:
    v2: no changes.

 fs/nfs/nfs4proc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index bd2f43b6d772..8af2a56282ca 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -9898,6 +9898,7 @@ static void nfs4_layoutreturn_done(struct rpc_task *task, void *calldata)
 					&lrp->args.range,
 					lrp->args.inode))
 			goto out_restart;
+		lrp->rpc_status = -EAGAIN;
 		fallthrough;
 	default:
 		task->tk_status = 0;
-- 
2.34.1

