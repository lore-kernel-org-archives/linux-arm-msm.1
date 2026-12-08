Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746591;
	b=VIPP0hu6sj+3mwO0z3p1Vf7N0pzoi5+6ubGworu+v8eBIUARyNwjsUt4o//jTtTOqho4
	 rK8k/aPbPAeCm65Q9FvJ5QRSNzABbDhXrehsRP+7TG1XO6HHxnD1vFZzqx+/kvnxMWc0i
	 ukkedTMWr0TWCzOYI5kxUK9xjF66CHDqqTZoaoXRC3Be3THzgECVa38ScCumiBFcJfU4k
	 A86FdUNuXGsRJV/M82GuKEjIqfwb+TcEL8Bp5JXe9GeAt5A5AuyXiPVtuD1IIWDYjXvBm
	 OgechMdzQUrO8ilHBOFgFfWtVHoVl2+Rlu6jt6BKepI/PDi3ePIFZ0rcTi0V6MMcPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
	b=flt1vO1TMk/lGiBgvOTa26MWxByznw1jzZAXTXqfSM+nBuhgsRhvReXNgEmWbbmSSF3d
	 ViF9GZYZvftHlLhdXnCFTpMTHhK4AZmEd28/DjTPvCnd+cvvkIjAj32eqsgKnYfH0UqVI
	 ppP9loXVf9OeZK1Abzb85uF2NU4Fp9upeghmmQziShbgN8R8fv2u03HQ7qRNjQ/Rk4sC7
	 kFAid6xd/6LE+51ZyvF+aOGynhGP7tUDAwSKAaqdw5V/j+CDAjorIkKwV0k8v06tie7FL
	 9KuX20IP19y47QquM6oyPEFvXbFueY4np99zZYtJjSXhWJmMfoNNLNqdzy9YbbNsqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZnpizP2;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CC7606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 16:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZnpizP2
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-949657a20d7so2388685a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796746589; x=1797351389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
        b=QZnpizP2apEn2rdv6gwW4ujLFuVqmDWEt9abRKTKePsAVSn5YPa/d1JIETUNUuWg3H
         +LTcr1QS3Qvn4MlJ1+08OmvNoYKG+wxua8KhcRyWrpdGWZMSpXZSviu5wRWK0v/fWWdG
         YiXUCUL2LpKmVe0FYpGPYkAm04Y/Z/cM0mG906hWZLOot/Oos2NLUQHbk8h9Y4/js+D8
         EAtsZiY6XfpwyBe3MamQvDuEYhnefa9MlpbvINZz+rZmVN3buNd3K2dlwTyZj0NPPvaL
         coOzkn/9gwuhx1ThiIBtG7krf4UcR2WT31WB0RFFDler3gFGlr7z9rpd7nJFbKQ/I6jQ
         XZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746589; x=1797351389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
        b=JsBgwblImbjWVPqVP6kxhY0OwBEK3Fog50y+yKcczx5W1wg31RcpblbTirWE9xZMi4
         HZgnyPEeXwTLMc32X7Xr+PUxU2jJUN0p2CQjt4bPNPlTlsQ3F1ZN0V/Lg45yLlJivvra
         yIyaujCFdgzvTK5yEII4+rzUet/38wXfhYSz4al6jv/1MZpJlFc2rdXk9td+M7EiaMxp
         d3vqApGIi2FjmDxIWmT9L4Xk/4iMCAFvWDRHpvmBGy3JipqEduVw/l/OgUuvfKbMiId5
         /ohfq0JQhuzNA03dqe9q93bkSgDfsBEypV4ClZG0xoXM2aNzumA+haEYJwuZg5WvuBPq
         ZLnQ==
X-Forwarded-Encrypted: i=1; AL+hErFRRkI8JWr9UggUmVBROx/Qj3CJjBui9yDJ5cFMx6KoCnnb/NEZOB9BJhyZF1opKXtU6+Lm3Vp0hn5ma+d5@vger.kernel.org
X-Gm-Message-State: APuU4Z9As3oDFHvoYPFv/ORNDBie5oD4t51DJGU2M/x876Q+1mufK5PJ
	j/HcyDnCdx+xK5b//EDz+r/ZQUHMlNt3bM4Q0TwLsdDrunIgcYevBZSm27giP0AnU6g=
X-Gm-Gg: AZFdTZdnaiwXb+VQNGNNOEkmVAcRu4Yv05GRNksofZh4jMwA8va8/4tEbbv5SMYGZQm
	SbEn4GEA5pu3AJozsoppOMNfocM7pv34hxqw5x/88ZR0WQcA2rbfqI+Zi0eDhZHfjWDo+d+wzEn
	6pV0PPs0KIKORLGUVLrqEa1OSI4TjKTNOyVLFzhm3PVSh9/Bm5w0TNeXNYdR0A3YfqBeEmTjh+M
	jJSAUGmGzrqBRzWh8ELF2Rk6kTITugFFsB6/GS+e1HAaXT7eihw2ZA83so1apnInJ/x/7jQDKpB
	c9zfo2jnu+AfKm9xm/RClPuHIwgVKeQWseK+GKIGYDcCtgLJN3kqylxsfLz05aN5yU3ZGRzefV+
	KE8QE4z8H7xCp03Jv195Z/btc6QOBeuuPUiNHgHsEJ4XZ0tmcLzc35aH17PhYtrlyxvrBDO3xZW
	7SaQpUjqdf0hK4fspKudKfZ/BiokwxAc+j2SzsBsMiQAMxZOEk0cxailHiR2oqJ6Uyw5rPxJ+Fm
	yqGaFVBdxIuU6NBf+DeoPRA/dZdTS062hgqaYvjIl+/giPFDoTLQjGzTLFYg253R5YRFelVR+Lw
	u7oYCYqKxA==
X-Received: by 2002:a05:620a:a986:10b0:94a:73ef:e002 with SMTP id af79cd13be357-94ac2e49fbfmr6248585a.13.1796746589321;
        Tue, 08 Dec 2026 08:16:29 -0800 (PST)
Received: from behemoth ([2605:a601:9b7d:cc00::b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4dba49sm1202350985a.27.2026.12.08.08.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:16:29 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Lloyd Hazlett <lloyd.hazlett@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
Date: Tue,  8 Dec 2026 11:16:25 -0500
Message-ID: <20261208161625.14341-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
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

On Tue, 08 Dec 2026 18:23:51 +0800, Wenmeng Liu wrote:
> [wenmeng: use bias-disable for CCI pins]

Re-tested on a Dell XPS 13 9345 on 7.4-rc5 with the board DT [1] and
bias-disable on cci1_i2c1 (GPIOs 235/236) in both default and sleep
states: the OV02C10 at 0x36 probes cleanly with no CCI errors and
streams. The carried Tested-by still holds.

[1] https://lore.kernel.org/all/20261011204125.8357-1-lnicoara@thinkoid.org/

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
