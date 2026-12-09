Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795338;
	b=haYCAF7ckHRP6hvJqo8dnb0R6UYyj7vGlTN8cDbqye4f5To7tcacxPpR210htLgW6Wn2
	 o/XI6hmflI9iju9en/HkKAKvHsRQ1rNFsipC3rfPcvduI2vdrZJyE4RLBWc/UXUISPXVA
	 +V7BiMK38oCx9XnBwRcd0k8FZIZ9OgPBGxUtyq4kYOHecz2cKX8u5Lg0gM8ZMIbKC0+0O
	 7xeB2K45wJUDqMT9J230yuj3l+L9hWK18N9VS7nRz4h/zW8wDydHX6QWIPJYvxuYINDUY
	 4WuOsOFzQhY4RAXzGBBeLSs2uO1pRYyd32uWUviBmTlvgWYyL4BYuO5m7XZT+7NhwUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oSIzyau9VywkbNG81DIxWqO/KX58+DRCcEg74idkVI8=;
	b=41WF0WPwLbJOhdF05R84vo2NVOedlGxOSrQne2W4J1kc2ceLtwX93nIcipWLQRFcVwxY
	 3oWasexJ5FE7GuAeurqCpwm4NJFDs84ZCb5BbCKqJ2BXKRQ4Q9AJVunAzKbV5iMvXmUk4
	 ySbRfHKKjfSxW7T5JNhpTwHVRQCHrd3H2UKE3JuEPR3hNnPqyMDz0dNfAKpMRGVfinnw3
	 DpXtXqYoIl5eXc91Zh6pVVS4TwHy2S5YL5IetkT5Sx7mdguo/42+cvjx6AY4CuEcAGmXp
	 kD/EPLOJNfKdZ8JE/Pjrz8GMV9yQDf32Gclanap6E58m3Gy9L7GiEnlMvk86FEyCZ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Has88EMR;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46598606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 05:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46598606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Has88EMR
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364042eecfso6857621cf.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 21:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795336; x=1797400136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oSIzyau9VywkbNG81DIxWqO/KX58+DRCcEg74idkVI8=;
        b=Has88EMRdLxTYFd5mmXoG9G2woXBaBM2YP49ScfkrtsI/T+cldaM+q0wO0TAmGb26C
         gJFpXscecf9pAvfWGVa1wUqW4XZqqpKj08OZ0+FkgFtw31x148nzpYCj0riNRI6c7q4K
         A92O7VnflnJZ+m6U2dHdtlxiA4dXcaBR3QwqiXjy8jZXP4wtAqsI0gYtVEM4tOAfzuYi
         7QUxVgX8PmsSOPKvMLi8b+TputnxTh7jneP2pOi2vN5AeteR4gr900zudpAUf8DP9KO9
         46yIWTELd7eYAp7WTgm5SxMChs1F1KB8/Nw1XXj58DiCq007sFfMuI24PcVyQ2n/rNUB
         L/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795336; x=1797400136;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oSIzyau9VywkbNG81DIxWqO/KX58+DRCcEg74idkVI8=;
        b=Q0tYs/TuxZKOnvG/1/DrowUSgijTM+DGMly4i/S+BmTE0n7YNDO1uGs/rR4A1mulxH
         dsElLIBQlmQzkUcMbumCGDVHibqd6aFhXz/gTcHgPWzu/g/sLeQs6Rdjs8KlB2oD44Zg
         YukXGC/IUhijaCefdItu/deCQvrWocKsferF8WP+fEQVTR+G2zbcoLWj+0K6WSvkZHRJ
         Ab6yoFskGR2ECe4RiltxlDtl6fnI8iEFYrmHTQEkW4HHwf3kYvGcd3Ndu+U1/r2YuELn
         GS95ANmGJVkdQm/UrPLrZ2Ky4AyUkkfcCB5wdNhZwPjoRBEAbBM2zEduiPWDwtacnQ2c
         xzMw==
X-Forwarded-Encrypted: i=1; AL+hErHsyjJch8FNIXdx4RWBAR5/BX/1Kk/TxMCW3dh2kyJH/THNxqO9A1r3x44/A5oE2CsRwnyl75M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LE1Tq4wW1tbMjZ9fAV67m5ULOHvuMa4wvDy3E0DH1v4E2IYzW
	ewHmlltJIUDY9Hra5J7dgT7QxeX1o465DF1HbeZcD7BFypUBcC9jDlfA
X-Gm-Gg: AZFdTZceZa4tNJO8ENtaTWR3KanJa8jdDcTMhfy131Vw/hpOxOSXgXYfb+fWoCmywi7
	OdkSSo5gnxJGOngsiD2dul8CtthZNeLz81X4t0XbGDnEHt/jQmjhs0/Yb9LHAP3ONrn586B7FqL
	sE6JMb4ejvwvTeEb8k8t3xXbP1sbZ8MCBuGmkID9KAaeqVo2NyybwddwI+GcWPAkxgERkMcbk83
	5oy/jWZJTkT5CBH0Wji430b+NarVj9x5F+b33OjlVJoaR1iQIQXu/AnKs21/pgmU36VTkFr/YRJ
	oaL/LhHdN8/C1bJ2qtHpiStUlCMoK6omaBtIpPGqZqd/riZibYjlT2fV7XY2mdpUISOKuIOz3uW
	iVRKldKGT2y+PxjiVN7MDfFMcMiDh03/lIrMKbQWAOkLbG8LwGyW56TkueQBGz0EX2kcHreiEZM
	08KRoLRug5rZb1qzsXeyONRbFpqlDvBHOoRHRac9cZ7B/PSDitDyLcPzjx8NVcVoEJ1m/xYMMA+
	wxFwWKU4VYWvqn2vSeQhDDtS1CYTOuTBI7XnAG4PUUUtpYt8UBGhjCvkCBDFMVNTCig3CpfiXlI
	DWwXIWI/VnplM5tgc1bv
X-Received: by 2002:a05:622a:508:b0:535:f9dd:cb97 with SMTP id d75a77b69052e-55e7da6b654mr21276821cf.48.1796795336361;
        Tue, 08 Dec 2026 21:48:56 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-923c3125d23sm10850566d6.9.2026.12.08.21.48.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:48:56 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Steve French" <stfrench@microsoft.com>,
 "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <samba-technical@lists.samba.org>, <stable@vger.kernel.org>
Subject: [PATCH] smb: client: apply traditional oplock breaks on SMB3 connections
Date: Wed, 09 Dec 2026 00:44:15 -0500
Message-ID: <20261209054415.83c7b6001126a819@gmail.com>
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

On SMB 3.x mounts, the client ignores traditional (non-lease) oplock
breaks.  smb2_is_valid_oplock_break() passes epoch 0 for them, and
smb3_downgrade_oplock() only applies a break with a newer epoch, so the
cached oplock level is never lowered.  With a server that grants
oplocks (ksmbd by default, or Samba with "smb2 leases = no"), reads
return stale data after another client writes, and a later local write
can overwrite that client's data on the server.

Apply a break with epoch 0 unconditionally, as smb2_downgrade_oplock()
does.  This covers traditional oplock breaks and lease breaks without
an epoch (v1 leases).  Breaks with a nonzero epoch keep the ordering
check, and an epoch-0 break leaves cinode->epoch unchanged, so later
v2 lease breaks are still ordered.

Fixes: 9bd454083668 ("CIFS: Properly process SMB3 lease breaks")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc6 with a two-client test against ksmbd: the stale
reads and the lost write reproduce without the patch and not with it.
A reproducer is available on request.

 fs/smb/client/smb2ops.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a3..95b865f4a 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4476,9 +4476,11 @@ smb3_downgrade_oplock(struct TCP_Server_Info *server,
 	__u16 old_epoch = cinode->epoch;
 	unsigned int new_state;
 
-	if (epoch > old_epoch) {
+	/* Traditional (non-lease) oplock breaks carry no epoch (0). */
+	if (!epoch || epoch > old_epoch) {
 		smb21_set_oplock_level(cinode, oplock, 0, NULL);
-		cinode->epoch = epoch;
+		if (epoch)
+			cinode->epoch = epoch;
 	}
 
 	new_state = cinode->oplock;
-- 
2.53.0
