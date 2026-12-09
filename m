Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801860;
	b=E+cOsxOQUR+6+Odq5yn/gm0rLzgnaV4zlTa8pnx8dlPhA5hBPtiG/8YjwZQEGoyCVfNy
	 aL5l0SFXEePaXyKSohG7BiiF7CGD5OCZ6TFy5wt63Q811xI2Crm8Hjq/RaVPjiWV1h4WB
	 +M4/DHwNmL889B0GxUuY6akpKyYWs58aSIKrS6T4xoBUJJ9+OUEIbucM4cCDmeTLOaVOC
	 rFBtbHTmW000qJozGTM2NfhcTTYqBzt2rXsTasfO06l79fW4MsFsftHn9cGYOLy5aZUR4
	 t+GpzKjAvH7ogPUR3B52iTqBhdRruwyD7ropuI/h+cMxXm0RcYGSw+NMzqfQZHuedZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 In-Reply-To:References;
	bh=cL3oOCzYSQ477GBeWQKA4ltrk13gm0HLfzyU4CsTfaw=;
	b=4EqRenKqgaha+Ul9qqXBCXR3weEGiR2vHGqFVcL7MP+fAznzAGpSGJfnEDiHSiMHh6MA
	 i5wPgxRJiwTrYHEugUjDdK9mgN7IrtT5mXC3KMr5xUEz+8Ysc7wRBnl54U0mQyOplfHh4
	 Uc5uhA77l5Hoqq9xxBXZ01n7mkiBB8ljJUzUNKLp3nMiIlGY1YnuINVU+SdXROePl8avl
	 wHgEz6CoU1047XG85NT+1KgmeFPPtfhsQqic8etnkUtkRzYO2i6FGAw2GVlmsGqNhDqEJ
	 MHMNOXKxf4U735yoezc5xedkmnfpeHHjNBetyktZ2B5awKSFI37HHaEkDKlkSWU7spA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNs3Ie0v;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98103606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98103606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNs3Ie0v
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso286882a12.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801859; x=1797406659; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cL3oOCzYSQ477GBeWQKA4ltrk13gm0HLfzyU4CsTfaw=;
        b=rNs3Ie0vaCM+NGWBQ2xzjoxYiimZTfsLwQ8MiBSWBA4rRdpOZIJfoi4LUJ9+3L2EYa
         gj8Xl8k0s1PFoA44A0r8nBiCxosdo1O7BjoWKCNCmtzi8Cm44deKvpwsLkGTpNRzY6rc
         B53ePOVkR1y6f8hHl95p+57tFlDEk2jy9CJFjzCyxKCWoY/SM6C2wgiXKfs4iVC8xVCW
         1ZWaCWvKST36dIxGXjRoe3bFD9MeqewXIRFYyudxXHOeVI47aSLw7Q8wMc0+ZzYZ1xfb
         5EanMpSNKVGtIlQxsat4wW1QyVHRmsf6kAte0D4iYCkQvwYG7c5SOI0+rvMHFqzFIDZa
         4X2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801859; x=1797406659;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cL3oOCzYSQ477GBeWQKA4ltrk13gm0HLfzyU4CsTfaw=;
        b=TzicTQgetXELJRNGuCJbMJY0mqw/f8Y8LQTroSeJiS0hKtJh9kLICl577r7PbBYwPr
         Q+5VX6Ym9Bc4DuGqJp4vkc2itWhaGyZcbdmQLXgYvMCwI9hadMHG+xn76cFGOX1GLTi0
         9esuothNItUJSa4sZrq/npX+kjejTvh7pDQ2YBsdRijqjytFg6GX49xM4BXy73OOvpz+
         ax6Yru/Qv9qCeGNrBRk+h8DrX2BAB1SQUr/8TLIdOIByMgkQO6f7m5Wzz1BFP31wii43
         hIE+BMD5XI6KSAZB9OUE1UXLgpudg5rPRMazHnP/mNmTBmoNGmFYyOEaJEukhpDf4JRl
         87HA==
X-Gm-Message-State: APuU4Z+dZNoE74+lX83wmQjzsR/qPpVPtekT3S/+Wp0jDT1LBFUaGyS9
	JjJZ79NShWSkTBODyAbsnZl4WEFcKwUwKxo+KMiQfnip5tp2fwWpRyAgP4WyhQ5Yy1EQ
X-Gm-Gg: AZFdTZfpNb21PIIDqDDpuE0pk0WVGaIkq0YGAbcMY+ZrrRkyWXzGWaULnKZTs8kVvFE
	NQB9y8voLorHFlkMufD2m+NdNVGIa9GvxsPpGthASFs93XKEbth4JpE+/2gesieTQgzoy4XeuFu
	OJPVDDbx2HWLoww++zhCC8jADpA2iBWUKAtww5bdTrpencRjHl4stbxoBRqlHZnKDk71XHjnHZ+
	iZouIR5A6sAFsa4QeLA4YYy5nLVD3WGt+wAvhawgX3UgqGMkWi0eQpgCIyw6W6fu9BcfaS+tMY+
	mmjTxmr/x1ZwYxXxYLbuo+HFKSQCZF3D0lQck7yM65kkQYfGA+CxLJ5OTotL+5ryOBnBRWAxlY4
	iS97e+HibvfHUHD14FB7QqM0AIDxiHb5tJq4msr4Lw6BaPr/OlKqtduhazUcvt+35kv8t9IHmqI
	bV5eji862bw70YT6YVTSuEd3v3ASEu8+KWNAll4RI9naxR8SSn0Lkdo/mjCj6kOxtcPxKiHXBHn
	ULC8YobhJicZTqzn6K/m4rgcrFinoKF0WSmJAcu6cIk8QK2CgqCp7+ceGOkXCTrWnPHkMMdMBTC
	qYflJmmsrtosZ0avhSWyrcNT7uILE8dy2DMR+ErFf7olst4XvrDigkHD136eqh3E9kC5dFnK7DS
	ZHwxEERad
X-Received: by 2002:a05:6a21:7d0b:b0:41b:3e36:6179 with SMTP id adf61e73a8af0-41c5a710d81mr2142559637.23.1796801858860;
        Tue, 08 Dec 2026 23:37:38 -0800 (PST)
Received: from [127.0.0.1] (ec2-54-184-168-44.us-west-2.compute.amazonaws.com. [54.184.168.44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17949c806sm270073a12.18.2026.12.08.23.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:37:38 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.12.y] Backport request:
 de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT
 command kref")
Date: Wed, 09 Dec 2026 09:37:38 +0200
Message-ID: <179680185802.1191.7296202344396469524@gmail.com>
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
In-Reply-To:
 <CAH+LAqQKAp2sex4F2CBb2S00Cwgkkhp+PPLknv2Aj-+5LL5gTw@mail.gmail.com>
References:
 <CAH+LAqQKAp2sex4F2CBb2S00Cwgkkhp+PPLknv2Aj-+5LL5gTw@mail.gmail.com>
 <2026-12-08-1-daily-reply-0002@kernel.org>

A measured note on the impact of the backport requested in this thread.

Reproduction: vanilla linux-6.12.y at 9d1a0a88d90a (6.12.121), dummy_hcd link,
in-kernel usb-storage as the host, KASAN build. The allocation is in
usbg_send_read_response(), the free in usbg_release_cmd() reached from
target_put_sess_cmd() in target_complete_ok_work(), and the copy out of the
freed buffer happens later in dummy_timer while the IN request still points at
it.

What the host actually receives, same tree built without KASAN so that the freed
object can be reused:

- 2000 READ(10) commands of one 512-byte block, with a second block carrying a
  known pattern as a control: 1969 of the 2000 responses carried bytes that did
  not come from the backing store. The pattern block came back with the file's
  own bytes in place from offset 16 onward, which shows the data phase had
  copied the file's data and that the buffer was overwritten afterwards.

- With the device side keeping 512-byte objects allocated in the same slab (a
  user key: 24 bytes of kernel header and 488 bytes of payload we control) and
  20000 reads: 2435 responses returned one of those objects whole, the first hit
  on the second read. The host received 24 bytes of kernel header followed by
  488 bytes the device side had written.

- On the KASAN build, where the quarantine prevents reuse, 1979 of 2000 reads
  still returned 8 to 16 bytes of post-free bookkeeping in place of the first
  bytes of the data, including a direct-map heap address.

- Control, the same tree with only this patch applied: the pattern block came
  back byte for byte and all 2000 reads returned the file's zeros, with no
  foreign bytes at all.

So a host, which is the side that drives a device in gadget mode, can read
memory the device never sent: allocator bookkeeping and a heap address on every
read, and whole objects it can shape when the device-side heap is arranged for
it. Whether that is enough to go beyond disclosure depends on what else the host
can arrange on the device, which I have not measured.

Nothing about the patch or its applicability changes; this is impact evidence
for the request already queued for 6.12, 6.6 and 6.1.

Thanks,
Ibrahim Zain <zeroxjacks@gmail.com>
