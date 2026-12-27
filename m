Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412199;
	b=pPTfcSo4RZtES91Cmh2LRWCh4aVPnXeFhfCMVg2ERAmQ8ahIhDKsAeLv5D0kgfYGVxKq
	 wQaufQaWJApVym2/L9Bmm4jmf+IFgtv1oPqWeb5DvSQJaoOrmMe18BbiH0fDj9ZKklQNU
	 JElYWtg34TE4xVwztwifitK7FVyAKKkSHUI5ioIeH+pWR0N/pFZPVQ6O2f8LYoRxnKC7h
	 33Bb7JlgewKb3oBmrDtZv3E8xeDZcW54g17CgzVX7hqoORVBXgWqTMiaP3u4Tz5JqDAJI
	 SrGx4pETDHwrHLiagAnuh/KhfObCYyyM/1qlo9WcGuSuCtdbkLdq61lK6CBT8Zf9/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WQ92nBxLUTgS2qKsJPlQVIRtrgteVssihDcJo3KsOfE=;
	b=bqOd9ePHAGn2fkSTwc5tmLM74EYtguVHSmR5ZLvjEzrpdVElzjCCXHioGaTpyX0rguMy
	 8GC+86mhntE04jm1pwiNTGKGxKlUwa4s8nlSDl0HSXVIVE23+2lYqv8Hgf5J0BptJ/sb0
	 y/C/jGypZwbuZzByrShfVP1An2ndOUpA/KT88e86oM3WarHVNh0u8kfLv508F1/0Yc4yX
	 WB9P+O2yNA8yNngN+BI7FAljXxqY4Otw3qRuVF0Epg9afIciNC9Om1WGyLZA6HrstFDxo
	 bfsM50p7Cq+oKS7EEAWESQAbGA30sV8WZwXdDSZLtEfXTpcx9Qr76oO59ZVru0UNRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wshd7sYN;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8258C606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8258C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wshd7sYN
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5a104417eso39295325ad.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412199; x=1799016999; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQ92nBxLUTgS2qKsJPlQVIRtrgteVssihDcJo3KsOfE=;
        b=wshd7sYNwqXVm8Zh7z55gg/WtJ4LjkkqK67XUnZozCWlKXNQKMl/vmJ5BWYFpf111X
         4o9nmsSo7elJvGVjlZOWw8LH4oX0zAjKOxXCGXpv6n9s1wMB+eV1aXSimFjt4+SuJxi2
         tmrdYuzCS18Pt37xBV2N+ziHwOgf1M9A3rXyoSWCS0ktpKS5uJSQguPvuYWd7MxLLKVM
         KF9OBFUkv/y7bUqJoIIk22MjFLQsv4Sy65kxN/HF+v81yTbrjx9M8NnXE9pFYdf9X+hG
         slMtbd1THyJm/kRymMo6uZWD/wDxL5knb8XLrVoQri1s6EV7SQfJPN8UY9OfNiSlo7Ry
         ck7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412199; x=1799016999;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQ92nBxLUTgS2qKsJPlQVIRtrgteVssihDcJo3KsOfE=;
        b=mMpzwU8s2UqgB7z3j4vfTqGEjoqIaHv2/+yfSA2j20Thr1rohYy1FBxCYkaRWvLbjU
         R+MOUatq8JsGXQcDBOg+31bfX4Ywt3xeWlAKQIFhUB8aow1BUvIfYQJJYSWTJPctu7ZZ
         WEaz4mlnktDSf2eqIVe/q6db9o7FZ33+tfmtDXGRrR70YunTDGFNFg++D4ibeVuamBuC
         ToBWvwj8RFW39CEMya3rquuxwQDTYNcHWTUCRTZdY7K366nOr3qVd/BzMsKK0CHJJtvI
         0YckPtNVZs52zcSTe491SVEHiMO3XM7WBRZpPEcolw/fRIXGJr28/E64xMim+oOyrCkA
         pg0A==
X-Forwarded-Encrypted: i=1; AL+hErGg43vhCtETOrW8M1Hyt2Uh4RcVOCz1inrVAAToq2XB9nd2IXqsyjdId7W1OAPzkhGrv+ZPbgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwPaFSbUv6Uuzq/MvrkWCpGGYmRCp9KtkRN3AKPtf/S3boy697
	Y5UXqhYvZ2EISnynOt1S0f63ORgzktf+QXPTgw7EK3sxD2R8rutEUA0=
X-Gm-Gg: AZFdTZeK8bk8xbl0gnLd8qAM5hY4YGdPHwKwqfEIehNJnVyGq/AsscI3v2475fQK8hw
	K0/cFB7bAxf+hp37VnhC5S5uw6cai5maDQMkMyWFQp28wAJ9aSPSlKVW6aJoCHWedrj6osp8Syz
	UKG4k6GZIQwOcms6kNvzuuyLelTQa1WyiOVEWPMfOm3Ee70l8iN7yWlnoqGPdZNMU+CppBSGJ8s
	tLiQzrD2DX2H/4QwZNvdfvLSFcfAzAAYRdF6yS/2450BYX6GNtEKSiYRrzOutBCwbyT5UEDbqz/
	UOs/ewW5YfHmp+QNsneB6xN3nK4LuNnJFXj9LLO6YQkfmcW/eQy59q5Nvs24SCswKvR/N85LsRc
	nwpaPkn9q/UCCJrNidZUe9phCXhazA6PvoNuFm9H8QA3aJbIJdn/Rq+BYnbriGitk6k6yIEcbGY
	ynNZ9c9NMKSCz+qJEDfVltZw1j9L1/WqYwR7LAZLi/soWDraDqFRVGQJEV5T7iKJjA4MJV5zhrA
	RcPtJbHpn3GT4tnmQrAIvrW+GdoyWfE1n+3oXr7iJpVz5gjAIpCTmcUecIzgJDMg04ZJiIhqzxz
	+nlHJlSRvokIhT7Y0Te4MlDdh+5xWYT1i93b6JfoEcF56P0=
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr105438155ad.33.1798412198893;
        Sun, 27 Dec 2026 14:56:38 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:38 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: [PATCH v10 0/4] usb: gadget: f_printer: fix the requests lost when
 the interface goes away
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219812.1023.10450969136779101254@gmail.com>
In-Reply-To: <1798308650.3353-0-cover@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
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

This series fixes the requests that are lost when the printer function's
interface goes away, and the hangs that follow from them.

1/4 keeps the io requests reachable across a disable: it puts a transmit
request back on the free list before leaving, serialises
printer_func_unbind() with the file operations, takes the interface down
before that serialisation, and ends the waits in read() and write() when
the interface goes down.
2/4 hands the receive request that the copy loop holds back to the free
list.
3/4 clears the receive request that unbind frees, so the next bind does
not read from it.
4/4 reports the disconnect to pollers.

Changes in v10, in the order the review of v9 raised them:

- printer_reset_interface() no longer lets a second caller leave while the
  first caller's disables are still running.  It is serialised by a new
  dev->lock_reset mutex, and set_interface() and printer_soft_reset() hold
  that mutex across their whole sequence and not only the reset, so a
  second caller waits for the endpoint disables the first one issued
  instead of returning at the dev->interface test.  An unbind can no
  longer free the requests, the descriptors or dev itself under a running
  disable, and a reconfiguration can no longer enable an endpoint after a
  teardown has taken the interface down.

- The copy to and from the caller's buffer no longer happens with
  lock_printer_io held.  The copy faults, and a page that never faults in
  kept printer_func_unbind() out of the driver for as long as the caller
  kept it missing, underneath the locks that a UDC detach and configfs
  already hold.  Both file operations now stage the bytes in a kernel
  buffer: printer_write() reads the caller's data before it takes a
  request, and printer_read() takes the bytes out of the request under
  dev->lock, leaves the request on a new dev->rx_copy list, and copies
  them out with no lock held.  printer_func_unbind() splices dev->rx_copy
  together with the other lists, so a request that a reader is in the
  middle of a copy with is freed by the teardown.

- printer_func_unbind() sets dev->unbinding before it takes the interface
  down.  printer_func_set_alt(), printer_soft_reset(), printer_read() and
  printer_write() check it and refuse to go on, so a SET_INTERFACE or a
  SOFT_RESET that arrives during the teardown can no longer re-enable the
  endpoints, and a waiter that the reset woke can no longer find the
  interface back up and go back to sleep on a queue the teardown is
  waiting to drain.

- dev->interface_gen is stored with WRITE_ONCE().  The two wait conditions
  read it with READ_ONCE() and nothing serialises them, so the plain
  increment was a data race that KCSAN reports.

Base: the series is cut against v7.4 (87b69755cfd3), because that is the
tree the v9 text applies to cleanly and the patches here are generated
against it.  The runtime notes carried in the v9 patches name usb-next
190437dbf86e as the tree those runs were made on.  That commit is not in
mainline, and I did not rebase onto it: a tree at 190437dbf86e may need a
conflict check, and I would rather be told about one than guess at it.

Testing: the v10 text has not been built and has not been run.  The runs
quoted in the individual patches were made on the v7 text, and some were
repeated on the v9 text; the paths they exercise are the ones that changed
here, so they do not carry over to this series.  What has been checked is
that the four patches apply to v7.4 in order without fuzz.  A build and a
run on this text are what I owe the list next.

---
Ibrahim Zein (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

319	66	drivers/usb/gadget/function/f_printer.c
12	2	drivers/usb/gadget/function/f_printer.c
7	3	drivers/usb/gadget/function/f_printer.c
29	10	drivers/usb/gadget/function/f_printer.c
-- 
2.43.0
