Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550385;
	b=ZZUl4jfQ2IVExjpTm6CxO9gFfZTBWVk/IJfbBbZ8MBC24HZ42Sl9TLoWk4InPIlnvoes
	 p2o8Ojt5rGyOmAwKyMSY+zSRBj8urQe30NnaYrZS+GF7od5TzIvpee+145UG+D7tY/07O
	 6DGIj8EqlDM5Lkp5DrxjsLwCsMY33VpjvUneKD25EpYV5ku7iV2Fu8vV8IluArV0P9PNv
	 1WodW1zLhol2X2NzkKGDUNWV9olhtps10E768phJ9fQLzlfT2s79xjJ6fF4RKB08q2qJQ
	 6Y499+WivoglX+H+TTgSFI2xcJ4ybgo2QCP4ZOSpIj3D1Bjdmeb2nun+zHiEHSYoy6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
	b=gFgClwg/nVqyDmjcKYI49aSWjial6JVLeAJdDPR7oFR3FqwJSRgLknJEbKgEiXw2qfcf
	 BUUlTvB8nwpwBPCkhaeF/yWvdX57YvAB7dvA4Xl/lXmONPWCppkpVzzUrovrWSApwzHt9
	 WkTEhBboiHcbvPIyQFau6K9js1Xr79V+LpRlsgn1H7uIWcmaOT5XUEtbSyiOXa6KQEzgX
	 5zxuXaqZdFFp9BIKZz+w96KEnAeIG/TWhUkzZeIjtQT1Q6Qyo+DECmslzhOIAp7qy3kJH
	 HtytC5sEwgl0a2AAzaBWSrDQ/aqtPh1HuCvexrvtG9e33pC9kdT1THwvfR9NylV7ntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5847B606A690
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 13:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5847B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so290680066b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550384; x=1799155184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=yZNyCZ2CzFBnLFub2xq6tgP3mWSkzKzKMzxAWEC/4vPCVAvXIxNJu8keCpeHTAvKrD
         GhtqM7HbzzArVS4m/ZbI6/em/efStGETQ7aKJjofs/km0kdW6XzI5OcRgp55AAdnSfb2
         GM4x3fH9pVnag6tu3bNnXVR5U30QTaNxMyxY1vfrDVlyUW1jMg1hXb1mLnNBY8EJ7png
         vuqkhz1R9aZbHVQ646b+hR3p4lRCVaZEVwxGr++4fIbuPjRbKS7m5thKRhFpFo46/8v+
         tdbW/JCv+y6dbAfP7CoVoAl4y/4s7oSd8hkSVNtKbf6pJjSJUV6nesE7LlMVET0aboAW
         ne7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550384; x=1799155184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=YTF51CoQhcpGt6PZSiXIBFCjMnW6hArNiQZiTDl6wd07TsWFhDJ7secTU3nP8hGCbX
         ZvTuXwCPek0qCXDj47q/lDF+3GRG6FQWARkB8U64KCx2o8l/c1LLXNnG04QxIGyfoRq4
         Aj9w575ftYtKLgUjlMK74UO/ZWnPDSa7jc9ISoT6MtVsZC9seCqhH59LnRiGeansMYeJ
         CmPE5jLlamiVoatCcU1pErFFDumN5ypGjUuK92UySSjAKlnA7xaRe/syG3UAMvhRWXHp
         CG5/Xe2dItJXVJh3Tz9q7Wh4uAJyMWzPa6uF//FHseAuWRFTQwoNoarue9Y9JyIUhRWj
         M32g==
X-Forwarded-Encrypted: i=1; AL+hErGZtPthkH4g3PXPOzhTnSWM9q39K3wtxJwv4DktURD6feA7x36cUKXh5sZFia+wMDskgJ9pvIGfZF4m0H/M@vger.kernel.org
X-Gm-Message-State: AB4q+uG0tTehjV/bl+S1wZxGRA4FI6p49uwywWiJEOc4Z1qAQmmVT26N
	jOTe7+tdNGYUlmXU4/msMpZI9bSOX4b7xspTNuB3eHtl/8bOKDl+RX8QSvBpg2Gvxw==
X-Gm-Gg: AZFdTZc7M9p8vUcqiQ2NINuSkNPZl5jOLtKyD9YA3GzMhI86gRk72Hl4Aq0wqRe7E9w
	UZdSm7W8YsnIpXHa1cmL79xC+u+qqRBHKxXpknETQvASSzyU15mldNhRByH7CuR7rcCZkEG9eo2
	5zJjr1OazYKtTfWlDo2WbfJguTOVJ5i0Hfv6wn2esiJNAIJwpYW7EF+tQOkpn0Ko1xQ5r/38d8u
	v4lFSXeREkxjLVQ9BKbBDNSdhvQ7bhAiSjgU5AUoXnMLDqWekWy+PFlCfjBKjSFxR77DoYiUJYp
	Xt3l17MT4aJXvkUSX6ARATX7OEr22qPZq+V1DrC7Kf9bdgw5XrAAahyIIP22ElQ/vS4bQuso5X0
	ay7u2TQk6XtAhhEjCcLM403sPQaZlPCuOweV2Tw8wIl6038kkvs1ycP9JZHfr+yWvV1UwXzMsF+
	e4++xTp23LuT8wp5yRgLfuz9iKS8yUxiSkdpsBvqDMsZfoPcMVolH+M0XsKtNacejtKGN/StzCa
	DyWlDQUbigCsds3moghlSkSwTXz/PB7v8U9IUHJ7gTsYQMhnRPuaHBLI21PEueu94CRr3flP7pf
	ZhR/bTX5yJuFacWgEyStuHXPR2vNKGYhylnwUPZXFGrc1oNFVfrJQAuezNR4o0BFDX28p0w02JB
	EoLrrWgtgKnf3AI9Jf1kZ4lPqiNPS087Jfm91MFDtpGTTUZ1vAukEKb3GgeG9W611uR/gM2bOKW
	+OqlOx0iB1KCs5trPrz72UFUQKJPTc0+RZJZtBHMISzt7VIw13RpzJJnTVi9T9Qmyt5hROXM7Z1
	eVZje0l9nBCnc3F1CssU7FFfuN2/imNesPeC3kMTdW8YXk3ByJJMwwgcngYJLmCs0o+ldQ5m6SW
	dTw28l531EuxE5pwr55PkGtpboySePpp8uzjcAkQlE6MVUnl7C0KyFGHGWwte0c=
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1317592166b.26.1798550383671;
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm864944466b.13.2026.12.29.05.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Tue, 29 Dec 2026 14:19:41 +0100
Message-ID: <20261229131941.6787-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
References: <20261228131600.pil-v4-1-julius@bairaktaris.de> <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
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

On Tue, 29 Dec 2026 09:55:17 +0100, Krzysztof Kozlowski wrote:
> It was reviewed, are these above reasons to drop review?

Yes. The version you reviewed asked for two register blocks and three
resets on QCS404 as well. v4 has one block and two resets there, makes
the resets required, rejects cx-supply on IPQ8074 and adds an example.
I did not want to keep your tag on a schema you had not seen.

Julius
