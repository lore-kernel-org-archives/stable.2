Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777573;
	b=utusFGqn5wJ2sq/l+xjsxTkD3pSap6RKuOGnKHvijoDJbQ3qa5b9aDNl9TyOlGm0wh2l
	 v6uz4VPnQ/H0GKi/eqf8o65ebCdE3F2hYdbo/yLYDkq3n6gUoY+MfNVol3ixF39JYKR4G
	 maBaVaPEj8zruhcvn8VhMJ/OIE+uGwjmwPIK8+YFFHD+EZJyMfuBJQ+YgX4rvamjh/WyG
	 rsR1H1UDc6MDgtEJJC1u+Mxjp7/dbdfAmxLNLtVk3XSDMtCRE8Hg+0a/eorpQ9h2T4RtE
	 ZtNljMP2KblAJetIHavZ+sE8EnKxMUsg3pstO9Cqb0lGAYjHSRjMzf0SYWgIWuh7vbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
	b=euf6KQt7FtMgBKrTQWqHVa7lNbWxQ7vqna1+DRsXRjepyqF33Ije83kZp7eHsmItDRcl
	 tEdnOqhHgEXrBtwVcPRR0pD5/6omTJ6MSARjMgANLNL/ulFnW2RG0YOaHTNePYTiLdLvK
	 o/ivBmqm4gE3mfogDhyIAgecGUh6xKxwbuKg4bt/R7JR2FONTKHuzc3FopX4ab2htabtP
	 EkWACmK2LtlHCluTsE8EJZN3x+EE9wOuHhKLug+4tGOouK11MMCDEXgDIl3pytpWpuWLE
	 +sBKRkkLDybnGv0ShJqJtadOuR7FlZk6w+spN2g+QqX2xfe21+v4dxUqaYTYgUi/uLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=lL8Ph5Iv;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332B0606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=lL8Ph5Iv
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so336091f8f.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777572; x=1797382372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=lL8Ph5IviSywttpod4wvAlE65qsbQnhSky6LEiKDO3J/Gksc8Otzf8nfSxSM34ZNVh
         MyHaKfZMLrE/imhiYZTG27vw7x4FbmoEOFYqiYL2ar5cEESKrI3VM9Y4aRnlrc9zu//s
         hDNNBLvvpAmS2+Tx6B1CBhFWodCEBfwkF1bZ+XU10Bkgm41W/u7dQT2tNFdtVpxIHKfm
         h70KXz6TUhiqzzqcEk41OqAClqkpG6st0ZmJkC1AO/akgKQk3sueREIuWsXoFoy8Ks/d
         zgQdCuEslfJdFVxYSW2eXbITbf07uHlRwuksxu9RuYjdK/HD65r/zKiaW98KUboeDLSb
         GMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777572; x=1797382372;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=jLMkBglW4QbTqujA7XuYQWihP03snW+QA59nWRncmLu783ad8qWSjP3FsHOXTjroDm
         jz7ySiUiMQQReJruVpDlJ2iazrgzgCecKgJN7RT74imjn7nPQLNRnFeluGkUe7OO/ZFI
         G4pMleDllVfiWo+VDGVHEjjEm0CtmqK5rQJiq504rg+hVu/hDjqAYTTxIA6Z4YTki65t
         hR5te7yR0frzIw6mom2Bz1K+lZKQ+q0XUQ+IrSaFljH3btdEBUGhQZrrckiLPNJYP6uM
         9JSVMgVyhf6ExeCqU4ft9KWobnW/RHyIzUabj+WJueI7f9KMpfneA7ngW09P9O8UEwjR
         gFwg==
X-Forwarded-Encrypted: i=1; AL+hErFIOLEHVg3/h3L2upnCik+OL9AmTA47Mz9p4vULBo/VLF2qyKXmMj/JZ8OVYGRhLuvDyQTjxxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeBYwndwVFazvfzy8m8zKtXU0H0HI7oKKBjrq/f3hQxziq32kG
	kI+X4OrJk6lwIwnQTdLOm73H+0j+ULowU+ftJIX/7ehBipjLufSnORjKB9TWrWTIdw4=
X-Gm-Gg: AZFdTZdMaJjfoaf6qKE4US/o6LujkAlaCyLnLS0kMbpgtQQFSRfk+QxKQOpGPCs5Mdy
	CRJ6+z1X6L9aV3QNGG05xji49YxaBU7u/N/5ergfg8ohX6TsVckbXOWR6Pl/lflpyBjLzai4OJh
	VjjAnz88vriOP7cuS40iPzOAboHKM2NE4famott3hz7y3nltd7CQTXgTVp42n37R5wzRGlwiRCq
	n1wZfhthKUNdGBqJZ7yVN7J8UsgjnAs+xzXwigd0j9oHv8hMkjqB1p+BLEFZIXsoNFRKWu8k+Fp
	lJ2s/01Yf9OjoaONesl2qCM1z58CLnsgElQrUSiZG7Kk+MyOk+pOazkhpOJNUeLOY0fwkdsOA4v
	vJTbToCoer2E5AQ7YuZVEmzBZo1iG5Izzz/9a5P3JZvzSYv88gKxvc4kh0ssfDKg7PEd7XtZkw4
	KOgoJ5IDHmZQu4luHM7d7sUILMbcGkXFbudBM0OJYbZ/nDWZyukWYAn0zDuVjWsCPIvKfKX2ILm
	pI5mBot/4j30Pb62ua8G2dgH0DzyxW5q6KFScs+zZ3LUMzu4U2cYMMEpJp1qghRmMKgJSt8/f6u
	aY/e+QOsw4C/aGn+s+47VlpUn6zhSOOSUFa8q9ZwH7fj6dwJSDGULGHJOmmyMOXjfcVY4KX7XQJ
	iXBiOFl+uAke8u9ret7VL9w95p+CXWDIZYmW5dSDJ5MJisxWYbi/Cbf+KXoXomjWgN8DWWY5VKA
	JvTOAq8Xe3pzJj+8/+wJXitB28Tw==
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr1087213f8f.27.1796777571757;
        Tue, 08 Dec 2026 16:52:51 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:50 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 00:52:36 +0000
Message-ID: <20261209005237.41766-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iscsit_build_sendtargets_response() allocates a buffer of up to 32 KiB
for every part of a SendTargets response and stores it in cmd->buf_ptr.
The buffer of the previous part is still there and is leaked.

The next part is only built once the previous Text Response has been
sent, so free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fb444b5a8..3ef8c9bab 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -3462,6 +3462,8 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 	}
 	spin_unlock(&tiqn_lock);
 
+	/* The previous part of the response has been sent. */
+	kfree(cmd->buf_ptr);
 	cmd->buf_ptr = payload;
 
 	return payload_len;
-- 
2.47.3

