Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667342;
	b=PR+50sDJ9cTi6W12TOQQCwVRrqnEMEm6FVMQSKNzDsTeHCsQYw5OMVW2Z0XgffM95rQ6
	 /fW1Bc/BGNGWDGpfhNJ6zm3S5GHy8VbW/VmqEWNBpCwg8f9besslG+30dQPJPWEMlaERd
	 OMC88cGItVO69UpXheeXIyJ3DaBFqLcHuZ41dtVMH3nW8GZ1pVtlNBfSi1zrGW4s2k+un
	 4eP19zYc1RYYIat0Mt5oklKzPe7iZm3r1dOJRxB1TumiSLS5DmHE7y+2rSGYvHROTjhE8
	 t3I2nAQd7RNM7zrMHxQfdZYyhxmCMpgIkdoMREwonoKDgFDy2WOMCcUCtMtIyl3CSXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
	b=22E2v5ezfYzTW92X59gvK+FzViItG5p4MNz+BI82GOdfZxmSBtsFr66F6u8HeSUaXCIF
	 Jc7zvv5ki+8xnZ4DmuLby81xPgXfbALf6vxnceRjbQi/3PEUZYzhCFCJr5R42Zm+vRGzN
	 wOQtHkbw/FWOSPwNe520mJbhyU7Dtgqb+hx0UuAEdSSaXwwo7peZaNYeL5KDvCp+ZdLkZ
	 eVAjPYXRqXoE9mxd+BrGIWFBijV60FoD6KgqBZ3i5E/wWi43+jiUqVqGi8z/tJC3Zfxlm
	 tLmII6llYVc51BfuJbmQOQuHdNsLdU3Z1mmxzCXnfs6QCiobmRGa982+DRvVSPKkPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mIF+/MMH";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04D1606A330
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIF+/MMH
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6030781c88.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667341; x=1797272141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=mIF+/MMHD4Ea5xjrfR+l2M+l4JTIY23KWVhXsQwQwrQWjSEpyGmX+gR+Ftkjcy41NK
         sf7/FvmtYMUiELtnF1v7GSzUIadgsWNXVUybzZ05ocEfcZNGaJIRCHCHQ9AvbE3rO5t3
         X1aH07XcLuJoN8+6FVvYhuF+jPAl4fcmMOmtmbxQftY0lYprHuKI+4e8BO16mgzvrcja
         Pwg+JW642TCRdh+swNTMidGQslA4cD+Zp9kBNgQRz9SH57WU0y+zELkFhXM/lWA0Bjya
         sFxi6FiIGsMEezybtF6DhQ4M6a97+GmjvGzeKop6bKV/M3dgPRMZs5QnxveTdY36AvDz
         85Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667341; x=1797272141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=MnagXBdHfEbvxW8OALZ5adDGFXuFuis02DhHDgMqKDZygrjglV83UM0KQNdNvDAPUY
         Li+AYguPZYxiWRrrCZOvirFXAZ4dIbUo0aSS1AN9hE6XvP2TE4usflLjnwz20bIbQBB4
         +0if6nbJQVitWtUXDihv9vK1oDRP7ugOuw8bru0jYI9qg9EXs9UytyszbGjMNPPSNL84
         ReSRrJrtJq8uqsrVXYQDQ4Op6RyR53zWYwfROOhqP+6IGUtnTS/8fJwraRqg/46UStxg
         9StjJtd6iSsmoICt44kkHJ6ATahMaIHOclTujVC45mBCl8Y9RaJSS5xSqF4AOQws68dl
         hptw==
X-Forwarded-Encrypted: i=1; AL+hErGC6psrfyJ/k6Iz2rsEn/46WfSF+szqGtsYDv5YiWNjsjIPnYQNedoaygHiP/GiEgnlQSOvl2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z99u6UtS0s8iHGAMctIoDcK2IDF5jjqIEmJNR9g6uTRWaJCtMa0
	ZgSOYidkqdxQ6XkE3LuhEeB3F29ymhkpv8qBAu7i9HDDe2i7789dS+xf
X-Gm-Gg: AZFdTZe6SE+kvQi0t96+2Q0t5aQrF/1ShkzyxwNZJ3C7SzLske7c8nfR6rkdATUy/uj
	hmwPVKujgVFpr6H5KSoHiWEqJtDi4cT1A73MV+k4kDK6h6qGcQBR06Jrbg4CQ1lS/uXCYmE+IoZ
	sp0cJAUy5Pf2e53HR2eR5bhlBwUZl+AzUIQ0ddrOt7fRidgCxvAU+A534skRTWlaRv2iGdS7LVD
	+qvW8UX2pUmLECskpu5z14fI8zE/uC8f1QAkVtsmVZx8c37ZkCqF+S5kZxIEwwXrLwk1MIvaIEk
	4VyDi2a1kauagPWH4V6NjPL8jailjeTh7i8CY89aURiOIId4zj4Dyfc7MBlUryTTYSQ9hF0V3YF
	nKVdYL698Mh6jJ3Muicg1SisxORrZ9I33Lnh5wFiceDJpz0XpIqgzJjcSuLQeBan+JjPMtz+kIM
	GxHDCRuKlCXHiH/GVICjfj3U9qdhEryyaZcDswb1t/3qePrQ0ildaFfN+owQQscpH2S4xEjGu4F
	RwvMbrRhVsW4zOv5OxgS3ySwFKxMR7HOZCylHMcWa3o0sRFtvX2Y6M3SsFTiv8Kr81cMBmbDBhz
	gd3WOn8mCDhj4XkCS3aiEvChPdI7YpWj5JE+9RG7s9Oy+bFYXNZZ2ZqE1jNsJiR8MDw=
X-Received: by 2002:a05:701b:281c:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5d70647c7mr9785279c88.4.1796667340621;
        Mon, 07 Dec 2026 10:15:40 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm35471925c88.15.2026.12.07.10.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:39 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	linux-usb <linux-usb@vger.kernel.org>
Subject: Re: [RFC PATCH] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend
Date: Mon,  7 Dec 2026 10:14:57 -0800
Message-Id: <20261207181457.3668122-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
References: <20261204185010.1687331-1-praneethb2002@gmail.com> <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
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

On Mon, Dec 07, 2026 at 12:17:58PM +0100, Hans de Goede wrote:
> usb_enable_autosuspend() is just a wrapper for pm_runtime_allow(&data->udev->dev);
> something which the btusb_setup_csr() function already does a few lines
> up without locking and you are not fixing the locking there.
[...]
> Arguably the whole comment on usb_enable_autosuspend() needing to lock
> the device is bogus and should be removed.

You are right. pm_runtime_allow() does its own locking, so the comment
asks for a lock the code does not need, and the patch fixes nothing.
Checking the code behind the comment was my job, not yours. Sorry for
the time it cost you. Please drop this RFC.

The btusb series "Use a PM reference during QCA memory dumps" relies on
the same comment, so I am withdrawing it as well.
