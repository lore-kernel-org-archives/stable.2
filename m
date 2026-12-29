Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515761;
	b=UPU4Wi3d8z5+z04LNe8SyhE2suRRA7WRQAPYvPbIFdMxX4endvLZ/+zpFEHwk0gdk64k
	 aFV9+r664xScONevlZKxkT2eh2LpU6ZVg2D1fwkQJre2+Dk1kh55Fz8mEcw6NzpFG3BVy
	 byRviLRKVpxjiAlVgtJXAY0G4mu03BoysekY4xqhd4AcqiNzp7r64WCUcARCsvdQ02wan
	 Ycsh2sZHdRf+EWw0wzbEfoE0Lzr1dk5Y9A7LJc087tP/M1T2OlIaQ69gUMQVmVQdtFQ6T
	 6uSMiVTjsfvUiY1uCZRqorbvC/AJRH+vhFb0RuTUx8tpURIv/frpT+1ErN4tMr5s5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
	b=Oruz10cJLGlMrZ0hxvmYx2XfzZtRFNNxp6mUY1F1Iqe8wD7VfLpld4bmHW8TuAQEi7lg
	 FSQ+8Q69Ol7Bm25mgqSkUvLQDzbXy6X44MZinAantJ7dhvDl5wjTpYAMZr60l7sekiRtY
	 pkfE7Qv1/yMHMd1Evn/rkzzA8AmUbLMMjSKR3AVzUM9JIZfCUWxEqygYvc/KPwEAfkfX0
	 cVRQCkA3uO8nR9tYA9O7nAUn1L9k/vUH1LVTnpVOhnQhSOwZ0Dno7JHDWgoIfqAZv7ONH
	 W6xEJh5T5fb/VG3lKHl2HGv6xyTAAlYTQmgmo/ztIFxiH2sNfRU0sudL1AnYK5d2Y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=cgWp1+MT;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BC4606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 03:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=cgWp1+MT
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56225046fb7so21721401cf.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798515759; x=1799120559; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
        b=cgWp1+MTTtY/EzX2+EibMwuEjxC2jHlNxlzA9M7e3OVlLOCUlEdVCeHSTdGuU+heOq
         i02xHQaKblg+sXbZKO2f5gkyTu7ok6pjT+4cq2hu8a36A+iUyWHf6iCR2jkQuRiDXaFZ
         mW5TSM7z70mzvoFwDQlcxtc4zQSPmNOtMUYDZj4XepAKdyeYe6xwnRZnVpffgLJm5k+/
         AeHsBnrTAf/xJK085Tu/sI4OKx0r8xoupP7yp8LvstlJxK/TEjfmkltC0fJvXMRazqBp
         ay4K4ea84PlWSL8Rv4smBJw2XvVS9PWL8VAB41OtL0E/xEtVuM6bOfCpaweLKyROiZOz
         chZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515759; x=1799120559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
        b=QX7f+KmoCwicV/A9eP4j6wxbrmWuNVY25ZbCjiVWLG3KhjWj5RHd1jp8dTNFRy9x/4
         oDu35YZv2r41mvFR7EuAyo5PdOqZenTllsXWewrVqVbndaE9I1QKXixFAvsGMufNIBNC
         tQjlXMIHFO00S7wlUk+DjlwKY0QfRSWql6iD+mA895H26EO38EKpnqvYBdh456pRMJ5P
         wF9iWRiq9R8X/HoPEX6Xcc/Ciza+X2uOFAhTaXrVFkTdW1kTpcFyVvBfFM9TUnz9wvro
         Ir0BU/TAxuF1YdUnNjLqZClGVoeRgilOxupmYwllUEleK1nX7CyclIyIzIbN75AVZy+w
         LKfQ==
X-Forwarded-Encrypted: i=1; AL+hErEnU1Uoi+hLLJny+1wuPjt/inRt+9bf353BaIrOMM2QgZJsQVlxw0z6DVqwNUuCi7ZcP+BQwIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpwqjN7YBvByPPgkuYpX/oEEeaP97hVP6baQ9YQ1QdgmhQJc+p
	b8OFKUCXVV3gAnWR4SNc1Pqg5DSoVj8kCN6d3fShHs8grvIPwltsHL+t3FjoBq3naA==
X-Gm-Gg: AZFdTZcsfixikW+UligD54TY+aDj2qAbI1yfrDvaNMayMKMD7L6XGg0c0rxvPVV67ye
	zoNFCmc59z04CqgkWT1lLGXlUalISSfNOlwoo9U7iZKiM4xJNU3ALw+byPhUFNKOiny9y5c/ku+
	xbUejlhUDbm+H/Of1XpoaSRlmvVZOpn+txUWP+SU8692pC+cs05zQmLRwMBkT+E7F5NDrZE4kKe
	LVo0i9JGXR1tJSvykp1OJMWLI/SkX2OhBXqFfTo5a8kFijoT7vACMxsYFS6Twp3GrSZB5EMtnJK
	g6zharRFvRcfiCqm25hXD3BF2NmRSQTCchmgFLGv9fXqN3Au5mkzmk8izEzpwRzcLviP1xxr4Ai
	08AE8InoLsFYxc/dGUk0hTzJiMAvEw5C8dSOIh6qhQZ2rTdVh5KOhS+YUeHTBlql1rgw7PIeMpc
	HgUstwB8skUwWwOBddr0MGzPUeZc03MaWhbfC7x+CNmi3jOsMrpQH3xZbP4+rsbGWQnLNyoPgdl
	RaJc6K07DyYSsiTIZ4duUwRjSx21A/K/KH7IlWs4S6tsSjJ5Z8/LJKaeJaofrdQx0NEs62NpYa2
	8a50c2utiAJGbyk3i+n9NuGTHmbKH7jU0/ViQuPwAIL7v71qjvI=
X-Received: by 2002:ac8:5f51:0:b0:560:7951:384d with SMTP id d75a77b69052e-5608f478454mr356669341cf.33.1798515759411;
        Mon, 28 Dec 2026 19:42:39 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm243056861cf.2.2026.12.28.19.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:42:38 -0800 (PST)
Date: Mon, 28 Dec 2026 22:42:36 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 0/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Message-ID: <0ce843b4-5fba-4656-a481-8a6e0e26afc3@rowland.harvard.edu>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>

On Mon, Dec 28, 2026 at 08:32:53PM +0900, Jing Lin via B4 Relay wrote:
> This series fixes the ep0 request lifetime on unbind, setup_abort state
> races, lost completed control-OUT transfers and control-IN copy races,
> event counter underflow, and the const cast in gadgetfs_setup().
> 
> 1/5 tracks active ep0 requests with separate dev->req (data stages) and
>     dev->status_req (0-length transfers), removes dynamic ep0 request
>     buffer allocation and clean_req(), unlocks dev->lock around
>     usb_ep_set_halt() (guarding UDCs without ep0 set_halt), protects
>     dev->gadget_registered under dev->lock, and dequeues and waits (with
>     a 1-second timeout) before freeing ep0 requests in gadgetfs_unbind().

This patch is getting more and more complicated.  Not to mention that 
it's ridiculous to track 0-length ep0 requests specially just because 
some UDC drivers are deficient.

I think this entire series should be put on hold for the time being, and 
you should devote your efforts to fixing the following problems in the 
UDC drivers and the gadget core.

First, all UDC drivers should call the completion handlers for all ep0 
requests, with no exceptions.  Without this guarantee, it is completely 
impossible for gadget drivers to obey the restriction in the kerneldoc 
for usb_ep_free_request() that the request must not be queued.  (If the 
requests's length is 0 then it's not really necessary for the request to 
be complete when the completion handler runs, so long as the UDC driver 
won't try to access the request structure any more -- but it would be 
nice to wait until the transfer is complete.)

Another thing is that some UDC drivers may not implement the 
->set_halt() callback.  This is also unacceptable; all gadgets must be 
able to halt endpoints (ep0 at least). That's a requirement of the USB 
spec.

One more thing: all UDC drivers should allow ep0 requests to be 
cancelled.  This may be less feasible than the other changes, so I would 
not give it as high a priority as them.

Finally, we need to fix the race in the gadget API between queuing a 
delayed response to a SETUP packet and the SETUP being superseded by a 
newer one.  I have worked up an initial approach for how to do this, 
with implementations for dummy_hcd.c and inode.c.  Ultimately this 
approach will have to be implemented in every UDC driver and every 
gadget and function driver.  To a large extent this should be doable by 
an LLM, although the composite driver will prove more difficult -- it 
has many of the same races as gadgetfs and some others of its own, since 
it doesn't protect all of its key activities with a lock.

I will post the new approach in a separate email message (starting a new 
thread).

Once all these changes are in place, the patches in your series should 
become much simpler.

Alan Stern
