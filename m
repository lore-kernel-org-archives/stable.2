Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187069;
	b=RharO3ZKEVB/wwTPXy9n7Ridf3F3aT3TXv9ABeqt/iPSR8Kt7AtFKGphdPkuK567DFp0
	 UMe36wHloYP0FAYJFd/NwKkuT8wr6Ydb22Hu507o9msddUxoPYo2XVSvfhBGSd8cVkVtp
	 pxbBXDslyaMMTHpiN58Ps6IWYRWE9405Tengx1l0wAouGxJn3mboNDvkAa+eI7UL0lbo2
	 a/51YPwsiKQI0ORAiFreyqG5LO+2d+i7oSI7I7DJ5L74w6yxT1g+c8czNiFGREVtL5hA9
	 /0KGIWxF1ebpsxRc+y4k75Vc07cTgVAFUxyZLOGJKpZ7RfuwufZxkRZ1MztDT88xVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Orig-IP:X-Proofpoint-Spam-Details;
	bh=OJ7xSo4SYfVCCvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=;
	b=N8Mov1Ue8S49R27S+IalQZ3vf0sOg9fT7OAO80e+O/Zwm6WBJol2LThzz2u1PjLQ05oZ
	 zpJilHcHqNCIVbrC6qxvWsQ6q8IXsSifvcjvtswwqZsyD/2NJ9bFvGTjzI7ybIVF0RwLR
	 kb/GVsRDkDS8RRYrk9SciPjyFmHyvIyPGbDz6U62AhtESjgPKsFkbwIFYsrqSKBkP/oAs
	 OckBcSgUQpwIhh0YmSoJWfcBQlPqj1eOVxq0AuZ0Nh7mu+791gyohdGK7zSuZmhnEg79v
	 3OLaLPmisSlnYS7LRPVMt8asWTYQAfhGLMPSjRTVrZC/Ta1t8J1yHm2+JZDBZProWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=KNnbLr1B;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=ef5RfckK;
	arc=none smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AE1606A330
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AE1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=KNnbLr1B;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=ef5RfckK
Received: from pps.filterd (m0355792.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NYsUG2269360
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 23:51:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=20180315; bh=OJ7xSo4SYfVC
	CvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=; b=KNnbLr1Bmm6QaYXnCcnQfOQIqiIo
	jjPgmaImA7tg9oBautVirUCqsUug9GXbHSVhehU4aLf2J8G88bMq95t1cIU10J9U
	tFfKlyRxjzCBmfJe40c5Nr+T0rLOq23D2ACb1XtsKIAj7HyB61w7R9hgfZrvBtrV
	kefijbvuZkOuGVgZ+poMvT/imdYOa0JvzF6UMO6DMaJqzqDYvZjtsngecy+so+dI
	sm0BQ18fu4QUQJ+/GRJhgYWY1a/A57IMV+vUe3aMfrvJLdS+qOLDFQfrvnsoBBgQ
	s3Zo/thtn/pjuGvxenYZtp+UCcK1cjCZrObKU28Q/JFyeu31OPNSygT1vA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81pugke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:51:07 -0500 (EST)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so1332243985a.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187067; x=1796791867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ7xSo4SYfVCCvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=;
        b=ef5RfckKBiMvqMWG2/Zi2k9FJaK4uBmxVbCo/8suD+n3/XR0gB1ht/7a7gPZgnLEhJ
         c32uGNJllfWBm5Xo9oTiO+wuMPe8lva5EUKJDJXticQWODYr4pjJKikTfv06DUfOWgMl
         akB8kv+HXrfRwAt+Z6fRRm1wGc8zY+mTmmY7eMdqyYhFu0+T8c8ndJKqzyayoUmy6ueO
         7Qv7Li23UY67sU6J+WRFxlWVjctZXRTDosiBGrXMYheD9bHn7fFWIbZZBKcPXZv+xZE5
         jDxllrLD8rX9tF5lHcvqYwEs/cWQIVjcSeEE/WXqKZIwAgOR31Rmr8RahgMjXFPPBOtn
         //mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187067; x=1796791867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ7xSo4SYfVCCvlQp9S+rAFkyq10ofQWIkp+xNtOrh0=;
        b=CgWnuCSk8SO8ye7zoSadrypCSkenEpCU8Zb4jJkWByt0EIaasXvwN3C2Kj8JLVpaho
         Kpq0aaFJGVeHeb6kmCicen3qwbXNetRp4ZwWGW4d+2Z/qqDxwoKYyyAIgA5nf2G6UMuL
         46EQm8usPXCnAhTBMdfaReM9SPi95RUYhYmvI6F3AWSGU4zWGxHtoTjM0WmtMmjKyYLn
         rhMWJ4iF7UZp986PzF8yvxZcYgWEorZgkaKPuYkdCC3+QLe8khbadu0taLsIl6VJC2to
         LT6UoV2X+PYfpSJhCJZLMSbo1CPmG8ndGa0VmfollSPzsMFRA7l1ahG2Cd0NHWATtmia
         J3/w==
X-Forwarded-Encrypted: i=1; AL+hErG8tELYPYfUg4euPbJJEuqZMDmxj976sK3KUd+P2Q/7lG7qgPsH7Q6ydT9Fx1XKsc55e9juLeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tutH5WIMQqfCBlib6qHRP/07O0jQvjcrES2ZLhGdJ8EW6pyrk
	FvmFRo1Psk/ybKHjn2pKcGV5SCYFhvmZsG2W1C98ToxHhlvluTd2dwpXPMwPkclQXlAe5HzGGGd
	IjEMY0fQ6p2atgkxLSNjWmbP9PrgorF3ZpLTyHhc3mG9Ic9POHMDaToI=
X-Gm-Gg: AZFdTZcncc2S0Md2dLrF5xkXmIgGGk27sAAFSrZxm4LxXess/5gtTFEDvM9yfbxABWz
	qLXmGuuF7H2N0913wg4l1FemENfSEoLYTzwFWsbvGr8S7ev6Mp51MB2wDOeGKAPiGRXdaB1dVrY
	ueQdg17SYnn006q0M4Sey/yVyQ1y6W+yQbrNgkT3U2wnb57ca1TboO7RoeJz+rmSoggyrmjUduV
	I0gpoiPFRrPIZZAp0jLk2L6NcY22sXqRcoxcqJrteuh+HeY2/13ev+vyUY/oyXFXKA1EONAQcE9
	pwEs+3jolkkIv/K//r3KcWqILpfnnFhwbsjDaDamITO8NzFLmpi2a+fBytK5sfSrn/EzwTV6vVl
	67cFMA101dlF5wc9VF82BIh4rSjO3yxMsb3ANivOoc4MkP5ehmor813BoFajpbU85s0Y268aKVI
	A7tGgClXLDWw==
X-Received: by 2002:a05:620a:270d:b0:949:8109:8bcd with SMTP id af79cd13be357-949bab6d24dmr6864777085a.77.1796187066971;
        Tue, 01 Dec 2026 20:51:06 -0800 (PST)
X-Received: by 2002:a05:620a:270d:b0:949:8109:8bcd with SMTP id af79cd13be357-949bab6d24dmr6864774385a.77.1796187066432;
        Tue, 01 Dec 2026 20:51:06 -0800 (PST)
Received: from jerrythepro.nyu.edu (216-165-95-171.natpool.nyu.edu. [216.165.95.171])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1945973685a.13.2026.12.01.20.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:51:06 -0800 (PST)
From: Kaho Jiang <kj2864@nyu.edu>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, co+408fcc361565713f@bugs.sh,
        Kaho Jiang <kj2864@nyu.edu>
Subject: [PATCH v5 2/2] ceph: defer the blocklist and fence off the MDS worker
Date: Tue,  1 Dec 2026 23:50:41 -0500
Message-ID: <20261202045041.130195-2-kj2864@nyu.edu>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202045041.130195-1-kj2864@nyu.edu>
References: <20261202045041.130195-1-kj2864@nyu.edu>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX3QINsJuCE2bF
 jRgl7VXqnA6kitDAUajw5N01zrkvkjQ3FMRDeLWdniEr8ei44HjKxMvSHC6TZz+PrnbgfjUSJ55
 2BDzrCR2reUjd5tHhFV4hQd+BHWVdN8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX667mL1kaUete
 y8aB4FEg/U0fErWnfWlV1DSQO//O3ibNMcf8PH3Ri60fDkRceRfWnnKsJq9+n0IbPuia7hP5Mcu
 wzKp/M4Dtb4SQOyqqT/eCX9bds9mW/yp6WpN8AQQva/SO/bYH1pZIn2tYy24Auf0UVlglR2bE8l
 WCSd2s6A1ITX/njQY7fsmbCalpfZ2KN6A6i1WGjhrUBC0ZSRsQfpY5rCA1jQf2YsQk9Cq1y4QlY
 kqrNgD+rp2v/L0I4QFikwSus6yHitKTpCpEbpjbc6V42JlMnQ26fJhXBvkveZGXf/il23gSSQI0
 rl5Zqdbrncqc3qlGs7X8bSh8IxDhfmWjCnyneLBFU2YVvUo6xO3fsiWbz7NYosXiKLsDZpsISto
 oS7yF63ifD2MhN/MUaipn+urtUuBD6aYJLj8loD+pGzL2QNT0ImIYQ4FOG07AVug7jVg1Emaww8
 7lj9aMYUJd8EWLPv8vA==
X-Proofpoint-GUID: AAEN2GDihPaGS75Ivw-KBc0t5iOhEYBl
X-Authority-Analysis: v=2.4 cv=cNh1IVeN c=1 sm=1 tr=0 ts=6b0fa3bb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=KedNMhGAb3LEZ+tc39L0GQ==:17
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Se5WoFf3ZZRiLcel0nel:22 a=16cGfGHOS5B3VL_TWyp6:22
 a=Mk1KcDJtfSK924iSat4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: AAEN2GDihPaGS75Ivw-KBc0t5iOhEYBl
X-Orig-IP: 209.85.222.199
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0
 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020018

On a malformed SPLIT the failure path calls ceph_monc_blocklist_add()
with snap_rwsem held, and then ceph_mdsc_close_sessions() from the MDS
connection worker that must deliver the SESSION_CLOSE reply it waits
for.  With mount_timeout=0 the worker never processes the reply, so the
wait is indefinite.

Defer the blocklist (and its OSD map wait) and the fence to a work item
so the worker is never blocked.  Keep the client fenced by setting
CEPH_MOUNT_FENCE_IO synchronously, then fail pending MDS requests and
drop each session's caps from the work item, as the force-umount path
does, without waiting for a close ack a blocklisted client can never
get.  Also discard the target inode in handle_reply() when it is still
I_NEW, so a later cap lookup cannot block forever on it.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Reported-by: co+408fcc361565713f@bugs.sh
Assisted-by: LLM
Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
---
 fs/ceph/caps.c       |  2 +-
 fs/ceph/mds_client.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 fs/ceph/mds_client.h |  3 +++
 fs/ceph/snap.c       | 33 ++++++++++-----------------------
 4 files changed, 54 insertions(+), 25 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..4e86c277ac00 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4983,7 +4983,7 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	/* Defer closing the sessions after s_mutex lock being released */
 	if (close_sessions)
-		ceph_mdsc_close_sessions(mdsc);
+		ceph_mdsc_schedule_snap_fence(mdsc);
 
 	kfree(extra_info.fscrypt_auth);
 	return;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3d3bd5e06a92..d6a2bb660a49 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -69,6 +69,7 @@ static void __wake_requests(struct ceph_mds_client *mdsc,
 static void ceph_cap_release_work(struct work_struct *work);
 static void ceph_cap_reclaim_work(struct work_struct *work);
 static void ceph_mdsc_reset_workfn(struct work_struct *work);
+static void ceph_mdsc_snap_fence_workfn(struct work_struct *work);
 
 static const struct ceph_connection_operations mds_con_ops;
 
@@ -4373,6 +4374,9 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	if (req->r_target_inode && (req->r_target_inode->i_state & I_NEW))
+		discard_new_inode(req->r_target_inode);
+
 	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
@@ -4398,7 +4402,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 
 	/* Defer closing the sessions after s_mutex lock being released */
 	if (close_sessions)
-		ceph_mdsc_close_sessions(mdsc);
+		ceph_mdsc_schedule_snap_fence(mdsc);
 	return;
 }
 
@@ -6515,6 +6519,8 @@ int ceph_mdsc_init(struct ceph_fs_client *fsc)
 	init_waitqueue_head(&mdsc->reset_state.blocked_wq);
 	atomic_set(&mdsc->reset_state.blocked_requests, 0);
 	INIT_WORK(&mdsc->reset_work, ceph_mdsc_reset_workfn);
+	INIT_WORK(&mdsc->snap_fence_work, ceph_mdsc_snap_fence_workfn);
+	atomic_set(&mdsc->snap_fence_pending, 0);
 
 	ceph_caps_init(mdsc);
 	ceph_adjust_caps_max_min(mdsc, fsc->mount_options);
@@ -6909,6 +6915,38 @@ static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
 
+static void ceph_mdsc_snap_fence_workfn(struct work_struct *work)
+{
+	struct ceph_mds_client *mdsc =
+		container_of(work, struct ceph_mds_client, snap_fence_work);
+	struct ceph_client *cl = mdsc->fsc->client;
+	int ret;
+
+	ret = ceph_monc_blocklist_add(&cl->monc, &cl->msgr.inst.addr);
+	if (ret)
+		pr_err_client(cl, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&cl->msgr.inst.addr), ret);
+	else
+		pr_warn_ratelimited_client(cl,
+					   "%s %s was blocklisted, do remount to continue after corrupted snaptrace is fixed\n",
+					   __func__, ceph_pr_addr(&cl->msgr.inst.addr));
+
+	ceph_mdsc_force_umount(mdsc);
+	ceph_dec_osd_stopping_blocker(mdsc);
+}
+
+void ceph_mdsc_schedule_snap_fence(struct ceph_mds_client *mdsc)
+{
+	if (atomic_cmpxchg(&mdsc->snap_fence_pending, 0, 1))
+		return;
+
+	if (!ceph_inc_osd_stopping_blocker(mdsc))
+		return;
+
+	if (!queue_work(system_dfl_wq, &mdsc->snap_fence_work))
+		ceph_dec_osd_stopping_blocker(mdsc);
+}
+
 /*
  * called after sb is ro or when metadata corrupted.
  */
@@ -7067,6 +7105,7 @@ void ceph_mdsc_destroy(struct ceph_fs_client *fsc)
 	wake_up_all(&mdsc->reset_state.blocked_wq);
 
 	cancel_work_sync(&mdsc->reset_work);
+	cancel_work_sync(&mdsc->snap_fence_work);
 	ceph_mdsc_stop(mdsc);
 
 	ceph_metric_destroy(&mdsc->metric);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..65d0fd878741 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -590,6 +590,8 @@ struct ceph_mds_client {
 	struct ceph_client_metric metric;
 	struct work_struct	reset_work;
 	struct ceph_client_reset_state reset_state;
+	struct work_struct	snap_fence_work;
+	atomic_t		snap_fence_pending;
 	struct ceph_subvolume_metrics_tracker subvol_metrics;
 
 	/* Subvolume metrics send tracking */
@@ -633,6 +635,7 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern void ceph_mdsc_schedule_snap_fence(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 3a1b3beaacf5..6bf6a74f76fa 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -796,11 +796,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -924,22 +922,8 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	 * When receiving a corrupted snap trace we don't know what
 	 * exactly has happened in MDS side. And we shouldn't continue
 	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
 	 */
 	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
 
 	return err;
 }
@@ -1050,7 +1034,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto fail;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1076,12 +1060,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * child.
 		 */
 		split_inos = p;
-		ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
+		ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), fail);
 		p += sizeof(u64) * num_split_inos;
 		split_realms = p;
-		ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
+		ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), fail);
 		p += sizeof(u64) * num_split_realms;
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), fail);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
@@ -1158,8 +1142,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * positioned at the start of realm info, as expected by
 		 * ceph_update_snap_trace().
 		 */
-		ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
-		ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
+		ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), fail);
+		ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), fail);
 	}
 
 	/*
@@ -1185,6 +1169,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+fail:
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
@@ -1195,7 +1182,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 
 	if (close_sessions)
-		ceph_mdsc_close_sessions(mdsc);
+		ceph_mdsc_schedule_snap_fence(mdsc);
 	return;
 }
 
-- 
2.43.0

