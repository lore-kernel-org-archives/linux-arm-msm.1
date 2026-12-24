Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101750;
	b=O7/+WlTpBUHjxOr3UiZjmCNfYr8EiqwI0MwjttXd+KxPwMXTALhADfpoGQKKFdHw3vup
	 +hhkM2HygOgc+h8eaOxpXBcERZnvVFn79LGjXJJbNpgx/c3C1eN9nYkZvHQTaYaiIRmyX
	 9AtprZyIW+5I5WviIawqfX5S/0Fk9c516zYsERGmKKnqez2F+0SIqMTh8zb4L995Zuhrc
	 Bm4mYS6Rd9r/G9A0ETaiZf3zeb7ByGvFG2j9Y2/7DMw2RuYkO9Iti6Si86oYuid2gdOHI
	 gD9M5fMhXOq2X9yl9UJS8+qulTv80ELEH0zzmCpA099KNeVyuS701edgnl5CaoFp4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
	b=4woIhaQcOf6bJa16leM7wvfoN60e2ykinciR43HHCjYLw7p6LX8uO7qm2+GYxsEn3aHI
	 B79akMOSld439bbidzGFj/oyxjpwEPc5fPZXHVcx3fkrfVhhMZYGukqnw0t/5waAxmA3u
	 hjbjuhB+K98YwmX3RU04R7m6SMrOWRM64l0A3UqTqRAaLze1knG2wzUgJMyoEvDglSTpu
	 BEEC01T/aNUqLwAfC744octE1+6AN88V2q/3dWFifKfncSbsdB7q+0IbwD0EwQVYpfMQB
	 DeuY2uAHdTAS8+Vb3rYUs015W5eZUyCduO4x2QPFJtro8njnLNr/7KpK5M4/fXQxmsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv+UFYTz;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DA9606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv+UFYTz
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2036250f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101749; x=1798706549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
        b=jv+UFYTzq40ZoLgTPLszJSVTwZPuCswq46tSMqvd180xixi7J5cFdOLYAmZsMYZKaJ
         /EFIVa2fCQkh2pZx3KfiSyeLJry73TlFy0cSz8KeCnCk3UvKF+/OWGGszLaaFbgihXyd
         Sm4/JFB87Ix1h8qz0sCmgPVZaWnf2QCMP4709Hzw+Oq00CRRACzVnllvBpnqt81lkhCG
         5j5GFbrc8q5v6lDP3B3SekDqKPb5kVq8GCxun2Lr1gyFX1Y9CSUghOaZ6W0eFLhqGcz7
         H1JZ+Ie8h1pkqz8KzNOwYWdBRHlFbOQgN9mVovyPN1Jb6QVVvwUXJIVmVGXwuiCxY03Q
         mbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101749; x=1798706549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
        b=VAyYE/w+MTz9shoofj26GT3rCzm8Voq4nP6kS0v33q6uFumq3O5+3QiY0Jqgc5d2vU
         6n8EjLqP+eMR8jKPoL6zDexx8L9yXCdNaMPaOX/hCj5ERZcYKQL+NUx7AbExf46VWp5y
         3G3MPlbL7pxGYb5BfoyPgB3o0GoHk8wezu9QZeIbbuz4nTB7kW7j3yxf9T7r0XBpeBxe
         rSRHUl5DE3AEEqSyCKxO0+mGeDefxO89GRU2+Ye46ZM9Wsydr6qrnGzBa1w3SGbpa3dl
         iZuU4oe3zuCWS4W2aOthDXeuYpRCfdnBYcPLG2HuQ0MgdFGk2FETbHhZ/jHwYyy2EZFf
         Gsbg==
X-Forwarded-Encrypted: i=1; AL+hErEBn76bvpYZHojQ55T72Dd7v9o1zLgHskDufjI7M3/CdfwqSaSQWelyMYo72nmp06wGUvcp9mzKLskyZIL6@vger.kernel.org
X-Gm-Message-State: AB4q+uHa6CjuX+pUxlSrRmWWKVTHjmUL+yi2/A/YJRnie7X6HKrTpWyG
	8fczktE4v5FKHnG6rhKQcjKFjaYoexJUGPghE93GGCBFf62ebdiKaCmc
X-Gm-Gg: AZFdTZe9OcYWGZ14clWkU/JDCKN9ZFg/KNpnBc2bYhZ/9qTjAv+aTuLWoWRpFDHZ1Iz
	ekh+wUYrOpr1DJ1+8ghjarPT7RJQ0Bc7SlQf7lLFaIPJG+c4bogT0/u03v/Bn0Bb+rJVHh2ebFh
	oA/uY9AYQL6SHl3KiovdGXVCw+icpQfseD68RQ/EBEjaX+x2MrdFRxOFObp2RI8kRHp31W4BQP0
	mBcIe8kHOdmLJWjtaCMQ3SYfc5CKBlESTBXXVF0BxekSY16jKTahptq/zYNOVG9MxE5TKUJqA0e
	oLZXp5qHgtrJdHHrVkQah2Tm7GeeW5IFcuVJ05PMIUi3sxPWH9FIx18WlTTSYz9in8I2zAPnkVv
	imCo2VzqrbDc7nK6QfdgOP6MgzptbKa1HkJjmCNlUTtenYL+Zsf4fHT5smkzFx4G1Hjwf2PgFjG
	22u2mC7iD0jsOqS0SJNPafFrs/vmdmQMhpr9yjEMxLOIQRgqsP2dWVYW5ovBHg6yWe5CoRqQcj3
	tc98q8DBbYhR+q1yfIEWpyPq4v9tbx4KZ48Gr4Fno1LGDmmZzTW0A/YJSC//rh7xAsocSdCGLKm
	dHswcssGwPW+roTbbhZwRJ0k+PoffzqF9u2apYJc7UxeIvUg1Mi8kNTKpPxyk2BJAXnGMfHFRNW
	jj0EBlRJblnQORYBolCc=
X-Received: by 2002:a05:6000:4559:b0:4f1:4919:da4b with SMTP id ffacd0b85a97d-4f14919dc86mr4861003f8f.16.1798101749039;
        Thu, 24 Dec 2026 00:42:29 -0800 (PST)
Received: from arthur-elite (248.239.19.93.rev.sfr.net. [93.19.239.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm34457592f8f.30.2026.12.24.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:42:28 -0800 (PST)
From: =?UTF-8?q?Arthur=20Woimb=C3=A9e?= <arthur.woimbee@gmail.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm8350: Add camera clock controller
Date: Thu, 24 Dec 2026 09:41:28 +0100
Message-ID: <20261224084128.205-1-arthur.woimbee@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261107173621.3538964-5-vz@kernel.org>
References: <20261107173621.3538964-5-vz@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Nov 07, 2026 at 07:36:21PM +0200, Vladimir Zapolskiy wrote:
> Add the camera clock controller device tree node to SM8350 SoC dtsi.

Tested on a Xiaomi Mi 11i on top of next-20261215, capturing from an
IMX355 sensor through CCI, CSIPHY and CAMSS.

Tested-by: Arthur Woimbée <arthur.woimbee@gmail.com> # Xiaomi Mi 11i
