Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823175;
	b=v879puwTA1/SsGKqtrIZ5In+789ETKQXUo0W+Un3/ptX2i8pqMsaePGWMSP0rxI2mAV3
	 tfPJPMbdDsFNKCkpF5yz1doGJ60sMun49L0FYN7AAoEoDPlrqVtIBdKHVYSvdpv6El2Z2
	 6ZnAI6KO4GyHeKkGksKhZe8Rm3Z/mhU2hGLayDXPfPUPWguBAYul/J1hmegdKziAL2PJd
	 3lBst5HpGQBCKynXG1Cbb2JpScxzfDRsn27spF1OKyLylY9kh9317drP59t4Mb4r3aMjd
	 ab5ogrZmlQTCrzK9e3YMIocdgjUPGaftfyGoxdNKzkrEwLq0AdPNB8cuHD6w5bMPh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIEHznHMrYckrr+xgvF3QFCI7qJnO4I1ea6hKuf276s=;
	b=UGcmEPxwnKlmnHJ2R3vtNNUKiU6MlQgWaU2tIdSH6Sbkba0dCn3H0YvQS1g/88yj1JbW
	 NcEbvCvOiJnPNPzK9VsHHMxY77OOzuRt7gYsc6kUE2jXRmyb38M/CD61t9vDfGCp2y0+7
	 X97etXFAWwbjbOuDKu/oEYw35VK4xyc0H+900xeXd8xEAyalcXZQv9ma9IdSXhqZyUZkK
	 9CRYrncj8FDQSr8vZPvEuC5PnEcv7wXZxxpY1UETh+kdfSjuo0fHqSwiBHhpAa3sanf0+
	 RanohtTBRqmvwIXBHoGdmtMsiU5OWZFwojO/lj+RTintedJFC6zSC6pQvL6A2FLXnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ksh9Zi4p;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17B7606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ksh9Zi4p
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2310056a91.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823174; x=1798427974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIEHznHMrYckrr+xgvF3QFCI7qJnO4I1ea6hKuf276s=;
        b=Ksh9Zi4p5vztfCH5Evhf+4PqeQq2WZc557UNVFO8w6ayqDoiiqxNvQTPrvhf3Yd3Yh
         JZglPFZRSEJffau7g07EtWMCA9sjO6Ub1G0opYNQENuL6g2d8LVOGhmmNdG4gJRMYE1e
         idMpN9drRCXPj2rPibWccKIoUs/yAqMHTmu8/wILESfLYe0wMUbvXJ+VGyrVcHEIitVa
         sMHh9pEIirZvTAvWXnH48YnAOaFb51LXB+L4lDVKHE0U2bEO9oRHsT9stDAa6oC1WQOc
         xLmlpit+iPKf3FNLK2ZA784JN5JsYpbRlZocx9Bp7fPm6K7WNj18oC1bFAEVZl+9ajFf
         wWgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823174; x=1798427974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIEHznHMrYckrr+xgvF3QFCI7qJnO4I1ea6hKuf276s=;
        b=OEiAfOWXB6aEqP1aKdT9LYN6mWOT3/ir/hWzNHXR0v/hpDfwiNZEcTX77PEE8vhny1
         9TDKS3+zUbGpp6do8/uWppPG9g7Dw/roQdf3rpDg5ASf/i0GmG3W7XBl6vjnLA2bV7NX
         B8HfOuoPmDmjJpjjTeKHi4FgTV795IBjXm+suCBtw51g/+KYXHgteDJYhqDL/rT5Xp1C
         kUcGbW+cudGpdADj5HZMLQW3pErvJOng6xZ/muJdIYcQ4jieRzyv67ZC1pBLvyv3LoE2
         TONvECHZvY//8XqF1OQNjooYkpFsgVf0gx3/Bi51qQGGrMUEQj0wHUAt4XssGKDJKDri
         hJcg==
X-Forwarded-Encrypted: i=1; AL+hErEILLUKb3UbWw3AVojQbBgzmEQm0ck6lEECaYpJEjYhUNCObuUrbKjvHNbC7B4578HVSz0BBG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX3fQJA+IsNZabZQwIxYly+CucJTlsVYFnlqzfcHSmnpCOiKVh
	n/Ny5eDmvbo2j7IIbuXzMpE0IogdWRhJWoJf7EV3cR89JC8xN9csvPsa
X-Gm-Gg: AZFdTZd1YIj+fA7Z1FkF8ufRese5s1wLa0L4C5Qo2XlVy90g0KEWUHBqZkMLgBxmMD9
	0Sl2+tP3LEC/Xl536Gp9wM/TqJP6LxUg0Fg/AhtKJh08FAT5TLjJXMxyzDMKnrLyhKZJGHz5MAY
	4NhqtoMEeCcL8FOooN02s7p5i/Vc4uiM/0Tv5IoPH9Bf1wC+V6n2UghLRdgQu1cUXIVRjAOfH64
	j2hcEEQCuodSNdg9v65K3mWrJCsQX3nMAzCwOBPyIRF5bEQYOlAN4O5sVhzezxLlqwJZTJ9Ib7C
	UtgLz8WGqZjE+3f7Fc0wUn6EqondkwKnyXP9acBVZ7kbgXWoXU5BPHPqLEzLIumXZFFxl30CrwJ
	N1F+53FN/WkL4pql8WIP65c20bXTFVD5YhNxKx2yDuAX0yOm79qpcbG21iaiP/idk9uIIzsUhV5
	XMAwLhAAiVlBQVDkuNH2+ZRSWJj31xl5nTzSBx/oSufJEEU3+HJq74C/b7M/GO+Xaq0PXFuq2tC
	HHESrIiTxMsMmfCYRBATQFSM33XI5XqfEedU88HNpL2XZBym6WN5rmm0sitAdpRW9OXJmqp37zJ
	OeE9h5KdSQLp3gcIMDPFxZbJj6xUuRsdF5mV9/353SMfRKSKpaARzixPRbD+UOSwqT1G91Jj1lQ
	fvfFbviFgq4B92RP+xDwQ9IN/MS/G8loUa8yRzypB5paYsV5wbr+FxHHDAQ==
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b9b6925baamr4451755a91.49.1797823173842;
        Sun, 20 Dec 2026 19:19:33 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm10076011a91.2.2026.12.20.19.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:19:33 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gwshan@linux.vnet.ibm.com,
	joel@jms.id.au,
	lvsr1@lenovo.com,
	xuyq21@lenovo.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v3] net/ncsi: keep the request alive through transmit
Date: Mon, 21 Dec 2026 11:19:27 +0800
Message-ID: <20261221031927.1055563-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179753554286.3147.2293022525564440763@kernel.org>
References: <20261216072303.2220069-1-xuyuqiabc@gmail.com> <179753554286.3147.2293022525564440763@kernel.org>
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

On Thu, Dec 17, 2026 at 07:25:42PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this report success for a command that was never sent?

Yes. In v3, ncsi_xmit_cmd() returned 0 if timer_delete() failed after
a transmit error. The caller would miss the error and the state machine
could act on a stale response -- in the worst case applying a MAC
address after a failed OEM GMA request as if it had succeeded.

v4 supersedes v3:

https://lore.kernel.org/r/20261221031700.1017931-1-xuyuqiabc@gmail.com

In v4, the return from dev_queue_xmit() is the commit point for
completion. Until then, ncsi_rcv_rsp() saves at most one early response
in nr->rsp without processing it. On a negative return, the sender
frees the request and any saved response synchronously and returns the
error to the caller. As in the base tree, this decrements
pending_req_num for event-driven requests before the caller sees the
error.

On success, the sender either processes the saved response or arms the
response timer with a second reference to the request. RX takes that
reference only if timer_delete() succeeds. If the timer has expired,
the timeout handler owns completion. The sender holds an RCU read lock
across the transmit and any deferred response processing, so that
processing cannot outlive the network synchronization performed at
device removal.

Both High findings are pre-existing in the base tree. Request timers
are not stopped when the device is unregistered, and the received frame
length is not checked before the response payload and checksum are
read. I'll follow up separately on the timer shutdown in
ncsi_unregister_dev(). Response frame length validation already has
fixes on the list from other contributors, so I won't duplicate them
here.

Thanks,
Yuqi

pw-bot: cr
