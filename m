Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435067;
	b=od0gMmMpfth3uBtBcWQ5l4NB8mq1VIl85hYrhL+KDzFN0HlblOEAInaxfg3GijkTjyBm
	 hHAV1xQz5VL7MuuoZ0swuziGS/k22K69TqfY5jTOj7RUNXutEzELt2C0aHfH9guAjYk9p
	 uWP0qd3g9B/T2zhRLHtGE5CgpjgeVYVv27RcFGqnvtjDymURl+KwrQeb/aQWe35PDe0bS
	 wHYxKN1fiJBYgdPE02e2VSkxK52zcKc3z2FPNdgI06pHYmy8lU/Sz1x0e+VDgl2amL1ja
	 dFo59aijto8dDQBgNr2oKx/7Cb7Ld+NJdoX/QIiLPR/qM2u7F5Mgolcu/EN++5aRgAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
	b=ke55sQWq5wCDaoNppi51cKFOc9E40y3BeukbGvrIfcUvSRUr14AGzMSIMvbkXEQx+lhb
	 Rmn1vFw8QecVUzjaMaYUd8TsyBUGGob21qfcjNET6eCg5UdEI12aQowLgyzMpSO9VxhJA
	 akPGL5Vp7+JBaCQxyVSIeNxieGt/Sgw+lfXtNSmv33bNE+hFsxMMjidGhEhrl2v6QyRVV
	 LvR8ROqoPcOUkAdm1yNkQKNMlLVYUFNz4TBuc2H0MwAfB2NCer7UHQ0eAzg3kmtESPR7j
	 ylqXEx0xKp8Iky7SLVhK5S2g7AFxujXNGZHhgeO8z2lJe+p4h081Jl00Q2S4Ce7fVqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZtaecTk;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3599606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 01:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3599606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZtaecTk
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so1850075eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 17:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435066; x=1797039866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
        b=bZtaecTk6GR6SgQ66Yysh1Xh2T59xHye0nK8VvVxMoN22DTxYkx30/yzd0hWY0kAUc
         D+6Ln+IBeorb/VbVUUcHArF2Tb1HNco6k9wvIgZ7ldMSyaOmMg0xs47+4asVE82uvxAM
         aSVvQLoylJRkj39fOqt1JsPezQj5fP4nulV8Uc55PhA8q5arXLENoCbdk/eT1+rWiEOm
         PWeRUXPJ84Z4Zr585mC0PfBwXZNof1okKcwY1fPvQxNMQoelEjact0N7358iaxSfBhj9
         MwLVhzBwJNhJF2R8Hvqih4NFly6gg9K5zdHeWAKWKw3OIIfiFOkTHDzUcaHT26jrFwEJ
         mj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435066; x=1797039866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
        b=VgSZlUbioKBbXQKw+p/Ym6Gh5AbFYJxmNMJIQ3+dhPWZulewUZP8avLhzUEn5mOPUI
         crUkPSf7xeWTZnPZIlCe4YUClniBhL7MadFHrLvLiWd8jiJzXl7jUyhnSZP7Doia7SP9
         LXMZIrURMneZDx7MS07AP2+kf6kjbhYwuWHMS+oB9P0M0hzWR9gzF5nul6PFPGKNAc/L
         YvWHqKlSPvPudssaKr8hNGe25Ezef/LXMQlAKQaDEgIOJulPTb2KxZfjg38HPtIND/g+
         cjJVpxqw48kWbs8VP/unc2iZVq5EapwhnhEhXBA8rwgHtzf1LUkc5JLRupqJQWVNSQ5P
         RXqA==
X-Forwarded-Encrypted: i=1; AL+hErEXFoQNc21/DsJXGel2kPL5jSg6LLyC/dXEAFEZo30rLaV6ytEaa1DGpX0C2Y20PCPVqiukKZ1DMiVYqJvu@vger.kernel.org
X-Gm-Message-State: AB4q+uG/hZeOuUzp/5iZu0P14q/yg1p80fcBZPZ7PFjuLhV3M9SBCvHU
	YrsjuhfjCwpnf7tgJDZjiycOMUCwBOfaLjvSueOz+a6+CVpr90OiSxRs
X-Gm-Gg: AZFdTZf77z8P2nHzdOOPeb7Z8gACLCVOF47yUjS4omdTar3sTHs4TAsZARlqVGlEayG
	bhaZoOpfVmA62kHq8RgCtIQS6FSiIYN0Ud0QQmCzp3nwnz9gQb8bSCFkQZ/daMA1Pefu06oEaWR
	UK5fK0rAOa27N8Z3W40uwaI+eSuCnm9aHBOFVqU2ACV2eA3ppd96sZ0gODeggAPybvmnZRULxmP
	JNexeW4pa9arFtPNVQQrUbsyj1aG6QiSl5S21x+e7U5gvPpAJkTnSkhIV2Jmq0f3CO34Vi2bMkF
	rfR6UpRU2d9kmZYrB/puD8CgkuzB1PA28lo/zD7xBVXV0vCRpe862o5Dtd3tMz5VHUOcLJpW/b6
	wTy7RyKX2G0iIwhcSLnFox0HH30G6FNj7E/ogkItcCqcHl2chBWb2O1npi5GJZyBS1+XPfLK8rX
	hCAklGf5Bm7yn8f4XYsIrZEQCqOI+RcK46dp5J6vUUcLzGDgBjditt4xvTX2GvTuWUtrhpx3VdI
	Bsxdq4TtbLVh1vEfQXrpVmmpgqdfGxhUvqiZWBKqwW4IQ3qhKMeIHvpOWqZjok0IFUcsrdB4QEF
	KS0TR8WzuhFs0W2XlVgUQlpFMgz5pCe3wLTWRS6+BtM+KsnMeLfiZQidO63/qK6h4+09Fw==
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3724597eec.14.1796435065818;
        Fri, 04 Dec 2026 17:44:25 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17197487eec.7.2026.12.04.17.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:44:24 -0800 (PST)
Date: Fri, 4 Dec 2026 17:44:21 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: marco.mattiolo@runbox.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
Message-ID: <axNsBVyU9JV0I6I3@google.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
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
In-Reply-To: <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>

Hi Marco,

On Fri, Dec 04, 2026 at 11:13:12PM +0100, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Pixel 3 XL (google-crosshatch) features this touchscreen using reset and
> mode-switch GPIO pins.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
> ---
>  .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> index 1ffd17af3c53..6f9af51d8461 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> @@ -25,6 +25,16 @@ properties:
>    avdd-supply: true
>    vdd-supply: true
>  
> +  reset-gpios:
> +    description: Reset GPIO (active-low)
> +    maxItems: 1
> +
> +  mode-switch-gpios:
> +    description:
> +      Selects the I2C bus master on boards that share the touch bus between
> +      the AP and the SLPI sensor DSP. Asserted gives the bus to the AP.
> +    maxItems: 1

Does this really belong to the touch controller binding? This seems a
board quirk, completely independent from the touch controller.

Maybe pinctrl can be leveraged here somehow?

Thanks.

-- 
Dmitry
