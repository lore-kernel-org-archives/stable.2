Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272004;
	b=V1owAA1KOvCslYJd81dp9HDLH66rfJyaq9R8IfxkGWZ9GgHbcKYAYRcaTQV3z5C0i/SM
	 QxFJQwjBgonKLozvKI6HnLSGVfHikTl6f9JaECR6KEAY2DjyyQlQn6q/YuGXI+vE0qtgp
	 Fq9YM+K+dfr3ivcvLPp50G5d89bcJODcPpIDTlQtxZPgNEesg7Tze2kx0RciebVQCLp6/
	 aG4BwzlS4E0A6vu+UIPW/ozthHbnPgYTiFw5Rh4AboMhBhIwAZGYQq2aMnxM5RT4rNzra
	 E5ysNOU+ubdlHsOAhdLMhxhNjz/8btnb9kh5FU6danHY9gPS53bFjZJzbVUEEfHQUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
	b=UnoHr+++7S2HnIUHztDRjh3/iAACmy9RLfhaIG0RYDucF4dTWnojoGFyj+0Bd7GtRr9e
	 IS23Fx4bMLsOQSpDiT4X2taX6g092KCQf/fwhg85kfQm7qtfK6cXKve+8IfPGXjlHw1q+
	 o8Sm/9OjqBlG+KriA5GNzYXII+tOPfy3uKZyw0eCtmpfwJ0v2/d9qxvISPPZi44T9duxg
	 rUBHPC3Z99+wHBfSOpkZbBzhf7Ywul0+eaSzd3SleaNo8fFreEIOoVdquOnMg9A8Rznj9
	 BdO4JSoKQUJQB/ZnBzOcy1UsdFvMHh9oFpqmA8qBya8uPotHv4t4tJNi5u8HgXhM1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViiKDZ1l;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E907606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E907606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViiKDZ1l
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3182104eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272003; x=1797876803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
        b=ViiKDZ1lwdhgZAn3FwjVSCK8CAb+eWT9M1nNfdyXZ5XiVrewifO6Xb9kEZQ6kZtU3Q
         RoCK6243cWuI0qjSRG71W1wfPSS4W5xgxUG7omS8g9vXzblpcVeEL+R5oO0TpVDQadle
         2eeCd7h0ZhfzuN8a2sFFXeHtEMqw0GLpHxe4GxAL1oF0yYw47i3k8HNouv8h9XuoIRL6
         88Ei06hhCc62LNGNoLOZc4IVp0cHTbPLW/8xgXHbHqP9nUlj/4Vc65BUrGdZWT5Cv1Dl
         dRLDF/Qf6NOiL1MOze/pD5AJKcUv1cCRvlbV9OG41Sxuo+0qOywGwYka9Fp1GsekHkXU
         gEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272003; x=1797876803;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
        b=hCPg9t9gAMQ1WnlMdFpb8s+XkA/eoo29MQYT9TRLZOTGLibNgmcg5CitRkXxJLmPKU
         jiMYT/SN+RVfL5YdnZ2ZlezRJly8mkiV9y4/mMDVHlQg/gY85unWXEx+uXxclNRWmCw+
         72NmFmun24lA8HmtyaFXsnBCwbo8WQ2ysCTjskSfW6POVJjzvfl15gU5/t+xEdD4vE/V
         RTDukYRfjcWtU7VZ8I4JFNykPIoNLRqV1OF0Ov3ebWqA5+FIi0Dy8Bcz7vZXVjnWpVOO
         njF88XEwkMsLgzrTVMky7/ZQ7UNX0U9kSlu9Rnr+DrJ2IL1jTeMkJGa6nBADvmLmBJ3C
         j/pg==
X-Forwarded-Encrypted: i=1; AL+hErEbKQym+sWaj5amyvi0y6AYd0S5kHzBXhFvpVc1Ll0qX0We/QsrBRgH9g3D9rtfsQhOCMwiOJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh33Oho32mXOcOwQ2W6Jr7uuLde4ZHGP9UVuk+LBry35Ox9Sp5
	Hi+tEbLggCQnpkgUTkmDak2sTYMG95i9X8It1bnHFR9AIZB6gfH2moireKVi0ebO3L7d9EbTM39
	umco/KIu/gQ==
X-Received: from dycmc9-n1.prod.google.com ([2002:a05:693c:2209:10b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5f04:b0:386:acf5:b4b5
 with SMTP id 5a478bee46e88-389fc960de6mr8440607eec.23.1797272003209; Mon, 14
 Dec 2026 10:13:23 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:52 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181252.528192-1-irogers@google.com>
Subject: [PATCH] scsi: bnx2i: Copy isid_lo and isid_hi separately in bnx2i_process_login_resp()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, Manish Rangankar <mrangankar@marvell.com>, 
	GR-ETH-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

bnx2i_process_login_resp() copies the 6-byte iSCSI ISID from the login
response CQE with:

    memcpy(resp_hdr->isid, &login->isid_lo, 6);

assuming `isid_hi` immediately follows `isid_lo`. In
`struct bnx2i_login_response` (drivers/scsi/bnx2i/57xx_iscsi_hsi.h),
`isid_hi` follows `isid_lo` only on `__BIG_ENDIAN`; on
`__LITTLE_ENDIAN`, `u16 tsih` sits between `u32 isid_lo` and
`u16 isid_hi`. As a result, little-endian hosts read 2 bytes past
`isid_lo` and copy `login->tsih` into `resp_hdr->isid[4..5]` instead of
`login->isid_hi`.

Copy `login->isid_lo` (4 bytes) and `login->isid_hi` (2 bytes)
separately, mirroring bnx2i_send_iscsi_login().

Fixes: cf4e6363859d ("[SCSI] bnx2i: Add bnx2i iSCSI driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 little-endian + KASAN/UBSAN) via a temporary
KUnit harness calling bnx2i_process_login_resp() with isid_lo=0x44332211,
isid_hi=0x6655, tsih=0xbeef: before the patch, resp_hdr->isid received
"11 22 33 44 ef be" (tsih leaked into bytes 4..5); after the patch, it
receives "11 22 33 44 55 66" with zero KASAN/UBSAN errors.

 drivers/scsi/bnx2i/bnx2i_hwi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/bnx2i/bnx2i_hwi.c b/drivers/scsi/bnx2i/bnx2i_hwi.c
index c22f1c981d02..ba6be05269ad 100644
--- a/drivers/scsi/bnx2i/bnx2i_hwi.c
+++ b/drivers/scsi/bnx2i/bnx2i_hwi.c
@@ -1463,7 +1463,9 @@ static int bnx2i_process_login_resp(struct iscsi_session *session,
 	resp_hdr->hlength = 0;
 
 	hton24(resp_hdr->dlength, login->data_length);
-	memcpy(resp_hdr->isid, &login->isid_lo, 6);
+	memcpy(resp_hdr->isid, &login->isid_lo, sizeof(login->isid_lo));
+	memcpy(resp_hdr->isid + sizeof(login->isid_lo), &login->isid_hi,
+	       sizeof(login->isid_hi));
 	resp_hdr->tsih = cpu_to_be16(login->tsih);
 	resp_hdr->itt = task->hdr->itt;
 	resp_hdr->statsn = cpu_to_be32(login->stat_sn);
-- 
2.56.1.987.g2ec0ab4260-goog

