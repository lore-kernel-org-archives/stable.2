Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798214321;
	b=qHTkbZZ+enf6KmAVjOvLTJuwFCKrC9XB1LXNnvc9z4vu1IyE1wpbE+SiuOpzKrGc3m90
	 CQtl3DupQsLyPTmcidKe291VGXYGUfd4Ai92JbbWzoyrI1THHSNXp2cAK3wPxjnmrlbc3
	 ufcditl3NtQ7BxvJNGlFmBoKr0LE3yc5olF2DLfpAi8bj+lwsC1efAItT7MyYHLGZVlIr
	 f96B12oeHb61lMqm2EE971jx+VFG7ZYrmMAOeuKOMzXlyZ1iB5JS07K8FiHLrXh0soDSu
	 eJGl5uC0zQlMli/y36N29rmeEhojXBIfQ1EWdAGlShTGGW+TykqhP6YgDvQjRxLWlPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
	b=QEWOMPUpUApeOfq2ClYlu0I/Yox6wCH+clNej0WSIfMJQlqx5n6a//MEoj+YXu2P56Pp
	 e0o1orpeZ3iJxAKDn646vw5lKElbG1QVBMi6Aej6fGaBXS+3jc6MOWgiwt9P1FKPA+fHt
	 RUDoiChUeJW1YS4n5cuvPqPNOou09KxYVb8vFFvVngEtdOY8fi5jlhGCZBgyQcY1jRyhD
	 qKHwHiL0H1KDElRJdManahloN+WF3jItmAzpUOEKjh4oS3m5fVjQPhxPuJqLjncRcsDxb
	 x0qt5bJS5Oj1cGxtzfsIuhvKubx5CGPFymDYBHVLkUiAT/zuHiLxoObY1f4sB/zDyNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpgCOa21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE489606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 15:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE489606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpgCOa21
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b90daf44d5so34507017b3.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 07:58:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798214320; cv=none;
        d=google.com; s=arc-20260327;
        b=SEamzH7qs1Ci7yG4mipn4zYW2zweFsE3Kb0vD9/PLHRFzkMlAqolgp0TMK9CSmOYm8
         4GjDz1qcLEbxdrra3EOhm62vljQ9Ge9VoEi320Cri2NxR3uIMLGAl/oIds1NZnM72DBS
         iKdDJcYLrVhCbCv6FOfLe1jLmuiFFLX8SnjJ9eriQOtApFlafGMY2YyA45x/Lorowzfu
         DoZduMkl8ktvhTNKECR1rNc5AcPPYnJ6yucxkmTHxmk+c65uDJ96lV6nMAIiwExWvDe+
         67fDEwFDy9yEyNnv0jI6UGipdSBYQnGIz5cQJUKDeTKqEt/eD9jvu07FG6n7y/7OapTU
         +Ofg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        fh=C2+ATkpY2z0nPZ37kMzWHAXgUEjkTvvClWHVDlYyMzw=;
        b=GVZQ4mvV+iLJSG1iy5EPzxCcScjmceXD0CK7QttwPWZKqzleI94WKRBOT4O2prlG1g
         59xllIHcVadERqjR5AOh6QuKAnj7kLpB1jvnDO/4fEbNqFJ+glSMIzyid+z++B+GIOLu
         zHDQWHYWN7p78kvCG/0ua/diQWK/Sp3/csDJJ/1hUe3fDJc2/syatOA0b8ICd6uk1hgo
         U3/wU/Wmyd3lzfM7ccg71wcn/i8U88UnrRKonKI8Yn3lF7Cmdi1yszS/rR17h0G/OCMP
         frU2yWjo0lYvt4cQOvtXaDmqRPZi3y+tkaGqWg+8G5Urjxm1VyK13OrgZQiRI1ZZoBvJ
         yHmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798214320; x=1798819120; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        b=IpgCOa21KfBph6M4tYbrmlMYlOFu7i3xOF4ZPqkZWL3K1gpekNOY53UgBG0HoWJnLC
         oAPx8abxQKmtzDe9zEv9evCt9a3Q+woDXq9XFlEIDW/4YKUNf1WFxWJztVFbx9lSXQa/
         JKInn/VRXNIvOvKFk681K7GGCexrYaFymZdx17+NBbP7vcUxOYvxT0pnqdjiUwqGOmq+
         dORv0NZkZTcrll1KDfXLHbqPA0LWlpFnnqSroL5Fyb52WqPdA9RVsS6HYUDRcm19s27F
         meR97UjEKspuOS5OTPfDxJzzcL8G+3sVKdYBHM905sQzS8D3K+KI39CWq78qDBPa3b/M
         fxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798214320; x=1798819120;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        b=qVIodewuydKcXV1IKZR6Z7TzWl73ByAXBbgw1XJm495pYz9kxElKBdqdov1tUp5AYC
         H6Zjhif1KBXVLhN2DUyUKvP3oBbrMz014IkdyuzHmPWJDQXJxHwSAJG6L7ekiAmZbyYn
         421nTEupugjIjK2gBARjQj9CQDpUU0mgOvaM39BxpniQPacGpPZs00mHOJRn+SzpEN8V
         qsRqy9WjwAHimY/ns8mdPgv46Bqf3NAnGRDDhrZ/BstILqYswH83nXprC+GtWeNYirxR
         QtZcbiU9o2bbd2pi51bzVKEEhD7yluYmVgrU+KJHamRZ53+WuiEhz5QkzaM9EAMRJ4vu
         q6rg==
X-Gm-Message-State: AB4q+uGP1FN70AnMsQAaooIN2umcw5lLBw1SOcf/AoeXA1ONgYpyEMyW
	UJhOfK9gWRr0OVILTDJobKwDlEWVnfAWUm/XyK2kyGKctu8Wb5OXwqwhXjfvb7VPGN/NR/3qFpL
	EjE7a6sgnqHVS3pfZXSWjxP6t6Zf1JyostoyeMvM=
X-Gm-Gg: AZFdTZfgo2tyev6J5ZmDBNLkekIyzZYowYzFnD5bEL/FFKayG1q3A0qOZxuj2sKNreQ
	OowmRWh+/gxb8gCELAT3Z0X/IzGR7dm6FeRH/5ItHFCb8XdV3WPo5/rEGECA0zIKulP43B8GSBg
	UEHA4BtNXL371H9vYu4/Wl87DYRo/gm6l8uB8fP4yIkSOkLfQYpcyGgg1w60VyCKOolfMMMQVh1
	YnI457At/6v2K5gWsjanrlmKE0ftFpnVknXmerO/9PF9nKqWpmJou284E/LDMy1V5TreM7lBBeK
	cMKT/b9sKwfZrRwvrL4jJq8NtJLkvWANjDuEjZ5hXCc8PiLEdEMty3CG1aDIOGxXni8n/AtJ+Vy
	PEtmAeXPSVFeqBWzVxL2TQmS+ybtG8E0/j4BzvUolCz7P41Tp/kgyTmsJinxvchzZ1Y94/2N7mO
	Tej6Q=
X-Received: by 2002:a05:690e:b4c:b0:682:8de:51b9 with SMTP id
 956f58d0204a3-6820eb2f759mr3840891d50.32.1798214319789; Fri, 25 Dec 2026
 07:58:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Fri, 25 Dec 2026 10:58:27 -0500
X-Gm-Features: Aa3M54qQc-EPOMBq-Y1_6Ro2GO-shBR2EoM4RV_sVa6zIFeIfkCYJ0ERBbigyk4
Message-ID: <CADM8ODaABWDSUXcu4n_=d=qGXhm6U51SB37jJZyAp4tOVnd7Lw@mail.gmail.com>
Subject: Re: [REGRESSION] media: adv7180: progressive mode no longer
 programmed in 6.1.y, 6.6.y and 6.12.y
To: stable@vger.kernel.org, regressions@lists.linux.dev, 
	linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

Thanks for the reply, and sorry for any confusion. I only mentioned
Claude to be open about using it, not to ask for credit for it. I have
found the bug and verified the report independently and I included the
Reported-by line for myself, as I do in my other bug reports, so it's
easier for maintainers to credit me if they want to.

This is also not a bot sending out reports on its own. I'm researching
a tool that merges stable updates into vendor kernels, and I came
across this bug while testing it on the Raspberry Pi kernel. I use AI
models to assist with a lot of my work, as is common in software
engineering now, and here Claude helped with the analysis and testing.
I decided to report the bug, and I'll answer any questions about it. I
also understand if there are any reservations about using AI at any
stage.

When you have time to look at the bug itself, I'd like to know if my
explanation of the cause looks right to you. I can send the test setup
if that would help.

Best,
Suryansh
