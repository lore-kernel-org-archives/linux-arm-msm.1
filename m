Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896731;
	b=CpUHs0j3KRoRTFkTU65V3AR32yNPKUVC55KTB4Scg6eOtrlZNX6dc8//W6WJaQR1KTS9
	 q5cqP8L5fbljKZLL+Qm2schTgU3TOAhJ5s4iYz6GrOycDoucIbpIl93aM7Xx3C7BGji8N
	 b/J53WryTV8pVNtBXIswz5GgRoiVbZbiMRN4y+R18hlP+IpJoD5UUOr+l5O9Fa7ipopr2
	 PqJ7iXjmD3Yct+Tp3FzoielnUaAM343xNIflh/YmSuFcWuK6oMrkbz9e5odl9C9VPztVK
	 CnmNRGsWRYrYfxQvBmhSkMPQC+aUpN/ZDjfzUyRPPFqwXyEmANhQfV/Uh4D5Yr5wV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
	b=H0QgAIKiBAJFmsMO4QkVmGo0CP65IT+VV/33V/S/2zkoyq4p/mfgk6YMPm77yj6EFpaA
	 X3bInjzzjVyF5xab1MMrIBe6ZSd+VFapI0dMPxr5vtVjYdQgJ3JUibZ4FqPOUEgLsIE8I
	 Iu7WOxYow+cv6g83lhHQfeVCQ7HnCpHwCy7cWQYDVewWUAiyupqmB/zlcpxvVn7HUw+Zr
	 UyQl1V+lV6T02bjn19lbRAWsyOYYf0gQVJ3uk4RPsNgFVHaOsXCjluPNR1/TWBTiDpyB0
	 y3HeThhkAl03ducVo0cm8E0Avo0YLSlq18VCvLY10A9QHWNM7MLVZYjsg/1I5CJ2EpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956E7606A338
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 23:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956E7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-586294eefacso83255b6e.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896729; x=1798501529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=Jo4OQn3r4e85uuRJOzM3udEX4F5r13MzMgOvHuGzfyMRPd4Q94PsH4ijS5eofricst
         YwizVLCFt0q21Prgeejx2xWh/9YJ+gBnKhbZ26t8suOcFsyueNx1Um6Z6gy2t+IyxHvV
         Dxrifg7Uiw2udmlShK3OSx95qT+lWdi4LuW+8Ij0hxzw/10lAmhfTrVyG0zZjClMH71y
         FyXM1LGDBbvpvyScxrS984EGS64VWYAkLJMXrX3BLvBmkPi0n5cVEOQtj9C/qwQo3AAN
         u4SL8qcbk/VqkLYrKarVOEcZcIFjK2ZElFSPwm8ql5I6lh/1oWSDHGYfoAbMAsUZ6xom
         qI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896729; x=1798501529;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=WQgdCGvSuGPFPXzBk8B8CfXnP+M/Px/Gd1HcXYLXaJhVPzxlAJUAeQcXF8oteaJ9EK
         mkU8V8un3h0eliKCRaRTDDvyCEXRfkIUfB/I/yZ2j0Oi4lo49aQD9T00642mNpUH/D1U
         QiPmMuX/+9vZVVt0HRwZFO52D2TnnNZ9BRZe/YNou+xtUwh/S8uu/7KVYanJM/41n/R0
         5GDmqGPIhqgRvVUB8q5wIf6vaS2uNvoMo/djCvZ7wVQaktn/iWwnpSHN2H0z7qT27ZQ7
         UlCzBbQAuySCouzEl82vRreXQX23Yx7q9kDhcrZ9kIBc07dWDsc7UKa9vpY7T33EnTyJ
         4tvw==
X-Forwarded-Encrypted: i=1; AL+hErE/LszXOiM7ftNqeHiMcr+vovYe9UDLBUGoUvn1llFFRU71SeULaT6OXySvAWX6eR7Eht8jkkNiSyq9gc1S@vger.kernel.org
X-Gm-Message-State: AB4q+uHc5CQbCz5QIEk799J0OI2ARB0SnMTZMAJ3l0WErFRaH35Kg+mc
	Bfw0q6shziyf6wpbSH2UyD/cVwcxcWzLO5YpiCsUQ8dbI2dhBRN4T/As
X-Gm-Gg: AZFdTZfb/RRv1kqC917wQ6PDWbXiKBEpS1SAEUQAgVEgvHq19mzAHSEHPnyO5M4GFMi
	CSHIjI+3WRRGX59KtjGcg0VNyIiZMvSvSP21YobZ33fROe021W5SvAJo09RicrX/Pfd/QhglFyI
	6hUvXk+nYGedt78mJ5Pk9rL5EeQe/E/qR9b5fwEwgrmQ1NIuXuLfMF+KTyGUZGf9AbPNM93nzLm
	uBa9o/bFW5yS3Q/ki09aXJHUG3bZFC1ASMiaVeGV16lmR3kOoUvY6kvu8S+zowlkTJIcqJ431Vr
	1sAjP7n9A9G7pm+bLQc/dq1szflPVgxwqprSCQcqACo7seupMc0okOUvhV1pgMLN7fjw328eitD
	8KNHeGo62xDastJ6oJm2Wwt/wuhGuQSrspKijgowKQAIXwJi+sDNUMywIxQUe4b4nBbVN3bSTtn
	PhkAT6QPJl0AN9tcP9rTYl+urJS7F5Py5FPWy6DoY5xwGAliQaUZPKdQ4FsmNUBeAMBHUdp2mXL
	5exb7QuYmfSZFoyJpXeh1Jg/CASHqdtmD5Ug0YXU3ItEHZo08BCrbCtZi5cyldp+8cnt4mRSJ9z
	0cemtmyQlTaXABA2mnaqQTfe1+CxDEcSdKNWSzaOMEEeAV7LTZ6H8IIAwNs+7WzyQZQ62AinDDu
	knFXVRpACtZsWd9TH4ImXP47c8MiII/o0xlOaqyw=
X-Received: by 2002:a05:6808:508b:b0:57e:911b:93eb with SMTP id 5614622812f47-5899d8b08f5mr305143b6e.11.1797896729509;
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm5868087b6e.11.2026.12.21.15.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:19 +0000
Message-ID: <20261221234519.1011638-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aygxkxYo7yHzhtlZ@analog.com>
References: <20261220170019.3834498-1-bailuyao1997@gmail.com> <aygxkxYo7yHzhtlZ@analog.com>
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

On Sun, Dec 20, 2026 at 08:52:36PM +0100, Alvin Šipraga wrote:
> Just use devm_regulator_get_enable() and convert gotos to return ret?

Yes, that is better, thanks. It also gets the teardown order right (vdd
goes off after the reset line is asserted again) and covers the two
cases where nothing disables vdd today: unbind, and a failure in the
driver core after the probe has returned 0. vdd is only used in the
probe function, so the pointer in struct wsa883x_priv can go as well.

I reran the fault-injection test with that change: no failed probe
leaves vdd enabled, and its use count is back to 0 after unbind.

I will send this as v2.

Thanks,
Luyao
