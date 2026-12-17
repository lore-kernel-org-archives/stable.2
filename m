Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539644;
	b=2VJ8omloE0xZk/ae0IvKP2dvhTkKOpxJpTUJbYkYhciWoiH79rtgFc+T7VOB8QI7rHp8
	 V+V86aYBwScq4pOS3htKlBuKs23dUh8zXTMh6CkxI0oUy1iUCm6JbYfwLVZZzO27SoktW
	 biGbWM5eV2Gx6QMPUHMYuJRCOzKuuNJzAsmuDPG0e3i7Eu+P7W2etrZoptTFp4CvMg0cl
	 Q7OsqlSg7BD/G1rPIrL/Jkprc+pAMmvog5h29W5HxATeptFZd6szVzPAyliBbzyzxB0PH
	 DAkPajjJzOKHmwQy3JMIohx5JSVrWYVGTeMSnpcSdFHHOZwVYitrrZwBn70iOYKjeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539644;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FT9OprGW21oln2N1/Y1c/lGRo6qG8h6pJ2+7nGpX4uQ=;
	b=YVqdQgbD7on620YDXwVg7UNJb084hAu66N9sjfRsVLijeA9zvCz3K1mhCXDHTG+5QRa8
	 ItOK8MLQjFpD8Kko4hjHxpaV/MCrADJ2cug6hDy2DN8ETA4gJVQjxmjvfjAi3fMrdieCN
	 av7iV2m/niPkruFz0IH2Plw0DOQdQT54r8LXQmZinHogKntji5swtcQ7DQuLr+IpXznXQ
	 g1QZwSMDT+40U2lm9rY3bSkA+mpkWYeChBkbd1O3IM/atj89vr6IkziXJdNl3AAsbuz0P
	 sHkHeAAVGoF0AHi/AokeeJsCn3pcMFz+LkLeddHvh4XmbiNn7lwLgGI6nqAi5SyFLwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=kpXHqbfy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="UHiU1/4q";
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA22606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA22606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=kpXHqbfy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UHiU1/4q
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id B07AD1D00136
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:34:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Thu, 17 Dec 2026 15:34:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797539641;
	 x=1797626041; bh=FT9OprGW21oln2N1/Y1c/lGRo6qG8h6pJ2+7nGpX4uQ=; b=
	kpXHqbfyfLjMBAA0yBEosSvCo02vxzFXLICgF3aDqSU5AIaVX5EGUfjBleQ9cm/A
	N9Q96JV9zgGoGdMlE94Jkm1WX60bEOerMKO2Ipu6HYi23uv9KUG+4bGjBZH5oscU
	9JuJ3dtgST5esq9C6Tsn6k1LJNjvOZVwhp7+Ze6sgjgzuVZ3S+0UrqN8dXPomKwE
	HbRrRTlDmOZPx4NV424Qsi/O+ae8vkVnSWKjq0pY7Tc1438EHa0jKudvjcIErVif
	MJtwJkUdSkAilhLpTjLDe5L8SPcuaTYLZ26lEsNeS7AeVu6dSi4SWbo2TX8+QMKh
	p4qDfGz0bciSC5z9Zq54wQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797539641; x=
	1797626041; bh=FT9OprGW21oln2N1/Y1c/lGRo6qG8h6pJ2+7nGpX4uQ=; b=U
	HiU1/4qceIHVHLywYSUI7gxMCbfiZtxWafL8sLAWTpnn/34diKnaVMcnH+BRtJr2
	5U0LBjQOLTjLlB1akCuGbCQTnGFRfXYbZ4AMAJObT6Zmmj+os62iy1+5RR2k0I1D
	wHse18UdyJa15jyPD3VuaY7DTdQH/HSMNIhH/thpTjsc5i8xFD8Ds/xJ6pEweNf7
	18tdidAOsI84Dx/zpr7adHW3wAYbTgWwOlPalcc1xpgUd49N3aciApdxDEKQYeB9
	GqBn294ym1WHZ3+JBlVKVVZ1Le1YZ5bV+YJyeN0VGbW4lDKKoeqPF0jW8N9p4qZG
	zOn/WibP/6AbbQ44LfYPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797539641; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PUja/yMf2d1yij+fxrmRRNliNfGTb63Uw1/SapWn4N2bt29
	hP5Bqz9NlXbkq7aN6BzvKpPhDVox448ONb9Xx8g/FYqOKKuehFd3XjGiQWMOFYPs
	WxbKCLoED31A0sfx64q6Yppr/hTEJjqo+GPsw24fR4IXY/GzjPHF4szhvX1scpS8
	fpJ7Xz/vU/REhhoL7ChQDYDduIhAtvGN8O+qbOhmm0Iw36+MmHIZVzlcI/AUZmwt
	lDhUvqZ6rgBF9Y8jbt/zhMPLZrpZWzM1zrAzhh0kE9/Nhede7DPb9gBdp3BFXGu2
	LLhqQajHnazZxjjcmoXwxeI1GTrgpRk9ing7AGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:42DJYoubKZ4/qNBMoIKuDFFSHlvlSCU+UGkDUtCANZg=:nnQ9+zkA1pR7pwOiMOa6aEPp92pryqKdcsH7VMvrkB8=;
X-ME-Sender: <xms:OEcka3Kpy_2IyFcsCa-BAmcivu72iym9MWt0oE3wx772GlH7pkZBbA>
    <xme:OEckazRjCkZKWpIWbzTwsjosnq1vzj0BFpdll9CtlxCTWFXCxy90WRYphUgbZXxM4
    2KmhdZBycjSfShjbfNAoIStheuttRtaFj38z_nyxTOMCga3Ht5JRA>
X-ME-Received: <xmr:OEcka_MCFn3FM354buQK-uDvnX6nHpelC_r_GLJo0CCQWwDU94fJCAhNHFuF3XPUK4fFKtkNFAGg6UOuFRiBM8n_V_fJYwpJbdvM88mjKy-GVPnzUA>
X-ME-Proxy-Cause: dmFkZTEsH+N1CrsUjXd5nkAt84QmVmsNHkYV2SF/AqORQqci3ZOiJ/AF/y7GC6T7IVsCCj
    sLZFgEdGE1K8hc+cGyU1No+PZV2UmXEpxPjQuFy0HlvxGN/tHnycpUdn1MAn/tM8EbjPC2
    15bD7mQELkGxqJUbNB2DiGJtq9x3fLIF1RhD5/7hfR7TaF1pcPf8EvHAzexxtCHaZVN885
    Pejxls4IWAlk/wdSMvFphN+j+G3kWnAXM+HG6yjdnzM3GgSOYOAZoBoay5Ve/T56lf1Sem
    TpnMHjmY/EMTDic/Jt7TS0iwh//JSQaKSNUlUxp7hFnYDXZdjHnD0Ker5eLxbQ8lekMFZk
    FjXbKD37VOlXqKg9vdR+zdvL4XYktTM9lUl4/DGi68WUvDhp1AkrBkkNdLE/eWOsrUG9Bq
    zbyCE0APZlH7gM//6tBkL2m2+yLQ+oH0TysPBQl6kf6cEhoMK+S/RhMgq51f0pMfuR2C2u
    eRmNYgISmY5PJKywEwqIC5DovvrXkMu1su3P3IkenbzHDNAYz/v8TGTRsOycRl7FCbde3c
    4htaAM95xDBkDn17X39MCfyW3byYd1/Hxur9orml4sPMWnukyMW8xB8yuzbkTwBGHsjRa0
    v9VFXRfzhIT5rFFQKEDK5UUc5W+V70JsXRcZU/r2xHAozjqtLPR6Ffu2sedQ
X-ME-Proxy: <xmx:OEckawUSdM1lZf3W5l7Gq_80cvcp9GZOA0xnkI1Xo8fyuiygEEdV4w>
    <xmx:OEcka6hLKDKUiQ5ZjCbKYJ-RbrUpatThHHk7OECoKnbuurdM74YIqA>
    <xmx:OEckaxjGbmNOeNk8Nm_TwQhBj_qJllbaMF40jKVkUNWXF1z5yw4-nw>
    <xmx:OEckawHzLeNgplCp3F7wEltaZbOfiV4ZAszJy3Qfx4hAKB7gzGPz0g>
    <xmx:OUcka3WFElWSZ19wScinWKqokIIQ-BG3ccjZNN8Rhm5gqzXaZm1LpGRr>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 15:33:55 -0500 (EST)
Message-ID: <de4aa1a8-8ce6-4111-bd73-cc867124cc9c@bsbernd.com>
Date: Thu, 17 Dec 2026 21:33:51 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/9] fuse: io-uring: end the request of a pending send on
 abort
To: Joanne Koong <joannelkoong@gmail.com>
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>,
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>,
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>,
 Miklos Szeredi <mszeredi@redhat.com>, Pavel Begunkov
 <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org,
 Justin Oberdorf <joberdorf@ddn.com>, stable@vger.kernel.org
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
 <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
 <CAJnrk1YiZLuofnD9Q_iRbir=Q-f3rajiV6Z52GdNNbGN2Kx7BQ@mail.gmail.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <CAJnrk1YiZLuofnD9Q_iRbir=Q-f3rajiV6Z52GdNNbGN2Kx7BQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/15/26 01:59, Joanne Koong wrote:
> On Mon, Dec 7, 2026 at 4:26 PM Bernd Schubert via B4 Relay
> <devnull+bernd.bsbernd.com@kernel.org> wrote:
>>
>> From: Justin Oberdorf <joberdorf@ddn.com>
>>
>> fuse_uring_queue_fuse_req() and fuse_uring_queue_bq_req() assigned a
>> request to a ring entry and dispatched the send as task work in the
>> server's task. Until that task work ran, the request was on no list.
>>
>> A stopped server (SIGSTOP, a frozen cgroup) never ran that task work.
>> The request timeout aborted the connection, but the abort did not end
>> the request. The caller stayed in request_wait_answer() until the
>> server was continued or killed. With FUSE_HAS_SYNCFS the caller is
>> sync(2), so one stopped server blocked every sync on the host.
>>
>> Reproducer, with libfuse 3.18's example/passthrough_ll:
>>
>>   echo 10 > /proc/sys/fs/fuse/default_request_timeout
>>   passthrough_ll -f -o io_uring -o source=/some/dir /mnt/x &
>>   cat /mnt/x/file          # the ring serves
>>   kill -STOP $!
>>   stat /mnt/x/file         # from another shell
>>
>> With this patch the stat returns ECONNABORTED after the timeout, while
>> the server is still stopped.
>>
>> Entries whose send waits in task work get the state
>> FRRS_FUSE_REQ_PENDING_SEND. The abort ends their requests and marks
>> the entries FRRS_TEARDOWN. fuse_uring_send_in_task() then releases
>> the entry without ending the request a second time.
>>
>> [Bernd:
>>  - put FRRS_FUSE_REQ_PENDING_SEND entries on their own list,
>>    ent_pending_send, instead of ent_w_req_queue
>>  - end their requests in fuse_uring_abort_end_queue_requests() and
>>    mark the entries FRRS_TEARDOWN, instead of a separate function
>>    that only cleared the request of the entry
>>  - fuse_uring_send_in_task() keeps its if/else and decides from the
>>    entry state, not from the stopped queue; the cmd of an aborted
>>    entry completes with -ECANCELED
>> ]
>>
>> Fixes: c2c9af9a0b13 ("fuse: Allow to queue fg requests through io-uring")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Justin Oberdorf <joberdorf@ddn.com>
>> ---
>>  fs/fuse/dev_uring.c   | 50 ++++++++++++++++++++++++++++++++++++++++++++++++--
>>  fs/fuse/dev_uring_i.h |  9 +++++++++
>>  2 files changed, 57 insertions(+), 2 deletions(-)
> 
> As I understand it, the problem is this flow:
> * the request gets assigned an entry at queueing time
> (fuse_uring_queue_fuse_req() / fuse_uring_queue_bq_req())
> * assigning the request takes it off fuse_req_queue and clears FR_PENDING
> * if the server is stopped and its task work never runs, the request
> is on no request list, so abort doesn't end it and a caller that gets
> SIGKILL keeps waiting uninterruptibly
> 
> Would it be a simpler solution to assign the request to the entry when
> the task work runs in the server's task instead? That would mirror how
> /dev/fuse requests stay pending until the server reads them. A request
> waiting on a stopped server would then just be an ordinary queued
> request, which means the abort, timeout check, and
> fuse_uring_remove_pending_req() can all handle it without changes and
> we don't need the new list or the abort/task-work handoff. It also has
> the added benefit of keeping the caller killable when no request
> timeout is set.
> 
> WDYT?

Thanks for reviewing this series and sorry for late reply!

I'm not sure if it gets easier, one issue I see is that might schedule
a task and when the task runs the list is empty. For example that could
happen with timeout or with commit+fetch - the task that commits a
result might then fetch the last entry from the list. I didn't check yet
if that would or would not be an issue at all - I will first send an
update about reduced/dynamic queues during the next days and then
immediately come back to this series.


Thanks,
Bernd

