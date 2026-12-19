Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669034;
	b=joEl4ihrUVBM5xBSKbGqiCelXMdIdFLVfBw/swNFzJYeH7Ml4iDlUBSGDTi39w1bVMrx
	 YrFRF3vbPGEkL+uLeROYYkbI2f/WdDZntLV6hzudTxEYiCA71hPbd2KbiIKUJE35gqKVz
	 7cBVHRhQw3fAL7wE4+Z980VQtKBggIg4LoG3zVF7oy7gI1gJh0MhUZAJXg9yodducjn92
	 5DoZdN8gy3Nrv/g8GmHsmaVjKr6toikNHxPyvJf2ayl/OpuW/rJqa4BsPoHnH3Br5iOsp
	 xg0dLMU536ocVaQg/+6tx8eyxCdaakws5rSI+RLCDp2XKkvi16e/i4EPeNy65+zPDtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
	b=GD2rREzoQ/RFCzooYwF5zp7Thuonrt2n7UVuoQ+dV5j4VoJBubx6Xb71rxaUVR259W7Q
	 IkbsNqMtqv38aTRZS8g0Q6bxNK8ekr1isPMPeOqMJ5Ddfdf6Ppe3n8lFZFmpQrgotgq/8
	 l7QdNkdPY3ffH5DlnQMQpD8r7UfU8sbr7Ra7vRtqs5awof11N8Puh7Kwbif9kEUk8i+LK
	 u6iY2EW2gNZ9G2Mv1SUZPu4Cv2wpOCdF+mQHnr/MecbsWwkEJt9s4O8DKPIRWFdumqkCH
	 C0fjCT43I3VRovoHAt19M1JtCB93HbUiAM2miWan1Dgpr/LLmgTRqnFdiDGjcJtTuNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PFtTX/be";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7246606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7246606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFtTX/be
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so606197a91.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669033; x=1798273833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
        b=PFtTX/beKd05f9+7QJHyqWoPm1LWf5CF1AU8exaRIMvXusESrRG3xUh3/pf0Sj1SOm
         +7sPA+JDcuXmlp9LRpc01Q5Y5Jt4WfdYJsdrMNy/dyvkem8OwNrvmnDw2zuldW0mNbvA
         fu0Px5uB8MdS0CKQEpasymudqjJnxKtPXP0EtS1yTzpnF5pcxlw4ArnB83nOfMz01+9x
         djwI4WJaaBGjAmsdfrjNhI48lHnJ1VEd/PEXwALcIsEg4kb1nHoe8kE1+3hQ69SfTrFs
         qnv1+6hm8HIeCYDt1bEDtPyDoHR/zITejtizlvtiZ8QPxfYv+la509uoe1weZE5htVQI
         ljaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669033; x=1798273833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
        b=RkL9ra3TBcJh0BDpxVxtlqcZAzb4EG52plRgK4I26IJ6yoov67pH0X8VDqwgWvLC6R
         ss01yB78ZE3/D26qKxK+cCwBwt0x8nAgRI/d/e6Knr0+D0MOS3vyyMvavzEqrXzH35+0
         MY5OIWRPbD/Pg0MA2A7EM0Lswny6nD/dGW1lDxXGnAyZ7sjhuEQgFinEuGXvKFUYS7fX
         ADrmbrGhrRMKzUvP9+RjpUrszGoBPWZkRr4qMJwFYbWRLhHbmTk8Ck2tlYRyRrIeizC+
         CAPQDB6oya9eTDREZalPkWoXo0J33bNAUaSoTBuGnabWUhL2I3AeUbPgMoEaiPEKpSTG
         uO9g==
X-Forwarded-Encrypted: i=1; AL+hErGCkMlro5PV8A+NGCyrFwPVYuJrfS4RN+2pLYHiOFBdbfphFSB+l/0S6H1w9C9Wg7mtb0YJzJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvsIxoFTczQ49WmyohRptJsSqw0mT0Z8iX2z2x7XQ4E7pgTRdY
	if8o3gQ+GF7wrrO/yCn24LuSQrM4ExF3Aqdvil5DT1xSvnS3m+Hkqg3j
X-Gm-Gg: AZFdTZd76zC83GCyD8PuBTWQ2hF+cUqo3EUj6bv9UY7Zset6HbV/x3aRWo3pvhaPMzU
	RJnCb/TKFU6ywBqK2nndt9vYGNknbbDLzYt5dLxmU/7J/NP5KwEI2tLX6/FvJu9IrOYpAEr8w/W
	9IjFCyOvQaU6vlOEiAt2IgAcIBgjdvpBXGuab7Ep7GsaXWwzeMB1vehz7ckFB8c7pX7ZkUB/DYA
	tQjU/GSKHNO6lcIbSNHfx5NgEhzYtpx0wRhdrsmz93Dbu4petWc/Bjp8BDsR567xQpKh0JD8PsL
	9Z6IJhBX/Bfa2Eh4pw+90Kb6gTFXz1q6huDfHBK9tcJuJuAPtC/sOylX2/VagReZaqsoRIuhnAz
	YXINH9h9Z9xvuq62Wa8/1cnhIeTm1MIsc+KRmF5Ke1p4bPQpibDHOJjFtybxc5jPTf2uq6eKnQ0
	j2kXs0loJmgIrifdP404oivpofmt/9diuWFlv1e52xni0fekSbANbJl7MXICu9/AdT2hShoqn7d
	s9ITwTVNqp/483U0bqRVvanx0LbxWC8jXuIve+h7KiuEwivgED31sqaFwu456Hk3oNUAbTp6P7O
	UviwYZ057jDlj1c9ufcH8VUl6+ZF4kMXZMEN/aHuo4BNULQP6XXl25385oFb1ZMgypLtuwoRQZw
	AoGET
X-Received: by 2002:a17:90b:5407:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b9b654d4c8mr820114a91.5.1797669033177;
        Sat, 19 Dec 2026 00:30:33 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087404asm1870128a91.9.2026.12.19.00.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:30:32 -0800 (PST)
From: l1za0.sec@gmail.com
To: rostedt@goodmis.org
Cc: mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	sh_def@163.com,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: reject cross-instance named histograms with variables
Date: Sat, 19 Dec 2026 16:30:21 +0800
Message-Id: <20261219083021.772558-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Named histogram data with variables holds a reference to its trace
array. Sharing it across instances can make instance removal release
the final histogram under trace_types_lock and recursively acquire that
lock in trace_array_put(). Reject cross-instance reuse when the shared
histogram has variables or variable references.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: a7318172aa33 ("tracing: Fix use-after-free with same-name named triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 kernel/trace/trace_events_hist.c |    7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6563,6 +6563,13 @@
 	if (hist_data->attrs->name) {
 		named_data = find_named_trigger(hist_data->attrs->name);
 		if (named_data) {
+			struct hist_trigger_data *named_hist = named_data->private_data;
+
+			if (named_hist->event_file->tr != tr &&
+			    (named_hist->n_vars || named_hist->n_var_refs)) {
+				ret = -EINVAL;
+				goto out;
+			}
 			if (!hist_trigger_match(data, named_data, named_data,
 						true))
 				goto out;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
