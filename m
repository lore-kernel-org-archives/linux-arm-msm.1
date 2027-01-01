Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763165;
	b=Hs3wfIRFiUnpXUOeZ2/aoyUM98CC1YlCnHUMLyS1Iy1o0ZgUm6QnVHcKeM60zvy6fEjf
	 b4G4ea8yEGaupD1Uwg9g0Qu6525jb3g0ALU7vnSjbauAMgqnBVjSEO6xn1ra3sL+tMGhC
	 XFpCD2VrcJHzgRHHLz1kpWF2ddlmzAwsPPMHGGt4f5ADdpYbAIJVnBoAfY9pY5Q1R/l63
	 KXSurN+u6q54Dt9kMbmUU/rBbbPsPCxex4Ol2ThglIKGJ1EMi14YHexyoxmhcft9gw9OI
	 smVLkvLVi047v6xIqK4VFh+rVeOLviOWgnMoxvefUoTrQK1x4RAAuBcy0J7FBG/C+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tt9IefM4tIyt0rYzfETf6dSET06kpBL+hK0Y7ldd6uo=;
	b=uYKCBYSWfpA0HoYKh8fS47KkReJJSyZi0mYN+MpnpqSDGk0wDYOjo/bQgpvjr5djXSAg
	 049N7XK4sC5lCnZ0yBxjVhWyN4X70ZKR0QQWkYW4r4cquTqwf3eOvupDufUGgyQRyp7o9
	 xlvN0KrR5GLBQnT6evKYSgWOti/bazyXcY3kLL6IV6b+LmsJk/jum5RJOs+LCkn0HTQo7
	 I3zRUPgDhT0sK3OilaBJt0BgREWSOZUa3Zxx63eJHuTaMKiqHUgVeA5uz0Ag9oU3HcAY4
	 gHxsWSTVaLP3UgIZ7k9oETv/Y5ydnPn5/NJRPcd9bboNOSZp1FFVjeMbh7K1/RgFyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtkqPsXe;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B79606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 00:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtkqPsXe
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-926613a5cf9so31562316d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 16:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763164; x=1799367964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tt9IefM4tIyt0rYzfETf6dSET06kpBL+hK0Y7ldd6uo=;
        b=HtkqPsXe37AZx8EoIfAFnsGWYrF5ECJnJwsNEGaHBCx/TdDBxACUGFCvUGo89e+ZLS
         IIv5bVkCab8UcYEqYOGjfvEqxa75Htp5M4R5TeP11WUEi4/HwtO/iTCXFSblbZJbZH0p
         Hwwd+itmixHaDW5oLyW1KjA3ASLiLkamIyoeKeHvtxgrCZ69883HrbRz1Vx6sEgewQDs
         phxER7bP05rBozax73lCrJ3+2pQNwYK9H7ZOqdB7/oOMwDkYR47R1K7+zjZV5qFWRoRl
         DItwzviFk8nGAL+tkZBdgIWbFcUWAbOBCS1rXfvwtjHItS4mhwZ+OiiFr3EOx7SUCUGv
         UQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763164; x=1799367964;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tt9IefM4tIyt0rYzfETf6dSET06kpBL+hK0Y7ldd6uo=;
        b=SRVFechQ5pTDBsJBeVkL+GVVeLTIdWljOU2dl3dmvhqyCEh1lxDnv13PEaC31YA3Yx
         0PhORLVwSppWfzI8QpqcLGgHE3Pn5D6SMyPnmksTqGiU5rwR46aORQlKTAMkm1i4F85d
         IwpwF2i9k4rJA0TgU+ZVw3vKatZNWbvA7U6kvkNQwB8IzQryvuMdxKWorFAmxDEG0aNa
         Rrotrprys+XW0IwlYoKxsXQHBVJlCCtKzPBd/3yp2+huXMo+LjNpaYvhz4tMtwftwGio
         BI3J2TNXE+ypJOTYQ5kNQDpDvMBrbrETzX9YE6VLXotk3kyUhOpUGKvfdaJPxuL7XZAl
         PG+Q==
X-Forwarded-Encrypted: i=1; AL+hErG12KeSZkrksR/W31j3yOdRbKgLCOGf8ePnchgNTYYQMNco6bzmnpLSyxglAUCh02hohP235tVSGtBRf6p3@vger.kernel.org
X-Gm-Message-State: AB4q+uEOYhuuX72ZvO9tB6oSOt/bq84SZEYhSVIVEfXf0zCmI7WG44KU
	oNfIzxTb+RDEDcSyNFbHE+ZrasVgwYM4qDnpZRPgNd2furcB22okP9euVL5m3CJVZA8=
X-Gm-Gg: AZFdTZf9vpTAxKwb4lO5uMatEqbdweLQiYrAdyMIeb4h8UmU3hRFXWC6qTg93SeLFap
	ExJuDNrbdf+EqlR3k+9gB2YaAKCNoHMBEMJWpDRXYA4Qs6vH2IMcENKljtY7EJAXmx/z68qrhiU
	T5NHtP5UsAgeEv88e+QJU7VVcQnNR4gSt9l5r7f+MOhx6aYhDsF61oHNAYTKgMBH5uuIqu7hdqz
	ohXO4622aimPkIHdcJOWbJTEAVgA5CcdDRy8gvOqnIKeFLLoIL2MDSzn58XzpeM1vvQkdnF9KpC
	NoczESm3uC/TFI0vTpOyQksEEzHc1J/VlmJ4zT8DlYXBVlZshEkkewJKKsGFBaOid5FHhA8Ptpu
	EovF6n+CWi+73XT6BZ2gPyC+ceWED+h4oGLInrjVIxZsj2vqMR4td7jhi9YbZmrc7B5PYB2au7u
	JIeADIlMk+Ic3pncRqZ8oF6BE8OTO8namsle5k/UMs2/MmYMWge1n1lz6p/atJc7Yd/weKdl7sM
	xLnMpliZgEm35lkdnjVyjpEqTnPoyucOeGblaC/b0YTOZ+olhCA1BNPtzmYfhPkvvejbEJ5zS92
	f99PplzjcqtX7M1lxEC+wHdHgpstLYpRVYP4x79b9n/HDX+QKFYbdkK73GJKbReNwS+gAYJUAu9
	8eynyltQFKOFaMe9LRaR5IQQQk+HYuofUOJqLM7p9WzQpVgXXXhibMR3z6LxXzBE3Lbk64hNe4m
	fBzNnm35lSu9o+hUSmIZKJ701lLTpzypPoShW2lMcxafYnrrWPHBpG
X-Received: by 2002:a05:6214:19ec:b0:926:acb2:8919 with SMTP id 6a1803df08f44-926acb2897fmr54572256d6.50.1798763164570;
        Thu, 31 Dec 2026 16:26:04 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm182305186d6.7.2026.12.31.16.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 16:26:04 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <110e6dde-ed74-478a-9d8a-41a1aa558ff5@gmail.com>
Date: Thu, 31 Dec 2026 19:25:32 -0500
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: qcom: smem: map the RPM message RAM as Device memory
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
Content-Language: en-US
In-Reply-To: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

This patch also helps on a Samsung Galaxy S5 (SM-G900W8, MSM8974Pro),
so the problem is not only on the Fairphone 2. This phone sometimes
froze early in the boot, when the RPM stopped answering.

Restarts, all with my other local changes for this phone:

  older kernels without this patch:   3 freezes in 43 restarts
  7.3.10 with this patch:             0 freezes in 500 restarts
  7.3-rc6 with this patch:            0 freezes in 100 restarts

There were no RPM timeouts in the runs with the patch.

An earlier run with the patch on 7.3.10 stopped after 36 restarts, when
the phone hung once while shutting down. The log showed nothing. It
looks different from the boot freeze, and I don't know the cause.

Tested-by: Olivier Pinard <OlivierPinard92@gmail.com> # Samsung Galaxy S5

Happy New Year!

Best regards,
Olivier
