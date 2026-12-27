Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415146;
	b=RwhGMentRocCcP7SjioXyc/ubVhtjnDyxROZ2pfTpKNPkm2c+X6aorxLW2ywp8Mtx+16
	 9rajJ+YgTAUhH+TjAUOdBC6HCUvJ8m9QosdqN8pfOJuqb0kkq0zgKn3OzTxY/qwJjgNtn
	 ztbcr0vCMSQVKvaxU08XTJtcvoHkFTWh7zfBvK9agJDta/eIVLxlzKvc9wbbGXLWYzcOU
	 fEMPn4n0qYXB8NV8JBcQSE7RXcSwirnyCQzma7ZykQ9hnplzfv3aOVIMXtH+YygPzxF/Q
	 U+q1onW/WJ6ZtlDc1Tfzpb0U7ljD/6R9ZBd6iTD0SP7P/dyku8HpO1MmTk80/9zBgLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415146;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
	b=jTZABgQokQsuoog1GPSrok6kseWmi2c3eckWG4KiFn48C8V2SUrEG6FNYuIVhraRd4ib
	 cCfJ6aYeg1dIzUWb5cjLDmk5MENFZzTcrAsFxP7GKCn+aFFNc5HAiCYO9j34xc24uMHhn
	 IqEzaPqWWFzJU1Siyt/XHvENdTJ/g0CDkJQBUCEGhAU76I85/h5o5jwpEo5lfG5zitGHD
	 TMFRuWGKi+ygB4XdKdJTuW4e1krhhyd5ma5DeMOD8PnW+F//ELx5MgSwHI++mhubOg44w
	 Fw6ylntUjhRiZiMBh+WV0CzcPWzfFSdGMI2OpH81znAR42pPWg7fli24LhnYyCOQ7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V6tyqq7o;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HhI9eRNB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E54606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V6tyqq7o;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HhI9eRNB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798415144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
	b=V6tyqq7oGts+IO0reVDIXpJ093ln1+tQMaEclRvx294uTB0wSj0gAIQAhKQBUa+MkO5sYg
	P0KmI15L3cV8MGo4B74bRD/uz/JEewrRrgy9PLdJp/F0mTLBNQawyfqYQViRtTQ4CQUxEF
	2o6nLzeQNPEVPkrrFlBXb7lvXyYntIk=
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-504-KNna2WPyOmq3PpY7aEZ0pg-1; Sun, 27 Dec 2026 23:45:42 +0000
X-MC-Unique: KNna2WPyOmq3PpY7aEZ0pg-1
X-Mimecast-MFC-AGG-ID: KNna2WPyOmq3PpY7aEZ0pg_1798415141
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58b2e1bb8a3so3517362b6e.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798415141; x=1799019941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
        b=HhI9eRNBKAy+k29SQ+cH7rse4a/EyUbA05XG0DfQVhfeS4RQKDITyNeOYWfwqerMNX
         U6JkfhDdHYs5BqKznhjVHJ90pG802pSOXKXvWj6WhCwAqkDfszGYbWrmHaZbIzwqYKgB
         peHsdCH6H6XdC1Cc+ivyrs7d368WWNjc4ZYZ3NeG/HDnLgJSV6cB+e2aVCKTEeb+Rm8V
         DXDy053GVl6FelC1Ea0i0egkEd+DmoiCuTpHEUurWCc6QWiCmWsZZ6S72of0BtEBNQod
         3QHH8LdmVgpUT5tXVzSrh/0RRkW/bKonzcC/vJHXR87lgokAkFNLudxejrsiosH0Ra9W
         vEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415141; x=1799019941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
        b=dWELnaV+bVeZF3kr17Soc4+1x3VPpbhfDrywFLhNw3+SrC2hNs+1JF45skrzN0nc1X
         1dB5MjJXDEQwu2B3TwsMhSZG0Z4KSadqVQgexdXl2o+9qfZJVVYnDwjU4MWR49z6Ze3D
         2+sxAEvs7LCjM2Bd4ucenmSHEcuLhnfkgERuGNeeTFA/cCQHPquGwwLYWVBSD3T1mqMB
         TBFNF6GynvIpuXN0LQSFo3fia35479rB4/shhsV3/b4PUxSzXI/qjH7kmSy9tRFXXAcb
         RTDrW4uO4zTR/gSrZjmdMC5HwozWR+zln1NbcuRP/IQnVotsmf8x7rDOLHLNifos0ecA
         BlvQ==
X-Forwarded-Encrypted: i=1; AL+hErEU71DNn5gzS8Fe6bmjbQWXMmapnzYF1V4NnocJMiCAvSnaHEYM0iKbd554IBAoZAuRVkW4rGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwOtSWiZow61wjIzBe1XvbP/HYnSN9CYSZWJW0SDLI3pFrHira
	UEtxsSdFPVsnZjz3jEvrgiJU8LcHKEaDXj6ICSPEeuy6IMHCfjUM2uxh8wpLJR9wh4mxh0A/z9O
	hbcVZd93HXq/Jgp4rTnLSzaPnmgYvqe86sg6is3qOAj2Tl+etjyZFMH9zA+yTNXM+Lw==
X-Gm-Gg: AZFdTZeQXnklMQJaYGLxdaZyXUbRdYWScSDHel+cxRmV+tcjZaJjjWOopGFTxRopyn2
	2byWaXFzFZ3my55uSHNqT/PUOuKpBf+2QjsvHGc23y0k0ePfowJ/efaqy0qM3VtyfY4uIct5NOG
	pxwpPaKbfFdnAheAtV3gKZaJjEc99fey2gut2qptKTJU2LSbI8pQdvzwWMme2UN6aLadyBeHVgn
	VVARap5+EkaUE4ZJarwWf6602MWhvK/WIbdra+dgB7WCIGG0F3d6EheryGuifXHmPvMyNbcq56Y
	B2IpZY4vSoIVjFuYePbA3UoEVhn8KFZ9KgijUJahNjl+6BjvIBVE37mfK1JdDBcNd/ufbf013gC
	BY7JyYXgOhBzCCj9idnLuF6R7TPuXT7z9txuVPVDDQKBhNLJqfGEIPRcOjmjVwNn5P+Wvzs1kcO
	vMtziKDGmW+A8r8HNQ1ixcr16WWaE6svx3k/DiSwNuTefoWyIT
X-Received: by 2002:a05:6808:1246:b0:4f1:5068:b93b with SMTP id 5614622812f47-5892cc7a78dmr12521304b6e.14.1798415141508;
        Sun, 27 Dec 2026 15:45:41 -0800 (PST)
X-Received: by 2002:a05:6808:1246:b0:4f1:5068:b93b with SMTP id 5614622812f47-5892cc7a78dmr12521296b6e.14.1798415141118;
        Sun, 27 Dec 2026 15:45:41 -0800 (PST)
Received: from bearskin.echidna-sunfish.ts.net (c-98-227-24-213.hsd1.il.comcast.net. [98.227.24.213])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad346sm18949702b6e.6.2026.12.27.15.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:45:40 -0800 (PST)
From: Frank Sorenson <sorenson@redhat.com>
To: linux-cifs@vger.kernel.org,
	pc@manguebit.org
Cc: linkinjeon@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] smb: client: fix data races in STATS2 per-command timing fields
Date: Sun, 27 Dec 2026 17:45:28 -0600
Message-ID: <20261227234531.1875259-1-sorenson@redhat.com>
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


KCSAN reports concurrent read/write races on server->time_per_cmd[],
server->slowest_cmd[], and server->fastest_cmd[] inside __release_mid().

These debug counters are updated by every thread completing an smb2
request without holding any lock, which can lead to inaccurate
accumulated totals and min/max values.

Reduce the data races by protecting the statistics updates:
 - Convert time_per_cmd[] to atomic64_t and use atomic64_add(); skip
   the update when roundtrip_time is zero (sub-jiffy completions are
   common on fast networks and add nothing to the total).
 - Initialize fastest_cmd[] to U32_MAX at server allocation and after
   a stats reset; use try_cmpxchg_relaxed() retry loops to safely
   update both slowest_cmd[] and fastest_cmd[] unconditionally,
   eliminating the first-completion branch that could be preempted and
   clobber arbitrarily many later updates.
 - Display fastest_cmd[] as 0 when it still holds the U32_MAX sentinel.

Update cifs_stats_proc_show() and cifs_stats_proc_write() to use the
corresponding atomic and READ_ONCE/WRITE_ONCE accessors.

Fixes: 433b8dd7672b ("SMB3: Track total time spent on roundtrips for each SMB3 command")
Cc: stable@vger.kernel.org
Signed-off-by: Frank Sorenson <sorenson@redhat.com>
Link: https://lore.kernel.org/linux-cifs/20261226202046.268131-1-sorenson@redhat.com
Link: https://lore.kernel.org/linux-cifs/sashiko-outbox-289233@kernel.org/raw
---
v2 changes: fixes based on Sashiko findings

 fs/smb/client/cifs_debug.c | 17 ++++++++++-------
 fs/smb/client/cifsglob.h   |  2 +-
 fs/smb/client/connect.c    |  4 ++++
 fs/smb/client/transport.c  | 26 ++++++++++++++++----------
 4 files changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/smb/client/cifs_debug.c b/fs/smb/client/cifs_debug.c
index 577f0ddede90..b87d562f40b1 100644
--- a/fs/smb/client/cifs_debug.c
+++ b/fs/smb/client/cifs_debug.c
@@ -751,9 +751,9 @@ static ssize_t cifs_stats_proc_write(struct file *file,
 			for (i = 0; i < NUMBER_OF_SMB2_COMMANDS; i++) {
 				atomic_set(&server->num_cmds[i], 0);
 				atomic_set(&server->smb2slowcmd[i], 0);
-				server->time_per_cmd[i] = 0;
-				server->slowest_cmd[i] = 0;
-				server->fastest_cmd[i] = 0;
+				atomic64_set(&server->time_per_cmd[i], 0);
+				WRITE_ONCE(server->slowest_cmd[i], 0);
+				WRITE_ONCE(server->fastest_cmd[i], U32_MAX);
 			}
 #endif /* CONFIG_CIFS_STATS2 */
 			list_for_each_entry(ses, &server->smb_ses_list, smb_ses_list) {
@@ -822,12 +822,15 @@ static int cifs_stats_proc_show(struct seq_file *m, void *v)
 		seq_printf(m, "units are jiffies (%d per second)\n", HZ);
 		seq_puts(m, "  SMB3 CMD\tNumber\tTotal Time\tFastest\tSlowest\n");
 		seq_puts(m, "  --------\t------\t----------\t-------\t-------\n");
-		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++)
+		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++) {
+			u32 fastest = READ_ONCE(server->fastest_cmd[j]);
+
 			seq_printf(m, "  %d\t\t%d\t%llu\t\t%u\t%u\n", j,
 				atomic_read(&server->num_cmds[j]),
-				server->time_per_cmd[j],
-				server->fastest_cmd[j],
-				server->slowest_cmd[j]);
+				(unsigned long long)atomic64_read(&server->time_per_cmd[j]),
+				fastest == U32_MAX ? 0 : fastest,
+				READ_ONCE(server->slowest_cmd[j]));
+		}
 		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++)
 			if (atomic_read(&server->smb2slowcmd[j])) {
 				spin_lock(&server->srv_lock);
diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..655f56a0dc64 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -772,7 +772,7 @@ struct TCP_Server_Info {
 #ifdef CONFIG_CIFS_STATS2
 	atomic_t num_cmds[NUMBER_OF_SMB2_COMMANDS]; /* total requests by cmd */
 	atomic_t smb2slowcmd[NUMBER_OF_SMB2_COMMANDS]; /* count resps > 1 sec */
-	__u64 time_per_cmd[NUMBER_OF_SMB2_COMMANDS]; /* total time per cmd */
+	atomic64_t time_per_cmd[NUMBER_OF_SMB2_COMMANDS]; /* total time per cmd */
 	__u32 slowest_cmd[NUMBER_OF_SMB2_COMMANDS];
 	__u32 fastest_cmd[NUMBER_OF_SMB2_COMMANDS];
 #endif /* STATS2 */
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index b56b9022d120..dd501acc96c0 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1797,6 +1797,10 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		goto out_err;
 	}
 	refcount_set(&tcp_ses->obj_refs, 1);
+#ifdef CONFIG_CIFS_STATS2
+	/* fastest_cmd[] uses U32_MAX as sentinel for "no data yet" */
+	memset(tcp_ses->fastest_cmd, 0xff, sizeof(tcp_ses->fastest_cmd));
+#endif
 
 	tcp_ses->hostname = kstrdup(ctx->server_hostname, GFP_KERNEL);
 	if (!tcp_ses->hostname) {
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42ee5..638b9f210ef4 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -65,17 +65,23 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 	roundtrip_time = now - midEntry->when_alloc;
 
 	if (smb_cmd < NUMBER_OF_SMB2_COMMANDS) {
-		if (atomic_read(&server->num_cmds[smb_cmd]) == 0) {
-			server->slowest_cmd[smb_cmd] = roundtrip_time;
-			server->fastest_cmd[smb_cmd] = roundtrip_time;
-		} else {
-			if (server->slowest_cmd[smb_cmd] < roundtrip_time)
-				server->slowest_cmd[smb_cmd] = roundtrip_time;
-			else if (server->fastest_cmd[smb_cmd] > roundtrip_time)
-				server->fastest_cmd[smb_cmd] = roundtrip_time;
-		}
+		u32 old;
+
+		old = READ_ONCE(server->slowest_cmd[smb_cmd]);
+		while (old < roundtrip_time &&
+		       !try_cmpxchg_relaxed(&server->slowest_cmd[smb_cmd],
+		       &old, roundtrip_time))
+			;
+
+		old = READ_ONCE(server->fastest_cmd[smb_cmd]);
+		while (old > roundtrip_time &&
+		       !try_cmpxchg_relaxed(&server->fastest_cmd[smb_cmd],
+		       &old, roundtrip_time))
+			;
+
 		cifs_stats_inc(&server->num_cmds[smb_cmd]);
-		server->time_per_cmd[smb_cmd] += roundtrip_time;
+		if (roundtrip_time)
+			atomic64_add(roundtrip_time, &server->time_per_cmd[smb_cmd]);
 	}
 	/*
 	 * commands taking longer than one second (default) can be indications
-- 
2.56.1

