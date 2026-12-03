Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334958;
	b=utg0joxGjgQn5xOYaFECMrw1YmJh4n0WuMSV8dpK+drI0uzP1icEmnR54mEEiG90tKtc
	 saB8e1mwVYbiT5JeqqG6aqd3BgGat4zeEe9N1iZq83S/mVqslzxY3WGympyzw6j803jkV
	 72J9HSIare73LNesyfBSJUIKl4dbB5V+fvcfB8BmmUeHveBihuyKOmWHrXnGl5BTkzh2q
	 vsQGXa9t7HvE2KCE5KJbfGq/Ll47V+9a8VRzgnAFEl8NwqgSOBRgolqzmsKwG1emJ6bi/
	 Of9l/1T9lxIYwdOpdfQrjCNhqLdWEvyuKhTdJ2ekFyRIket07ghJ4cm8aXzOCFztlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
	b=p9vhp8ZFDtyTXWJ3ULIy97ggAxq51hu2IfsLf4InGJa5Ec7wKCfudNXiCPD3ZXLafrNm
	 8TLcfvTWsu+3QF9+d3TLWa4JIzK0T3nwXVYsQeWrTJm7TN59+lkdv5vuJmmNLbxmJD7da
	 8Hsk2sp3QhbWlKrfw0AzQT6putrkI9H+UKNqMzj/YqeZCoKnatruOlWDfVZGI2EUhpEI+
	 fKhFpitC/JPMTZpKi0HEXqHWTYU+S+WD/1/L3VI6XSV4zBCfwqR+YMGwVyb7Cjcm3a3ex
	 JM8M0sSVaufJi1IYhlzafDRiTSAxswvF7WOCv2BGs8VE789Wp0u1iKpBN1s/kEKSvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920DD606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 21:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71ad76c01c1so260229eaf.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 13:55:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334956; x=1796939756;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
        b=dh5lJ6URBkU7M0L85t+J/koelXa7GSwujmwhP9SaOf/rErKOL+OPOsNJ0ItbQg9wdf
         tiwjrD4P34m8UJ095GBfV1RpQnKxpywyq35SUvlMnRX6HoUjeg9f3wjLUEplQYspwpwV
         vKFLeiFcwWBOG5UE6ys0g9cgmv6MV7aJ4rpS+NfNBmkl3g9I6pUZStfiqK6HjQ6GcdK3
         JYUcEPWryWPDZs+rgViCHFYTKfbGbkyZEPpveeIdCqyqeNA1VdNkDtps6u7sCS6bwrQA
         9PPqS1MfqK5eX9NfyNgif+nBmShXDLoHoh1btv5F+k8ch1Xp4yDZxAq34KiPGZeJPgiS
         IyUA==
X-Forwarded-Encrypted: i=1; AL+hErF23bYa390KOTbapTrBsOEvWE+flXk6SvIce4hXGH3Ch8AXkjjFB59y+P0sTvnUPrKd6ite2I8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vjQSnVRmqiw1lprjh3m5Mvz+pfA6QJHeauXGxKEJXmIBNHyWE
	dN1JfhjvobyGQSioQu84NnM7J9kbJVF9m73ieYDPsiG9e6O/HQhhGB1bHATrd6FjwBvNaDbaYrq
	0kwPwM+jBVMVBKGy2L3B8wlsdobOUpxhT1hKyCTBFthsEB11o/qzwXbwMYos=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2384:b0:6dc:99b3:2edc with SMTP id
 006d021491bc7-71b3959c820mr33930355eaf.84.1796334956682; Thu, 03 Dec 2026
 13:55:56 -0800 (PST)
Date: Thu, 03 Dec 2026 13:55:56 -0800
In-Reply-To: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b11e56c.d903dc2f.c40c6.0001.GAE@google.com>
Subject: Re: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
From: syzbot ci <syzbot@syzkaller.appspotmail.com>
To: linkinjeon@kernel.org
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, syzbot@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com, zhanxusheng1024@gmail.com, 
	zhanxusheng@xiaomi.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git

Patch testing via #syz test is temporarily disabled.
Sorry for the inconvenience.

> ntfs-next
