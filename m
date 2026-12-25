Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218217;
	b=VbVxenDqkaXB9TcYMDU3sKxRpGXXytPVZXVsjmUuj0Dux+IUUSySXUCRXzmWCJGnVWmb
	 uD+EAWUBkOAZnFJbS+BAoyrFy5G229NWcHsf8URvpxtrRgy4iLpcVpXPBvMjla1RvVZbh
	 6oyxUal1DReMSPcNY8OxcoKQa7kpzzbWs9qbT/MZK2rJSyQRuczo1tqtQqWSG8u6qW3WP
	 91KcOjmsi82agqzyyG3vnsxaEnwi7R1dQ1UIczfZRYUb0DYXASwRXQqIjuXUf9lEpyQqY
	 oRTkkXq4HpdNASUPe7iaL20QAcbm9uSmxf1xpfER18vr19SJdA9I1EWeKw7oS9F977w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J3Au7W9Rab4F8gdE1OZuidw5VLxonzI1GgpD+FCH1kA=;
	b=MtGa0uv+yTS58WioPgxQDCQW5ZgksoQ4bgFGtEseNjQuioUjDZviituRMVptpozghJKv
	 f8CEGm4jG7FydvmqxZWWiezd7UCm31cnXSvil4/+RiLxUv8EEFEhGjPb0oY5KQmi+EJHQ
	 nIw6Dzi5neuHfVvEHghPQi2WT+xciYesb3LEvsT9lgujvMD96wgW2kT6q4k+Q4M+GbYRX
	 xWuQAIUQAttBftUi92YgTnhNPLfiKIOSuSBYIU7r/0dqB4Tp2gmQKoaLMe211Oxfusu5U
	 /z4JGqBjYLTf+4AQrpvUEtJgD6bq8sv+t9jT0SyHiZDHsey7M4DRLenyEqW7wsC7Udw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy8hJ6GJ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D75B606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D75B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy8hJ6GJ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso6610809eec.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218217; x=1798823017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3Au7W9Rab4F8gdE1OZuidw5VLxonzI1GgpD+FCH1kA=;
        b=Oy8hJ6GJEaVrH/83awr7TZqg3iR/ZvgJRlUfBZQX3X3NjszL6loBCVnami7m1mDQsB
         Nw3nmI3eCYzj2kSgeqfJHbwhh+BCcNa3gxHLF12f6sAIe1eclC1kDmwqNI1DIw25XnkL
         8xGhxyxgHg57RL0lZ/YN8kaYjmclJg8Ko4crPhk9XF24RTpb34QLU8s+CS0QmcD0O0EQ
         G/D86FgH2sleydb8WZDlyHCpGs7iAhy2ud9PNnwpNKKWWTtG62nCg68PszvNREOI9eT0
         4gVeX+WcK7dyaFRHAZOaZq2pqmNzXUvWz63yUVUqz7UKl0CZY4Ry+V5QRmU68EPuRV9p
         rItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218217; x=1798823017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3Au7W9Rab4F8gdE1OZuidw5VLxonzI1GgpD+FCH1kA=;
        b=UqRK+C4kz1DR07d5TbI/xdbHNxhAYAZuEzMWn3Tf7NCelqOytm73de7rwtGsCgv1gV
         PM7sukTpVmIy1wIcPNHjt0Ikmwohq+Wcn7Pipx8PpbBlqAp1ygEULK6FdtbQTpyO7Jxx
         0VL6tp3LfjK9rKH+m72Q5LCK+PzUVvMeywLVB/zn5bEe584mFhj9p7DHMMPO/6MJdA/C
         0E6PygF5sX7adR0zPAnacbGNoc44jR/1FIWLXEG3Hudc8SH7tN1t4FoVbQoMRf1/ajtu
         gUgYj0Z8zwVYJbqA6SrUXgnNEnEvnq1LhiLRpmSLg98p/7aI2GYLJobmambno8hacFd9
         JQ8A==
X-Forwarded-Encrypted: i=1; AL+hErGss6Pb0BvUcUPmsPbycWBSWaWxzLtUo3zIFMDCsr/JFs9I97/yy2CEkyLkSZerzJhOKttNBKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvzin1HJnhgrU4h2Ie/u4dtysyMhLXsh71hQQ0CY7b3v8+nsxS
	lm37h5+wgEzgcxhOcjQnjbUFR9qf+tslRZrOJ3tmZjGcotSdryEoZ1Y=
X-Gm-Gg: AZFdTZf12vlRNkz9EonjzHDosiVOAXohT7bvLxjrPqxzbr4u7rQUzC0IyhB8qLAWPJy
	0JsezJVlp5NjjwZ3H/F4gHSDlBHATaFj5/ofNbnCjHmc5ZM6uArjkDiJhnCVkLB6Zey3Yfq7T/r
	cPpLEu6JRIzdKO1eWeI27D7k68etZ3H9aS70zI8+qbGg5UG3HO2qcDderPRuaE9PHq8RxNx74J7
	K4u+cQ3wEwA6qttXBwNsXSZJZrzKhoxQwbk53DBASrFNkxREbeaWisL5hfpttAxsD4ejq+VlRTY
	Oieg1UyTcsIjeghVySCL1tpVf8QNY3O1BOU7KNEUha1GIPdrOesJY3PSqIIac0kvgLsAMYWXGAy
	m1VOzhJeaWAfxsUsecDZej5AtwsgYTExOF93VauN+ZBzhtEYJUb5evXAllba9N0dNjDYZub9qZh
	kduYD50mPmy/Fvcc/qpbt4xfP9stjcBi9Bp6MJaWOS+qUcqBlSgu6FXCOzs8rS8xSqSa5NxZ6nO
	j1Y9B7Rw4zJfvP6PZW8K7Kjocui2VzDWPrtP+q8uozL3UrxVXQjao8UZLMDVa3yAaf//aCOqe+V
	RQfj273Je3kFEkI2nwtrjPakCRlC005BG3kYdCMBMnHCutf3+avh06IneW4=
X-Received: by 2002:a05:7301:9f04:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38b18344eddmr15637502eec.10.1798218216210;
        Fri, 25 Dec 2026 09:03:36 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm31302827eec.16.2026.12.25.09.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:03:35 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 19:03:33 +0200
Message-Id: <20261225170335.1019-1-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This replaces the single patch I sent yesterday, "usb: gadget: f_printer:
return the request to the free list on disable", which I withdrew after
the review of it.

That patch put the transmit request back on tx_reqs when the writer
found the interface gone.  The review showed that the requeue on its
own is not safe: printer_func_unbind() walks and frees tx_reqs without
taking any lock, so a writer that re-adds its request can write into a
request the drain has already freed, and a requeue that lands after the
drain leaves an entry on the list of a printer_dev that configfs keeps
for the next bind, where it is later handed to another UDC's endpoint.

So this is not an extension of that patch.  The first commit keeps the
requeue and makes unbind hold lock_printer_io for the whole teardown,
which is the mutex printer_write(), printer_read() and printer_poll()
already hold while they use these lists.  Teardown can then wait for a
file operation, so the file operations must not wait for something only
the interface could deliver: both wait_event conditions now test
dev->interface, and printer_reset_interface() wakes both queues.
Without that, a reader blocked on an empty device sleeps through the
disable and holds the mutex that teardown needs.

The second commit fixes a defect of the same shape on the read side,
which I found while doing the first one.  printer_read() holds a
request in a local with dev->lock dropped, and a disable during the
copy loses it the same way.  It is not a regression from the first
commit.

The Sashiko review of the previous version identified the unbind race;
this series addresses it by serialising teardown against file operations
and returning the transmit request to the free list.  Rohith Kollalsi
provided a Tested-by for the previous version after testing it on
usb-next with dummy_hcd, KASAN and DEBUG_LIST; those runs did not cover
this interleaving.

This is against usb-next 190437dbf86e.  It compiles: usb_f_printer.o
builds with -Werror and no warnings.  I have not run it, no runtime
test has been done on this version, and I do not have printer hardware.


Ibrahim Zain (2):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable

 drivers/usb/gadget/function/f_printer.c | 42 ++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 5 deletions(-)

-- 
2.34.1

