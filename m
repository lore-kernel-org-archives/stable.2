Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652805;
	b=UeO6N/IUTbcijk7MM23Jl07JEBdwZnwrLxjZBBptTqPsvjdPCE0Rg6ymbHukdMD1Gnyh
	 5imeTuIL+Vcy0q2ZmTcGTsPG0Qv1pA6DLUkF7om00G8MLjESTzHM3s3JRe8w53so1DQdM
	 yMQRKudlEfQWK3KWcRkjA4k8a4MAj/VkoJewTuPUnxBPkiDQInsmHhPiaXy/e8aujNucd
	 eEcltn4Q99B9YdRK7MWovTi2A7ZbCXiVeBRNEVyEOLeQXRJUqbYlnC4RcGO8NeslBbYJO
	 cXdTcdNzy+Lo/vpU8kbWQR1i8PDiIi0xz9qBq3Sc2IQXjgNaREAc+NfsAL6+AzU8/9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXjwxOsM6UjMYSeaWelvbqUxRzoWDU8xA+KIxQIvxZ8=;
	b=wWDcyzbwc4hRK7Vx0Uc5Fj+J/CPrPg9KW6fvHqNWtB9qWuAQUWOmEdrpy2CeTVKJsYJf
	 tlLxc/52d8ys8c9s1rXeotuGojGRr7h7mwP6z2T9o3Khy2ESfVLrYQuKsm4x2Z5U/pqkP
	 njrrBMRxIVYNdjna8Kvb321aY8Wvj7u/dgV0fZPnnf21PzXTE1nsHnnTsrLG5MBz02x+Q
	 osM5WsbPjg8+SEbwxVq28GigsZ1Fn9xer8/T3OhA10tUW8PP1wPivM8UMWY54CIP6n2lk
	 8lQhRK049S/0ld6zmkd8fyPmJvDAHcHxa5dmjMImC9NSU0fzYCFicp25Dho/M9Ektgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qSWL70PM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2228A606A691
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2228A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qSWL70PM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso57449315e9.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798652803; x=1799257603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXjwxOsM6UjMYSeaWelvbqUxRzoWDU8xA+KIxQIvxZ8=;
        b=qSWL70PMcvt2+g6C9rvJWtTAPK1KL7KeHawIn7p9VMgFOuKVLV/3x7R0e9o1amgEFL
         r24vInZ6RuIPoBhdcM3LZ9jyc/Hrlc7b0J+DbZOnxqEyclJRct194tOzi0FaEQkkkXwx
         GXamFmyvySc3Yd+AOTHObbJeWr3NeLsrDkPms3rsP2lqfjeJsXHOJzYKwirurYTQDABs
         kG0Rz7CVxJgALo10lgcT4FtFLTmI4PH8Yj95Cj/WWadOQNInd0qiq1dw54biaHbzcPTr
         92t3DEx3mdNPfiObbosScHMdRZafwqdIm7oSGloyu+VFommBxCUA+qHL3cbnxSbTaSAH
         SpHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652803; x=1799257603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXjwxOsM6UjMYSeaWelvbqUxRzoWDU8xA+KIxQIvxZ8=;
        b=xAFb3B5b2o1qQpxO/xGtLGZZ+95nXBllwI6WnA1XttMuWfbfAJyZlgKvZat2RQg6kG
         pq+5Kf5KhqIGyx6AgXrkFDrM1m7bTV3hKNJoxEPor8NQDyfF4AyfouppVrQycT9GIUqQ
         7NDzwQywzxEuP85rci9uKDPa6Hr3DfsE4j4ptbYiEM2HV7k9u/q359+cVTBO/q/pAJgB
         LiSqUkdfVADwJH31FLsIX9WUfDqo/IgCmQuMxzl5uvPn0OfOvYNKzAyAWgq3VxN5AMCJ
         iOn5R3VfFZfkOeqFjHCaatmW+2tTwCtwu2VMCw0t7buuKFZ9MRF9S6v1Ad3OAt121qdI
         TVqA==
X-Forwarded-Encrypted: i=1; AL+hErEX5kPv0HWar0On7Vaj+h7oDHtjb5sphTt7NN3vluQd7j7NRDXLweT9Yb6ZALHsPwpeMsddaXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVqpTD2Mlj/+nTo6mNt8GTXacit2NLCZ+wHfIdJI+6lJ/qYY93
	RrdEQs5dVliVvXNdb+nzrZwKLmozYBHagKeXczxVIFr+Po8XMRbfDJ8=
X-Gm-Gg: AZFdTZdZdv8H5595ZcqJKbchk2sb/EWKwKfxmM6PN3hC0vRwTyh/I/ZaAcN5NMjvKsL
	UJLveDXRaabgx4y5hQnX8hvSGhKeGItr1zfEqbuks6m6DHp1larkLZNQmj+JV7xpn3ybD1x8zH/
	5zNyVoh21+6K7NCQyGcqfjl0WMrpFMNt6JeLx7cnZJSz2f+J4MwQG3ks0xE03bUQ+m7GjOQlZac
	AN4M+PRdawoAHCg8EXE1PzKkfBkgahpQ5yvT9PIyBZWZF7GN8OL1Th+MC60x0F/mS7Loi7dkgn1
	qM+Nc0eMCEqLwJ3Eh+driZRzZrqQCDhPL3lRJKCzJycL8oUsP2nwyLLmIqLMYqVJo8/we6PUOXt
	KnClhd8hWd/NusBZ/DX1fJhSO7nqfslcIHYvZAvH+cgec832tXj8vW1rRhzglP8ARz1UpmJmVaF
	TaXTbyoCEmH3o7yzvERPM+3jkgX/pblLGSNKpL29bmPhg+QIWveeSrS8IA0Eex3INquvXQPQZJS
	95pSmTOlLggDyv6vfC9gAWqj6uC4mZfsBgw3OOjZlgt8IpDsqB6PFWfG1cH+1LKB+D1cZzpyaJQ
	Zy//bomZ78XcylRJ9OoIPCavRf9NY8UHGDGjd0NRIcv8FSdqFOK+b/xCwmnMCPFOSnn8vF/Yzh4
	cxKaLXxfunJySfArIAqhM1VU6RtE=
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr453584605e9.12.1798652803341;
        Wed, 30 Dec 2026 09:46:43 -0800 (PST)
Received: from [192.168.1.3] (p5b2acdd2.dip0.t-ipconnect.de. [91.42.205.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm793046455e9.1.2026.12.30.09.46.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 09:46:43 -0800 (PST)
Message-ID: <9db68607-0c52-45df-8c3c-1a08ca0c342b@googlemail.com>
Date: Wed, 30 Dec 2026 18:46:42 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: Linux 6.12.124
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
 torvalds@linux-foundation.org, stable@vger.kernel.org
Cc: lwn@lwn.net, jslaby@suse.cz, Salvatore Bonaccorso <carnil@debian.org>
References: <2026123028-amusement-survey-0212@gregkh>
 <2026123052-passably-asleep-5e84@gregkh>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <2026123052-passably-asleep-5e84@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 30.12.2026 um 14:32 schrieb Greg Kroah-Hartman:

[...]
> But for those odd users who still rely on the older
> LTS releases for some reason, here's some releases for these issues that
> you are now free to upgrade to in order to feel better (you can just
> ignore the other few hundred unfixed CVEs in those trees for some reason
> just fine allowing yourself to stick to these old kernel trees, so hey,
> whatever makes you sleep better...)
I would hesitate to call Debian Bookworm (kernel 6.1) or Trixie (kernel 6.12) users "odd", especially because I am one 
of them.

I had the impression that the reason why LTS kernels exist is that at least all fixes for very serious CVEs (i.e. those 
with either RCE, or LPE triggerable remotely via typical web/mail hosting software stack) are backported to those 
kernels. If not only by the upstream stable kernel team, you and Sasha, then at least in cooperation with disto kernel 
maintainers for distros known as "rock solid", like Debian and the RHEL familiy (OEL, Rocky, Alma).

If that is NOT the case, please educate me: are there any such serious open CVEs (RCE, LPE) in uptodate stable 6.1, 
(6.6.), 6.12 which are neither fixed in stable nor in distro stable?

Because if that's the case, then there is absolutely no point in having LTS kernels at all, and you should declare them 
EOL immediately, and tell users to update to the newest stable kernel available (now 7.3, next week probably 7.4.1).

I use Debian for web/mail hosting, for some private, non-commercial, yet important websites and mail domains. And the 
daily admin and maintenance for such sites is more than enough work on its own, and for software updates, I want to be 
able to rely on "apt update; apt list --upgradable; apt full-upgrade -y" and still be safe, without having to build my 
own kernels, and distribute them to all hosting VMs, and keeping them uptodate by manually rebuilding them each time. 
That's why I contribute some of my spare time to test all your stable RCs and give feedback when I find something odd: 
to help achieve that running older kernels is still a viable thing and a sensible decision.

Am I wrong?

Wishing you a very happy new year, and best regards from Upper Bavaria!
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
