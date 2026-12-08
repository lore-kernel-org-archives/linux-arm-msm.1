Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727955;
	b=gXqtIM+cwqdzHN+zjzfnIIJltdiecyDmpxiochO4dLjm0UQgueJu7wHQejWcO7V3Kr5K
	 7H00yVZ6QxWEHa+LVJrrabywjwGMQXgnb2xn2zAAKrqz6JX3hb6oDQEJcTH6xywvHKlLM
	 XLn0mtqllhD90TzK/z4w83cW1lJLH9t/njEOH0i5aRYg7S9JzOXJBVrsJkFcw5IFadAzy
	 pPzW5o8zQtPz2CzUbHlHmbFK8SMfaO61MIonbSl50KyNbXSVDPNYUaBvMN/PDtolG235w
	 xtWoIUhFbiG6hX7jBDbdbqtKWNZLREM/LvccKcL4/BkieRVlXPDGxf2FYbHcsIeKb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
	b=XI5lDrMxSrYXhriMqs1kOPMHDqJxXuUWqnTR2fEr+TQ85qeGndk4NKELSWYs+WGOkFC3
	 GSjGLEotmK/kOQlQ/zq2IV1oLVeTmxRdz6fnYw108fkHVkt6aDA6+G1Vxe9Q2NXT20jbD
	 g8ikCW31vcpg9UD6jSG2JAFDMv9AR1BKMBN5lsq5EmuOYY77Kl1waTtoODvcOfTS2hoEJ
	 s1p+PZS5XLFdKqBivwClbdDsa4jtMdL3NP3yjoUk7sljRaLocZQRjhtbGjsGtGI3GZojo
	 a9/n8lecNPSnH6vtoUA3CIDJJarz2Yk/oY8xMbKz9ckUBIdQmFI9Zy+C2pg3MHZ+2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VVQvSSvs;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0EC606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0EC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VVQvSSvs
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a9b26481so18451e87.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796727953; x=1797332753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
        b=VVQvSSvsf8PENNGewUh5YSeUC3mJajnSIRBe+EvPX/wF2ROouAD3sPMZqFWr83aaNs
         FjSAejWS+u1xIEsoO6/fU5UP90519wWv1nzNMJmoLU9qKo6jgNSQp05Pd/dJFILCx0lR
         Iprq6whuBm14Bwo26BTG908pIg92YaFksPBZl/3pNzvvX7W8GMBXGKbKsof1ePXh8JFY
         rArNRS8pkL0iAdbEcDs+11ED7SYylkU+nkxWL3X57QMC7h+nhfJ/jPjfjgNIMgN8cReV
         XKmluxuybv1a3mpRAjqLVeyge/CNL+8KXVJKgqh4iCTUk9itEjiLRFU521gxzk5TOxdt
         xJDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727953; x=1797332753;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
        b=g0nEmdeJLvDk8pPORnIPckd/P2pGnSqKR8nip7fhanLlfkmLhRgtTG+ts5Q0rFwJcu
         We3CHaBu00s6p/xiDTIEPy5+oVFuF/R1vgTKLKfFscY+50TMdwPXaWsINMLCTTLPVmx7
         oliUvQhszhz9g+/304oR+/CVrZ8ZNkD0zzJhVSBahtmX2ozckEzIHvkGodrl9b57tJng
         vfRPp14UmnIhBeqLTYFL8Q1RBQoRXFtH//0PqSDlJ+GcY4tlOW8iyNHEcCwKVcSfnL6X
         dcFlMokGCmM0xV6YIsjjqH6ZVlFQ1rqP/9I02se9hj6A8aeGdOEkHfLJF9+x/K8EOkOf
         +jTw==
X-Gm-Message-State: AB4q+uFW5R6YWryYfX1s/cxkSOPEp1MN4r0aWK8pND4dYp49w3Uu6JIB
	DYrVTEN7fNFHtyWakWwp7aNi/QGRzp2+Jy+8ecMp8sNI87roCun44CLpCGWzGlRmuNI=
X-Gm-Gg: AZFdTZebvqV08nsjxCR9nwlLoSuwZXWG/sg75ZdVgYXci7nXfCpb2aN1o+tXVxOgFzs
	g3Da5yE1M4caPXcAWsDK0/3GIZVu78d4TGNawDoRqlWQOmZhTl9Z2CA+2MmII2wrRvu8GM3wpv5
	hyCJLaxg7yu123/ZDkx2lNrQxt+yjSrrdJClCosDKTupE1HKBcj88caoE+tdtxHw33Xg7styISJ
	2Gv58KLNaOYqQwGvxtEsT9HxE480850tmdgPfq4Tbj2nHqnm8cP0/TGhXaTJnI7mPhRAKBwfn8R
	IAaGVgHsW4OBBeREI+Hlotkr9eEo0Um6Y3yEwuVhF0BnIrLTESPHDI6gzm0wxkXZ5m4D8TKBOR0
	T85YxqAY8Mf+YC0Rz/hyjGPrh8iasl0TiydCO656RiDD4O2NICmTJ+MvNKirzpxTY3EqAEkIXIM
	TBKslXwrtpqoQ1Y+B4JHIQ8Ff+lYOf09Dgr3pK59TPeOoJNBROvXanZhT9L+AuYRY69Ay5WfiWe
	cnsrG1d8X1eJPSkZU8NNhMkOaX2WkF9sJNPoP+B1aVfIgBh71Hp8tGDUioiLwc/k2A6U4holzv3
	rMgVlMJUK9gHLEWGzS4MBO2dQNvlJR3wXPuH1IwcLby0WeIpOFreRc+JqSHohi4Rf5ITST/3bXk
	XPHcqZr81oZNNlea2JyGx9Z8sads=
X-Received: by 2002:a05:6512:61a4:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c38ba42bd6mr3265234e87.2.1796727953026;
        Tue, 08 Dec 2026 03:05:53 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a721f4sm3562163e87.37.2026.12.08.03.05.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:05:52 -0800 (PST)
Message-ID: <b2e324ed-60ee-4376-9391-1538edf5eb26@linaro.org>
Date: Tue, 8 Dec 2026 13:05:52 +0200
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
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
