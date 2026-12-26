Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319340;
	b=rk6Fdo3PXyBiRzBF1kno4BbXzVitlBsvmz21H2EYB+g9MPLC46ERlxutMqDzzON0Q3gP
	 +1q0AcYMXS/PSLCAVTPgTbr+kn1ElA+Zk+TH+lcr7m0hsDTux68JqvwhyTNjn9raW2tED
	 NCwtzuOfcVTztq3mSba/4/TEFZu0oegB1bFzxNeoEo8lPD/gSDt4uZSEUlJdYFplwJB2w
	 ZMsCAU2AYqofMPUDFEbAiPLl6qdxLXG3nvARG3hMvEYYPan00CNS7gyE770rZmS2ONJBq
	 c/Klrm5twOleMNMqIP/QBJlGijrKtPQW1xJJbLjsUWp1uePJGwDrEWpGdaLg9p+s9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319340;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6YCrCJ08s/LRLagWFyjsQJ99UerbTIR9HyXz7MHE4og=;
	b=y1IAg5eFJpslSFm8E9Uqsy8KavEEynEIRIB2Vut2hBB3peTBexBhw/dZkLpWT4+YwY3R
	 T4NiUdzWr06dVtg5oMRvDaMrhyv2qn0M8vThlvuZrs9MAWB/CO2tXaaLPoBRGQpJCmweo
	 luPwq/RwLvQkYIxg8N/c4qtWWeE+L3fiP4F58+sYr57j5Ga9K9SsaiovD2ZDLWtLQQJeJ
	 +wd+YhdM/hCDDJlO8xouQHCOH2f7EeCqpyi88ZfltpcsrksB6C5S/+xzcpumwspdKr5LR
	 YsmF22BwVmmCTHr6sSROadYxtahh62KXjFnmRtKWpWlQXRqQpqEAxMfTia1M5NOoK3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ggAmxXtJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TwuXq9zp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D549E606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 21:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D549E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ggAmxXtJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TwuXq9zp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798319338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6YCrCJ08s/LRLagWFyjsQJ99UerbTIR9HyXz7MHE4og=;
	b=ggAmxXtJ25U4K/WlNMuc0SSNyJZQp1EU4yY81wh2PI3MrJTBlJ2xbgEMON93wjouVf1NRR
	E0sw7ZGxUY0XR/P3pBfL8FA+9uRXtpqItmNEaBxxBzIenft9VoyW99n7YveW5xr4lCkay6
	4Qbr96cZX1WyrWQZ0yaHypM4hYmxI50=
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-163-qjn6MFtbMsCQiVztOS-IHQ-1; Sat, 26 Dec 2026 21:08:56 +0000
X-MC-Unique: qjn6MFtbMsCQiVztOS-IHQ-1
X-Mimecast-MFC-AGG-ID: qjn6MFtbMsCQiVztOS-IHQ_1798319336
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8667f7b16d1so3898052a34.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 13:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798319336; x=1798924136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YCrCJ08s/LRLagWFyjsQJ99UerbTIR9HyXz7MHE4og=;
        b=TwuXq9zpP/N6tNh8LWR1FIkB2O+uIHxxpWnpC2JvZSiirtLKi56P2ygr+4TIFxxQP+
         DX49VludJEpt7wL9MUwDMC5x7IW8SM/BgXB7M0acD5j4GT1fKk5g4nlraAYyUOvytRKj
         sVfE27gG/d3uNGDyTNTn38LdT9PSpRrRTfP2lS9yc685k0N4uCf94Qc3xjwm6WNQL02n
         +nrWvnUfvjkzs/00mAypyej3YUXTKfQVMDx80hLHMvgPQaCQpYJHWWta2hkwwaQkZYfn
         Nx09Hsp7YcuPJnIeywPpj91dnhlFfHf8elMo3zO2jOGNz7RymuRDH7V/cb6j1biCCA4Z
         RjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319336; x=1798924136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YCrCJ08s/LRLagWFyjsQJ99UerbTIR9HyXz7MHE4og=;
        b=P8Q+YE4fnH8aou6RiTdlbR7GZ9dZu1EAU5bAwHYV4QFLjt5VRMi26DzMloVv/IT6dm
         i2Y1vxlEcpzjPG2jg0FoZddCprqyTiZRvVcdbHcv7YRGRnTkfp4Duq6crBqQhmyQL44d
         7jW6xObCJduD8ySHT7pYASJ/IH3MHEIeBhY6gWmra+85b4bTmt+N1+6iprV2/KZY2ACf
         4/CClkBUg0Vkyd9Y9ddTYdh/0PhAXTBNSrl248pGKoPO+62w8x07hkdnVq74+MMi9vYI
         ypMESyB2Tr6CG+ARpoJBfoANjnfD1exgrupPsPUSIm72WxHSUXHX5Ja6ls9ynkU8+wLo
         cY1Q==
X-Gm-Message-State: AB4q+uF9hOvCT7DBMQtSuoHqvtAmMT1wkZ6zUKg0xFx2zSzWUnWxmCqL
	y75q+4LJrs/S0DAdUts+gQfxOgVw4knGyia3Q0PyjtMcChLmLNj0uy5Y18xy/Rmm1geVG6ab6au
	oOEr85J7eEU2fXxhSS/dbVayVKYDRZJJaETJZUNp6ysjDFK6d33r1OccXgqarOJ/u8gN4AR/X3X
	lpyjqP7IWFhXLgkiQDxAiKUEVUWNpIKvxeJbMsSSyvww==
X-Gm-Gg: AZFdTZfveb5Nt1UwKflRFgb6I29eAHImqqzjm6jQpdvuseAyG2Vr4gZZldiKwadkelg
	nFBEy3QWC2ej/9agbByyR0eZr7mrdT7qgIU7D+o/AOiE7u2GUD9S+yO7NAtnbZ/xpCSPYFHUESd
	akqpAMQC2USG9C2mPteDJOmxoVNhhnFmw78o7HzwtXrHpnTDjohhuXqVtboawUfLa1QGN79ZfNj
	KRHC8Uc+QRZ3g1o/VbbIEUbnu+OQSJpNv85nBesTfC7Ko7MBC5U1N8l8Vh4TIeU5DBu23vvliIi
	8yrv/d/7JqU62XRPwyiaWZ6jjZVxriPTqyQGe+otPWSwHJsyz0Q3zefyl9p87geF6Qb/vk/z6O1
	i4vb4NXxBDdlUix2SHyyHcEao3B9snXxOMcP5qxDAj7LMP0XYo6LRCfM+KXO0GQr8sfVi0yi3H7
	jThWKIaeBpXJhYs3dZTH1R9TMmxOtn397Kb86stjX2muZy57te
X-Received: by 2002:a05:6820:1891:b0:722:ab9a:6add with SMTP id 006d021491bc7-73ac6961361mr12564991eaf.54.1798319335870;
        Sat, 26 Dec 2026 13:08:55 -0800 (PST)
X-Received: by 2002:a05:6820:1891:b0:722:ab9a:6add with SMTP id 006d021491bc7-73ac6961361mr12564973eaf.54.1798319335205;
        Sat, 26 Dec 2026 13:08:55 -0800 (PST)
Received: from bearskin.echidna-sunfish.ts.net (c-98-227-24-213.hsd1.il.comcast.net. [98.227.24.213])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6b8164fcsm17115082eaf.13.2026.12.26.13.08.53
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:08:54 -0800 (PST)
From: Frank Sorenson <sorenson@redhat.com>
To: 
Cc: stable@vger.kernel.org
Subject: [PATCH v2] smb: client: fix data races in STATS2 per-command timing fields
Date: Sat, 26 Dec 2026 15:08:40 -0600
Message-ID: <20261226210844.427126-1-sorenson@redhat.com>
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

