Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224338;
	b=45zEii7G6J3KNpYR93biHOP1c3qOFF2KrmcA2DzM9K3gNL5JHung52SaeMOYpCPAqnXh
	 avEyQQA13fJ8IW+ssyiPzTjNucsi6xP76XDOujwAzcERwXKHzRHuuwnhjd7OtuA4ojnUK
	 ntdNH5mlz3vSLuJR4LmiCom8sG0Y6v/VjBeEMLmwbKv9ZRQKIXE5fBEQlG3psOrqw5pys
	 tI9da2jJEMsEFLgyLDQCJaogeqDTXvpohwKYb2KfAQLP2mMn2bR3zw32yT/SqUuoEA2VX
	 hS/YA6kWxFYVQ/hTQ0xpbewSK57WqOcWTeYKZCJuKQTbsn0C4/zAHCetOfZQXbLNwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B+OyUWvD7iNWVBy0vn/TOH1f64lnxivpO9pxuCgpGnY=;
	b=k5eZabUID82KsGrvzNT0YWqJHFmLiAdwQH1p/RxJJblL4HW97eh3UrBV0ieJirs5ZL2B
	 nmtjsn+dzZkA4K2eOvU90O57DIEwB1DXU/xa5U9rT5+BF/rKrDcjBZjF3qcucl6HDE8G2
	 4AeaAOpb+u3PpKl1mxt0pCJ7ruMiabfe1CSyswvdMIOm/15TVXnGiMe1E/8r3K9gaVAz9
	 6qRHNaKfb9jkHg2FgY7YngVOE3EihPyrLwpPF7lMYO81ye4DZPVBTSf3PhiOX7z1QXnMT
	 ysyibHjwRmgRKG39wFP8mTBin8WmiQu3A13sRUPq3vjD/ez4ULacbQXya1jQ9EJ1+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3yqYUCu;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CDB606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 18:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3yqYUCu
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so4034561c88.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224337; x=1798829137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B+OyUWvD7iNWVBy0vn/TOH1f64lnxivpO9pxuCgpGnY=;
        b=e3yqYUCuDh7boEBj1zAxW7KYaRR2tK4SbZFawHmY2da0QYq0JpwucGBERplIckHTAQ
         wBhvzHkPKwzA/6vVSSXZrGvKGE/OQDn+Y4Dye4RgxRDW2HqEPDi9AfeGWU8JRLefv11O
         NBD3vFWxt9DgZpohUDRVV60yEFQqy3lhlpWyZvL+6t6mMAZjARSXX/F6C/Gp3uDOL7eK
         Z4fnPWgWHuyZ2gQrWrmNxlgFVPuhGed60ytARnKX95OgwomxonhcbpnQ5tpbVHyGVd6I
         VJZ0JE0dvUAW5hbpz8w6xiqWzP/AxNjtH3huvNr31q858yXTwmBFTqdPSBbHs09ZalW3
         NNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224337; x=1798829137;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+OyUWvD7iNWVBy0vn/TOH1f64lnxivpO9pxuCgpGnY=;
        b=gl9AkX/9EAAbIzVDMoy1EaucU6FyZafMEWLbzRCoGf5j7uTQzFrOH7aQ9ph0+Tc5LQ
         rE39r16+QkqgwVvIONVhnwpUFUkzZnMMXe27m2wR1Ik+UCLBXN2XPNam8Hqs4ryLaLsG
         yM3c8GJBV4q/DlO8morzWrM8ODHr9Q/XcQJZ5gFKGR58DXNtj0y7ou4V9e2J3459+m5L
         Sh2GwoHymaDCid3u0nFxKioROfOSOs6nkmvCrdtwia2H3Z9u4cTsS0zL2rtz8PLOro1I
         zZyi5m2ppx13xXXMHgV/jiWz6KZhToRhitlQTmGHkskJj2RLsa5mYjbnZfh4KxQttFll
         WoAw==
X-Forwarded-Encrypted: i=1; AL+hErHrkDLJsus9zNp671yRAz7LOlUGex8ISl7ZKvHykrRK9zLSVuoybsRgOnAxTB2/5wxQ6j8toPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXp0pwDeaFdmYh48yMnjLwISH49ROJLrIjowO9FUEjJjKlTX/t
	cSchkZjOJuAEMGofCUP+f9RsZEcKEEi1ahaAw4hm4AttExN6fZnWRLrUkBb0dfzvedj9
X-Gm-Gg: AZFdTZfr0M88AEYdYlqGNtnhvvedw5/sSf9J+ZxtLNAUaaNmihnl8tN89zRjMsoLTX3
	NT0q5+7JIBsjGQheeM9ZGgDxQ9/j0CBMb7mokk1YSQZzFgV0BP33G91yIiKC5NaH0EoNyyJtPOu
	kvh1JlcLiDn3BCfi8mcis/K7vM3UO1T430pa8TCJmsbuW0UsxNm1v5TAJRBpGOGp6pb9irOLzhE
	+emwWGVrkGY+lFymNNpe8nsh3A1uP9UvdcjdJdtmVK37b9MF3OJTIQ3PJGx7PjlW14FlMP/iRa0
	GRB2Lv5St5k3F5UhqrK8G2QUc7AQN9XTwyg36IFobMzxzCcfvxzEB7oUFP9aGXsIQI2umptf6dS
	8UYX8Jpg/SvCJxsQjbXHoEuiwuYzqnFJjncGxcS3UFXEC9yU/Gv1bQ3H0lQOUnFA0pFEjdqDcif
	Bdp/D7wWIi/335M5Hsj3jHXG+OQ1qIW52g9A2qDETTN+vjsRg3Nfadm3C+SuDAsmKkZXgGet+ai
	jdz5pd6W3CR3H+J90zDdUreXxDWhCJ7b1MmCtlrECYmQi/pXchmTGxjnqIPI6GKruVKAWSkHqXy
	+JwDJzrHIAoWmEwnVhMbPpui9GltrVoieAG575Ev7o6QMkM=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr10323450c88.1.1798224337198;
        Fri, 25 Dec 2026 10:45:37 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm58643374c88.12.2026.12.25.10.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:36 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.9820-1-zeroxjacks@gmail.com>
In-Reply-To: <20261225170335.1019-1-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces v2.  The two fixes keep their shape: the transmit request
still goes back on tx_reqs and the receive request still goes back on
rx_reqs.  What changed is what serialises teardown against the file
operations, because the review of v2 was right about that.

The review of 1/2 said the new lock in printer_func_unbind() does not
serialise against printer_poll(), which drops lock_printer_io before
poll_wait() and then reads the lists under dev->lock only.  That is
correct, and the commit message of v2 1/2 was wrong to say otherwise.
Unbind now moves the lists out under dev->lock before it frees them, so a
poller cannot see a list that is being drained entry by entry, and
printer_poll() tests dev->interface after the wait, so that a poller woken
by the disconnect reports it instead of the readiness of a device that is
gone.

The review also said the new wakes should be wake_up_interruptible_all():
with a duplicated fd in more than one epoll instance registered
EPOLLEXCLUSIVE, wake_up_interruptible() stops after the first exclusive
waiter.  Correct, and fixed.

The review said dev->interface is read in the new wait conditions without
READ_ONCE() and written by set_interface() without WRITE_ONCE().  Correct,
and fixed.  I used WRITE_ONCE() rather than taking dev->lock in
set_interface(): the store only publishes the number, and a file operation
that races with it either reads -1 and gets -ENODEV or reads the number.
Every other access is made with dev->lock held.

The review of 2/2 said the requeue after the wait on rx_wait is dead code.
Correct: that wait is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not, so there is
never a request in the local at that point.  It is gone.  The commit
message also no longer claims that unbind misses dev->current_rx_req,
which it does free.

The one point I have not fixed is the Medium.  The wait is real:
printer_write() and printer_read() hold lock_printer_io across
copy_from_user() and copy_to_user(), and teardown cannot free a request
that a copy is still writing to, so either the teardown waits for the copy
or the copy stops touching the request.  The second one means copying
through a bounce buffer, which changes the data path of the driver and the
size of a single write, and I do not think that belongs in a fix that is
marked for stable; I would rather send it as its own series if you want
it.  What bounds the wait is that the faulting page belongs to the process
that holds the fd, and the same page already stalls every other operation
on the device, because they all take that mutex.  That is written into the
comment above the lock now instead of being left implicit.

While doing the receive side I found a defect the review does not mention
and that is older than this series: printer_func_unbind() frees
dev->current_rx_req but leaves the pointer and dev->current_rx_bytes in
the printer_dev, which configfs keeps for the next bind, so the first read
after a rebind copies from and requeues a freed request.  It is the third
patch.

Rohith Kollalsi's Tested-by was given for v1 and he has since narrowed it
to the test he describes; his follow-up names the unbind race, which is
what the first patch is about.  I have not carried the tag forward.

This is against usb-next 190437dbf86e.  It is built against Linux 7.4
with gcc 11.4 on x86_64, in an allmod-style configuration with
USB_CONFIGFS_F_PRINTER=y: 0 warnings and 0 errors at the default flags,
and 0 warnings at W=1.  It has also been run on dummy_hcd with KASAN; the
sequence and the result are below the diffstat of the third patch.  I do
not have printer hardware.


Ibrahim Zain (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

 drivers/usb/gadget/function/f_printer.c | 142 ++++++++++++++++++------
 1 file changed, 110 insertions(+), 32 deletions(-)

-- 
2.34.1


