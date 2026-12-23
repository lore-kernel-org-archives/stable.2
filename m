Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055594;
	b=rlPZt2/GOssxeIvlURbnziKhXr8YUBJjZ1Wje/Y3HTTT0VyAuzc/XxD9vSSLLOIvrJgU
	 k4QpeGuIzRPdFzonVFDz9Fw6Uf7YORtxcPUOmRVCD2DvJ9FrtQkbZwDEh2lJFyCtYFqAq
	 gutModbUBGV4YrjAUgM0NJWzpTlutkj7pI3ZeV52asbRnxZizK3iOjUw9CGDTIy9DbxMs
	 Z/unhROZWWFSFB6+q0UqALrAeqqAC99/SC3I+SFPT2vac2oT+W0VFui00EE0/hzd7xvXr
	 cQ12XfckC2+T5FpaQoNNUYj4fVwO0nzcuOX2aO0xnHFGuGYe23WZ8QS3RliPPSpHVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info;
	bh=Eqi1m2DGuzLmGNNTTQRrsCVaNk4eONd9Wq1gj+jrexo=;
	b=MFnCaNFVhC6ISrmi2i4iL9492Ujsek2pviJqN8qmpDzLwvAc8vIj/idFGzi1Wz/QpyWI
	 j8RL6+4pWZMtnGMUFPOyHH20VJOBvveOEL6dsJsGbH6pi0Ple+GP2bqkx3WJETvxnos8w
	 pqp/E+JySBoK+Gz99P9/eQSQ159OdFQ+Bd9LzzYtsB3rmqtIsWsaMjCsTflkeNqWmrHku
	 PFQj2AUCgRoRpLU/+BE2m5lHlzC6/Ze3i4ZAnq+kb2ifxPr3KYm+zYlm4NDGyPszvtQns
	 jlcRfLhI9M9bfvs2JXN/MYqABf5jTQ2W8dRt1OLDd5TAQGL9wkect1XsWNYWGTyTSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=jZvkcwXG;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B62F606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B62F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=jZvkcwXG
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC0Ivt2971254;
	Wed, 23 Dec 2026 19:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=Eqi1m
	2DGuzLmGNNTTQRrsCVaNk4eONd9Wq1gj+jrexo=; b=jZvkcwXGmVDZ8MgHQQ01U
	/uVwr7IqKPMj5Uf1r9OpLMOQss5Sabp8r7/sYtd/5NGpKO7God/30ibGt5BruMyJ
	n4traGCiWGWePhjweeV8vBT2K4t7RSKEnJ+dl+WjTmFPVgPSat08ySQPSCvF7uIf
	/gURNAQ7Dc9IVLn4UsQjLvx8/fp94zaCFlRv74s80cHKiClKhOmFLvEUFPU8z8SZ
	IzO+JR6rut4jZU5BtM+4bXg+agAu8AnYZhqstG1MDaqPUIbEb8tQi5/MPn5Tmv2L
	6eDiliNjIncRxq+bBNhN8mGzUKVxoOAWB11Q5B2P9L0K0P8GHc7/Lpv0GhHwV+N/
	g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jnkb1new6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 23 Dec 2026 19:53:09 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJO7cO150297;
	Wed, 23 Dec 2026 19:53:08 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jrk7f32gv-13;
	Wed, 23 Dec 2026 19:53:08 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: [RFC stable-queue 12/16] scripts: ai-review: add a profile for comparison with archived reviews
Date: Wed, 23 Dec 2026 11:52:39 -0800
Message-ID: <20261223195246.860138-13-harshit.m.mogalapalli@oracle.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223195246.860138-1-harshit.m.mogalapalli@oracle.com>
References: <20261223195246.860138-1-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0 phishscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612230077
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfXx8B+8V/eWno5
 Ue5zM87Q7kRnfTDnWflShkL9x3KpyLBfCepwrCIpuwgl9yUbIKAFaTaXNsuAXHaMaOCWw5/xI+J
 Bl20Y1POLeed9T+YtCUaUMocJy02yzcGQoe1Z6hoFymIQXMMyBKL8bV+/ZGnVVVMZZpLiDdAEsA
 B0wwS4B8yqHiHv5cxMCl9QFDsrH3HuhqGXZuWMLv3bG4XJyr6wohHIUkCJIfQ7j8IkhIxOpguEU
 lRUzwVPrFj+NtMwQyFlEKvwfcrTM2LIV6f8+8Q8HU7J+2JrAmRKnVGKBlLuHY73gcYkcdAewEqr
 KJsuu8lxCAs83dgE6Ra9enBy6X/TduAzkygRDDJkaPHatLX5YocA1U6tWeJk4mLOslEChvBR342
 TvMq1/ZHtRx5Aasi4OJSchTbPfhavTbXNXo3OJfoz2R1vnL7qxJGPOktSpWonGAiF4NvFlSsSuk
 X23UUxxWmDAJNMnCmNA==
X-Authority-Analysis: v=2.4 cv=dP4zC+Zb c=1 sm=1 tr=0 ts=6b2c26a5 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=lRJVeHFv6aYgFcBO8pEA:9
X-Proofpoint-ORIG-GUID: l-J5HdgQN6rfheXH-frMuxyCkrtjRwxh
X-Proofpoint-GUID: l-J5HdgQN6rfheXH-frMuxyCkrtjRwxh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NyBTYWx0ZWRfX6L3SDzxPvhfG
 h5Yua9JEKHorP6oiLNooLQs1P2KiHbfezNPC9Si7SdMcTw2Q9ET5SKklHoF8BpBjZjPw8Igq0mE
 HqGI3B9tj/ichSwRFi6Gk6oBRItZ+ATLHCb54vCT1nzfva93YQOL

The longest archived correctness review used about 2.22 million
tokens, well above the example configuration's 500,000-token limit.

Add a separate profile that matches the archived model and reasoning
effort for correctness checks and re-audits. Allow up to 100 rounds
and three million tokens per review in those stages.

Assisted-by: Codex:gpt-6.1-sol
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 scripts/ai-review/README.md                  |  9 +++++
 scripts/ai-review/config.archive-parity.toml | 38 ++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 scripts/ai-review/config.archive-parity.toml

diff --git a/scripts/ai-review/README.md b/scripts/ai-review/README.md
index c9c135ae369f..7eb27c85d538 100644
--- a/scripts/ai-review/README.md
+++ b/scripts/ai-review/README.md
@@ -34,6 +34,15 @@ Any stage can use any of the three providers, including the same provider and
 model for all stages. Models and reasoning capabilities are provider-specific;
 unsupported settings fail visibly rather than silently falling back.
 
+For comparison with the archived Codex reports, `config.archive-parity.toml`
+uses `gpt-6.1-sol` with high reasoning for correctness and re-audit, plus the
+additional final reviewer. This explicit profile increases inspection limits:
+the archive's largest correctness run reported about 2.22 million cumulative
+tokens, exceeding the general example's 500,000-token cap. The profile allows
+3 million tokens and 100 rounds for the first two stages; it does not guarantee
+completion or equal accuracy. Its limits are not a dollar-spend cap. Use an
+external bounded benchmark for a fixed-spend comparison, not a full queue run.
+
 Set the configured API-key environment variables through your normal secret
 management. The defaults are `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, and
 `GEMINI_API_KEY`. Never put key values in TOML, Git, or command-line arguments.
diff --git a/scripts/ai-review/config.archive-parity.toml b/scripts/ai-review/config.archive-parity.toml
new file mode 100644
index 000000000000..aec4de29b1bf
--- /dev/null
+++ b/scripts/ai-review/config.archive-parity.toml
@@ -0,0 +1,38 @@
+# Explicit quality-comparison profile; copy outside the checkout before use.
+# Matches the archived correctness/re-audit model and reasoning effort.
+# Larger limits permit deep inspection; they are not a dollar-spend cap.
+series = ["6.12"]
+
+[correctness]
+provider = "openai"
+model = "gpt-6.1-sol"
+reasoning_effort = "high"
+api_key_env = "OPENAI_API_KEY"
+workers = 30
+max_output_tokens = 16384
+max_rounds = 100
+max_total_tokens = 3000000
+max_request_bytes = 2000000
+
+[reaudit]
+provider = "openai"
+model = "gpt-6.1-sol"
+reasoning_effort = "high"
+api_key_env = "OPENAI_API_KEY"
+workers = 20
+max_output_tokens = 16384
+max_rounds = 100
+max_total_tokens = 3000000
+max_request_bytes = 2000000
+
+# This additional verifier has no counterpart in the supplied archive.
+[reviewer]
+provider = "openai"
+model = "gpt-6.1-sol"
+reasoning_effort = "medium"
+api_key_env = "OPENAI_API_KEY"
+workers = 20
+max_output_tokens = 16384
+max_rounds = 60
+max_total_tokens = 1500000
+max_request_bytes = 2000000
-- 
2.55.0

