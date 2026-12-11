Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990425;
	b=PHqWYCx+acAYy8tG1Wy23nMq50HsCkSC06xkg/HMQOfAYOc3Bkl6Pkw/Z9TwROJ/EUNh
	 F8hwLylGmxdu+/AqMS/acWBOr12KZ6RU0VeY5Nmxh505bMdLjD6+iaIkiruIJbdmwB3f3
	 ryrIPFD+vVP5X/Cjea9mjjPpB03xKHiM059oa7mwx0Og+ThvbM0xRVs0bGSSzsi1vEtZp
	 4hwIiDKq/64OHJZw7xDAr8/MHd8LEv6N4avoafajZFwZijVNufYqxkz8XsZ0n24Xb5u2A
	 FYPw2spkSlpUuGuOv+S/iPs6wRDoTrPWqfjM9elnatvGgH985lMNb5bUkLCGOFpOAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
	b=od1OljaNfndUlMh486NRm23h44eVtB8EJYv18O2MrNskiFBjMW89QVvXjlu2Q6QQTCXj
	 kHSWbTgMxH8/6V61CdbBmmd8iKz21TXxRMmmJxeCLiU5iCy1NrjfefwGTLjGv8J3HOJGC
	 WRLi8Hx/2e8oALZHLi/hs9UajmWqd1hTqHmK6RSMK218+iMdc6ZvkSBnIQJLcBpOQ9vxL
	 8PMX2H4o7OSlNcDICf5pvXvjSp0B5xeHEgoImIqw5NtAxIsXrUZdrlDpPiaJVeFzZ79cQ
	 QvLiAWUeezolNTB85QyJ3MDbJzHoNe6Ws4i58SnXUOJuSZlIQfHyijT7L4A7qgAEakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wi8Gmmoy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl+fM9cn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849A5606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wi8Gmmoy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl+fM9cn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZ4Z2019775
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:00:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=; b=Wi8Gmmoy8kVChgmV
	9s6e4D+jmkUh1kR6XLi6qEHFJd1CSjY3NewuP01/u4cq0gYYt3RKNmNXUSXNcL0S
	M+BQYMAtb9EqLjGYfsvKCAloIDG6bToE3U2+YEltdAbNm3qkTbE4uLF7eCWTOW4/
	Hg5FS/3uj+4qBTCW/b6ReHh44JTcJ+jxLaLARJRuDmSEK3/GKSREm97wqQLRdiml
	6logwlKPehP78wiiS+UISU4hWON/4SrVaCo6CEqvbHnP1Z4n6zzgODXZenl1bXLU
	qTwIIHUqXCk7Lqrt21TCKZUQ+ywlL0mnlUFHyUFpDU8KU9ryhj96DQTY2cGoFbu3
	LHq4kw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u6w1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:00:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so19211585a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990424; x=1797595224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
        b=bl+fM9cn2jOXvRdDAweNnN6I29FaeoaD7lt8vmzWHPX2I/NE/R+sP3HySlCuo4dJFN
         EkY3Xrvgv/lL8ObamvLxO+tyw9crMRRFfuoHV9Nd2NkP3SeS3rXpnyMCQHczwRFMQ8Sd
         2xb3CPoE+VKfav9+M/tWlDEWtG6Gg3/K9F95H8gVsZX55pChmIU6w6D57YSV52WqKi4A
         8CKIJo9mOeV2ePOL+gKwhabx3Sx+1I0A6ccWoPnEtBHtpkXpIH07onXfk7rbyoUHdzLN
         SQs38hA8fD8wgsUkjam01pGoiFrVYfjlrH+/VJrleZ6mtp5ZkVpMGGRZZlAUkKyFf1wx
         dvpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990424; x=1797595224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
        b=JMkhvfqGYjv5Lt7q9Pve3O4jLGwmBXKvBya90MCJ0va0q4k9pekkIAlOOkfcRasb3e
         S4w5yC14xgGfSZHvQnbgTq7ehb76rJwiP+z4RojuKgrACxy1PCvBrYS1LdVhgV+jl9Hn
         5vUa1SnHZj9CCJoWYzAp+TZsoWPYLqWAumnhUHwGDGfo0jMh8mMKLBpWsM4z2SUp4XIp
         GY43J8CdfHE4cWZ/a9B3h4PKGhsZQppj+U3NziELH0rz+y4Ws92ExJ8RfPswt095c8gm
         gNio9eSgizf40WxCxvL+7C2w/0lIrO7niGJd93WIXYcWy4ikeEmjPJ/q0KmtREYnlaie
         36pQ==
X-Forwarded-Encrypted: i=1; AL+hErGlZgPq6drOeG22SMRy353V581d5c6lFZxE98ocWjo2gljPh1jhOMj//GkIzvV/Z0r1mCryPiOqa14HCF0O@vger.kernel.org
X-Gm-Message-State: APuU4Z8dYopvojXT7CibwadcYVFOpRbUoTlifPI25dvqPyvY219wE6bs
	0Ucp3p+0hQecLcmVhYJGWFjmseXsgtse/gaGHax8kJQwcKrtxHgRJF/IdfXkHM8HbZr662Q47RV
	yBYOa/h7N95FLPwE4SDTIz6YvzEH5ZxAwFJtg6vaC7Oe50Hu5l6KKIqzEqnvLUlLSsKWq
X-Gm-Gg: AZFdTZfMHtwgcLzmq2kQ/y8/ggPeS83X65c/kLcCLyp0+cponnKlEjAfmLOmLTSDsJS
	OecapVhcrlVZZXD2p8TrRll59pCWJAN2OZXSh9QGcjqb5ujMt6GuDwha7VakilBivTKpsp5wEW7
	+/2IYzf5aBdLpSoXUENsH9sfpW0f+pYtbnrfpSj29O7afo7l5pdcLjF/g16iTS+A3f1RxG96wn7
	GyBLe/yb/LCrpUwIMdeyNekF3rhSJFzNFUq+UGIYthBml6XWKho1c9FGr7NP4MgZzFCzyaJ9lsJ
	VL229XHxyqD55dcVrvTptM1U+tQAjAZgp4DpF62n9n79rdLLbIgDg8RrvrtCaZw3WY6HYM33gm4
	AoyBhQcuxrk8oyYGPbQaOkUizoo9JGfFFFhA7cThPpTQjiq0kCb6iBkm7M+LcCrpQ2ZjWQd8=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr319911585a.4.1796990423300;
        Fri, 11 Dec 2026 04:00:23 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr319903585a.4.1796990422695;
        Fri, 11 Dec 2026 04:00:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d33sm691388a12.6.2026.12.11.04.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:00:21 -0800 (PST)
Message-ID: <898dc823-0f52-4b1f-b1b0-2d8c94e59aa0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:00:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add MPSS remoteproc node
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX5u/L6N39xs76
 yZX4EkRI31ECvlsItiazcpWZykLub9pV61mqqm0IDYPGSp36zs9ZJE33dvfE03pVjs7ZIzfPCwY
 +xZJ9BIcwDl1XmG5wXcS06piybGjTr0GZY8hLrdYmjLlFcus+SAtMhBLC+uNXhSxmW/CMT1x8FW
 SuOM4kc1/Gld6ZIe+Wb1A1uDYN2Z6eo3oqB4HIxIjbcQAaQKSCyxXm/hzU71ICVLKgyzYkPtfTu
 EigMKujwjN08JlwUfZIuPxKJRIGL6CePSSv2BP3KOA1hgGp1RkTjY3nVhTnXn1Yogq6VUm2bEDa
 p7UW1n78Q9GKwESHZndGpz9rF3Ae7WM69E4fXMrZUKBibpf9OVv3NYCdTCx8IQdOJwTb8srQqDP
 PqpFihS3XwiqT2xc/GarBqXS1NRMUe0Vwmfj0XTdQI5UzClvJO8lDl0KQFvyA85UkyFiaSt8rRS
 VTc/uV88brpPLXjvBIA==
X-Proofpoint-GUID: GZBmk1OsDVyqqNxhY5qKzYT2s9JyFLxO
X-Proofpoint-ORIG-GUID: GZBmk1OsDVyqqNxhY5qKzYT2s9JyFLxO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXwfKw1Oc1/TC0
 8p1DpQAYn5wit5sllwxF9ALHdXDCN1ec1/x5BK6NIuwhLvPoG3EsVbPvymb2HgAR3ryUDHIBb2U
 ai8Xx+zRyQNPTboOBw7apfVjS27190o=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1be5d8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=sGU7hFmzXHnoqGQaYa4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 5:23 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the Modem Peripheral Subsystem (MPSS) remoteproc node along with its
> BAM-DMUX child, SMD edge, and mpss_mem reserved-memory region to
> msm8937.dtsi.

[...]


> +		mpss: remoteproc@4080000 {
> +			compatible = "qcom,msm8937-mss-pil";
> +			reg = <0x04080000 0x100>,
> +			      <0x04020000 0x040>;
> +			reg-names = "qdsp6", "rmb";
> +
> +			interrupts-extended = <&intc GIC_SPI 24 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line, please, likewise below

FWIW it seems like the binding allows a vdd-mss supply (pm8937_s1)
but the downstream dt also takes another one (vdd-pll/pm8937_l7)
so likely needs adjustment

Konrad
