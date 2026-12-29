Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570043;
	b=NtwpjoMVFZSaQdFoU8Gu2X6wcOdzJcqfrmC8+LGDcyjWIou6OjYuOrkAC57NAgfM1CD/
	 TdSMt9xAtPum8vy2saqOY08YnyH32UZLe2cwNuDshLKKdvMvdEKLdd42zduKrEN5c8AuU
	 0ZGiiAHaLCIPbK5PI/O0D/R+flYrvEpw0bySXr7A+efU1q5KtOqm5blUij+5G/BjSj/Bb
	 kxoEmf+4uxkED6gpFvg8HR6WbEGGhKN/NSziq59m371PmuEZ3tdSu4RYJsEDQCdxE3c+s
	 Te18YQ6RJWZUWj+BuGcErkY8oLEuS51ABz7elYurRrXGHS4e9HUCyPyEfpMoVVvsdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570043;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=Wy8mcEdFB9LkY3P/39JJiK7NYpZB6LJsFeX2O0pzhR4=;
	b=viLiwpQleHtY9AkRW9/dX7AvFxiTRnvnw9tGxDjOrR1I/yi3CMlRlW+aAZYWtzabaMCm
	 sq+zpbDH7j9GZ2O7Ypa6OOoZVqbmzAwJnR4cAZB+IK4JN2W5wt+QUoqmz13hxv0ESnhGz
	 dZt2uvbUkACgJZiMSO6zgupXwJYdVwW/RLbbYwS4Gyxtn8VIHgqoyPlUbecG8mIz31lzv
	 6zRg3o1zD9buL3SxG7PWRdEoI0/BBmsYO9ubBmC74R6YeC2W7jtg96V8j6VSltSaR6+o8
	 ke1ouBUyKNI3xIhbIbGt3WCs0Ks1DDF9c06EJX9mEQ26inMQeFyAIBf4y6yHCnrRAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=NW1rVfCU;
	arc=none smtp.remote-ip=57.103.78.43
Received: from outbound.st.icloud.com (st-2002f-snip4-11.eps.apple.com [57.103.78.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FF3606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=NW1rVfCU
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPS id 9B8CA180100F;
	Tue, 29 Dec 2026 18:47:19 +0000 (UTC)
X-ICL-RepId: 01a2c320-d8fe-791b-8d3e-96a8e3e7ffb2
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798570041; x=1830106041; bh=Wy8mcEdFB9LkY3P/39JJiK7NYpZB6LJsFeX2O0pzhR4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=NW1rVfCUi5p8f9dV1Kw2TCUNjP+hV8StAVN/nnkIowzrGV5aClQrAzoUInzXtTb7OmSomgyEh1FmKGEWrCzayUSgnpXFH2Uv6e52KtF1YTQxYpobSthkN7Fcq4zFTNhyn6sB4PCLmsmanEg0NW2eCDdksfIkPC2deDf8j8J61B2xuZNkzwWBzMMLqP+gELngVIS7DF8Qf6NYT1pCwVHUHsX+wvYaAZH+gcVvi97ta04wTkmAgtFq1vijaUTsUhTudrDY/RCERh/Wa2ASa3jqyrJiBadvc8a+b38l+KwlQlrn1SKNhkwW6ABS53mauGJ/8wy+bwhu/gfKF6Up8PMX/Q==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPSA id C5EFC18000A2;
	Tue, 29 Dec 2026 18:47:17 +0000 (UTC)
From: Dominik Frisch <dominik.a.frisch@icloud.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yun Wang <arsenova@a7snv.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Dominik Frisch <dominik.a.frisch@icloud.com>
Subject: [PATCH v2] io_uring: start a linked timeout before the first attempt in io-wq
Date: Tue, 29 Dec 2026 19:46:41 +0100
Message-ID: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <4b7a155b-99e4-453d-bea5-cb261cd54d33@kernel.dk>
References: <20261227180629.76244-1-dominik.a.frisch@icloud.com> <4b7a155b-99e4-453d-bea5-cb261cd54d33@kernel.dk>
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
X-Proofpoint-GUID: m6c0HxqWKoop-Favov2R2Hsedum1o6Vu
X-Proofpoint-ORIG-GUID: m6c0HxqWKoop-Favov2R2Hsedum1o6Vu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NCBTYWx0ZWRfXzjUmMM8x2+8Y
 qIG7mtOh1nZ1oQiJNkprc0oy452EjaTsk0Ix5Xvclw37N++3+cO40BdOkZGp29Nfh2D/KIudprM
 DXpO9+rdfyQeTbUc6cO3LoSbF3PI88gphHQMRaQrqyERdGBSBwC6KNsSTCFsR4NhxLl8hhapK8Z
 4K5eH+jaPOedrECz3/e7RhIYKu1Blnw7VXXpxPCVNBFu0SJNFB9Q4vdfIS8eVUSGhuLL+Ojy8zd
 DgnLE6WQZn96q6Fe4so3MyTJq/m0tHc902gBfJ4C470LQ6Zaq1dcaADa5rN7rIn7lprXJAa6iNe
 tAPid5nVjGj+/MQtHnDAreJ+D7NgC0kAQBg0VQhyA/Iz0UaG/rfGUCUKWg7ZUc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NCBTYWx0ZWRfXx0Na1l0O//G2
 iEgCJOtmI9tTG6DnH9nJFeBWmaan1r/XrUmi0K+ztq0lMRk38DQKIVWnlmjTalSH3SDpOfV/deY
 zqOhdjuIjqSI5nA3R9JcH6DCrL5amJY=
X-Authority-Info-Out: v=2.4 cv=Zsh4uN7G c=1 sm=1 tr=0 ts=6b340038
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=diqOeE_tZd5x2ABf:21 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=RKZYdrCfCo-aMvuV6FxS:22 a=VwQbUJbxAAAA:8
 a=v3ZZPjhaAAAA:8 a=JqCWBdD6db2_DUCl7HIA:9
X-JNJ: AAAAAAABCKirTSbP9Es0waxCd+2hpcYfRQF02rZzwe3VTyG+dCHLXUQHM8D3xjbkFsWzOU
 psxszty1TU8txQ0cFla865jrClp8jYVy+HKo0/bTUV63Ry6bUkezQ3eMt4Nll2uln5XQ3G
 InwkIfJe30inGSsO87QRswq2nOphs0VedavoGLdtf0Q9zzGoISS5qp26NDXtbfCrafpojW
 JSnA9fiR0tlup7/H3DyQYQ7Wn+1tDaf77TWtUtEbeg5FjBB7mytRvXd2XFGEFv//BBDcBx
 DUIV5oN998rh4SBj3/yqP3RkBkV4NKDh7sqYSzdppxhMxeDbMuswV8gQweYAfFARqylMBS
 JOKTNV+rS5S445kkS61/uisis2NJKajM2sL3b44qe/SEzINulPw8/MggMi4/xqVVlwUoY7
 GLVtevdEYo2kHDuzWtVoF3CBA0dC+kYhwMNrHwNXceUMktX0M22s44G1KyLtOQRuaWbxVl
 QG6BMQimuavlxKRMU0gMshCwIDpG3rgq2TSRhFflqQur2EuBymBkUFOhqE4+SRfnANB6I0
 iT5Q4GONfCwfwCQ9oI7M6faa8qKjgVm/G8vZBq/OjBF7R52FzFBYll6DkfEsnOKDGoyD6y
 Jtird8OOzA076P3N2ODnE2poHLt0gAHR2SZqeeJwlO8seTcGECosmdvECitqFHNHEFULp5
 mkyoMwwk2riHCC2NU7Ygu20ATh/Jf+jhoKnZUwv1rJLxrsvwqzX0LcB62QhX58kEqngpkm
 jVP0Wyu+u2Do1LEVSZGzSMNikudDOohCBE5v27UCfj6xW8oWTbcEuXe0N6egGjszWJSHK3
 md058UZSCwWqHjRFRHTvEP1g2qXd1jA31vBnsdiV3Np8gfnOQQ5ocmUC0ZmAD9uisoTbvY
 2LZUuU009FEWdkfk2jti478oOw96bHAiEW1FER3P9kVMzkusbA8vXjodIZ7SQyPUitYqRB
 XuxTyOR7SwJCbTntGFA0FM29CQew6aHer/raBLsXkCEHTikIlNPty0gnwtOlBKy9rpVksL
 /8SJrCHUbHK5pGHNoNuIcsZT2HsHlLU9UqPHxOGyoRgsGS2Jqm4DNHLvRE+EdaDfndrfiW
 poHTlOAIKtDrMRy0d2C6Hl+7cno0cHb4BdJbCUuY6OHJqcf/HkmO7fym+eZplJ7kvODKpz
 CtAtCfEKEdcWR3V/FNv2h/nWNsagWDAOHMARtsW59WJvvDRso1NYklOAslSVBSb9x/h16M
 MsP1Y/wt7CRUSsNBH+jMYiZDJXzNVjmairfv6SWSrK/bObg=

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
---
v2: Use Jens's diff, which arms the timeout in io_wq_submit_work() and also
    covers multishot requests. Describe the linked requests that Yun found.
    I left out Yun's Tested-by, since the code is different.
v1: https://lore.kernel.org/io-uring/20261227180629.76244-1-dominik.a.frisch@icloud.com/

Tested on c67911f7fb42 (io_uring-7.5), x86-64, in a VM, with KASAN and
lockdep. "hang" means no completion within 2 seconds:

                                   7.5    v1     v2
  splice                           hang   ok     ok
  openat of a FIFO, async          hang   ok     ok
  read, recv, send, splice after
    an async nop or an fsync       hang   ok     ok
  multishot accept, async          hang   hang   ok
  multishot recv, async            hang   hang   ok

With v2 the same requests also pass 500 to 3000 loops each with timeouts of
1 ns and 50 us. Read, recv, send and splice requests that finish before the
timeout pass 500 loops each. The liburing tests at f81af56, 274 programs,
show no failure that comes from the patch: zcrx fails with and without it,
iowait fails now and then without it, and sq-full-cpp did not start for
lack of libstdc++. No reports in dmesg.

One note on ltimeout-iowq.c: here the FIFO and accept loops with short
timeouts sometimes hang, accept also on the unpatched kernel. They stop
doing so if each loop uses its own user_data. The linked timeout cancels by
user_data and stops at the first running match, so I think it finds the
request of the previous loop, which its worker has not let go of yet.

 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d710c2232..963089f1b 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1698,6 +1698,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to __io_issue_sqe(). Start a
+	 * linked timeout before either.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	/*
 	 * If DEFER_TASKRUN is set, it's only allowed to post CQEs from the
 	 * submitter task context. Final request completions are handed to the

base-commit: c67911f7fb426df888ebe51d4375303151e3b549
