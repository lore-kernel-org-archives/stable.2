Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305867;
	b=yQzSfcEUnvDcCydpf1rj9FGUF4jkQBTB/if9PcHH6gAIKy/183jcqr/utaxx7dDM/Lgq
	 MoU+otAr0hDu+xxbSceCtb8K5aov3a59jQ6LwDeUcFcS9je+OCvD28Qa+ChPKTfJCNK06
	 ADFMwi2NyWeXwDplWr+DbX/VIB35XlUgTWqKJTXK6qqRl8mnABdUSh8A8x7wE1EZyQXx8
	 BD6luKMW1Aaeb4GuAICsXhTaCWEAXjVGky7MdKErJuybMdFn3lgo7MnSx93S+4DOHLafp
	 YF/mYGh22J4NGybO/XdDue3IPpB2ZXgK/krm6L9Ek7hYGDO++ugpCZiOB9Q8qNJfhhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rz1mJ0kgQAsUJoLJ88RgLAdRj5/i6huM3hRXFZehLzI=;
	b=tOS7hreQBeOJjO7/CSUO672kfLrMt6WfgIoWJrQnF4WsHc46IvizwaS7Pk4Gmgj8lGlx
	 F6jx22Qb1l5CtbUKoRgtKtWhFIX2JXcDsaKD3EGa00nLGdAf09kLKM3bb1GpmePeR0jzs
	 94JGbyodumeUMttb1bInIiFu2dKwkqoyXiSk7koXagKk20cTuugJKk5ZwbOR6j+viCQNC
	 /kC9EZzp0WA7X2ypMc8fZQbv+J/tCroBsbJfOHDC/aRzwy4R1hwHOtfjze+/+YYiwLL2L
	 epDAlAtU3BFMNzMwODIEE2GDhfyoMoSpkmoP7fbUIT71Y0E5jy2h/FiSBBVomJFB36w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjSVjaZX;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211E2606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 17:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjSVjaZX
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso35118205e9.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 09:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305865; x=1798910665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz1mJ0kgQAsUJoLJ88RgLAdRj5/i6huM3hRXFZehLzI=;
        b=rjSVjaZXfeyP1PPdbM4Yv+tqsucQp85SuYB3jtVZ+bdGAOH84Nm4lTkVQmooFSeol6
         SbpSGEkofDCzZMqMpqTa+TL/XJlewxVX8S2Byl2zvIHOwkKCEfaYWRO9UuPlQKGCUL8v
         0yI5UgDHi6szark7FtFECHhQc8xbCYnXFADbnv25IwS8QIz93maQPYDEPu1gJYG/aw1q
         X4a78OG9qsj7AW8thCcdqYArJSp1DM9c5Qeqw2ndkqOC2UGxNbuCa+7rtrwmuIf4Ws3H
         Dfn4Hs+gS10bsv0GOYhkUdj5dwcg4neXscY0qlAUervJV+CiE8Jt+4WYvo1jzYG13nLB
         18Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305865; x=1798910665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rz1mJ0kgQAsUJoLJ88RgLAdRj5/i6huM3hRXFZehLzI=;
        b=c2N7PuTbdC8yi2Ti4KbRFJlof25Zb1M8epyn1t70athCvSLlRDDdMVJ4mC9hA/Pn/6
         XmMuGW84SXtduiadjhun7LP7aAjZ66TZt4UgTAoXshxyZgiHOa8gRTI0hVA21tL2Lrj/
         XEoXbzL4QBlLrmSbZdeFxrD1445TmgTHPE+LaD5C8vp8CLwynJNXjM70UUNDMToL62OF
         NAVKv4C+WsfiFMUndu/5pCeaVAjsnMj0eucAUdK655e2n3DZ2KXJnUNYbgf1dFj8BCyc
         V8cUYu/mmvzRQShnXmqstpD2yDkFpb7ZlwAbDgtSzg5DsXUmIN7i4wuOxu9CCZ/Iak3u
         e9zw==
X-Gm-Message-State: AB4q+uEChfSD9R2zgvQ+S1k8S4aitv/qwIAOL9BnqTjQUunXfKpKFdoz
	IQ4OSXfVmYX0Jgoo7Ip6RzYQOMWAXyahQCrOjxuyIkK4LFwwrDZ88w/oXFLBs+JF
X-Gm-Gg: AZFdTZeyCdRCFCNDO+ynwDvZN8q7UJ4QzdWdgkOyxcTXcj8tAfyrHFF49kWEL1wFe1i
	CfgGPIJ3AjmoqbWaPFZ4h43L1U2VLCgU46fy7iS55ATUjwfQOwHQ6and9aC34SLImEbX7tb2C8F
	jvOt7RZTh05gWRKt3Yx8dj62a6QEJQDFLQI+Jka8AWrw4YFfvP2ylUjz3ohy0Bv4cEh7MQIyYDz
	R+KxllcjxMrS09plGGMJVLfDAPZ1X26M40Zx9NqDJ+nlRFU984AI2mL/O9XPbnGAaW6cYmP3tND
	WoFdv7kyUqtu5t4bMB5z2SMrDuNkVLu8MH4PqngHJ93OiMqjJrPzeWaSmI5M8joGficnFUxs3j4
	V0rKI13RwVd2y+ta0bsFsgWDPyFOy5OGd6mo1shUfO7ru26HhtECtkdVKyenmxAqVCwl01DMrnK
	kj8oS31b1Gb26bPMzYy18b+LJENpc6b6kpa6U2IUw2jgys41aykMrWHktviVMNqDJ4F9dGVK1Zw
	F0hoJ6crryVAkWC4B0CrkEelcMUD88IM6ebCIkAx1WKJFWwpGEfV2MNDE4txgM/JoMyVFtAUfqJ
	JopSEnPQTyw7AbhaXgEgTx+pRWSZaV6p4ESNczLHaG1jMUiYoaS6cTna
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id 5b1f17b1804b1-4bf335730e7mr435645e9.33.1798305865431;
        Sat, 26 Dec 2026 09:24:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm23354543f8f.11.2026.12.26.09.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:24:24 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Sat, 26 Dec 2026 18:24:22 +0100
Message-ID: <20261226172422.1507362-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

> please consider these four mainline commits for 6.12.y.

Our 6.12.123 product kernel carries backports of the same four commits,
with functionally the same RX code as this series.

AP mode on i.MX8MP (arm64, PREEMPT_RT) with an RTL8822BU and two RTL8821CU,
2.4 and 5 GHz each: 10 rounds of connect, ping, iperf3 both ways and
disconnect, a hostapd restart and a USB rebind. All passed, no kernel
warning.

Tested-by: Mehmet Fide <mehmet.fide@screeningeagle.com> # RTL8822BU, RTL8821CU

Mehmet
