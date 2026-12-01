Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129154;
	b=EhNdONG9PN6nAL9IzPB/v8c5x7ho9JVcJX1znUyqWljG4j92jkDlL2p56ql9Bn0lkTyB
	 /4oKBb//sh6RhToPDibQHI7kFhUlDOve7AanQVIarU7PwtwRF/J7ridGAUnQQBmRw2ac3
	 nZcoue+3y3QSgQxFWzCUaEzwX7pqsLN8FDAGCkoJ6HnoBOusgOeupJ0n4Fs/9PCGgBWJb
	 EgYl6CvOudV9gZ6ARn+SMAKkyBd+BpMGEm1YNZr9jaCQob4PtmsQjfO2gZ/vFD6uE7BSt
	 hupdbYBaO6NlEexv4nQOEHC+WmQzKTj7siyWAnJMvmhdk0OVqjTT6KN/1+N+c78u80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
	b=pbwdyPohBfduooWdJ3O44YWXsk7GYsz8aXJ3GyePdJLea0G6iGp3SX7uJMGeB41WxRrL
	 /pLdcGKG3tqIEkhLv8MDtwzDnN1iiyVHDK1MkFkFD7emJgt9VRV5sNU4YEe9ZgiepWmCy
	 tnlrEMBhpc6FFCrFmveplAIhRyRhq4Fhn1niAH0uZ/a1kUOkBYor78UL+2QdTozSbvko7
	 l8tMxByJ3Wq++DHVVkbYebeCfoTJ+trlV1jhptfXtT2LQY/noY0TbcNlfbH3UV5weg0Ko
	 DPeq1AZu1rKwc/iuD8jSOL7LjYxbyyoI0YAqN9ytNshYG3sGiTy3ZoaECCJsl+Su62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B024B606A6AE
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B024B606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARWKi3032819
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=; b=gR72rPiwvP0FCT9p
	WnHyNS4/Eiw6VVkGj9KQbfx+ylERA8cJdnNnN32pIGJtY6+8p7jF7fWp0dVeJxYl
	EbIuDsv96k51c6ievpdYw28etOPTPWfo8cc2NhCaeM6h6D8m6vkbbj2a/2YQgitv
	qPbSx/fCREiu4uv2CJ1fSFKoTnuEGgs0s1E3hOAWXTeKwRFnOnsoOx6R1LpIouno
	VGkL00OE3TMuV71mN7C8UNXGQf+XK9s1DSuDb5CwaLQjZ0McdM6PYAj41Wymev8U
	v5m+fCgVKkEQkJxWOEPFfRlgRpw4bysYZLVJEw/UJvtmhR4dSfbVQFKfAmOC9Cdm
	dtIR3g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1h5uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso30963551cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129142; x=1796733942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=RJAUjqk00B1GJ2bQTvUL60d79HtQihHlDCqOJF0RebBtPjuG85V4qLi5DVv8X99os3
         ACOMmytnWZX2WBawPdqKHuAIV8729B4JYiGCKDkcd1TRCV6sfa5HFi3/e+tWt7Ihc70b
         ylYmqN23HaqlhjdcsYjBGN33O4Ls4pKmjAHVz+E8G0wzyQzKyo6pgyeBKkwPb9qI9kNO
         29AnMCQ/yRs0uTWYoaOTnH0KNOjPo/DmEcxPoYpGXEY2Tnuw2PtsYQ3XuNhZQjk6EgnB
         XrC/Jc9KKMTTRqMJl5Lsbs5EHhgj8R8DuXdbn19enks4GiO4R4NuJUu1yHvMIe/6ulZ2
         3Bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129142; x=1796733942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=U6jiSNA01r77KHdZqjuwJdCb8pTHtKtc/+pcbliJb2bV2xJki9yAzUKj/EsI5Y/O39
         pNsG+IQLgZ4tPtM4AF+aft2ZXSzcLLhrdT9Zw2RinY4Kh3vrHpaACII7zlm6z4x1f/Wj
         EMNkmGnvIKfqT6+TsjPyPqUjWviK1CqfR/QZO7xyAN9yJVtpOWJ65J+nNIBCwp0OArDc
         ilgQ1hez/qPNWYKCcGiR8YE4vP1zpWh/3gEzyJJj1U4YOgK1y3xBV5/ePQo9Jgrt9kFa
         pKmqUUl6l5IOs4uZS4p7sLL98vdGlPPrK8qblPdbfEAzEqvrGqAVRO4MmyIu0NgD6mUn
         pAlQ==
X-Gm-Message-State: APuU4Z/q8honz5KNCx9cHrJSAM/N3gMyxZ5ZQh3hh5lqhdc7bvnjouSz
	Hpes4+WnugYcfEyZt/OSTIp72HbGvkmDFDRZxL+i0fI8FDFp86v4xT6B19ImG44VyfkG3qnOoDT
	mumkFHGbT03hV+ci6ERH/QIMrwLsIgyDNGhZoe79ZZeDgBjIJsCxy1Q98Z041lSGOBfaX
X-Gm-Gg: AZFdTZeCvSBhlYiWMEJt+HlE/2c9TjPDgBiBernWaFrn5I9nol5xGF1w+wrAoaU0ekA
	50nBzHdFLYztORoyvJGGYA9ajmdZpAV15zNj5S775RQmkZvXAJGj4FAPhf8kr7XkUzJhQ7DzSlO
	Q2v21SfnYUHlt1Tk09xldwQztWs9VZU1TLSPLRafiosFDtVoFBkokaGFBlAPbhrKZ+nDgw+9fDO
	K5N+NzG0HBg+W8dthwAVBTj/0ptkHpbjcOxIstkNUGXoV9ZsAVmn/vB4HnBc6UF7+EYl5VZ2nWo
	k5/BtlvO+WP0pcp41bx0gSha98ghxQoYeN2bsz+TrtTvY9lIBN60oMxRSvpk2a0kTWVFqMzV0NE
	6iY0mBs4T8uIogonahzF/qNxwqDpoeSpDvUw2prs8lz0WjKURy3mkKKIN9hUxCMDZmm4vog==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339809585a.0.1796129141638;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339804285a.0.1796129141107;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc0d3578c9sm1952762a12.15.2026.12.01.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:45:40 -0800 (PST)
Message-ID: <3944e781-fe8f-4b1b-8a13-e88b5f7322dc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:37 +0100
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
Subject: Re: [PATCH 5/7] arm64: dts: qcom: eliza-evk: Add AUO G133HAN01 LVDS
 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xQK9uog-va6cgU5Ut40-smo41XeV3FHC
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ec176 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=uD3qRHRxFKUBt5stC0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4hRWGbRoCSGv
 xkkcsCxQ9bJxxQv3lFmFMMjrtL9aZKfwlR8Whi7nmX0GmPUuQYY7J2l2t3iobJG4drHDeywKHH1
 Hry9gDiIvWmgQtoRKsMYov0JJXon1XA=
X-Proofpoint-GUID: xQK9uog-va6cgU5Ut40-smo41XeV3FHC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1jhTqIpAfkfR
 3yeaD7ZRZNANyj2uKpVNThtuodgNdCl61yxJLFPCu7bEzq/Z8cMTfWCnsmx7ZwWjrRhY4RyleDW
 kXwq/LGrz2EupL0HAIC1DNZuGOcGHfgACqCV0WDvLEkleJSnjHWmn0EYIWPFsNrPOUhZxpG+0Ks
 Bw3ceNoV9mRQX09XQcMiP8Pof6jBzuAHbEACqO3hvyWX1FByMrnxmB4MYjM75Hd0wgVqS49l+27
 ooRLpglECz1o9DIzgP12j+qgrenmFNq1Eyq7/oICvjV7BSYqYNZp6nv9ERr1djZnEfjH5EXRBjR
 twMIyZjxALjWghm7peY7U3l9wOp7FskdR4NwZbx3c+vSnHZ1Jm/aKSoVrVu6k6iLyLaVR0nmStB
 nClruVhtAKxDL0A+gPQCKW1bhAQ8rTHpX410eVeN3F7Fo2LHCNlT88eHh5vhvWnz7KxIn/djBG4
 7QMSnbzbQV4haonWmCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the AUO G133HAN01
> LVDS panel on the DSI0 B2B connector.
> 
> The LVDS daughter card uses an SN65DSI84 DSI-to-LVDS bridge on I2C4 and
> shares the display bias, reset and interrupt lines with the base HDMI
> path, so the overlay disables HDMI and connects DSI0 to the bridge.
> 
> Add the PM7550 PWM node used for the LVDS backlight PWM output.
> 
> The LVDS DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

[...]

> +&{/} {
> +	backlight_lvds: backlight-lvds {
> +		compatible = "pwm-backlight";
> +		pwms = <&pm7550_pwm 3 100000>;
> +		brightness-levels = <0 255>;
> +		num-interpolated-steps = <255>;
> +		default-brightness-level = <153>;
> +		enable-gpios = <&pm7550_gpios 2 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&lvds_bl_pwm>;

property-n
property-names

in this order, please

Konrad
