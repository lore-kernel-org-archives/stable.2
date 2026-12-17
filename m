Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492257;
	b=CbYnWX/XzeMnwujHFG0zaKs3uLyleTi7VEe0sPH650lDCvk+1vp8sw/1UUNHrCt6pX2g
	 DpPscJXMME3Xc9sCWLmRvK06nsma+8pZ8EdTyGZ7H+TninBarwYzA/b8cRwOcMBQDnkTO
	 Wt2hYwofrvQGkIqaCoxzkZXn8EwXAT8NHAnnPajuvQEmYLavNuqX9W1687I2Kkgp2XHa3
	 zLzHSzZFx8xovgR+cCufhTqxAqaiEwyD57zV5tWhup4leoxMX7Uf8QMDzfEU0rcGNYH3W
	 BR/2uYlLclOS+dDvAr++WcD3OvWhfvy4bguVZ1piblxn+yh69Om0/VF6rsTyTZTnaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RJdtGFMQ9NTGTQhT19kXQ47WsCmkih8sIsk1XP8um0E=;
	b=LsBlBlJimJbL9eJAlGLUvTAvHlr4/M+jqN4HqoJsU4GKBDR+JEQxWsucBy5QgC383nME
	 grst42dhwWVDuK4OG5m31w8c3OSEbAPZHGT47rvuxsiw9TI8fB9uMvfR9ERsQI3eGBXhk
	 uYLCvgTyg+rbrR4qK4ZM3ngdnOy2EQ4GCOX18YeP2XC9QRKRRFoybtJIYFhnc/HI7VXNY
	 m3eWttuY34053FiVCEYs1Z/6X5S3o7iFSo9zwpF7tFk9IsEwNkTl2mJ1qi6JUw97bLRjb
	 URY4n99QhjC/TNyOAc9aEEKArGbf8Puk0l69DCjjh5Gzzb1TLJ1q5f4pQ4RQ95VRGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ET1thOwZ;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DA1606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ET1thOwZ
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so182554a12.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492256; x=1798097056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJdtGFMQ9NTGTQhT19kXQ47WsCmkih8sIsk1XP8um0E=;
        b=ET1thOwZDOirl3WquQNkTRlU5MHtD8fnxyDpKuBD1+9feKV9RZu/dz7tzdDKjtNg3U
         Fhms1gDikj6uRZM8q0riLhLw7gzf4a+2f9jnq6SHFYPjdVsFaFWuYEP1k2Obp/smsG4a
         nlyCZOCTgwzDIB+hF2I8/zFANZAsuRZ6XZ5f9NrONgR1+m9qLrOHnliaEvhf/orKabVT
         06O9cMq1bp9ZCXmOEKk408Wb5SQlUeLpcJ7gKNakFevjY7tHHyWmL+o800R3J2KSQsrD
         5SWzH+97X6bWPQrYha3aFOaCIkrrJd3fEZ2W+F9FgS6Tw6AhqoPYU+XLmG5mByNEiApF
         +sRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492256; x=1798097056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJdtGFMQ9NTGTQhT19kXQ47WsCmkih8sIsk1XP8um0E=;
        b=tNGDojtkpXRBwmatou8EDKmhxQo9/3eL2pqhNe/sEFQH9KwkBX/UY1LTjWz/+xuTuG
         iq9fhGn5sfQMK/kaogBK++stca1FJPBJxH8bu/DcHIK7EtNLCikuRx+DzjIFpcm7ssia
         0SjcwevC0vZGa6Wn4SIbaITZ/OSjMYBkfDcTbYR8SLPC8mRbImCRId6AOSHBFS3nKWgj
         WWiLDBbt+AJcLNUBeXwEWpb8hJ0VTJcMy8xBtHMqZ8E+kYrAvritvWmct1KDB5kMT/Y6
         shFlB6VhpdBoEha2tYr44JGi4fJ67HmJJe8lUkabiTvNBHWQCm+cLLxGjz8vJKlj3gnI
         Hoyg==
X-Gm-Message-State: AB4q+uGfDL65h1gXL8QLlYAuHHLt8AwaSlFGTo5AeG3a/KPsZO5mTBkk
	tX3rsvBoJIlcwFEDHzpIKmaqSeYnbLfPTcufsM0ofEiLL8uAM4SlPwsxleQadg==
X-Gm-Gg: AZFdTZdX8GHbqZt2MKC0qEToPiLvyjLfL38TlRLAqeWcri25AwyOS6A8ESm96ZeyEu8
	gAmNNkR2Ps7OOGvCqy6tPShYdNQSW2SflJ+YTViQ/si9lm00dRYIEC9c8N7kir78Jewtv1C/Eg3
	62r7AVJRjmG+A/00eIxrw3dwEh9kKapTymb9FnAmHcGShj12B8r9tZbtp50D8fjOiV66lwUrZGk
	pMhInsjLHfxg35SliRyHwu1McFNNAyF/gLqcxUMbbLaagiY8rn1+/f8O6UEst0Q1G+Wz7l+B1lA
	4K8g4LIx9shXpc8Art3bGVCaghz5U7wzhD4JOn82+h8LE4BouuUdqXe+besUdloMnvngCawDP/a
	cJ08NItdFxzsEV3nOEHStRfqSy7y9cLUx6AKrw5xNURa3DSbvgMSPdIzdBfBoFudZWCUBTDaeZK
	sd9PMi6CGG6k5OSECNBzirQpjlQGZJZ0Hvm4hsP2VsFm4MdZmljwHlRx5i45lkQ8jUeiIcDNaGs
	GZQOchl8RMihOrGj+xeKGHq4XImaBQtjTvlrhR8+Veh9OpRdVXRedOhz2zCDveljLne+ccVnsvs
	zdmTSzbuP4thcRia09goBrCk0mh1mqDza2k3OAyFuT4HyCpTH7w6mfb5LMX22e3l5vTLnmDO3YV
	Zgu0luaeBmvIQoO0lfFbxkXc852AZ2Ak6xHhtHDJZ7EATEW8sMT37DZAhhOBySxbFrxmx0ORy2K
	rF0io=
X-Received: by 2002:a05:6372:4593:b0:424:2b5a:92ba with SMTP id adf61e73a8af0-429e59f60f6mr1177428637.8.1797492256305;
        Wed, 16 Dec 2026 23:24:16 -0800 (PST)
Received: from dev-vm-rm.hzz4ddxqtfeetjrh00qlbgyytb.rx.internal.cloudapp.net ([20.197.52.255])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm5142673a12.1.2026.12.16.23.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:24:16 -0800 (PST)
From: rajasimandalos@gmail.com
To: stable@vger.kernel.org
Cc: linux-cifs@vger.kernel.org,
	pc@manguebit.org,
	dhowells@redhat.com,
	sfrench@samba.org,
	sprasad@microsoft.com,
	bharathsm@microsoft.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	Rajasi Mandal <rajasimandal@microsoft.com>
Subject: [PATCH 6.6.y] smb: client: pick channel before taking credits when resending direct writes
Date: Thu, 17 Dec 2026 07:24:04 +0000
Message-ID: <20261217072404.3874406-1-rajasimandalos@gmail.com>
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

From: Rajasi Mandal <rajasimandal@microsoft.com>

[ Upstream commit de40579b903883274fe203865f29d66b168b7236 ]

Since commit 4cdad8026186 ("cifs: set replay flag for retries of write
command"), smb2_async_writev() picks a new channel when wdata->replay is
set. cifs_resend_wdata() takes credits from the old channel before that
happens, so the write goes out on a different channel than the one its
credits came from. cifs_call_async() then fails with -EAGAIN and the
resend loops forever. If the reconnect instances happen to match, the
write is sent with the wrong channel's credits and the credit/in_flight
accounting of both channels is corrupted.

On a multichannel mount, O_DIRECT writes hang after a channel reconnect
and the kernel logs:

  WARNING: CPU: 0 PID: 31917 at fs/smb/client/smb2ops.c:97 smb2_add_credits

Pick the channel in cifs_resend_wdata() before taking credits, and stop
re-picking it in smb2_async_writev() on replay.

Upstream fixed the same issue in the netfs write path, which 6.6.y does
not have, so this is a stable-only adaptation of that fix.

Fixes: 4cdad8026186 ("cifs: set replay flag for retries of write command")
Signed-off-by: Rajasi Mandal <rajasimandal@microsoft.com>
Reviewed-by: Shyam Prasad N <sprasad@microsoft.com>
---
Only 6.6.y needs this: 5.10.y to 6.1.y don't have 4cdad8026186, and
6.12.y and later already have de40579b9038.

Tested on Azure Linux 3.0 (6.6.159) against Azure Files with
multichannel,max_channels=4, killing one channel every few seconds
during libaio O_DIRECT writes: the writers hung without the patch and
passed 3/3 runs with it. The same test hangs Ubuntu's 6.8 kernel, which
has the same code, and it no longer hangs there with the patch. I'll
post the reproducer as a reply.

 fs/smb/client/file.c    | 8 +++++++-
 fs/smb/client/smb2pdu.c | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0ca0381fd7bb..8fdd153cb7b0 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3535,7 +3535,7 @@ cifs_resend_wdata(struct cifs_writedata *wdata, struct list_head *wdata_list,
 	unsigned int wsize;
 	struct cifs_credits credits;
 	int rc;
-	struct TCP_Server_Info *server = wdata->server;
+	struct TCP_Server_Info *server;
 
 	do {
 		if (wdata->cfile->invalidHandle) {
@@ -3546,6 +3546,12 @@ cifs_resend_wdata(struct cifs_writedata *wdata, struct list_head *wdata_list,
 				break;
 		}
 
+		/*
+		 * Pick the channel before taking credits, so that the credits
+		 * always come from the channel the write is sent on.
+		 */
+		server = cifs_pick_channel(tlink_tcon(wdata->cfile->tlink)->ses);
+		wdata->server = server;
 
 		/*
 		 * Wait for credits to resend this wdata.
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index a93421b8c382..e51ae74da218 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4943,7 +4943,7 @@ smb2_async_writev(struct cifs_writedata *wdata,
 	struct cifs_io_parms *io_parms = NULL;
 	int credit_request;
 
-	if (!wdata->server || wdata->replay)
+	if (!wdata->server)
 		server = wdata->server = cifs_pick_channel(tcon->ses);
 
 	/*
