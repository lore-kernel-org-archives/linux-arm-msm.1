Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825429;
	b=MskGSzGxZo3cwWw0XLfrZODi4SPJ/E68Ka4yih070bA1Cq6rMtPWhQ1talwKwwR2bzJC
	 2oXeuZRmABA7w67OSvShhSljA5PK2WKtVDEqhN/hx7KDaSzVbIdBwyVBT7N5c5kpAHJX+
	 AtAPllFIHyrAKaKyPmO88oC47vVIAONJWLJs8d3HuPc7Bm6eI+iV4fW7JQqaZFuxsqXau
	 lSjNv513cYhjrxiZ985l52QzL0neatEHFnbv956XHYmlPeC6otAooMcjhTv4mrTXXdNry
	 sEtPr+i6qNireNTPusEqRtrw+bVZylIE2+FOMT/VuuBK9hkAeJGNa6gsDX2XGbo/GSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
	b=zJw4AKDIu8aowmEslCh49E4H/PzXr+vW7L2H1svcNwYYyVqlHpGXpYy6dk1KgzeOofbg
	 fJbyETOjHtX4b9IqRiKimWh33Jpl5lwfcpUdPX+QTltsPUuAXgWS3f8MD2XZhRdjI8p8d
	 vuRwpirZh4f3Pc/CV2NkJeJF3+x9LgDjfUY07ZB++R4iyMtm4HJldEf5F9Y+iIe95tUsQ
	 wKEAxT2SFLWxMMnYCZY9rJlGRy1vhEHHhjOsY1C7yAA1Lbxh95CfeSaNCBO9s5IL3vDVj
	 eOWXh4ja98tqwv/0G8afidltJ6pdI0Qju87bc3qfubNFQG+LOdnZPGfBksH3WRQebtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxOOfpgQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbe5VBdY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCFB606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxOOfpgQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbe5VBdY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKC7423117
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:10:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=; b=FxOOfpgQ/2rdBc9N
	Y6uv4RUULiCGGJlZQi4uYY4TTsqwF4cTAqgwTvnFsrvBs+C90HhPNlJycxQT6h6R
	eZrfcJdK9gMdYoE9DGDP8Jtw0B1gp9WJpPSnxC5P/8G3jfhZRX7RbzAI2KOgR3im
	RepExwXMbjIzzLmzKCvXVkhqkVyDnbKo+2xkhOlsM9Ee/sOaVrKmYy18mRM1lEZI
	B21hzN1bIzLIF9f2B51noj52RYx56FCDwLNB9qJJ/TGyfdvoypB0x04Cfs5Qgek2
	mudc3naN52TzsmbX8G2rpf6PHXFaApwNfvgP6DaxrTGmzuvglLd27f2dwRZ3ULfm
	4cTuDg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv43ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:10:28 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so42993137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825427; x=1797430227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
        b=Bbe5VBdYGRAQ+XSBAiSsN7gMtqBvhu5NfM96FAsOTWdiRcRlh8ndlhyuItoM8pTG/Z
         MuXeYmnW6vSfrsDdisJXBU5lHoMbO8z16lWwKcf99x6q9a/a2L37e0WQB4xIWtg/NLHk
         D07Izq5V9HotKYnAw2x826O574sthtTSSu4sLyff+0qFDz3BP163LxnCd40lVWrg8oQK
         B+8LSvwmDytrBsL+oEq4zhYRk0dOLIW8EnrB4Tb6xkNIy5XElkeetNrvCmRU0QkmLDYG
         J0avco7PYc4umj2WrB6Go3VQSz7+tsFneHZuQ7RRcMJyPYQ4UxaUCYzlQKOxBfnvr/sG
         y1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825427; x=1797430227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
        b=WMdeX1FF7MTzzLtW/24ZFsQVfT3RQKz/g91yHUdedWXtweWkx3UyXYTxEAqDhnR99A
         wNvC8rY6Xpiy8Y8iUkqLRN0uNGe4jdEaJxYgkJlnrkOQJ1rgw/n/iRrhD5idxL/UjS6e
         Bpc6J7rWwMjIYiJ8IX1Ix+XUOFP9t3ytLNz+DmLL3NFKeYc5FLUwyDnPSrQhj77pWlbk
         r+6KYDr4BOLymcPzHEjZOD43fE9aHYBSWes4vKKKH+MdfhcSgVMWzwdHV/wOi9uPaeof
         keHEJ5MKJblQb2B8xOn2QgHkcES/i1sp6+qUurdSySbPrLxPWUcVYQu6UyaFG785wbuS
         BBuA==
X-Gm-Message-State: AB4q+uEwXsGv3QtHcYbD+YyejfkSCQTFQT5czNtRDEbcj+effCHN0frM
	KXMMTAUTBSXSO+0AFQaTTg93EMtzBw6MJWPsCmP6tNNve+EG2N8ZmyzmVvsfC/uNSTyeJCr6j+i
	mAfke/egt4tQ501JolYiMZdgeS13U86OKPyvnLA4MoF9b78v4u5VxbEg+WB0ch9G8/g9A
X-Gm-Gg: AZFdTZdoOW1gRdnV9q9nC39zNt+8ARU/ikT8K84KzRrExMroiAwGGYn9QP9vAW1yEBW
	b9cF5t1L6gVE5PDp5NmpgzHNy5pOadFfX1kBezrpnHIEhcGWYdok6v+aW7ijCJ9M/zcqtnkBMHT
	53yni0a/BBm45LTI8gPHDlCcbT3Q8qwwrKmlpY5H+bejLewS0NbDRYFFG9zoIfCdCm+qXirI+cz
	CbWM0/gDrmkBj7YOh1m06dJDox3i1B6pN/OMAVV+pczqjyhFASSgZryvJQUKC3bdebdbDgEMMtu
	sZsdJcZvLGzvPsXVzobZaKpnlruGkz+MevFel2F0YMddass/VQZuIH0u44L9FI9GjMTq6LJLHxO
	Dn860VEgqmiw4L5XFLZkZJAKDMnobOcM6zCq2uj80iOArVncQQrm5d25E3l7Bpic5xzLI1w==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr557297e0c.2.1796825426559;
        Wed, 09 Dec 2026 06:10:26 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr557239e0c.2.1796825426052;
        Wed, 09 Dec 2026 06:10:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm83284066b.53.2026.12.09.06.10.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:10:25 -0800 (PST)
Message-ID: <401a7b81-8ac0-4be6-84d5-5011ef35cb16@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:10:22 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8350: Add Xiaomi MIX 4
To: alex.andries.aa@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
 <20261129-upstream-sm8350-xiaomi-odin-v1-v1-2-4711c4fec4bd@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-2-4711c4fec4bd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: S4p3cJMr-fFIYsTnBsRsGcLeIC2hljy5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX6LgTtVJ3h5DX
 kIfGZsCM7rl+6Rt9msX30xbgEuKxUfbrpQcxAP2TrF3bq7UsSbHgcPKWxQfXLa7wxFCPuq+eJrP
 rgoqQiHvGvRgoqryzxi3auJzqhdnjkrEkMuUiAhEcFRIAHgfcCCxxJ9Acr7CQo4tfjmPGY2W8N/
 AAZy+Hmb2VnEgLAncYCJFmqfbDrNqos6ruMewVJ9wJkt5LNmFnPu+STr2rnRj3Sp9GRgj7TfCW7
 68yzp+YgEvuiTYMwDHXhja9kdvrPbR5Wm1zNBZsrnbKZbOh3hHegRhl4Ifln0UheYMtj09AGS6b
 aAga7V1Wf3M5dE/dR1bNTAUvCvJt0TZ4gY5SXg/kzCawE8ZOb8VzHanVLNOpgFXpTPHhK1jPZrX
 7J3SZkoDFWEltRd88Mc3GrcYzHqPvUKvEee+mEWm68tA5sBYMVZ9vEYKqulfFTNxlPujAXmfzOb
 EB7O+SityowfxZ5z/HA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b196154 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=PNHPhgqjvf9PDK3cpxEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: S4p3cJMr-fFIYsTnBsRsGcLeIC2hljy5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX1tb+TiAXESY/
 XqA3Rg6m/PcHnMbCtnpSJ6VkeyluQ7VQeN3f1mtYa7EctE6PXg1Vl7e2i2JimPF8zgR0mFyBRKf
 O62Z9At2n2YftXoJRLB30CvjtPS7Y9c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/29/26 8:17 PM, Alexandru Andrieș via B4 Relay wrote:
> From: Alexandru Andrieș <alex.andries.aa@gmail.com>
> 
> Add initial devicetree support for the Xiaomi MIX 4 (xiaomi,odin),
> a smartphone powered by the Qualcomm Snapdragon 888+ (SM8350) SoC.

[...]

> +&crypto {
> +	status = "disabled";
> +};
> +
> +&cryptobam {
> +	status = "disabled";
> +};

Hm?

[...]


> +&pcie0_port0 {
> +	reset-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
> +	wake-gpios = <&tlmm 96 GPIO_ACTIVE_LOW>;
> +	aspm-no-l0s;

This smells really bad.. is it necessary?

[...]

> +&pm8350_thermal {
> +	cooling-maps {
> +		map0 {
> +			trip = <&pm8350_trip0>;
> +			cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;

This thermal trip comes from the temperature alarm, which is very
much not what you want to use for throttling - probably something
like a skin temperature sensor/thermistor instead

[...]

> +&rng {
> +	status = "disabled";

Any reason?


> +};
> +
> +&scm {
> +	/delete-property/ sram;
> +};

Likewise?


> +
> +&slpi {
> +	firmware-name = "qcom/sm8350/xiaomi/odin/slpi.mbn";
> +
> +	status = "okay";
> +};
> +
> +&soc {
> +	/*
> +	 * 0x14680000..0x146befff is TZ/HYP XPU-protected OCIMEM on Odin;
> +	 * only 0x146bf000..0x146bffff is HLOS IMEM.
> +	 */
> +	sram@14680000 {
> +		status = "disabled";
> +	};

Yeah that's expected, what's not expected is anything triggering that
at bootup

[...]

> +	wlan_en_state: wlan-en-state {
> +		pins = "gpio64";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		output-low;

Drop output-low, the driver asserts it

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default value

> +	usb-role-switch;

This belongs in the SoC DTSI

> +	maximum-speed = "high-speed";
> +	phys = <&usb_1_hsphy>;
> +	phy-names = "usb2-phy";

Is there no superspeed / dp altmode wired up in hw?

Konrad
