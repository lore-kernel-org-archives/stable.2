Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356880;
	b=P+N7rmHDEm5h3FqR3f4/h40WRsL8WoZ2laAs0rSdWzH3mdPowxfqo1Bur6z2ctht2XOl
	 eYjrJonlCcZ1pNtDTQiI+JbFi8hkNKaLS3FHy65eOhHkeWO37YfuUBeSXaU4RnIHbtPxI
	 ZURKPANKr5QDSIwcXOrwupd2vNszVReu16C07ynTlXJGS9sSFbU5EnWZG1JvD1Rssrdmi
	 zh99z6hMwwzjSP6nEXnQxKA+21ae0sQ0llwN8l1UW1xEt81Jfk569nDnNOzUGqMBolXvS
	 Y9aTAn6QKq+h78ersaKT0q6PvH3xeGP2h7PFe1WISksY8fPAtlUsj5Dq46OP3GIypCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356880;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=AbGD2+ZybYOyQ9pWgRnoMWId0G5d4g/cyhXOkH9UClI=;
	b=lwz4FLGXOUNXRjTx92jGQYXeZ8ONzhMiwpphI2Kqu5SD9WlfJC389iO1OKzVXpSosmEe
	 Omb2Z6fU0zHaijTW1itmSKR/cN2EsB7QjNJ1n1wPRDZ4Xha2F15D8BXXw6ON7ZJ47O2WO
	 9aCzJMVsmCt/pG2dYaNuJkrgcaD86J3bGwNjHWjfIDktwuW613bM5L0its+RrURweC8QT
	 W4YM1+6xkwxLw40ezC5JkorOGGldDzs6YCy1O/BHP+vVk0kzGRJt3Ozcvm/ZaQlNHr4af
	 UJSum0vTwrw9qWFMQJMMvqnPEb35L4xLqTVWFktBQOvU5D9YKK7m9vx6sJuV0NgJxtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=icbYB4U2;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BBF2606A31A;
	Sun, 27 Dec 2026 07:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=icbYB4U2
Received: from CPC-chunc-XHYUH.localdomain (unknown [20.24.150.112])
	by linux.microsoft.com (Postfix) with ESMTPSA id 679A520B7169;
	Sat, 26 Dec 2026 23:34:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 679A520B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798356876;
	bh=AbGD2+ZybYOyQ9pWgRnoMWId0G5d4g/cyhXOkH9UClI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=icbYB4U2LPtCsQzyoZFMbzNfPBw+MTAo0BmFfmVdwtGtK8cemxYJpk6V1mpkooMv+
	 BQl57YjeqZt9ZwOgP7t6sxdlrvwS1HfKv2DZTC+KM+Te4grJIufkdn+ASe6kffR5lq
	 F4b/90C0OHgaDOdPqFRa8AZgktGi82EtOCsU9DzI=
From: Jimmy Chen <chunchichen@linux.microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only interrupt
Date: Sun, 27 Dec 2026 15:34:32 +0800
Message-Id: <20261227073432.963147-1-chunchichen@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <202612261630003f449448@mail.local>
References: <202612261630003f449448@mail.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hi Alexandre,

On 26/12/2026 17:30:00+0100, Alexandre Belloni wrote:
> This doesn't apply cleanly on my tree, please rebase.

Thanks for taking a look. While rebasing, I noticed that commit
fa9dd321636f ("i3c: dw: Prevent premature transfer completion on IBI")
from Rui Wang, already in i3c/next, fixes the same issue in the same
way. So there is nothing left for this patch to add on top of your tree.

Since the bug ends in an interrupt storm and a soft lockup, it would be
great if fa9dd321636f could also go to stable.

Thanks,
Jimmy
