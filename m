Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613115;
	b=a2q38qTe/BEP3K4oXH33buV6zRxwzVOLZf1MTERReELomta7cvJHILuAyAUuY0gxEGaH
	 iPaMej4ka4diFbS6S5MQYcsTfTETWBYoDXJZBV0YTXzidNQ+/4Pf8s2yQGldcoiRnp7VL
	 FgsbCaB8j7/htpvh9nhtn3KUy/UJEFSw415gsgjsFk21V3fA0iqPBO/yLv5FWfREd3aOL
	 kgdox/djXJaoLE+equqDMad+0buoPfrYt01rKMSZilqgzZujgw98Tkuri7g31PKr1J6bT
	 snbrybxjnz9ZITqUN3QtT6j16xemsZrm8E5IliioftOmOPZPDT+wWnq9bBTl80AUfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
	b=PhoBlv4IUJGyv0kd/J7HLeJPqmqBaeT7Nq79uiM3RUYGDuCqZwgSm2xUdBoqpQCmd5wr
	 fK+hr9aMiNzMbtvXTGrp/cjhujaKRuzVVu+PJE0PSxNtjQAxQtG7gsMGsuVhub5ZeKCM6
	 iU98aDMN7zyqmw+L0IspWMIc/I9ciiTW5CLZtyufTZOA5HbVdXkLbeVStc8s8u2xjsS9p
	 Nyymjl33tiSci5xlJ8o9jRFNr+2E4EQzP2OARVJE5fND/QfWYoSclnwKhNow/kmgVLEd/
	 5X0qfj2dl1lxb5G9Nwo8bRws3DLlktFf6m0tLrbEUde8D985hKSCOPALG7sxtFe3cHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j7KukU3R;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF27606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF27606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j7KukU3R
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1290211b6e.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613114; x=1798217914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
        b=j7KukU3Rw/ljbemmC06ekh3QPF5KnY0tr6QylkXoSyImpxxdkDJVQIPLpYDap0iWth
         Ce2MjhbF+HEztmqcR04XYz0+tmefpncwayNziQ2bflzUByDudqa7gYBaanHuwn5x36/8
         SWMnSCegrgTYrU/QBuHdBMcvev4S0yMyuj90Vjyuj6SLExAN1RAeK1omd7mVyW8Y+d2Y
         Ndsj1Wgf04rG/9WpDF5AMCBfXuByJ6tNScsoXsl5VDDPdJGLQhLvKAk5FgA+sRAlz9SR
         AyOcK4gB3EXoVBSCoHo3NhSmA4mx9rU0xEJ73W5BHgdq/nEvryBZ9fxeYJEwzz7XafjM
         fcYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613114; x=1798217914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
        b=ofricwNOOzwyy92TRzMW3RUAZSt3UmEbnfvhufPJZ2ZKIAwBcisq57ODSBZkrfgizu
         Jxa3ImL3QJmsoZSS4gv4wV0qOGoM2Z4RhN9swDi+n799MzhIegGcoOk4+qun62RXHhku
         mAtCLAURk7b2X7fHzT1CEMlTqG9IVacKActo8G1yqdoIkoFMtRF60bM21jY3OFbFKCqC
         eSWn6y4jIp5djIKhM6ECpFIZBeRmovsybOJmkgDD3XNedD/d6UiCeF1oo77zLOcMEdxI
         oI+XRokYkQA7iBHHZJlwEmlsPhX+H2p+UCZiOEmEJ+pxuE9lH2RIRFsdBIyPhfcK7X7L
         3JCg==
X-Gm-Message-State: AB4q+uEdYn4IAKqqjWFTNqdKinjJ0H79eDN1T8t8OvOnIuPwJrzNiDh8
	X7dNfsytCXRfHExTNmh0E8mk0ntEvaRm93AjlrARwew+C2yByQUkQ2hYGYN5scbZK8pweckUBWr
	QgpJBB44=
X-Gm-Gg: AZFdTZfBrhOM+fagth4fGoAci7qx/IK2zwT4HSOO4KwtafLRV2mv9JZJjgQPLb2mCyK
	5b6zRIMx5XOzHy2Dt91P18avDk44VGOt/KCfcFOsAutuz8bfJpSicG/aSgh6jS60Xh0KzaZkpA/
	FRVHDOSRY4MLiA+HJ/LaJ44/Qj8kySC7CfoEVFl/3jyl6BqNoCJ6WTe8r0BQJZ/iB+7nG81npQC
	VqrCgB+sFJOj6gASVJDn10rMJ9VhUKhXlumQyRXwNZtKqU6035cz7qkmL12mug5PldrZ7fL+G3Y
	FHCW/vQ5Pt1N/2H5rTjhOLdEZQBqiYvvbays7VYu/JyAbPjDvmHwiTPev1YktAx5tHENWAX05bj
	uf18gkHHbicCLXdODe+Iau+jKgifhSoeCOw/ToJ2UHqeF2wF+3bMewg/2iMCp/SDb2bnCTrmz7K
	9LMUS9X72/+TKCDfbA5mc+0RF+URvJa9DCiHD3Eg2qnDywW2pSFoRjOl9bMiJhQ85SQSR3kUTx9
	TPmV3PNMvEaTZuM2AvOE15XAx9hPs16OvfLWNpk+3E2tlCxC7JXftkRSWOnH2Ee1hgxVX7tVCGK
	JowcgMulz2AWKSNviBLFNAEVjAT896sGvdetnc2GSBDQPz10V/2yNc7ShnvbqwkKUs/pmmQ9BLh
	UP4yhpFwE5+Uyj0lSH5PotCrCU+e+VtwJzTGhTrEnflrpxwvquSqDa6B+Sg==
X-Received: by 2002:a05:6808:2384:b0:4f4:d7:b15b with SMTP id 5614622812f47-5826f09f614mr4757520b6e.4.1797613114385;
        Fri, 18 Dec 2026 08:58:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 6/7] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Fri, 18 Dec 2026 16:58:20 +0000
Message-ID: <20261218165821.1683067-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

Commit c82621eb2c9a00b514a459951609e04843d467bb upstream.

IORING_OP_WAITID on a pidfd opened with PIDFD_NONBLOCK completes at
once with res 0 and an all-zero siginfo when the child has not changed
state, although WNOHANG was not requested. waitid(2) with the same
arguments fails with -EAGAIN. An application that submits the same
request it would pass to waitid(2) and treats res 0 as "the child
changed state" sees si_signo 0 and si_pid 0 instead.

kernel_waitid_prepare() turns an O_NONBLOCK pidfd into WNOHANG in
wo->wo_flags. kernel_waitid() then maps the resulting 0 return to
-EAGAIN when the caller did not ask for WNOHANG itself, as added in
commit ba7d25f3dff6 ("exit: support non-blocking pidfds").
io_waitid() uses kernel_waitid_prepare() and __do_wait() directly and
does not do that mapping.

Do the same check in io_waitid() before completing the request. Only
the inline path needs it: with WNOHANG set, __do_wait() never returns
-ERESTARTSYS, so such a request is never armed on the wait queue.

Reproduced on x86_64 under QEMU: with a PIDFD_NONBLOCK pidfd of a
running child and options = WEXITED, waitid(2) fails with -EAGAIN and
IORING_OP_WAITID completed with res 0 before the change; it completes
with res -EAGAIN after it.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Assisted-by: LLM
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Link: https://patch.msgid.link/20261018025824.799245-1-nickolai@csail.mit.edu
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 172cf770b29b..986fb46639e8 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -368,6 +369,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
-- 
2.55.0

