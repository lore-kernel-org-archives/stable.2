Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841339;
	b=dCGEYMra6OrrnRBVVmZd0ZNX6qHKgZazzPfXCy4mJiA/b2uuZYZMoTuTiSAHEP8ng2tB
	 9eQcBkCZRHSC3k1tyJbTvx6pX3wIOvgN5NEhvNF6j33gApamq/bA96UOAb8IIDzgMAT2e
	 o4EEfcT//28jWMZ/arrsMsh3RI5mXeF5JBXkZQ4QkdRbJGNC7GGq2fxtiI5PM4T4RUXR9
	 oriIV7wDfEQkkrOGkleuvMelhdXPaiogOKcb3vzBWPA1bysSKYFUZmsI3XEPzniqOT10o
	 CkwRFL488SMzWV8uDxAw0MgUEt9cywmMskmJfLDOcrNwIjKnp/1PbzJaw6Udg8/2FOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
	b=y2QsnzIz63HlYoPN08Qky4RLdcs9sdfcGljMWXsbivNGLisGoSSeQkRu5q3czST7umot
	 MCK2MuxFJXc6Q9Q0nGW0IR+gdYWf/po9QlqmiU9TZMk/mMJidGa47GIhZ+Z70dR0MGH8s
	 yQfBhYKwWjPL0by9rMu/ZVSCUhS3ivymqCbxI50D0YPQmRLOwlmCVX1eRRN4B4bBV/zGJ
	 DWil2BTV4hBO1cUeciIt/TfOkqsDEtq+xu5Q1AzTdzVGrN8muO3aR/5N8h4xVEeg0n6G8
	 Cmc9gEcD5gmbtLosgtruojqUd3elurxRuB/F3D9xBuc4PasivgYS+/JHX5KMgb664Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYjwCmrN;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF50606A686
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 18:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF50606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYjwCmrN
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so1947017eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841338; x=1797446138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
        b=PYjwCmrN6aC5RN++e6eG2u6zSomOH94Rwq37bdUBeJsakuZyNSRHQabx3pEB4GIoKs
         KH+H50S+CXITU2Fub3wLmLg6NKZxTvliNpN9tzoF0q6c/TEk0w2v+bEGU5PvBv78fqhh
         dDQ/wc5NE56nav/BSEGB+cRT4ss4eIRggEp2G+e0fNmPUrpyYpSYTBNPykzsgZLm9deG
         T8JmMKHi7De+geqeI78ZCsyRlQzPQF+0mVGJqscJ0H/w00Mb0gREdR/9EMt3CnBrILHs
         PeBS6t9C9uDUj+EJdfXCctDjExT2gqe23T4mnSRBY2XogXaOhmrHiDWsKFyBphLz0ui8
         yKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841338; x=1797446138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
        b=bS89ziL6IUc/Yqg8yPjN+CmXdN5ghoTX916myDmPnCFSdtr0Nt7Qx7GDmNO3gJrSFU
         v2u42WKyC7IWudFY2OBS1lEOwa9LG8PIaRXUrjZL22ByA1ZTyv5JmQt2W3kFt+EGuxRh
         06jvaY8vNW0YJ8DeIRarji7CIXH8116CQcQJ0jQKN6+t252PFzkyFlBQlfKlQMBf+GRK
         dYLKnoTXKHZwI6ZViKRH0wfv3bNKJsiEzH/zz39/2faEhuzAq+vYNiL3PYOaGuqC0izq
         lCvnEGXN1FPh+ohusZEs09RtLNhjKy5QQSLZ1qLn5ikRMVJr++dK/1VNHrAeunbIch1a
         qAag==
X-Forwarded-Encrypted: i=1; AL+hErEDTh7jgeQESMljxLoMyBjbbO/ipExiiDSP/9gabbmgO1LSMQcmcfA28P3d11k29T66Hcm0hH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPXtO0980hgE+XCFS7gNVx/VOSmFQo4C38gpYJdZODgwrPeRwf
	t/oB0wDhfdIL5z4wr2Smsw5KwBx4iBrOIHFYA2Q4u490YBQ/ghUWqnHV
X-Gm-Gg: AZFdTZfkec+rbwWumqE6Y0t89YwyHQTBLnHtacTRglSCAvHVJAKVhyWghW0bK6wEV92
	cdH++Gz4TxZ7Sp0IvYGv1cHFlTmxUZHTgQevpww4SjYvLXkDlAM7qzPN02SxwG0Stec+ZJ1joYc
	L/AdIIkNEzdX31bZ085bfVOA9Vj8WXel2mq36KjiYrBTFdvWoXy834TWRf2JuOGkGmQJOexQPjz
	aWNIQ0m6KmN3iiUn6lFkQwNzEgionloaMCU/1y4+LFn2tbQ3Vj+CUQrEbiGU6fI+5jE2JsReXFS
	TXvO1msOCcAluX1HpvnYUa4IPUsqtuYW5nOcg2y5bcTZAm6Zna1ckztQ6VmF9ALILxBrKQoafBJ
	DoE+RPebBWo/nrfqzUKDG6POm7jtq17XA4+w6BZeDAXiEH5nju69BKQvzN0yjZ93faMgz0zsuLg
	SEFK/bzQBvkqB8EXfKTn/+GN5MD9oLtx0YMRidP8hT/dpGsJyYBbdMz4/Luvr0+I5TWPT19GH11
	rQSOYVBWWa9qETMu6eMcEBBjJuJIKK0Es4PVRQvahF/ZWr/+p4TsI/AAG9GsdFFS8FeDN/7Z8NF
	25FBI+KAZ0jqEYXDKc4wyJ/bEv84Q1CrvRHWFtHuTh60
X-Received: by 2002:a05:7301:fa18:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-389cbf4f57dmr694077eec.8.1796841337794;
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm11302471eec.12.2026.12.09.10.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Dmitry Rokosov <ddrokosov@salutedevices.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] samples/cgroup: fix iterating over inotify events
Date: Wed,  9 Dec 2026 11:35:08 -0700
Message-ID: <20261209183508.704693-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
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

monitor_events() walks the events returned by read() on the inotify file
descriptor with:

	event = INOTIFY_EVENT_NEXT(event, length);

INOTIFY_EVENT_NEXT() decrements length by the size of the current event,
but evaluates to (event)++, i.e., to the address of the current event,
which is then assigned back to event. So event never advances: the first
event is processed once for every event in the buffer, and the other
events are never processed. Moreover, incrementing the pointer skips the
struct inotify_event, but not the name that follows it, if any.

The listener watches a single file for IN_MODIFY, and inotify merges an
event with the last queued event if they are identical, so read() only
returns several events if an IN_MODIFY is followed by IN_IGNORED,
IN_UNMOUNT or IN_Q_OVERFLOW. For example, if memory.events gets modified
and then the cgroup gets removed before the listener reads the events,
it reads IN_MODIFY and IN_IGNORED, but it processes IN_MODIFY twice
(failing to open memory.events of the removed cgroup each time) and
never reports the IN_IGNORED event.

Make INOTIFY_EVENT_NEXT() evaluate to the address of the next event,
which follows the name of the current event.

Fixes: becf65296035 ("samples/cgroup: introduce memcg memory.events listener")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-931fcb88-b5ed-442e-a32b-f2bdfd007822
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---
Tested on x86_64 (virtme-ng guest running mm-hotfixes-unstable): the
listener is stopped while an OOM kill in the watched cgroup modifies
memory.events, and the cgroup gets removed, so that after SIGCONT it
reads IN_MODIFY and IN_IGNORED at once. Without this patch, it processes
IN_MODIFY twice; with it, it processes IN_MODIFY once and then reports
the IN_IGNORED event ("No IN_MODIFY event, skip it"). Likewise, with
fs.inotify.max_queued_events=1 and two OOM kills, it reads IN_MODIFY and
IN_Q_OVERFLOW: without this patch, it processes IN_MODIFY twice; with
it, it reports the changed counters once and then the overflow event
("Unknown inotify event -1, should be 1"). A user space test that walks
a buffer of events with and without names using the macros from this
file visits each event once with this patch, and the first one eight
times without it. The patch applies to mainline as well.

This patch was prepared with the help of an AI coding assistant (Claude
Code), which also wrote the reproducer and the test.

 samples/cgroup/memcg_event_listener.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/samples/cgroup/memcg_event_listener.c b/samples/cgroup/memcg_event_listener.c
index 41425edbd88a..a74ad2d1f549 100644
--- a/samples/cgroup/memcg_event_listener.c
+++ b/samples/cgroup/memcg_event_listener.c
@@ -23,7 +23,7 @@
 
 #define INOTIFY_EVENT_NEXT(event, length) ({         \
 	(length) -= sizeof(*(event)) + (event)->len; \
-	(event)++;                                   \
+	(void *)((event) + 1) + (event)->len;        \
 })
 
 #define INOTIFY_EVENT_OK(event, length) ((length) >= (ssize_t)sizeof(*(event)))

base-commit: e5c9999bfe5331f468ac88b01dc7519575b46d05
-- 
2.43.0

