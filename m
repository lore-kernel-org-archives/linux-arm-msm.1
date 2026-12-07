Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651185;
	b=ZVczM8BEmwe20vZhFXh1KhaSiQszUjMl9EeEYl/SE+am69y1B73aYcji4tAJM3dX11Xi
	 NIpDvdokfDsz9VnuLia/lM8qwk2Ag9kfTVbT8DyyHOYaRVBrDGKIFekYjC1qW9SfJMGyt
	 FHdr4bm2JQzlqBpt9hQXoBkX1NyzS17o7ANHMNf1eba8iueVG6tUhZgxnUMwJTvJ14UKD
	 2utwrtLZAsQXGRqjarWmEE32HCNdxChAPMMWkro2W7Tyc8ljzC/5VI8e1WqyOeCVc50q8
	 /YM+UKGKTLs6gbqiDC7HDxkUF8Wbkz5WVpncosvkMCrW7NUMWKD5fZDvLeq3t3O7XsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
	b=FANEtg7KEsA9s6+X7gGZnMqrRkPbavdb88F2vlipcPdsDvGiYFipQnDCIE4XO9Cf62So
	 AEHGSHputo5vBQ5EvCNq+avT5g+V9YHIo6vXSRLoUq+FNtvPmPQXrk7xy7pGItppQYGPk
	 3FOXr9XFFVoAiEXf+Zsakzfi9fnwuli58Q40/sUINdkZmqspdrOAo9wGo0ZhqjdfSl0Ag
	 cBwsQtVkTeT4ReDyIJ52/g2t3v+mr3Jny4nUjuPKGdabe+FqM8Yzcam+KdP352v867PsU
	 QqMr6M7mgAMRHWZtsUDXZDTq6JDuiIsw+6T/v5DdNWr/I8QTl6MPTqiD1sci3GKUlvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuv0SN;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F265B606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F265B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCxuv0SN
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1304755b3so1324545a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651184; x=1797255984; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
        b=NCxuv0SNicErorypMShqxSpcWPdvbJd5A5yyifET7Rn3w5dzXxFZw9MM6QO+a16kgx
         Tgg0MXBIcS4MyqzC+N9Vm7Q1piMrzHuxB250bpGsgsublbs7A1hcvK1UsqSZM5/MwhcS
         eoAGSSwzIs4icY6z0dmTdps2aGB7VXFCkY6U8usmB0l1uT+EhCSt1aS5bwNbS04XgmOp
         epCB3NCdgU8JbzvOv1PHOouTTBhop7G224H8XGC4FJAAIxZYao80zJWe7HtBpPeZLVUx
         9UC2aWlYOUmvUfgDJeXz3F+0ZiQ8X/ZS9LsMTIBgsnV9AqFe6muR7TeCkw0cKAY+I1UP
         LfVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651184; x=1797255984;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wqGtcjrp8TnVSoaqTD9nTr9+2J0KnurZAcIijPS0ptA=;
        b=XOz1r11pRuJK35Z5SzLaTVSQqLkkmbGCXJXYZm7IOB0AfF5Bf0LovXSvJUWrbpr9J1
         4PH5Qs2D0oEPwpVI8v7wt7aHt6ctsM5Cnyzo1DZsCqrtWyzXh1sSPZD5ijpVa8iPK7j6
         ia6cU5e2/eQywMDby0XnIJ7lxe7cQaPxaHwB8mWqAEDlUlIVNLLlGVjx30DIX5rugbSc
         06yAOERbJQr62FiwvuJQbhMnYMbIT/3DVHYApKAm/PQRmmcgTPbg2eH/c/qoGoR57sZU
         cp4PiC126ueayqfqMC7XAPUZrqe4uiVnVomT6zdzgWuAm8pJjec25vaeVBm32o8VuuoR
         EGqg==
X-Forwarded-Encrypted: i=1; AL+hErGH7suIiGIveq+s91grk9LHOcPcmmm6cbJstBViBUbtz/5Z1ZAny2ruiWDd0Rta3o5WkTJgIYi8Dtri4vjq@vger.kernel.org
X-Gm-Message-State: APuU4Z/cgkc7vUbBeGrkY1qeakC5aDGSUljvMibUoN7t6mSFDnwhHRMu
	PeBC4ae8kDysz8tS81STKW+RtlIxB5Rvde62a/qsIis76nGV88TnKgjl
X-Gm-Gg: AZFdTZfkmC5AagRGc5g2gTXV3pecdD573iIsA/nWwwAcji5NIpPduDWKkyvyUsZ9F0p
	AA5pYZABJkill2zQ9B1p/j3JLV7b3+KXtyXWpzkkvC03ma4Y+3BRy1XHAtT8BgOyTXdnjGOcdXZ
	CASrlLWWCKTCu7y2zedwIRFvH8xn0vSK1mrRT32yW3kDD20MsiEVOdODpMA0POu/lj2vTeaF9Xd
	jmEmCFYNK38TZcEq/oJ6rYAnZXoGBqy0QNv6QRBGNVUATkYDcI3oLHh2LSW7Ti5bklGqgBeTttE
	XYEHZ4TAfHAlrwdC9Vx1GNPAHitnRKXi0cfJfIdmPwP0NMJi1qRcXWC6A4arY/qK1btP6TU+EU9
	0HmOJqVkZMjtSgQi3LUSMpuAP+fAthLYkQXbqbaDRmge93gUY303jvIoDmwOnbh6guctGYNQ7s1
	GYdLbGHe/O/fAli3aRSpWzxYHDnLMFoYv9a/0iNc6QLB0MKBrmWupQMZq5rlzCzcmmzhgMnnxLG
	8KNeDdlF9kCr3J9KPVjy4mpr+Vo3OeA9A5DCaTxhEEw3tzvzsFwzamnP1kLpbafuYxFeuIdm515
	0HAtP/Gc//L22hvM7koEDVUgitCGWTlQWswUCHJ7cgefYj7xEzuW
X-Received: by 2002:a05:6a21:9189:b0:3e2:1823:2b46 with SMTP id adf61e73a8af0-4155ef152e2mr11642998637.6.1796651184134;
        Mon, 07 Dec 2026 05:46:24 -0800 (PST)
Received: from localhost.localdomain ([2406:da1e:b54:9800:fc97:524d:6edf:6a7c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm5242451a12.8.2026.12.07.05.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:46:23 -0800 (PST)
Date: Mon, 7 Dec 2026 21:46:10 +0800
From: Jianhua Lu <lujianhua000@gmail.com>
To: me@dawidwrobel.com
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 2/3] dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5
 Pro 5G
Message-ID: <axa4omOh4AzbW2LP@localhost.localdomain>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
 <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>

On Sun, Dec 06, 2026 at 09:24:14PM +0100, Dawid Wr??bel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> The Mi Pad 5 Pro 5G (enuma) is the modem-equipped variant of the Mi Pad
> 5 Pro (elish) and shares its board design, so it falls back to the elish
> compatible.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
> index 23d12e07e20f..872c5b49816f 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -1200,6 +1200,11 @@ properties:
>        items:
>          - enum:
>              - xiaomi,elish-boe
>              - xiaomi,elish-csot

I would like you add xiaomi,enuma here instead of creating a new item entry.

>            - const: xiaomi,elish
>            - const: qcom,sm8250
>  
> +      - items:
> +          - const: xiaomi,enuma
> +          - const: xiaomi,elish
> +          - const: qcom,sm8250
> +
>        - items:
>            - enum:
>                - microsoft,surface-duo2
> 
> -- 
> 2.56.1
> 
> 
