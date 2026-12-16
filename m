Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401553;
	b=BDYGB/a6ouWNyXa3N/P5gdUEkYOjkNn2rrFzjyexC4MZ7i7SXzmf0qKhfLvdiGKyLa0t
	 Zvd6nLXd9Yuu6euoSh1m0qbeeJ4c9z00IXOB1hwyNIf8XvAPl4g3B9m43zF5ZLb+3VIKd
	 VmjKV+DwF5GKGVkJ6jNj/2q2F0a4VHu/MUNA6bn2tR3QeCHKWIqnsvPC5tFUxGz3viKS6
	 7F1e6PDtJBSMM0ZcMy3S7g50+feM0+Z/su5iNWSFitvhC2u0C9d7St5dwFkmpuu11CkXN
	 xg9khkDHz0fTv1fVqsidmtKc7IfCKp/BWnB/Koqpz3oC7MGyv40lPEtvC/reVHd9Hzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
	b=xD7RvRgQ0jHUTO3olHbAkjremsxSjhk4GETg2zYmIbHoQmXnXNS+IWtE83lm+eMBmbfa
	 XxAuasLQpajFwil7lXCnRD1JJNr3VPJcN/Xf07/B57d2q2fq2AisyeCP6RC7qNVmKSHfh
	 rnDU3BhzG3+MZxeexRn1KvvUixsFcvfMiQ6YJqrcCSRAirKJzc0MhHcAJ1xID4h/dBCKV
	 7F05s3KYwv2TV+KP8gsyhZYoGkDuZ6BkRcXGarNUWa86abRjmm/cDm3I95ydi22cxZ+jl
	 t4XKmlgTTwCuutjcGtglSZhzrzilzW/8be0eCYHt4Bij+f82v/PbY2XEC6GefRVOu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAobC5lY;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2B7606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2B7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAobC5lY
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so173558485a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401552; x=1798006352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=dAobC5lYAUXIyea/v+tqqY+04UEHYWdsjU+F1V32CRIk7UnB3lV+POiae/HX8RZc/P
         hkwIV5D2DR4mx2J65BG6zxDCQ+Dbl6+f72Bt/R4+6nOGMl0dBIJFM7LKm3okkqJApB2b
         NiccPTOIGk9x+ada7Amr7mmOlsLJaxJx4/8GOwoT82YhqESDzFuo41y/4oRSSAYijSud
         jf1mh0uC8ywBgL2aqvFT6j4j2DA0ExNyjS/zMA2ngRgTziE0Ev/zIuGf/2uZuSbk3v67
         2gdByHzKszW6SDQ4ye91A/lziHON0RLswDg+sMPFR5pyTo1Ru6bosIFZch3GDiLsFHJx
         5h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401552; x=1798006352;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=gaPz2gn38p8pZcr18URW5DxyyPHSwGInJ5gHIkNL7s9boYJ7BUv3HR9NrX13e7tvdg
         YmUbofGXgiQnPDCNnQtkyuYzfoKGXQUTn3NmfQnF2mWenW8au21/1XwHb9NCAqOFhKZl
         vQjC6N85ymvxJByapkO1annAagA3OAiMkBpJl0lGcODCjyi2fujyGGXSPJBexN3+DYWw
         nwBgsMHHcXX9szvcordTmCzkYbALOJjjyOvcpO20+4iaTbWfbb+GAmK67XoeFgfDzW6R
         rsRybFkMcdSQd8OFYOJERSgrg0sS9TpvITDYsqz8a7t/8RIgXemT/vUFEmf4Y7sXQVm1
         twlw==
X-Forwarded-Encrypted: i=1; AL+hErGElLXaxBb7JT3nLQa+mPO4ylYv7PwGEIi9YoeXop2YtfsXDR1VWcvhjpaprCQEULtEABWl3D4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHROnCXoi+2V8RIHZQU+8H+WqfIvSh9ZT9Bbmqs4bktuo4MSh3l
	euqciVhRW99oHWL56G/qv3ia17DnqY5TN8ujcv+d81ep0JfScoNcf+qZ
X-Gm-Gg: AZFdTZfHkv3q35tL5ZCvZhm048rsfr4aW5Q29KirffKYZ/oxjcXLV8QR81Ue3e7OwBL
	tvS/9wAiLEKhNCbxR2jzXuocS4vHzYoJpKaLWVNYc/VsX7ynAwX9h9/4nFsJEuyzU24N88sBU2m
	VPJmuiY91edlWPXk6EsMnX0bCDUmTOwP7Z3JwoLNM6SQg2icPRuywnn48SMUQ9kplpOv1nauxQ/
	2CKlF9p1BIXPlgExAmxkYEpfYYB+LFAKDN+BUa0n2McABClbinnpjUT1Cg1xsUrgkXtDWTaJIV3
	zTB6r9smN8FNEbymewLvUNHzk7bhs6BGUS+vzP6e4dTX8/4bgq9I9ydPGj4+J4aV7+hOOdw/mVN
	bLpgjKgJr0UIoW5thLC3YGV1N9gm7nsf92Z8B1KxJtIKjZ501Wf7QoqPQknQFb5HvnI2rZL0Wcw
	viehian0e01lIpxiPacaHtCYc/T5Ydb/ukz9//503accPNnUYrFx7Wi0Pp5oxAyGob1KIkdESJf
	GamwDIK9KluUFo9tw8pCEkdL+SlwdUVtVcsyMIDSGp0Yj8knvuCSER1oWVJkYQhhXFtCzfHJI5n
	gBQbAuMtp4tQ5vOxY7/9rUFi+RhRN81swyJXbiAditPm8djUCpK3tltl
X-Received: by 2002:a05:620a:691a:b0:94d:e5b9:697e with SMTP id af79cd13be357-94de5b96b95mr24214985a.71.1797401551776;
        Tue, 15 Dec 2026 22:12:31 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94d3aa7f91dsm114980285a.2.2026.12.15.22.12.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:31 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 2/3] smb: client: do not treat batch oplock or NOCHANGE as read-only
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.27a133b8ebffd91f@gmail.com>
In-Reply-To: <20261216061041.be6eb077c79257af@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On SMB2.1+ mounts with forcemandatorylock, smb21_is_read_op() treats
SMB2_OPLOCK_LEVEL_BATCH (0x09) and SMB2_OPLOCK_LEVEL_NOCHANGE (0x99) as
read-only leases, because both have bit 0 set and bit 2 clear.
cifs_new_fileinfo() and cifs_reopen_file() then drop a granted Batch
oplock, or a lease kept across a NOCHANGE reopen, to no oplock, and all
later I/O on the file goes uncached. Return false for NOCHANGE and for
exclusive or batch oplocks, matching smb21_set_oplock_level().

Fixes: 53ef1016fd0e ("CIFS: Store lease state itself rather than a mapped oplock value")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/smb2ops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 4a5a2f2dd..b0c8dc1f2 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4609,6 +4609,11 @@ smb2_is_read_op(__u32 oplock)
 static bool
 smb21_is_read_op(__u32 oplock)
 {
+	oplock &= 0xFF;
+	if (oplock == SMB2_OPLOCK_LEVEL_NOCHANGE ||
+	    (oplock & SMB2_OPLOCK_LEVEL_EXCLUSIVE))
+		return false;
+
 	return (oplock & SMB2_LEASE_READ_CACHING_HE) &&
 	       !(oplock & SMB2_LEASE_WRITE_CACHING_HE);
 }
-- 
2.53.0
