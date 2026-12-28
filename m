Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.36.140.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441916;
	b=0Z6yYKdIdYX81IL/5dO1eUBitAZLn/mojM5T1rBW8bInJJzZW/xBnQIpLFSPI2pIkDv9
	 6I5f6lqKgjtt8KzSmLNer/mmqebsgqgD9tOoADxZI46Vxgy6kZBWtM9+oNkYuDimsEuSD
	 XUyGmge8IPSItqpm2Cu58wESlsn1nmA4YNUOTdat4/rn8lki25/gDsu6dyfMEPQAoHSkN
	 VJjTX+nckFX4NAWmPqOQHaMLkgRXOYb7GmU0mCaKTCMbsmiemcqD0dsZt+kOWYqoqwzrG
	 c0X3NOYiUkjqwuYLfAKUyRJrifsSIaLDtSzyjCKTVJyf6z58U+rGU+wOnwzWmIRnvuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441916;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=pmkzIM/Uso8wTIJGm/NBPYDWaVwjmyHUU6JhOONEaYo=;
	b=wxF9+VQYmwJHoCLESroO/svogO3yrv5zq1UJhcUcmr1mIB1v8vL6vI3ocM4pyyc3r6AI
	 u2U08Eeo9pyAr9vFfeaZoce/1PnIwusKeU1jEOSEWSujcmBq/se7ueLS89UO2AYZsszvk
	 5u1EsGiCWqPTK8hNaRQ3DTnZPc7D2S/adLzubGk3lNybxHhQjlUY3wIKIuAjsQv2by0Mu
	 imjYWbefKufbPHhKvCszNlTLpRLSH36oF6gUvzsT0oq25b5I9pdXJtuQWV4MWhNDgy/gQ
	 d16vLuYlvu3zf7LGzB4QBHwDMfbDHX3kHQItJwRv/vv0FWNWyYgDwQIU5uHR9r6Smzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rapaille.org;
	spf=pass smtp.mailfrom=rapaille.org;
	dkim=pass header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=EnY8XdSa;
	arc=none smtp.remote-ip=54.36.140.179
Received: from smtpout8.mo534.mail-out.ovh.net (smtpout8.mo534.mail-out.ovh.net [54.36.140.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA2C606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA2C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rapaille.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rapaille.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=EnY8XdSa
Received: from director6.derp.mail-out.ovh.net (director6.derp.mail-out.ovh.net [79.137.60.226])
	by mo534.mail-out.ovh.net (Postfix) with ESMTPS id 4jySFG3d65z600b;
	Mon, 28 Dec 2026 07:11:46 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net (director6.derp.mail-out.ovh.net. [127.0.0.1])
        by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <bod@kernel.org>; Mon, 28 Dec 2026 07:11:46 +0000 (UTC)
Received: from mta3.priv.ovhmail-u5.ea.mail.ovh.net (unknown [10.109.231.133])
	by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jySFG2srLz423m;
	Mon, 28 Dec 2026 07:11:46 +0000 (UTC)
Received: from rapaille.org (unknown [10.1.6.2])
	(Authenticated sender: alexandre@rapaille.org)
	by mta3.priv.ovhmail-u5.ea.mail.ovh.net (Postfix) with ESMTPSA id CDE16DC3473;
	Mon, 28 Dec 2026 07:11:45 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-97G00291f4fefe-97a7-4c6b-b773-3d3e332627c1,
                    10FC41A218F46BCC672234B1668F161CAAA18011) smtp.auth=alexandre@rapaille.org
X-OVh-ClientIp:178.51.216.95
From: Alexandre Rapaille <alexandre@rapaille.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Alexandre Rapaille <alexandre@rapaille.org>
Subject: Re: [PATCH v2 0/4] media: iris: fix Gen1 decoder drains and unneeded restarts
Date: Mon, 28 Dec 2026 08:11:24 +0100
Message-ID: <20261228071124.2076468-1-alexandre@rapaille.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
References: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 842736083572621609
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEeGfm9GE4TV92kpWUtJnqUfW/Pa4Z87vW9oxvrFKlHF9Mcq72p4DXqAEjhaSW5lM4F7up6OauWHrPsyFhjhdJK2qO+C+CNvuwq+hAXC9LXjT3Z/BYVJdT22e17dcbavO5W0uvv9vvIKu0TlVxWi8PPRi7TPvWAfsdz9Oen/7JWiqryzCjCof4cO4D40QNKvQO8cJjDqzWPcYfpQXIODAdobO9Ipy+VpwNHpjZHMg78uAExY8YEWKkkKzOIfmH02T+6edvg7ocCDl6zvxhmvBxUvkZJLkf4gNnv3LzJiW4knwRo45SAfakwy+wHWAneyYkuRawiyxmaOqjnET1tPlc3bCGxZX+du+/IPwO7dTHzUiu99AnjWgx4O0pajWMCNX5/JNEyUSXmkEkR6jxHsX0fiyCCLD8jkQUNq3tS6T2xy29CGrO2Evpb5rYFWNmH6CqF1/FT9dv/bzLp3us4a4Dro8/MbUOxEz8OAWL7kVL3t615tQ2IVUnd3sfOaDwPodnUMM563jXjZa+9mL1GkkptXwnj8QqQW8dCATCXa23UmfPbrgYl4RiS7G4PVuwch8AM3Fj8AGtRyWBIFaSRKUfXzPKfGXFSl68g8S+0txxYwIoXD/92HSX5YuI2ewDpn/P8FzjU0EV8nBv9foNbovI2MX1r/KuAfXPcLv2sQAp0Bg
DKIM-Signature: a=rsa-sha256; bh=pmkzIM/Uso8wTIJGm/NBPYDWaVwjmyHUU6JhOONEaYo=;
 c=relaxed/relaxed; d=rapaille.org; h=From; s=ovhmo349621-selector1;
 t=1798441906; v=1;
 b=EnY8XdSaN5uwbLdtGQ+kGn6JqI6Lq8otyxifAvSu9/eLXUtKdUsyT46g1Cq91qNCNX75s+PB
 +jaL2Pj4Cu7+Vpyymp7FrXydRQxn0yqeUtTln/VZYZdCtrGv4jDJeIDaY6MmWbIViqeezA/4VEp
 8Kj+AxnT7XSyoPk5MFIW+L76O8ApdKoPJ3tGQsTLvDbLVvbrcdZXkwkO7976e12xW1oY+kKDYlh
 VMapo1/bfhrgIMrfoYZIonjs3WxkWreD2TFlfIpa0I9d9U8df6bYwcfi5JMowBlIJDACqIwu9UD
 wuYkzTl5wT6e/bQ42RqGtB+hQqrOxoJ4bcnRc3bujm4pw==

Please skip this version. Further testing found problems in it, I will
send a v3 once they are fixed and tested.

Alexandre
