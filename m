Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762710;
	b=UHT8yH0Da5w5Gb2njfe4WMCfHv20P5zJkjCmxuVNnIi3VAPSAUBIY4nmNWY4HTnjGonp
	 ai7wCQ3oePUHxmOmsDJQO3LN3Wsk7XzxxfEv8rNk1c0J6jerSoTKFDpf6tdM0zo7VNz/G
	 uxnYn3qzG4lqC5WsWV5sJ9MYpjnvKALZ6X4i2dupnzH+PqotXuBxnvaS8OGCDoV5UcrkE
	 wUF8n7igiDdF2+/tM0x4YAERDjgyUs+s/k77Qzg+uDpiTwb5N5gqPfKhXj2S/Y5z+QnoK
	 dzfzZ78CxzLdBwmduqGJS1JPqHCwHA3lPgsjbYtvQs7oUqux5UV8hNKkAht8Ipo5ttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
	b=mhlEDPAaAcgHjkmyh4HmZzx3x7EVwUbMvApLYxxjQSJuiFsF5v7U2y3/AAnisYyd9THk
	 RPn0o7Enb8fKJJs2vUdRPFr2IFC5MKmCqEFS7AzwtQTVvZ0F3zaaXc4FpzkGdB6iA1dE+
	 0iEvj3olzkzjBeTXBKlXAq5p02RDtx8mUCoXNoXaIVI6yMlmtyQJZMR+Y28avVgV9+EYa
	 h5QiMy6M21+87t1bUooBy9LmW/myCqnKNmp7enTEu8dU7mudogS7Ou17PzucnaDDStEOR
	 N36RBCHLXzrhzMPBjqFjhB2LkiMTuq/10FF0R9XNz7zzlEjW5hnlH1E4iMCSUhLZDtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0Tnjsq;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C977606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C977606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0Tnjsq
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so4289321f8f.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762708; x=1799367508; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
        b=ju0TnjsqfdJ2GjyQbnIWM4GyDxSjlj0XMo/b1xUvR1wdmwoBHAAmdDwk7sN06d3foB
         /o5uoMTQ0UoyFFjDomFtZ7nMsvIm3nkLI8DtSaGkoupDkwUOiiy+mY7O/jnWQWLE6C8j
         8HknJPiSQjW0u4RttjTNtciZqaSU2qkN0bFK1y7PMMPLRDywE5YaegqnOqmIJI2P7CmS
         A+9o/+10tJFatQ/AXzilgBn5HJRzs117Bt+S/HWvVx6PQs11ZASfh4jqK5kS8cohLYo6
         X4HyfweU2nMsTsbYcLa2pplUi6ETEJ67NTRweokOgSL8gETPGtsdDeH402/hHyuiIb+G
         NwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762708; x=1799367508;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
        b=vtlDd+DPcmRYlRFadgOEJxb3+AXvhGhwQFp8n6i4ekj8gBMEclwBg8RTs0VMxeS2jE
         /lIyMZIw68vdPsSSXU+eYfgyWdzQFny4vCIv/B21odIEikO8qAnnUrKonll3lPilTeA1
         /PyTgBOh6A6kubeOkrBcQrjxjieTubpzYeLlBvvJB8apSWuObzW2n1XYHCz2Zuc+0oGz
         36JYW7+27ausrkuXIZLNOMoHbrE+2pKcoWbvpy0DNXE5c99YtEGGdUvfMGH0d7gzdmTR
         icRuOvST4csEB3enXbckLiUfw7mVqgoP/8RqAv7HzRS+qoGm8IQIWiMfklo6BxHM6LyZ
         kPnQ==
X-Forwarded-Encrypted: i=1; AL+hErEBHP6CrGzUt8800oL8L7wNWvjEeDZ24/ZfYHHBY1dTdaVhs3nKsgoWcYzU35sDqLa5h9j4NOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkvUS0jmetsjwIxkgCSU4GYYWTwNT2tSWBHO6xAWvotirdVBSr
	6tZtXMn9h0Mi8gHSeHaMZEbKvlROUMstsE39DlBg+Nk36+nEmrW2vvIC
X-Gm-Gg: AZFdTZdS9MeCSUmbGmN2Hyh1OvNZ8t+7nrdfgyzCruY0UGpvwzIv1Q11zBrkbUVv+bj
	p3p/CPzjD5kA6BzuhcXRDypiwWo4CWr3iNETP9wUx1QJxy/ShnevB4PNrG9HM10rHW5nG9MdyTP
	hFskfM7Izrc+FPYhQjZxyVDSf8ddoyqZn7BsqgJJGhgf4H+F0M7xAy1Wk/Z1sAox71tn+XT+U/7
	33M6vAPQSQRWbBD0GcmVnqv/3CmFD847HTk5UaDgMCDS1wxz2To67RI/aSG3Lcv9JkJQbZNKKIQ
	0ob1wSaeU4wlaEllSS3wVIqQsx2IebXia3EknGp4tvNbLTM6zpDWY/Owf3gNWAJE/mRUDcjGWO0
	jWRvsnEp4msXgsXOKYNMmyDWjb+WyDJWGO8AqTDbuiklbpEdAFA+NZZLxS3YxcIu4VSYa+wxEVc
	ghXFkPHDLNB/yMEZYBzOENB8mscBJM3IAX5lpdv76YQZi+6iyt5zUUQYCjIoFoXAdbHkxi5FY8s
	nvHRloiRpMMScmEibvrHxc1dTDZQKldcqsYDHGo98b1FNqzrNgSFSOqv8Zghq2gD4MzsWG81IWB
	Ad8lsV5plqt8Ditu7vRfvJmt8Q7pMIOWm5ViW24bdTIYkKMoPtODdFOWhA==
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id 5b1f17b1804b1-4bdcf8df3e5mr504099225e9.30.1798762708554;
        Thu, 31 Dec 2026 16:18:28 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm314402025e9.14.2026.12.31.16.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:28 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:22 +0300
Subject: [PATCH] usb: gadget: f_tcm: check the command IU length against
 the transfer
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
Message-Id: <20270101-f-tcm-cmd-iu-len-v1-1-ae0d004af197@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SlRCuIhbVThmhpEUk4u6K5
 Vv8f0EgzxSgTi7wdHDgxUVkaQJ6UK4nZBMNUsgik7lAi5ueUc8GeceJHKpSWZVTJUxRQsxWT5b
 Pb9m0v8PejaS39wP3/QA45GEtdAAAAA==
X-Change-ID: 20261230-f-tcm-cmd-iu-len-a7afa3e90d67
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, Hui Peng <benquike@gmail.com>, 
 linux-usb@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762707; l=2275;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=WLzftsl1zXSM7eFoKBo90nJolmZ6zuFYAiKyQcMIMgQ=;
 b=H78Z/P1kWv/SMt8VdKV+1i7gH/qI3H6QRBQsRY1cFtXvv9IQuK12FiRw6Gc+2VfFByNfxx2Q4
 cRlbz5q/9v9C/3Z+UK6yBQXj+9laaL9286XZzRvEl3eYnMUIm855kc/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

usbg_submit_command() copies cmd_len bytes of CDB from a UAS command IU,
where cmd_len comes from the IU's length field and is only limited to
USBG_MAX_CMD (64). The IU sits in a buffer of ep_cmd->maxpacket bytes
and req->actual is never looked at. At full speed the command endpoint
has a maxpacket of 64, so a host can make the copy read up to 16 bytes
past the buffer, and at any speed a short IU makes it use stale data
from an earlier command.

Answer a command IU that is shorter than the CDB it claims to carry
with an INVALID INFORMATION UNIT response, as is done for an unknown IU
type. That path sends the response and then queues the request on
ep_cmd again.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
A short IU now gets the same response as an unknown IU type; the existing
oversized-length path, which returns without queuing the request again,
is left as it is.

The same length check was part of Hui Peng's combined patch "usb: gadget:
fix f_printer ep0 overflow/list race and f_hid/f_tcm/f_eem bounds"
(19 Sep 2026), which review asked to split per driver; I could not find a
split f_tcm version on the list.
Based on current mainline (f69035c81d). No reproducer was run.
Build-tested with LLVM=1 W=1 and USB_F_TCM=m.
---
 drivers/usb/gadget/function/f_tcm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 5b358acb4a..947edaca06 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1458,6 +1458,10 @@ static int usbg_submit_command(struct f_uas *fu, struct usb_request *req)
 		hash_del(&stream->node);
 		return -EINVAL;
 	}
+	if (req->actual < offsetof(struct command_iu, cdb) + cmd_len) {
+		cmd->tmr_rsp = RC_INVALID_INFO_UNIT;
+		goto skip;
+	}
 	memcpy(cmd->cmd_buf, cmd_iu->cdb, cmd_len);
 
 	switch (cmd_iu->prio_attr & 0x7) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-f-tcm-cmd-iu-len-a7afa3e90d67

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

