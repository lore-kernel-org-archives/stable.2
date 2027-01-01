Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762601;
	b=uEjuvoXd8LE+tXSkRs7I26kB24pekPrVPz5dHmvhOx8P1udnvHe4Q1INn8EOSiExNEim
	 0vBDk6zUi1fzQfkkZSaEB+v6cYR+sjuqDF09cg4N+Hj0WFqYm0cH0KbpfHGkkbCbZqPwq
	 eFn/wnkk35CsAHm6Ynw7TlsReYnA1T0DL/Nv/ShT8D7mkjAVWN9Ec1R+ECaaYyOdZvgu7
	 EocZp3Y3JLudDpalsF/FGTYf7eRh9g5x0RCNF9SrZvhx3ZQkzItT8F0vhg0d+XFqfjtMZ
	 ct/t5wPR6Wof1ilTxlClNNF3QK6av2m++/5mOQyaas5QYWqkv2SSgW6zesZU+JwCFbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5aaxXqYp9TpJLOZNxcIJcuqYr3tYTsEbhUXvfxawOZw=;
	b=K06Exobw5ybhJCJ9UdBY0pggDPqwdQGUXpRhTe1839gcFkm6KzolUse6LkMwG6Ql7FaA
	 UEQpNKbX33/p46HiiFBZlxxgOn4V7d+03KVWmLYFyt4/9xeIp6oBcJqq4YLhoxSwwntR5
	 2fxykuPUDCTg0ZUGYIJZlahRD4ZMDq08B+7kzm1gPG/LoQ4+w6ilWL9gw5mfIJzAjN3yz
	 2/tqRUFLNVuEqH/W5pRsQ8/O1pzbMKonwexxqympFcSehbNK9cNFmfXkZxg71Mt3pZvPd
	 BGok/V4jGkZOTGVgyrp2Wkzcpie0jS5JFe9wTw6LJC+f2Tzub/ou6TbLYt5ylRhOo9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDkX9DLQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E74606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E74606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDkX9DLQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso55269045e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762599; x=1799367399; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5aaxXqYp9TpJLOZNxcIJcuqYr3tYTsEbhUXvfxawOZw=;
        b=fDkX9DLQTLWnPOq6zolUMJW+flREi7m6+hVSVNId7IaT1SE9svT9/Hv+6K8tTpWZxX
         arg8ZZh8Ywk0D82hV5FIa3YGRvjUka/h0e5srMwET9rEGkztosIqgTO9co728cw3+0Np
         /9Zbrc67OD7pihTxSGtyVsvN4h+UEaFbrn9eRKrskpiXHAYSY1lAwR97oMmdkXCYyxmJ
         nePR12z6Ile9BXxXxOC4A55I1/7PgSH+XWu1Y9hoFxVQJPBcTe54Ppi9/PhbxyjvDb77
         ZmnH0ERVMUkovrTi2B1uvYdTCGKyGko8hTWpsYtwg76WkrQu7+tBB49L4ugPIV+3VLiM
         NvZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762599; x=1799367399;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5aaxXqYp9TpJLOZNxcIJcuqYr3tYTsEbhUXvfxawOZw=;
        b=bKFuzXa65d3lD6IEKjIdIPpnprM3asTkBr/BhPjfl1RSoJ+LlqTE3su3GGjVF3KOhE
         ct0pfdntWvbIQc+tpeA2K7cIyILwODRNG9dLZU1w/BdnkRvX1HUO0jIcPrjc5/g02uV1
         fau3Xqo5immd5SQAVguIxMAys4ne5fCFGbbJvPwVa/4oL/HpjzekYehFaFZFKqLE2gmw
         krOPqCvWU7QcsdKiDTZwyILNJh6rFdEAOCzbw7xssEay552QrLJF9HHt4PmMkOpKhO/p
         9sNvk7YOLuDrzuJLH7UyhFbG0lXeNxAq9VUdPkRnTRNKW3e773hxqsoqZT9HUSxBg8lW
         UIUQ==
X-Forwarded-Encrypted: i=1; AL+hErGswnglK5eW2AIJsoVnNbuxx0/MY/o+HlEjJ5Gi7Ei7iluLGjEsrt8QDx2QujOw1mbz4ww/w50=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDEtKgWVEPCi8TR4dDUWU9Rim/MOEnSXi5Uu4H0sOV0/iyPtnF
	VK7XN2glvgjs6DphKRDep0oYp7mdDU3dTRjFUijoWmaLPb/nFeJPut0J
X-Gm-Gg: AZFdTZeXe9XAamRx0X4Sud5FEQhtzRpu6uMtYIFq7qva1XxkHbOqtiq4h6iabynsshG
	kxwWCkMyBdJqYhHTOK8sTZopxqoRi1oG2ARYFutBja3IL7vGO8T3j6TBCfyELdku+riVADZeUS+
	xUg9d7uEe8OIOpo8jk/P7Zvxbhxp+AdfoKsOKOBAhwMWDo91DH8hNM3z86CboTT7MD88Ijp3J5q
	kxXYoO1npTlNXTIxV/uwBq2U9v4zyrzVYgSQVWIlOsdm+yl5FvDwBRMzan0kdAiBH/iMydyUqF9
	mknmrksy4GFZoCKKheHzyse669I0k1QFzFNdiK3ofnX1Y4d/WzaxzrmPMHARBIwJ6m331cGyLsw
	TIUeupd9lYhGFCKJiw7hoFRPn/Q5+7UNkxPwPLC5ZB8aIEtv1MpuRTTzYIdtm6OnYReiYEopXYa
	JLdT0scKFaLHtR84uxg7MI1/qgxS/aCvle+jpadzU7CbEseRJtqwK9sc7IrGJ9RO0zOM5zM5JUO
	mg8GAQ9a/t9g3iOQYWW3gs1q8491gPOkFSYx/gcHASojCAWFiMevIzFmateVl14lP/E9NrhMgR0
	6jIIa7+0//wprjEa9Ag5CcSNtDAkLEddiOFf6PcifR63B6sg+q5hPxzoeA==
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr504589195e9.0.1798762599259;
        Thu, 31 Dec 2026 16:16:39 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm937980445e9.15.2026.12.31.16.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:38 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:33 +0300
Subject: [PATCH] ALSA: usx2y: Check p4out_sent from the shared memory
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-usx2y-shm-index-v1-1-a0b2b3c39bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAyF4atI1gZsZ3DhVcRFbaNGsEqjUinef
 ToKb/Mt3p9AKDAJNEWCQCcLrz5DlQXYyfiRkF026ErXSn8qPCTqC2VakL2jiL0y37zB1cZCfm2
 BBo5Pse1ey9HPZPd/Bu77B2LffI5zAAAA
X-Change-ID: 20261230-usx2y-shm-index-b1a41a4fd6ac
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762598; l=2053;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=xH+XbFphUCw3yJ+5qRrW/ZUh6wP++bhDha+CAX3pzGA=;
 b=4QtBFruGmlX7MpaAqFBfRpc/hBZUJrU2h85k+gODGWtO2K5QzGYFiBTlQusxWwtX2igFth+RX
 SfYA8MvlJTYANH4XukltED6z8bByKKk5QgsCabq91NBda9+JPQENtXS
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

i_usx2y_in04_int() picks the next US-428 output buffer from p4out_sent
in the us428ctls shared memory, which user space maps writable. It
checks p4out_last against both bounds but p4out_sent only against the
upper one, and N_US428_P4OUT_BUFS is a plain int, so a negative value
passes. The interrupt handler then copies from before the p4out array
and sends those bytes to the device.

Read p4out_sent once and also reject negative values, as is already
done for ctl_snapshot_last in the same function.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Follows commit 686cb1ecf76b, which checked the playback head read from
the hwdep PCM mapping. The capture head in the same file looks similar
but is safe, because the comparison with ARRAY_SIZE() is unsigned.
p4out_sent in the us428ctls mapping is compared with a plain int and
needs the lower bound.

Based on current mainline (f69035c81d). No reproducer was run and I
have no US-428 hardware. Build-tested with LLVM=1 W=1 and
SND_USB_USX2Y=m.
---
 sound/usb/usx2y/usbusx2y.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2y.c b/sound/usb/usx2y/usbusx2y.c
index c33ee03755..a44023ffca 100644
--- a/sound/usb/usx2y/usbusx2y.c
+++ b/sound/usb/usx2y/usbusx2y.c
@@ -231,8 +231,8 @@ static void i_usx2y_in04_int(struct urb *urb)
 		       us428ctls->p4out_last != us428ctls->p4out_sent) {
 			for (j = 0; j < URBS_ASYNC_SEQ && !err; ++j) {
 				if (!usx2y->as04.urb[j]->status) {
-					send = us428ctls->p4out_sent + 1;
-					if (send >= N_US428_P4OUT_BUFS)
+					send = READ_ONCE(us428ctls->p4out_sent) + 1;
+					if (send < 0 || send >= N_US428_P4OUT_BUFS)
 						send = 0;
 
 					p4out = us428ctls->p4out + send;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-usx2y-shm-index-b1a41a4fd6ac

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

