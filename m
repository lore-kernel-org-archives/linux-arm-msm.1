Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418377;
	b=kobt7Xfae2+imC7navHdSru85Qr9XvG1Jn5bI3RFgmQG3oxu8aEg07n4amdkWUJQ5mC+
	 jMTON1ZOH++rS70aiUjx8eJQJiUgc74cAld9g5NN9Wa9LP3EoLDnKHt5d06+PvM6Avm31
	 DtuS2AmOigXI8a87157sBJKWcS5j3s+jS+sEhtfmkqS4OE3xd4IHbDFqKpi+y6HaRVema
	 dhVU3C7m4zSZXP5tChSrkLbCulK3izwFrUs77Xcl2i1O4KneEQqr6fTPCO/9C6dXvi7IS
	 j6fT/2mSlolbNNfbq5KA08d69c+yXIn4MwBJHgidcGe9LJBnei0s8Fle+YaQz39y6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HpjWrkiVhGt1cbYsy24rpFnrICm096sb99CjPSWTo8=;
	b=UVgVuUZTI9twZ+BezaHUwCrTymlsGONpB8RVBfRaVAQz2QI9gOSbScwXaEUKGtcbRzzi
	 V5OyWiK6kx8r+r11g46+riSheOZwr4+NO5GVoXeJkSc4GM0dkJHDkT4iFLi4jYgrkXRjD
	 /UyQdeFRPYYy9f+H6iucAmR0ioVxQ1CcoVrgWL/R0tmSTxx+irOZh0ktyvJb28DuLF41h
	 OxphB/ubw3Johw+2QH2LgjwBtH4QEVPFN8VwnO/SMtLwoqJJLpIN/vnKm4L7rMt9ECIqX
	 6+Ld3HAvlSSFTbkYEnSsb7mv3Jr30Su2at7qC2fU+HqHH8xHMV16vCDNaHmv1ENpWbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ed/bzmXT";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCAF606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 21:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed/bzmXT
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so8574941fa.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 13:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418376; x=1797023176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HpjWrkiVhGt1cbYsy24rpFnrICm096sb99CjPSWTo8=;
        b=Ed/bzmXT/tjvJ7o17lxme20JVRzjkmGJaAwBAYZcwRjC4bz7TCIXmfgULBkj93WQvm
         1VZ8NaVHOmpanJy0/5F/n+7eCavjNnljL46Ld5VYMYpTOAuNAnjtrUGqJVLjIMwIGf2Q
         SDGr1sNHi0LVPinWLpJ54s/D1EgkGmBUVDeYaM4udf2K5Ej/jSUtyYCpF8i3/bVDKbja
         yfj4b5xLvkmvYlg5yT2PvJtfgnj3TfbHOVNu9ORZRHADLegeB+VKP875kHOYmx6r1Gob
         ZWljKfFBhnerarZ9Vha8++KiY+bLcfCXuTPLbznP+eZ8H+WEro56H97BiFRQi33rTaxf
         ZBVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418376; x=1797023176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HpjWrkiVhGt1cbYsy24rpFnrICm096sb99CjPSWTo8=;
        b=LZU1+zs/hp4WEwwiTtcMWee/gIWZWHv9DRaxV3M0fXBf2vwyMZP3LIpE9sV2ZgidY9
         48uG70I3Fb87X+EtPyPUpHeHDfk9HDzhI9A79FsZTW05K7WN6RLkR1iaJeb/ssCSXiCo
         6NuTBDiSozDBKiPi8FBC9mw9dZVNnfC11DeE+Wp9riTzLzAzKDIuYWSEDqG8g+d/MObx
         XRecp3+3u1gzvoyTy//swT+cMtw/fiQzjwdUFr3k2LSazizQFNVueSZn1swiVo74A4am
         IzeKkRcgjVe7vNjaB8N3Tl9L4yh3SiUUEvcOTR/8uQCujGlOeFVg/HusatKE9GWMz96a
         fYdA==
X-Forwarded-Encrypted: i=1; AL+hErH6j/fOG/EepErhmV/A9TMKz02yKnkZoZPcKvwOFW1TNxk05BkFyh0b6RAFAxmo3GQr/kgtCw1aex47lZtC@vger.kernel.org
X-Gm-Message-State: APuU4Z99qvn3LrzAbXPMYquGkcLYYjYpYg2+wg8gIGF17gyXjIpfnBbu
	xqDyvmrN+FBekyWvhMo68JipbbruJcpfbh5bvQJeTLELfQA95tUbJwwJ5bf2IdzS
X-Gm-Gg: AZFdTZf6/kQSq7ZHN2WvxbA6Q+UIypRErVTQOnCDvmXXFhmdoPwmPwvPbwjql+35fq5
	iUFr6kbQZdhjOyR37c90u1OEUHApdYa4Ku1jKwO5a/lAslGG3VCF7HxJQn0w02cYZP+XqnUk6GK
	RHKs4Y+qu34pp2owNzOuZD5IjoN8bPxHrMQ5p6rowoot+s3R3IQgHrG3H0umOLMeGiy4zl5FjcS
	xna7B8Iq32vqilQlbFVTbqZklfpvOJwikVPXfbvmc7bEGN7Mtu3oGk6USthJvPToIcZUmzBYEM4
	aem/GD9VFBVixiBT7j2QyDdTXepGYXOtN5Y30/c/jtOrksphg/uPyZXPEc/Sw0mwePF9D0QBgC5
	r2dqnYJmJj6bIsjN9khQFBDIxSe8rG2fnKplneoPFVUw8DGe8sAJsVY+CmZEXITe71iKOY/mgZi
	iE8n1ZzzkiL31QFD8LefoKCJ+ErMCNO1nlGjJ+J2boOKNPflPmXrKHDr373eztV7eIv5Ibg7TWS
	/ane9bpnnlpz7W7fJIvVWcJXDmHw60op7Azcwlpli60EAwnMZ5LTRlTyxYJZJTkd/D1sViyFwo3
	GE3jHVfjDN4xgn2jOXXAKltrzp5icjdxbUprKuc1VkGWZY7Ct9rOpVN9D/fPyNHoLzGsm7HnyHa
	Ie/FV287xBj0BYqExJePdrQpUTohYGe/yqcK+kmxxAoof39FAgvigPcBcYKoja9KiYqjBrYFcwZ
	OG9aBLyvFWku7usCERnycJdRUFsWTWMU8=
X-Received: by 2002:a05:651c:1992:b0:3ae:8776:85b0 with SMTP id 38308e7fff4ca-3b003f496damr8594281fa.0.1796418375492;
        Fri, 04 Dec 2026 13:06:15 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb21sm11144921fa.32.2026.12.04.13.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:06:15 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Fri,  4 Dec 2026 23:06:06 +0200
Message-ID: <20261204210606.534656-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179640638895.3146.13536976927342826919@kernel.org>
References: <20261203170532.3598521-1-gabin278@gmail.com> <179640638895.3146.13536976927342826919@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 04 Dec 2026 17:46:28 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On SMD, a packet held during probe can now be lost, and
>   nothing logs it.

Agreed. Before this patch SMD left such a packet in the FIFO, and
qcom_smd_announce_create() delivered it right after probe, so SMD
doesn't need the hold and only gains this failure case. In v2,
qcom_smd_qrtr_post_held() checks the return value, counts posted and
dropped packets, and warns when a held packet is dropped. The commit
message now says that SMD holds the packet instead of leaving it in
the FIFO.

> - [Medium] While drvdata is NULL, the remote can fill the held queue
>   without limit.

Agreed. In my tests at most 3 packets were held (the modem's HELLO and
two NEW_SERVER). v2 caps the queue at 32 packets. Once it is full,
the callback returns -EAGAIN, so SMD leaves the rest in the FIFO and
GLINK drops them, both as before the patch. The cap also bounds the
time spent posting under the lock. I kept the posting under the lock
so the held packets stay ahead of later ones; the callback already
runs in hard IRQ context on both SMD and GLINK.

pw-bot: cr
