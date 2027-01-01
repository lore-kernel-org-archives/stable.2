Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843672;
	b=UdAMenJzWv3/pI8IG/Uca+TNiwZharOoq0wDaIzr9hZMMOR9UyIiCPVJYjt+9V8VUIYa
	 9SMip1bypL2v//wrhAQWHSLDBZX1C40BggOGv/F4Hn+NJej8EHWWkAWrnd6yT/ekwqL8y
	 /GmfXsqmkFKBKlUrmpf3CqRgyo2yQl7+QYXGhIAd+MrF+Rg4+Uq67l3k0ewGZ9ZsyIV0R
	 kqMrCp6I2/80HxFuYbHaU/nqYArKJiWanXr4lkatQHTszuyBKsfW9YXG0miODR9A9YnIh
	 /4aJMPiPh13qltq5Ri6gJ7ojAC3P11YyJk5T2E0IkkGvZkgR5SIS/uTHp29/AONhbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Hk0TxaP+UrVjEc4BXHBbU3oehh2VEzppmg7KxvXNsfk=;
	b=ij1EMy4Fy537aQ+TIGCyQciDuIVL94MKwWzdjtzXfdWCN1jXC+hK5qO5EubpRLJJSh0V
	 wuJe58U8dnNoS7iTkB5EpbSGslJiqjGV949IrLqje1LqRaUwucL9FOxh6Tqki4xt2f5x7
	 n7cMrGybkGpC17mREv1K2YQz/cwOz48ZH13+sqD6DMFnmrP8UOIp5L9oVa5ubeHJjkpld
	 UH8Tvlg9xRRi9KigY9V2m6/ynPVKNQnF1X8eBiNfGBTe73PGwxY1mINVlVzmweJduwkuV
	 KljmPxaIEl8hJ5OFM3NOQhzVvp1E0k85MQokEF0uKbmHvkdekAYM0tnQcTAQp+maX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeJpW6Je;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A98606A688
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A98606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeJpW6Je
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16836696eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843670; x=1799448470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hk0TxaP+UrVjEc4BXHBbU3oehh2VEzppmg7KxvXNsfk=;
        b=AeJpW6JeZmBhyt5AeOIi1z7H6+TynfI3+/S8gaCWedunA59Mvg3dkyjVogWnNcuxo5
         RusdZQBq4eySqnxIgp08DuJsxahzp7W29a4mqzKWQ1b/TRF2N9TEH6zGay8zdyKbjA8+
         +Oukmb7lf+gUoIlDkZq5oUxKqiLlWk9YipQjuQ53rUXOb+f3U41QXGIYPeRY5UwvVN0A
         KPZJpjTVN31VDpiqJcWf63JFcV+ifXROIYmfWR7Ob6xJhCgP1ih83cdsOCPT13EXjhQN
         ze/GslvY9Wpng1d0CrZhCJsGqQYShGs5pr/zRw8N6z4nf/1LxGFxuARnGKZft/Ls7HIT
         MPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843670; x=1799448470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hk0TxaP+UrVjEc4BXHBbU3oehh2VEzppmg7KxvXNsfk=;
        b=xXGlqbnD0MM7k9jRgJa9vXiUCsnLSMk0x1zrMQptSZG1QfdkCAQD1v2rrw6Wh/1pck
         7WB4HSfcmTH45LE4YlAnNk3ySsYMCpq8Kojvp7NvVxSsUnt+vGXY2jYSBiSqOxaI63jB
         6o5N57bJ7kfsAlcQhh+R3rw0Xw7/mEjf/bpt7y1kDYa5JL1bd452BfLYUI7TYZUeAwbw
         nop6hQTVHHBW8deCpSIsYqEeAfwC04BImcVVgf//B6EzMfSFMtXD4c0RTKTyRwZ4DnDd
         ZG290qLsqGxe9Bl0p2gZQuQiYxQGv/897Nx9CqmFSMvx4Bd9OvtsTs52jSWgPuGzosis
         x/9Q==
X-Gm-Message-State: AB4q+uHFMeT/B7VvGIw4yg+cr4i9Qi3wmxKHrg6x2ZLxmzp1z9/mVEZn
	K7V0ubBkEr+ILffeIXviNea9F/fzwgNkq3TxmR6k5c3EY3wKwYYRzolyS0saXaLp
X-Gm-Gg: AZFdTZd+MQgnIWpS+VdljhrZM4G3Ga+gIHRFkD1S61IGVrQgmqGPFBhCXYqqLOtOrVp
	OVXKBsWF/An42rP6sLbkWZA/WKSVQtnoGLc8UuZ3BIHNYxPu4/44hCIsUzo00cf9tqHEQ4orpR5
	ToQoT5xgVh/5va9AWVGqohOXj++u2nzfvzJOcO9lSpmiwRF/V1D49xPuUGWW3eD6Z9gZQlfmOwf
	FxwbiqsVrPSknwyXpUwMILTXvP4MrGbHO3tHPRCwZuOUU+TDZiuoA6kXsSBc/K7bqCorTVxDAua
	HEJs4sqeDp3K//GlphP8rpEcN/rCGAjPedDdchpGFoIoInGY1VWbyyKnfUTpUyDk0TQ9e+BWRWg
	ZA7Ziz+oP57bJD3QQq1ErtTp8Q91qR5w+djTnfM3N7ll4FB8HB+kCGkmnv2n35na8nYrVEicPpK
	ex8aZnvBrpRjBwBdVjdXh+jtjJx4pfsAZCj3orMaWjPfE+qOA0L+ph2+u3u3QfVCVOv9245HfNC
	ufxT0d/FPGrdZXtWNLvWhGH0xHz4OVPrqqInUoCWcEy3ihugoPBgFgnCjmM7AEj2Phckq+LQgNe
	a5ksNOZsG/Ljg+GSZhBuU8stTvDKrASKFX7k2VLxf5Al+uLoSqC8xzo0fDYeVMhZu9+HuGaGe52
	VGMEnNJMLoo4yJNyyoQJD9axWgvBQavE/QhEPmypZ5RY=
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr47969493eec.9.1798843670384;
        Fri, 01 Jan 2027 14:47:50 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:50 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.18.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:23 -0800
Message-ID: <20270101224627.352445-1-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

SMB3 permits a message to be compressed before it is encrypted. After
decrypting such a request, ksmbd must trim the AEAD tag using
OriginalMessageSize, decompress the nested compression transform, and
validate the resulting SMB2 PDU.

Share the decompression helper between the connection receive path and
the post-decryption work path so unencrypted and encrypted compressed
requests follow the same validation.

Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Backport to 6.18.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.18.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.18.y needs the check without compression too: ksmbd_verify_smb_message()
  accepts an SMB1 NEGOTIATE header without validating the message. Inside
  an encrypted message nothing refuses it, so it is handled as an SMB2
  request with unchecked offsets and lengths, and ksmbd reads past the
  request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.
- No functional change.

Tested on 6.18.71 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index ba625b5..6a66654 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
