Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177780;
	b=ieXzg3NdxvAC5qoeif4acqo/BFITovCSmIeB55Eh0E5rY1/oarICkEg9lOAa9tRUI4r6
	 GWT/9ZyMhixfp30/Y/EJF7WQQvn+YaJsgwg7T1JgDfo4Hw8f/kuPmLUHAqG1Zkbk/wZtE
	 NqTvsxeBN2i3lTCUCw7PWDAkV05QLlxeBUlMDLKUF5eUsynBjaeZqf7Bee3mk4d8kFAGp
	 3KUM0u/K/O2wwysKl3GJFnPzcbkJT2vmMFCf1jzosqpiPT6MCXNLt1OD1vzcsImwn/set
	 PWt0YLvGOkKhW/4iMGCMyl2D4u/Jt0lnevnU4U/Y6PTzOpqi7i/zT8QXVtq4oGXt1Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qr1Tdfo54aY0WVDOvD4kz4R2LYO1+aLddOB3UreOXkU=;
	b=304+XBmhjnR1f0jsxuRfkc6pkFPGzBBIGtuUAsttn1sUFx49wnQ9SlYMgMlwx2FSu7rM
	 PJgBtdSLWDLhlEoyKC0yZromAjVa9ojeb8rgXxEIpe5hN+6vSfCGh5ILBp4kENHnIvpow
	 AkvCTL/0o2xxBIdLFWd67tC8caKLk17J0pea465M1B930Nr0LStMVDwcjGMNbr4p6VJfV
	 oSvEUfpOyqU3kJhIrT+g+6L6I3CjfDH0fZKJNVoBn06UWqE9o3mhQkDcU77a4b629rfG+
	 6EKzcUOT5tSAmEbo2HQ5UtUNDjaZEQDprWIPjLHR68rzgF6EiKvs4TXKQMiYvEK+5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2EOF0tA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FAA606A32E;
	Sun, 13 Dec 2026 16:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2EOF0tA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CC81F00936;
	Sun, 13 Dec 2026 16:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177780;
	bh=qr1Tdfo54aY0WVDOvD4kz4R2LYO1+aLddOB3UreOXkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2EOF0tAiLGQ2l6Zc8nXCJc7sJwc+zs8jSOx2gwkStiq1o58wdS0NPjITcz0wIqsI
	 6wKCEp7KqOzJcPnOJmUdCgDWfVXhQbY7tz/rDLpsdepxXAqPK/c66HffxPA4ll4bwY
	 MoJVtejOemboX3BT4r9LGlmQJlDhjcFeYH/Ubg6ja5dWLN+39zzsQGwTOXJKwu/9IK
	 mZrooL7w612lbojUdXEHSvZ0HON0ZQcDR1Mfg6pQ0TT7X9Bd+J9ihEqQJ61HT66uPt
	 pOhEJf8IEQTP50GWVORpYXuoa9HXxD4TgGtwzWwssmkXFDQF3zLRv8YL5u+Ka7XZw1
	 5+6tcqgg9Lwlg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
Date: Sun, 13 Dec 2026 16:01:11 +0000
Message-ID: <20261213160241.3094679-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

qcom_ipcc_setup_mbox() declares curr_ph on the stack without
initialising it and unconditionally calls of_node_put(curr_ph.np)
immediately after of_parse_phandle_with_args(), before checking whether
the call succeeded.  If of_parse_phandle_with_args() fails on the first
iteration, of_node_put() dereferences an uninitialised stack pointer;
on subsequent iterations it drops the reference to the previous node a
second time.

Skip the remainder of the loop iteration when
of_parse_phandle_with_args() returns an error, and only release
curr_ph.np on success.

Fixes: e9d50e4b4d04 ("mailbox: qcom-ipcc: Dynamic alloc for channel arrangement")
Closes: https://sashiko.dev/#/bug/linux-2052db5b-c6e1-4da3-aab4-7612dc67c78b
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/mailbox/qcom-ipcc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/qcom-ipcc.c b/drivers/mailbox/qcom-ipcc.c
index d986d4500026..34c7eaa3a192 100644
--- a/drivers/mailbox/qcom-ipcc.c
+++ b/drivers/mailbox/qcom-ipcc.c
@@ -239,9 +239,12 @@ static int qcom_ipcc_setup_mbox(struct qcom_ipcc *ipcc,
 		for (j = 0; j < i; j++) {
 			ret = of_parse_phandle_with_args(client_dn, "mboxes",
 						"#mbox-cells", j, &curr_ph);
-			of_node_put(curr_ph.np);
-			if (!ret && curr_ph.np == controller_dn)
+			if (ret)
+				continue;
+
+			if (curr_ph.np == controller_dn)
 				ipcc->num_chans++;
+			of_node_put(curr_ph.np);
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

