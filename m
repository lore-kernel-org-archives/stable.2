Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833114;
	b=QqfJvgx5p2ttxGo5U0YhXbZZ8UW/n23DG4yjQ5t03eg3FaLqLWIY/YVYHpYBovh5GhOA
	 IBrB7llHgMEidKxp/KXXfuhYLhjycg37Ea6DSGINab26nJLWskhEFCmU2NCBGhJxEVDvd
	 sJllV8Sds+hkFa1CMhOxgFZ8I2FL75zhwk2VAuNPRjhnoCYOnjgnoQlilLtWIH4ggQg6n
	 UFF9k27FkhwepskmenxfajCCbIgIUp+v4WFfcv8U5DavpjQEfo8RpleiKugnIbqF1yODF
	 MNzUApnOoPvN9WEhzKEK0Jt4dIDj0zWwMWhnfmZ+wDEG8gQkwBhpjWq3IQKPHKEwI8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
	b=WFUUv4SSfA7CVfEPm6lYF7fizKIEinLXiTjH3p70sPrr6QrJXBvSP28GWs7mQsNG0O0t
	 H5g9eBDi++X2fb/NiVy8pholrXbpgvvAJhdct8lTXiO67qPtAPiSWIb4qIDRjaTfdTsFc
	 nXP6TUgqPM9HVp2VshLTSpTriPlLU3/zhHNhLcdcbk6Eb/pPSopxMHmhWwZD/4tTAwjgV
	 Pd9/qD85/BueCJj4TPvwHw2ph8QKXbTK5DfWV8qVwdng04MntZDxsz5OoJmNLq/I6HDPV
	 463CnpcmBhOOxuIAisyY5kVjXG5AIhYuDSWd/UvMyDv4isDEdGfbuVXoM2gTiab4nEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKrqzFVQ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFBD606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKrqzFVQ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so4573034eec.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833113; x=1798437913; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
        b=BKrqzFVQ/3qpI4EifIiwfpiTttvvdbB2KcoKs78EgvEEkfzmzVHwenzKdVaE7HKuHS
         kyocY55yOGVa/duAzGr+Y6ZidXCGaxIXUodw3H9nSX44Aj4pa/AzhU5LKLAcdudv9brB
         o5H82xOSGI6WRh3K/g3Sa1CZ7cXAoHFOjNUVqDiosGMLPr84XLh9+usbuYxg4WKogDqj
         rq5Rzo1lKLoQb0d/SRadE4mfMIdC5uXdjFHgWMU9XUQQAHWR7+/vXGYHS/3puog6MoCP
         DwbGMwmqbE8r1bLJNhk5ZJ7U6A+63J+6GPldqKxTD36jG6qj2DQScgOySN/DKbxF5gn3
         xLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833113; x=1798437913;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
        b=jh7QMQ0JukZZnxzBMGJsqhyaHYdpxJeCOWEJ60Z4GnnWtgpp5YEiObHFk/xUG6bAyD
         QoK8R1jHBpi7nLqV12Rc3pvyrrgzM6Kpab5NvMrZwYamfvp8TGtn6qxGs9IbEBL84k3k
         +nFhI9YNoNYvLIALbLnEtApWMvU4JCxeiDMAmu8kAIvDGdqAtlF3quHsShp8B8tF39/Z
         4dczfjIbUY+hCXEWFYikKFAu4oPKC8Druy/y2sIohXYDS0Ayvf6O9mH8SoRKb1eKKHvR
         YiquXHVVzzjOqj+QOU8+EuakVN2morKOGBpMcTzI/xQ2nIrcxuf1hs0pz6L3uTglEgME
         S9AA==
X-Forwarded-Encrypted: i=1; AL+hErHGMoKJMkbV3KknUcVJifxyooOodLLxCMpAV8dQM7pgrlVtpj6ozF0z1JvRItYdH0ooh2Yua70=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE2haDsNmsnSlY7D6H5RCblVJmDmYJbhIDLQkSTzaYjzlhAiD7
	rbC6gNCZD1jeETAK/AX+yLj5Ja5ruc1IrhGhqAnhRpXbtE/6dv+MUocc
X-Gm-Gg: AZFdTZfdTRx1f+zsHkL3Xmxq3PyxDn5owoESkTLiaxLfwavbmXsegdx6fW95SzCnFJa
	clVzROHAIpEEo8Yp2NsHwP+lUd7yG5tFMkxeWsyYY5TQ3Aa6+DMybN8DzxMqL5DcyqiZmIhzs3Y
	XYc03SZTe1hWFDU5U3N9bA/1Wss+vyTl29mMOvHzyX2NGFdbuGnCQi+DZkvyMzj/+JgwWCZBMBY
	FaaD9VU/NXgwJRXSVnviOUHSC1COv75gpk5r+0lJUP9f3C8P1M0ZiM5jHTnM9e6L7gpJrVJeB06
	1F0YYcI2WInUEOJ8ZDqK658dlVMyAzxgwhP5LLVbekyyEVmRAVN7D0xD29M1fI++9j/e55pdCcj
	Z9GXK/shB1L9aL5HXrUVJqDRuvJz8O/wzsQ0TxONxdDn5Sy/VxiQDA9M5VPcp76E+zCgz9tHKhl
	P/d82OEgNZ575PbmfRAjhFFtCdbqduYjoOUIy+PYLN5xJrGsudIcq6W/XF02tnF1BiKz5WKAJwW
	sjDrdI9IddwrDO0VDAT01r/pslKQEgRwJtHahwQYafnmXi/OwV1fsn4XMMlMtxfHmowsJ9kmLtk
	3c821PbQAzB+8zox0HEnjC182AFK/2ttLzWB//EctotEastjD7okc6lMBqr72A339tQKDzyh9IB
	4eaONKfYMq2YQX80=
X-Received: by 2002:a05:7300:545:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38a9a3adfb8mr10244511eec.22.1797833112706;
        Sun, 20 Dec 2026 22:05:12 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a39374bsm21587021eec.25.2026.12.20.22.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:05:12 -0800 (PST)
Date: Sun, 20 Dec 2026 22:05:11 -0800
Message-ID: <324b70e749adbbe5ef17c000013d4c89@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: me@maltehorst.com
Cc: Malte Horst <maltehorst@gmail.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	yaoyuan@linux.alibaba.com,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Vishnu Sankar <vsankar@lenovo.com>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on ThinkPad T14 Gen 5 AMD
In-Reply-To: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Malte,

On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> On 7.3.7:
>
>      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
>      input: PS/2 Logitech Mouse
>
> On 7.3.8:
>
>      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, 
> buttons: 3/3
>      input: TPPS/2 JYT_NDT TrackPoint
>
> After an affected resume, the kernel repeatedly reports:
>
>      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost 
> synchronization, throwing 2 bytes away.
>      psmouse serio1: resync failed, issuing reconnect request
>
> Unbinding and rebinding the device restores full functionality:
>
>      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
>      sleep 1
>      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
...
> I'm happy to provide additional logs or perform targeted tests.

On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
reconnect handler, so every resume went through psmouse_reset() and
psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
which does not reset or disable the device before issuing TrackPoint
commands (and skips trackpoint_power_on_reset() on non-IBM variants).
That would also explain why resync-triggered reconnects stay stuck while
unbinding and rebinding recovers it.

Could you please capture a dmesg log with i8042.debug=1 across a failing
s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
can also toggle it at runtime via /sys/module/i8042/parameters/debug.

If you can build a test kernel, could you also give the patch below a
spin and let us know if resetting the device in trackpoint_reconnect()
fixes it?

Thanks.

diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
 	int error;
 	bool was_reset;
 
+	psmouse_reset(psmouse);
+
 	error = trackpoint_start_protocol(psmouse, NULL, NULL);
 	if (error)
 		return error;

-- 
Dmitry
