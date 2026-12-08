Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725212;
	b=Q/lAW2U7aDTbvZYkM2b6row04yb1tOR/jz5m6K0wnLg0et+hiBkuq70XK/GcsM5gKOQD
	 pizy7RXECIRH+q0QuMuYfL6zA3CMfNKBvfeEgukJ+l/rIfCGK1VJPiK6shqYzArmYdmAe
	 ki5G+idNvqvh89lPGIUhQ2rXUHDLIEsjEk7geEzm0H1c+iujLxzG6cWLIy3O+TjpyAckf
	 8n9oZQZcIe+yYHbtHRb9sPjUkJkzUma6AdB7CQBT5QsEUYOektP9WRGHPEyCNhIMj6jAp
	 jVSNafq4SCqeO6WYNvTsKB0FlfqFYHVZkY2S26njrvrnFnJoMpOOL56k5G4VEVhtPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GOs85jKWCDRMAi4m8oT+9FCxiR2+xuFPJrxSZpa/AqY=;
	b=gvll1TnEig9mNTK/cv7mH1A4seWHRTQhCqZ4He9RmAFEaDO7BLD6+qG4O8ExyQ11Z4l6
	 Gfhfw4yTgh94RXwXqhi1tREQIfJKe5tUcjl1RVhMSHXFL0MSIs5JDon31GZYkj2x/Ry4a
	 5WLjOSvR5oO4JxP4NCaNng4jLb253RWt4/IegE6XVTNDA7ZwBf01ZvyBZm7UePGpVkaiz
	 WW+bB+EHN/DXo/FXa96yuGCyL9A9XlrvdvQnmvN5TN30srN8OaqKIq9NWooLMn/Us+Uq0
	 FDuxHs5LdfoEAnTV3TDfIJNoI22OtzmbG0dY4brODJ6QEXzlhviTXNv8jIMye6pmcZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q66RJPDP;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10373606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10373606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q66RJPDP
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so836201a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725211; x=1797330011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOs85jKWCDRMAi4m8oT+9FCxiR2+xuFPJrxSZpa/AqY=;
        b=Q66RJPDPY4K45auclH6w354XE8q+XVXbnlr9NPhitu0UBYXOn4Y7yAX6rMh5ijTFHC
         rEIo+3C1+aUdYRd866bk0gbaR3HsPKH1PqLf/foM3XNeEUi8tbjyge3LGlvl844qMQJl
         hnaAiCrctwq3ioHSKKxt9rUOX6B/cMclVWoA6kxbSNJFNNldPW578sj2xL9n+SGjkKxI
         cGT6sEs4LL9SiLZiAWhCzddB1zAoEaCqc7XEUG2CRC4vVStDeVFZUxM10sRZJHZKBauY
         FEMTjPkDem+0ertpNj2VgNiHGCIpEx9cqAFe/qg4LqPA9MOydoa2PKH3hG/MXnRRFjyU
         QieA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725211; x=1797330011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOs85jKWCDRMAi4m8oT+9FCxiR2+xuFPJrxSZpa/AqY=;
        b=17Na86LO/3giwWjKfCal2X8pUVBFeMtAtMTTsvgRSJQBwhNkH7LR/fEZ3xNSWPFxTw
         qFxuPuoYaAPU/UORcqGBDEEOSwO3yN/o7thfMdExv4QoN12+YQehGxKoN2F5lCqtUZPn
         I+CUCuwmdkdz/al9GSr9PdLscM+8uC49PZYBCOQt+EhIn9Kqfxavr8OgwwGC+vhubRyz
         OqEd+S41h2YK/CiLLfg0TmBjaDiPuLmmMdJJCOmTu7mriCMli8/Vah+bIBKkH4IXUtki
         wX0V+PNjUPvTCX3LFSWUI8XYYdRMXfzBsuCraveKJAHq3HTQxLLRkek5SG9u2CrKlkh1
         CwIQ==
X-Forwarded-Encrypted: i=1; AL+hErFTAIE5hfuxA8BL1wn9DzUujHjPiDOV/6J7pzrfb5OoSKkamStSYFfIz4Oj1akHAcq8RBN3FZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zd+1kErdpc8oAagZ53k0HekYjZnkFDZM7pdoAk3wCww2Sc7t/
	cFUo2tpMYEsBaJtWmL/ALp8Z0ab2GQkQW6O8+QwRrqUNmOGIqKYpvGjl
X-Gm-Gg: AZFdTZfZ0HfxZHNGS28GbPZWNcMVBPDYe2owgRtG4kbfN5rw413NUGNHsyQZyyA5Kie
	qXA0FCryJ5QjF0hhKUjn5zPXxAxmIezw5c35C1MucMrHQr8DbC/IAwQoZ1v+yran1d6+CvoHUWR
	yCBZZqDwVxXhj64Gq7b4MWjSQnJun7C9G5DWcstAwwEGOSazvIH13LeAiyAhxOLcJv+SHSSfE3p
	jU/bR0omJsJlh+5MgAMin+vMzCIpnASH3TCMABx1MlMUxUgsIpAIaK2USgHFiX4CNmhbRwZCb/D
	3PLfb5wJqUXkoWi853K7pwzm6gfPmmuK2GnDsip+k1haKWZ6hbnsUF6wRb9H3CWzVJ+iHfL1H2c
	COMvANEENayCckS/um/kZiFIVeMBwkhBaE/N6RIXIpHrgp0HxNL6Jr3C2iwpppyLmJCryx+CXUR
	Ux6lSeJNBlzSo0jCMnR65TsQnWxkLP8SiqTjgXeBlMLEvz9EDX28hihhxuMTNx23fKrw4qudfQc
	yIOAy/EGqvzKww9Z9B+SZTtQsV06uUi3oknCo/AHUfE2rZP90+L0jgrQuZMLSpzVrtPZONn1CMR
	cQGVj0t8bEBJHuDIXbXKC0XH3JzUhwEz6mm4GNEwWhwsGmhQ2zPL2xDQhXWqu6bukudNqpyY6Er
	3
X-Received: by 2002:a05:6a21:3a43:b0:409:7f7a:2933 with SMTP id adf61e73a8af0-415614316famr14313374637.19.1796725211147;
        Tue, 08 Dec 2026 02:20:11 -0800 (PST)
Received: from online.mioffice.cn ([2408:8607:1b00:8:573d:fb9f:7505:615b])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16711e4desm854714a12.14.2026.12.08.02.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:20:10 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com,
	stable@vger.kernel.org
Subject: [PATCH] workqueue: Fix stall on pending pwq with no inactive work items
Date: Tue,  8 Dec 2026 18:19:59 +0800
Message-ID: <20261208101959.2437317-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.54.0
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

pwq_tryinc_nr_active() doesn't try to obtain nr_active for a pwq on
nna->pending_pwqs. It leaves the activation to pwq_dec_nr_active().

A pwq can be on the list with no inactive work items. Thawing activates
the inactive work items but leaves the pwq there. Cancelling the last
inactive work item leaves it there too. pwq_dec_nr_active() drops such a
pwq when a work item finishes. It doesn't while the workqueue is frozen,
as nna->max is 0.

If the pwq is still on the list after the thaw, the next work item
queued on it becomes inactive. It stalls until a work item queued on
another pwq finishes. That may never happen.

Skip the pending test if the pwq has no inactive work items, and try to
obtain nr_active.

Hit on a physical arm64 machine while cycling suspend/resume. Reproduced
and verified under QEMU with a freezable unbound workqueue and
pm_test=freezer: a work item activated by a thaw and finishing after the
next freeze, and one queued and cancelled while frozen.

Fixes: 5797b1c18919 ("workqueue: Implement system-wide nr_active enforcement for unbound workqueues")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
There are two ways for a pwq to stay on pending_pwqs with no inactive
work items and nothing active. W is the work item. An unbound workqueue
has a pwq per CPU, so W has to be queued from the same CPU each time. An
ordered workqueue has one pwq, so any CPU will do.

A. Activated by a thaw, finishes after the next freeze.

   1. W is queued while frozen. nna->nr 0 >= nna->max 0, so W goes on
      inactive_works and the pwq on pending_pwqs.
   2. Thaw. wq_adjust_max_active() activates W with @fill. The pwq stays
      on pending_pwqs.
   3. The workqueue is frozen again while W is running. W finishes.
      pwq_dec_nr_active() returns early as 0 >= 0. The pwq stays on
      pending_pwqs.
   4. Thaw. The pwq has no inactive work items, so nothing is done.
   5. W is queued. The pwq is on pending_pwqs, so W goes on
      inactive_works. nna->nr is 0. Nothing is going to activate W.

B. Queued and cancelled while frozen.

   1. Same as A.1.
   2. W is cancelled. try_to_grab_pending() takes it off inactive_works.
      The pwq stays on pending_pwqs.
   3. Thaw. Same as A.4.
   4. Same as A.5.

Both reproduce on x86_64 under QEMU with pm_test=freezer and a test
module. It queues W with a 0.5 s delay right before the freeze. W runs
for 3 s. For A, the second freeze starts right after the first thaw. For
B, W is cancelled 1 s into the freeze from a workqueue which is not
frozen. W is queued again after the last thaw.

  v7.3 + wq/for-7.4-fixes (fa3089a04a4d)   A: stalled 4/4   B: stalled 4/4
  with this patch                          A: ran 4/4       B: ran 4/4

B on an ordered workqueue, with the last queueing from another CPU:
stalled 2/2, ran 2/2 with this patch.

__queue_work() calls pwq_tryinc_nr_active() only when inactive_works is
empty. A pending pwq never has inactive work items there. The pending
test still applies to the second call in unplug_oldest_pwq(), where the
pwq has them. The pwq is left on the list as before.
node_activate_pending_pwq() drops it when the work item finishes.

With this patch, a work item queued on such a pwq still waits for the
thaw if queued while frozen. It still waits in line if nr_active can't
be obtained. lib/test_workqueue.c runs through without warnings.

A was first hit on a physical arm64 machine running a 6.18 based kernel,
while cycling suspend/resume. Two suspends were 1 s apart and the work
item runs for 1.4 s. It is the only work item of a driver's
WQ_FREEZABLE | WQ_UNBOUND workqueue and it never ran again. The
workqueue was thawed. nna->max was 1024 and nna->nr was 0. The pwq was on
nna->pending_pwqs with the work item on its inactive_works. This patch
has not been run on that machine.

 kernel/workqueue.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index f5f5d2a942d..4d8d629a6ef 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -1873,11 +1873,16 @@ static bool pwq_tryinc_nr_active(struct pool_workqueue *pwq, bool fill)
 	 * already waiting on $nna, pwq_dec_nr_active() will maintain the
 	 * concurrency level. Don't jump the line.
 	 *
+	 * @pwq can be pending with no inactive work items, e.g. after @fill or
+	 * cancel. pwq_dec_nr_active() doesn't drop it while frozen, so it can
+	 * stay pending with nothing active. Skip the pending test then.
+	 *
 	 * We need to ignore the pending test after max_active has increased as
 	 * pwq_dec_nr_active() can only maintain the concurrency level but not
 	 * increase it. This is indicated by @fill.
 	 */
-	if (!list_empty(&pwq->pending_node) && likely(!fill))
+	if (!list_empty(&pwq->pending_node) &&
+	    !list_empty(&pwq->inactive_works) && likely(!fill))
 		goto out;
 
 	obtained = tryinc_node_nr_active(nna);

base-commit: fa3089a04a4d529b61d7749bd691d99f310e87f4
-- 
2.54.0

