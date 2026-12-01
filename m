Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143407;
	b=1ZzYRc8hSxZ8gZ05W0cvGkU1egx9S7UG/0ELF8iJCa01Wzsh+2ZaKQDneLTKoW8UsOW2
	 OwGP3DTJ/dhCgG1JMLU1nZxSTjibD3IEv1pGatnvv8erhBCv94fVSv/iwzikHA6MLRyuS
	 D/p0XaUKUDBo4wiY2WqNT4pQTa+rROA/CJNJpFms+K3rrO0EiHwF9mzIM3EoAIJ4JdKyn
	 xM8vEbIG89b7gQDc/gk7wxNdk0dpn7iiaSpTQy/5M1jceJiho0XH0482RkvE3SW0hYQzB
	 v7TOqVgLpXmhgaVx2C81P6zgPUGdHLd2uF8KFHnQeuaZbcPtqg5fA1YWtFBxof0D3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143407;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eLIX9ut0emrMMZsT+EXkxvZgJ85f/hasws+YMCFvAQc=;
	b=x7rFdUxl0YD/fXx6E9QbJuUK3leo5xX6JrGyFkxgCXRH5r8pg+o3/+Z85VkgI2rcDo93
	 OQ8ZfW8AxynDUmVOfyblfSjddND0wy2ijtvP8lZF84rR75UbhvQZsLdylhVQ5utHOMKZu
	 xLo0knGtr2XCEhCQIM7jJp4JKU+7/YtGYoJQTfhuR1gjd4DM+7qQy3s9YWivvzgt+Of6h
	 tGVURQnctVOKrqyIbQZjUewqk51ON8Jp8fGHc09vkoDcpLWJisJy+xBKlh2CfTk4vsfP6
	 JVTH8OxusAByTO0d/OyIottNRjaxcs/nOEKGfGieLx8bHA8Kbyr/OLUVT2pUda/3Yug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timdoug.com;
	spf=pass smtp.mailfrom=timdoug.com;
	dkim=pass header.d=timdoug.com header.i=@timdoug.com header.a=rsa-sha256 header.s=fm3 header.b=PhUhnVKB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=rDoPKcGO;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D344D606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D344D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=timdoug.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timdoug.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timdoug.com header.i=@timdoug.com header.a=rsa-sha256 header.s=fm3 header.b=PhUhnVKB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=rDoPKcGO
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 556487A052A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:43:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Tue, 01 Dec 2026 11:43:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timdoug.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796143404; x=1796229804; bh=eLIX9ut0emrMMZsT+EXkx
	vZgJ85f/hasws+YMCFvAQc=; b=PhUhnVKBbrRsUCKpijqPYKLp5Uzj6qsOlOg14
	Dv1fQ9nUE6060dxh1BCggozkfUvCux6dusy/+D5IMvz5PzfCQ3hbvGm1ejFfNiOC
	CObFQsb2Kpnhe0OIcjFQYlRk/6Ai1kPxFOiE/Egy3aG5aTeGx3eTnyM4AIycEaiz
	NF1A4EQ2Zu//vYOg13zZEKPGJyvZCyIzWxiU+qvEJnt95QQDbSu/GELCUBgCxWJ8
	RjPDOA4Zzm1B1utxksKAdWillTJg2xvDOYB1KxEGUnw3oIRIlEV7PdkSnlHvGVlH
	2/bFDxGGIxrvMrsPgLAr8Gtc4WQ/Ot8MsgeT42y06brklApRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796143404; x=1796229804; bh=eLIX9ut0emrMMZsT+EXkxvZgJ85f/hasws+
	YMCFvAQc=; b=rDoPKcGO4Dq9cwrYxC25w+VeHQW7OIEqwxcxQ5RF/dKN2OJ6cXP
	4Ioi14NOiO/FdB2HiziUEBZSBg5leZypA9c3WMb2kACmli/b79w5DFAhLvYY3a7C
	ExK6u5ble8jDpKLzt00GpuMKqZHR7TQWMOALVCvQ20PB2gtKt6PT+h6brRo1dhsO
	tG3k/XJ8t+fwj5AFFlM/E2u2WqAZSyeEEzHKZahN3foxSMEHQQ5eLBXzgjdncrfp
	hm8vITH8T0pCGHidrri2FvjAsvjPuZe1p8BuhToVPXXtH/Q2waKZqt802oy9O/00
	ya9hFaQaetGtlSOgmCas1BOhYWsFUoomURg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=timdoug.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796143404; d=timdoug.com;
	mf=PG1lQHRpbWRvdWcuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TeKFFCWvox2g6RWmvoEJAWTDNq5lsWhlgwsFiaGN6o0bv3j
	77rF2FyUkWqAxY3n/sPXjx/LcKjkWXwx8hjoMllvWYue47zlthDXlhpxxj13qsIH
	dzT0/VjldJZLeaMcxv21LQvnuYbcELJV0XKDcmBXLjw/WpyQF+tn+O+ZPn9TirmT
	BK3K/TX9HFQVbtALbICxN3EJBxGtDxSYIVD9mEUtlSkqIxTipzYF8JcOLo8kgbnP
	IrzqMfkAUZUKjkLrO6P0yf79ezXv5yRonUvuE8M98lgImlGw9g5h24kn1r4K5kPe
	iBDnoZ164rYb++LnqPAmMEbPWLQpEKmZ6Ttd/8Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:1rALD61jkcd5vj66Ek//7CIbxU8bIk6nBknTlApC/iM=:hBMNIopeSJx2gNgGmPxHtDpp6kVhTjklMVgH5RkmrvA=;
X-ME-Sender: <xms:K_kOa2nD8b7Pn4xSuYMu73H-5m3ANDSyeRY97LE-QpGxDmY-EXuJnA>
    <xme:K_kOa0UpuhpRAxACEUo_h8qo8FozaHeLtsoGG2AXn_CXjQWrrRFXKPAFxspr7v4TB
    rkLf_t8Ho1wk1RKRNBhJFaQwz4PWNhls5YoHH9K5hiYt52x9YMfNA>
X-ME-Received: <xmr:K_kOayqb3RySW_lRN2jUIr8PvOD7AiLIq8HjulDL3Q5fxq0QZPOdgYcMSnAX>
X-ME-Proxy-Cause: dmFkZTEvkxB6aE/cDXqFIfOW+rcDBgocAvYfyFTBIf7rLaNWW8VczONchSyO/efF6SpKeQ
    8bxXNwQqBG9rw7iQNs5Vr1I3uJsMND5w8kKDXUieZ2Bp2H/IdcJ+44th2/193l74s9X25V
    D+XHU+AgVop03jTI3cVjeJoPxwmPjjj/FDdRt3njxVqlakjO7DJmusXfrZRRHtSt1KEAZr
    2KwsybFsel6BgBy6QvOZpFLgWStP9Wap/r8CnhSjDEY+RXuYf02DMtSsE0e2xpKvORiMSO
    8dHsPBSwnORHynBRgIw/8zJjRtf4kjvh4iH/xkllSE3xTnkPhYjWmZeeVa6NpxN5kkPvrs
    yNtqwFKdmJNmkjGE3/bs+IE5fvAkwmmjBd3U05YXa9Gbx6nMA2ROppGWViGC7KYTxZPzAW
    idB57s+Gbt0PQDao+bk+9IEi5i0SYY8i1diqNB9IO4Pp1iBiU2vfXOqsH2Y+E/G4k4qg1i
    OkNvntrlK4bvtexw2R3N5+FZa8kjF+WAHoRndwlViCOv3UA+Hzza3QsLOD7FzjdUG+rxaX
    bCmJDroPYq6UBPn/xpzNcijTnVrJ+f2P0OjMa62I+/spriSNW44EyAemeId1xJdy+WDyEV
    kQkZPBbEskOXpZqffd55C3QzI9VLRc+K2MzAbKKMJtq8ROBBRVM5aWBvXWSA
X-ME-Proxy: <xmx:K_kOa9UYJehAjW_4BDvYhW-_qaKJQMAjt07NesUyuTx10EoK7TNcgA>
    <xmx:K_kOa7HTZEDyzidhrSTZbIZY_pCDKCxNjL6BmSPlzJfRvLBm55w6Qg>
    <xmx:K_kOa8AbEUQ_4SNo5cnY1Hab6nmS9Nb9TaXiq4TmVNnjczUspC0Zig>
    <xmx:K_kOa1yerjbSyFHiAAmCzFbx0YsPo0geZ4CWNdKpHHl55k1ADZrlBw>
    <xmx:LPkOa_AVsc2Rsok97WR_Pn2k842HwkzHQWVHc1paZ9ezz_iEjTfaQZci>
Feedback-ID: i12bc4175:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 11:43:22 -0500 (EST)
From: Tim Douglas <me@timdoug.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Juri Lelli <juri.lelli@redhat.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Tim Douglas <me@timdoug.com>,
	stable@vger.kernel.org
Subject: [PATCH] sched/fair: Fix removal of load and runnable sums on 32-bit
Date: Tue,  1 Dec 2026 11:43:20 -0500
Message-ID: <20261201164320.96708-1-me@timdoug.com>
X-Mailer: git-send-email 2.56.1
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

Since commit 089d84203ad4 ("sched/fair: Fold the sched_avg update"),
update_cfs_rq_load_avg() drains cfs_rq->removed with -r*divider as the
sum delta, where r is an unsigned long. On 32-bit, the product is a
32-bit unsigned value, which add_positive() zero-extends to the s64
delta for load_sum and runnable_sum. For 0 < r*divider < 2^32, the
resulting delta is 2^32 too large. (The u32 util_sum update is
unaffected.)

For runnable_sum, that excess corresponds to about 90000 units of
runnable_avg before decay, which saturates cpu_util_cfs_boost() and
causes schedutil to select the highest CPU frequency on a mostly idle
system. Seen on an Allwinner R16 (Cortex-A7) with runnable_avg up to
342000 and at most three runnable tasks. With the fix, the highest
runnable_avg in 73000 samples under the same workload was 1828, and
schedutil scaled with load as expected.

Make r an s64 so that the delta is computed in 64 bits.

Fixes: 089d84203ad4 ("sched/fair: Fold the sched_avg update")
Cc: stable@vger.kernel.org
Signed-off-by: Tim Douglas <me@timdoug.com>
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9..74d4f9ced 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -5814,7 +5814,7 @@ update_cfs_rq_load_avg(u64 now, struct cfs_rq *cfs_rq)
 	int decayed = 0;
 
 	if (cfs_rq->removed.nr) {
-		unsigned long r;
+		s64 r;
 		u32 divider = get_pelt_divider(&cfs_rq->avg);
 
 		raw_spin_lock(&cfs_rq->removed.lock);
-- 
2.56.1

