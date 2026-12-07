Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636338;
	b=a8eR5NvNhze5hNZs8iKAeAiT1EdoDtKzANrojmqoezc6oUdHheYPOa85UtyYJPLKfjMk
	 xh6HIXQDtEKNXsFofxUSLr90yu2PVJckLCC4eBjN3bC6mm8wpKUzkNoCGCjPMYlcHveye
	 W5Y2bGH+MdHUHWMW9gWlz3oBVEJRTUlvwZdvbNpNV45ZSUF3LtYT/EZnFJQ1YCgpnls7E
	 +60r/h0CukWZnUocknvA1TV3EkEMFcpP2682Y+eYJm0BVYBkaLyFhAoM8hIADejzQKM8V
	 eBEd7Z5aoTU1PJI9woVYx+h9KfPTF963LvcrCS5bUmyIH0goJzUr9onPsbTtmu94qog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3SHniAtyMEK6kgwudJCyYEkzEh+1lEg50tSVqeIdrPI=;
	b=gP4/vRDp09uPMBs7v/GtOB7/1lJFFJUOlSFiRqFt00HBrVamlXq/d6Olmtm3cymG3cCq
	 gabyvSk3vBA3dONjIeCs5vcmDdPRoOpIn+nHP3SZybqnzf7TEDNoo0gfRes+aT4S5a5ks
	 ejMVh/EqPKlzXMamYqZVR4ImruWjPDdg47vqEjRNRxpAkk3YkcnUrqsrFkV1scpoLBieu
	 NactKq2XIDvnFV+QASNP4jug4V9ExV4WG9fxOxUfPJLBIrLZdZSDKHnfoqHx8Y83TtjdY
	 FqwomFVb+cfeKwpwfzXQA2OebTEIRg/u/Vb1dtbmb1yb522/p9+c3n4COuwvpPAl1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF2TvFdo;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDAC606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 09:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF2TvFdo
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so882884b3a.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636338; x=1797241138; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SHniAtyMEK6kgwudJCyYEkzEh+1lEg50tSVqeIdrPI=;
        b=hF2TvFdoG2YGvsWdoLliTWXbIqqeElTy2p+J+BwoTkXy5ZO5hgc2/zqhLmZbteqKPC
         N6G8DkDApRlRf/IM61RlOdHt3s0ep40LNqfYzBGAt+9xco92ZY49FZr0iBSmLEjoQ4bC
         WDrkuzffqJs5vh3d3wo6OY8nGLoRjIEjd6M2lsP5ZUdJOIDlfbz5apTrs56FlfhCeZA6
         Iw7OhDDUI0SxF4Ou++nZLUhmLc9ZUFvIBuLuvVc+D2oqo6PrY6W8U8UatZLr7Oi84NFP
         3H2JX+wecy8rE/cihknei3TF1LdM6UBWBRsUpQ2W9kZ4XCL57fnRJkF2yJDIv7rjgcLU
         dUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636338; x=1797241138;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3SHniAtyMEK6kgwudJCyYEkzEh+1lEg50tSVqeIdrPI=;
        b=O7ITZGax9cujnDjpFTiVvQMPTbS2qiKovgWd2fs5Y0cJnOy1F5R1jON4IGSrE3wJXc
         oz1Fxkjo82bHWWgjDcOYH7rhKViEhnPaJ6JQUsPZovaHsf8PLtUX0CgKFePsBBUgpiWx
         /3mgjUdiyELPl4+rz+u2jWiLCDaQRS9T4mk7DREQ7rR9yv45R/yPJytJeENDC1cO4h/X
         I1gjvsxXfeby0j2WbM58Ico4jMU1zOkeE8fEEE/o+7YWC9iR9E9yBKGh6iJSaS3kpkdy
         0YzASNsxHRmlZ18oXwJN0JjdXmeu/2NB9GZDLAwRCB5yoZQYLT5sDePXTcscPAWCvkqp
         0i/Q==
X-Gm-Message-State: AB4q+uENMK37op868GE1r7pwtvH51NNZrkXyVCdeK2l2BVTloxt8B0Bx
	i3/fzjoUD20x0IWxP4QWY++jwu/mlt+MGwZBDaynetBHy4fCIV+L6SvaKdXpjzs=
X-Gm-Gg: AZFdTZe4oyaJqVu+plhYVL8xKrkR+EX+uiFxb7UQpqgmWVmgJCbNCNXI3Sifngs4pSU
	718MOszlB/GfwF6p7yodj9Bi2YkvrDr1Io7JtN2l487lNC1okJ75bTvk6Qut7R+V53o42iLtTnK
	odN4RDVBLfPWHsHpLYFXRQ/j2cRHF5QbXG43YL5WcAjgbRQFJBMhTdGWStuYClVHzBUVevx/h15
	c9UyEIYddowNMJV5dODBUQrp6bK/KdZuhW+jUM/ldvAxEc8ZPxWtu2OXcXHnnsdMXHdm5IV+uTP
	m9aWEb35pDiCY4mYjSgM/DoBwa/ysWWowqxzinkvomMahjpm6+V6xw+mxVg3soRJK0Y6Utkxtso
	pd41XRz2h+Y39fBck3G1k5LkZHt71tbeRUzXaRKfTIuUb1xACVfGxFwCdXGKXAncqaFvRf9g3+A
	0UbWJMUObJdlJ1IOxkeHm2YlZ+nUuiemzcsVhTfvj3YqhNzI52SNqw5p0qHUscImQvqoB7+n+ZW
	U8w1fOgobuy5QboBn6t+Gn2Sm5OqL/SH0Qu+gukj1dIoauFEVii4xnLNh7M7CK2EPoTGxzw9rV6
	lu100p94zA2xnr8OsW8NHUhqpbhM7Mh+DzgTEl74x8IBuG1vCWlqQ8aZgPmUYITxnnx2H2AHWQA
	htU8m
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr9369350a91.27.1796636337636;
        Mon, 07 Dec 2026 01:38:57 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-94-41-109.us-west-2.compute.amazonaws.com. [35.94.41.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de135933f6sm5343478b3a.50.2026.12.07.01.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:38:57 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,sashal@kernel.org,linux-usb@vger.kernel.org
Subject: [PATCH 6.12.y] Backport request:
 de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT
 command kref")
Date: Mon, 07 Dec 2026 11:38:56 +0200
Message-ID: <179663633694.1167.1315164612529986188@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Commit de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track
BOT command kref") is in mainline since v6.14 and is in no stable tree.
Please consider picking it up for linux-6.12.y and linux-6.6.y.

Why it should be applied:

The BOT command path in f_tcm submits its command with flags 0, so the
target core keeps no reference for the fabric. For a read command the
core's completion queues the data phase and drops the last reference in the
same pass:

  target_complete_ok_work()
    usbg_send_read_response()   queues the data request, buf = cmd->data_buf
    target_put_sess_cmd()       refcount reaches zero
      usbg_release_cmd()        kfree(cmd->data_buf)

The request is still queued on the IN endpoint when its buffer is freed.
The commit adds TARGET_SCF_ACK_KREF to that submit, which is what the UAS
path in the same file already does, so the fabric holds the reference until
the status phase completes.

Reproduced on vanilla linux-6.12.y at
9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4 (kernel 6.12.121) with a KASAN
build and dummy_hcd: a host that binds usb-storage to the BOT interface and
sends a plain INQUIRY during enumeration produces

  BUG: KASAN: slab-use-after-free in dummy_timer
   usbg_send_read_response
   target_complete_ok_work
   usbg_release_cmd
   target_release_cmd_kref
   target_put_sess_cmd
   target_complete_ok_work

with the buffer allocated in usbg_send_read_response() and freed in
usbg_release_cmd() on the same worker pass. No malformed CDB and no fuzzing
is needed; the report appears 1.4 seconds after the gadget is bound.

How it was missed: two sibling commits from the same series,
c225d006a31949d673e646d585d9569bc28feeb9 and
3b2a52e88ab0c9469eaadd4d4c8f57d072477820, carry Cc: stable and are in both
trees as backports (929b69810eec and 0c3d544b61c6 on linux-6.12.y).
de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc carries no Cc: stable, so only the
BOT reference fix was left behind.

Versions requested: linux-6.12.y, linux-6.6.y.

Thanks,
Ibrahim Zain <zeroxjacks@gmail.com>
