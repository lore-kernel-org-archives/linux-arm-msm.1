Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167832;
	b=3RzXYtdKDuUqHMzKRaw1+dsWurhtdqMw3hAn6FdnL5x9COln5lqGOfMQ1Fa2ER9jmfOH
	 KjAtKjeGNE9D+Ipz40FD1YLnXL4lQ/L5ifCqolWBcmiSnDgtNKuAwDJAEAPP+rhKdq3AP
	 Y+/T1ItD+AYkH5hNRZrHKjQU0OOeKCyXjcnPgQSBoEIivFTh7wquupUcEzN4aWyEzWgFu
	 0Y0HodBFVPtmI5Nbe7TgMP097eqUJYVDB9ZY41BRCGCTcpU4KZECJr2iGupGorreK0PzS
	 /1gIBP3Fmy56L9NiPi3ZJmMO5yWRZpqjftNg+2QnEJwjEHlj3/M8kYXCYNdHPgCk81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
	b=CMCHH+h2aAqpGi7cSPNgU5Zz6xCCkdwMTbQCtF+VmJLExh/fT+b2xWMSgtwpIsXQorZJ
	 5lmjQdKqEcEEN/uSCWHr1N5akBtcJ/psvQxZXVnmLhlkICtkZMYa1MyHrt7oJevsW3q2K
	 G02jgojw3J/Xo/IFJfZSWuwtxX0+g3ScH2wvaIz6/VUru7raPKQBbtBk5LayvLwV6YbLp
	 eH7W6KYvoVaiaX1CamDs21Erb2GKr2cycKriBBUOtiTvBuh5H4DzWeNojYtwRcvG3vJYj
	 sk/1dF6PjyUG8pz8SM2qJNU8q/Nt6m3pwPDb+TEZH783EMCgdrh8XPVncqk1PUsLJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAE2606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 03:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAE2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so3923347eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 19:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167831; x=1798772631; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=zgALhuCs/D887gf2vPSELvXMdjuAZ97LzRV3A8dxfCWn9BzrY0DHOVazY4vtG8260O
         EKYEwiao/mZNSImvv/Lh16UqSmcZbHD8A/YFYZ+g3Jf8L7XVC3AOPq/GuGMhN4LLRrJ0
         GLBsQY0r0kkIrWKCm1BIcG5KY2PwFk2CSScshz92pZR+cEsG4ch0wKb7Rxsh2uA/lbfZ
         oD12ge9PeV32a246X/tMrRqk6pNfqxb+TwyX+3QwcDEpmZQmu4/7D/o4KPMKNMP16o2N
         93ggMP+BMYvyHK0Mm4q4835yM/Y+zMIQTsr2FY/Ytzdp5hsOUiuglPQzdzlAMKDnAtGY
         VlsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167831; x=1798772631;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=Fk/z4JbXHy3VGcTdkO78hRdFx3RAmPVGROzpVPEEg9/9w1YZkSsNTmkb08EJo/kFXS
         j9EbH+DBe/HybvjCPrtrJC9yRTGIXr2E8uJXJcgDA7WVdsyNU2PwTwuSB/VXAExDlPlS
         1tu8WwVBl0WBO/F8FJrnEzF4dWacW0HAKV3qssRBmg3sEHuy6hIuALteEyFtQZYvN9q8
         S3AFCaY3DFmV8fxcO0WU2tdiRSx+1J9gvCr0e14Dl6KoO7qpbMurAuL6pJZ48Zfej5LT
         pJBqxkS1+b0pdRCzMy890UaQmWzeBUc5B38XAsIsK+cpppISvEwaeE5M12PI/3rdO/fK
         UUCg==
X-Forwarded-Encrypted: i=1; AL+hErE5w/38/MKzvID+KXy+8uNQZLFzuskGEql7AigYBZJti4s8Rwh6toLqa2AhtMiPH1S1rKFB8qjwsT5V2oKR@vger.kernel.org
X-Gm-Message-State: AB4q+uE1223XauKOH/IVhI9h5RsLEOcmKHrTS6kF+0awuVkWuRdW1sM6
	zv17ZTQHsjDlAXnBwjO0gUMQDMyvA/lW0vdPVcZy+TmJgq6FD/a+uEgq
X-Gm-Gg: AZFdTZctHwLKG44ZqjG4YGRaC2RJLG8Z1IPMwON8s29A2QbZjWVJSjgoW4Ez5KaSJgy
	6sP1Jt/s3AFX0BqDDLmDxomGHuNvzjlLdrEwZEuAyXHwGUwdk/8er+vcUbHHUMr9BLLEVrYzP4D
	SSPLwcW8HLM9PoV3hfIORFKM7wVo3Rq06nSzibHqUVgQ6A3gu2DMpzn7gxYPp+ofzOx89isX8D5
	q/Or8R594rEl3ZlEhk/rx7wXOfaod7saTQlxiDrfBb6gEyEHBfgkxf/bSHx/HtubASFEJmk44Di
	DbZlW3VJWinvvjtjdwy2l0E/uuBgj3jbQkiCQSZnd00aLZ7s0vpyyaBjd1PhRqWMRqOjSqGGdFa
	NuJpHUBb/91JYVey+xvtpLucOklTKMv3WvAWiFfV4OcyyX1r4zf0nU2VdUBOLVXkLg1rQtaPcSl
	0cjBc40LyDLp11SxLVg34BCJe4IA6W/DMQZG0C/Ui6MhBXmA8qhuw3G5kzrlExwnVfZBgpE08N0
	f03XSCY4wLHqUGom1h6O/cp3WKbgc8Uapqu3cyb5SAPDxUSOs+Zx7ov9AIb5Floi37VP7iGII+T
	AWpefRgd99hmCciJLgcLR26qN4Bp8X5u4sFeXDC5mSHrUumF5lHyDdCAfBah3TUtQ7C/qWu+Jis
	ut+gt+/HfKF2n7tY=
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr13393801eec.6.1798167831497;
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm10085591eec.27.2026.12.24.19.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4 - keep supplies on in
 suspend if wakeup is enabled
Message-ID: <ay3dDc5u_gYPtwvZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:24AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> rmi_i2c_suspend() arms the attention interrupt for wakeup through
> rmi_driver_suspend(..., true), and F01 selects its wakeup sleep mode,
> but the function then disables the vdd and vio supplies. An unpowered
> controller cannot report a touch, so the wakeup it has just armed can
> never come from the user.
> 
> On a OnePlus 6T (S3706B, falling-edge attention GPIO, vio from a
> GPIO-controlled fixed regulator) with the touchscreen marked as a
> wakeup source, cutting the supplies also raised one attention
> interrupt, and every s2idle ended after 3 to 4 seconds with nobody
> touching the phone.
> 
> Keep the supplies on in system suspend when the device may wake the
> system, as edt-ft5x06 does, and skip the matching re-enable and startup
> delay on resume. A device that may not wake is powered down as before.
> The cost is the controller's sleep current while suspended, which was
> not measured.
> 
> Loic Poulain posted the same suspend and resume change in 2021 [1],
> together with an unconditional device_init_wakeup(); it was not
> applied. Here wakeup capability still comes from the "wakeup-source"
> property.
> 
> [1] https://lore.kernel.org/all/1637085699-1914-1-git-send-email-loic.poulain@linaro.org/
> 
> Fixes: 946c8432aab0 ("Input: synaptics-rmi4 - support regulator supplies")
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
