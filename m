Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587752;
	b=Y6V3BdLBLMRQnUBrAXrROytuncyZISJEuHP9BGMEYpPbpFUVjsYowWPhfp89RJLgfoCC
	 14Tchl9+LfvdtvOS+7BxYJcHZG2hdy+cm0xRilJgBO3CqyGONTMEOIcoOnak1VBMHwhCO
	 2CMg3DiEVhFNQw2vGvybnf8z2aOcgvQH2/2VpoeiahHBuQUUMO+S+UBC6iOtMVUSOBzyb
	 /42wQEVd0G8/5AipEGboBoomTkd4h5NMGf+73j//HscoA06OtnBbi319Fry4IXFzeH/Ej
	 2smNTKNcZK21yg0IraEfentvFw5BpORkQiAvvMdw+ub9Uv6PxZu2r3odearlF8eXxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=;
	b=w1S/9g1mGBOw0jNxuEn/089Q2RME0CJvMvIv2YIQVVlEMq857nGSXAT3UELxUNqgr00u
	 ubD6awJoGqlUUuG1L1qgPYrWGvRTRGSZd17QVJhAEMZXSVFPXcWWxmaV8ytsx1yL86H5B
	 I1khhCwmlgtNg0DYZahkyMRv1Ouio3wendlFajrSauNNlD3+5mXcqIKnLMsqBUzCe+iU6
	 bZI1Q9VL77z2m4WBkz+8LA4hBAMAdBTV52kYzuX7yB8HMF0FAYnUn9bUdnSdYEug0RJQk
	 /ttMsu+hyGNK8h4a4FvPcoTn3gMIJSIjcuT2Ub4imLUjCuwNQrWTT2/ZacLUG5uZikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BU1hEjH4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9INHVJN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B59606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B59606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BU1hEjH4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9INHVJN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QOPn2637415
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=; b=BU1hEjH4lb07TK/D
	0+EDYdDFhC6xqCQwJCfpbSDmVsb8T0MwE6JwSpGkJwIjFTI45jBZuPNH+WaFIISv
	GAIGCW4V4E21YRBFkyiE3CPibNn9mcoZaaEUytfh2/W/lWnO68DuCKkgt4VOFe7V
	CN8xOeSYMKjUQGhPo3n84dGwDWbBlgiY7MPUudtYuoUzc9SpN2IhfBhzCxFkGJsK
	G5COrLFFuHvyBW8veTgw39aKKk6xhTfH2JgIJi5J0Ne37ETj9HK2WcN4cQk9VNuR
	wbPZlF2lB3kDaMuQxHHysc3RcN8sT8ZcTwyXNQTEGAM8uWLjdZq5nYh8Dk7MN45Y
	XfDdcg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp88307k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921de0e4f44so4618486d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587749; x=1798192549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=;
        b=L9INHVJNVwaGroWXOKWDGp8m3qb5RIJjLJHFUV/1OaF6nWXd8Z1+kfxtisMGewPItD
         Hgk3MerFNWvCXhQk2PvJkGlDYGv5lxUW1dyqg8tiUqn5DjxrI11StkZrQSEkmdqkaXTl
         97YxlUjzJCXIUSsk1EJ+/lTv13mO3gbG5Z0JBYDj403/9a2AlxNs9Pmc3AM3DOzA9oSJ
         kdkDxxUI6pr2ROI3w/O5r8KkGFIyLz7U4FBdI1qfQCVw8IRjXJdVWmreBWBsA9j65tn3
         jNestvsPGD7csOLqn23MRcW0zqeQDsoDgoeIk8/r0XX7GMA18KLxN4hUCtwWkprN+l+M
         DSXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587749; x=1798192549;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=;
        b=XYUmi6Mk1yQmfdUXuinGAVH76xwBIY1SnhAezB3RLQtV3gnJ79csCcSSXoKLZu0qA4
         5b9po0bDwrLtfNOlooD1M5ZMriYoAPWA2TEaTHVtyjujJxTRapV7s5QgrMuYQP4LV65+
         5Rx8rb9kXO6i+4SAgBhLR8yZt4iVaBKAV9uatdp6Gdag6D1EIlB+TLJgP90OGIVK7ptQ
         A1Vkd2e/AMYWFrA3xXnlkZGUknPSMm1OAFrRur3PGlR4aqE6jD8hmuNQLsiqZeWSSg0N
         y+DZqgxWmbq3Df+AKWAO4In36MmyYGfa1IMxyMm9fQBNf9rIWxN7jRxZgjq55YAZgGo6
         hWyA==
X-Gm-Message-State: AB4q+uGeZ2qJoTnWBi0g64mXUCAyC+XIRORSEY3QGLAjVgf/8bHnfuAH
	zKs1gYKa+ItAYtL6QegEv3qXBpMatAyvgpBlK6Ubs+1wk8fwJ1TqX+8wpcZF3060P3mQVDxWUzG
	5KYMj+uJkZihiUY4i/FR8kWrn02iIIeghY4cjejuFV/w+z8a1IMpw8rRLdMfL5HVKWxO+
X-Gm-Gg: AZFdTZe096aybYOcYd89xlacLkBoYsCsEllOr1SU3BYPmEBNDrQVHc92atD+inf8iSt
	UyJSrXDC0qRaEaSrIsiYUG6m6CIuCP0nnBHEPKcbA2ircj+yk9hjdrpNbSF438qsowS8N0Cv7tj
	IFzYguLBQTa1Id4/vRb6KPWigiZ24k9u8B3DqqLJVWJe/eqxdI54LlkLaflqDVvrPRwuHAb2D+A
	R2Tnbd5zxfsodiHKj62uaAxD57zWT2CepfT/85uAyuNDTujTEoAYW5skv+kpgARtxrNClHxnsSH
	0FCyZEVqd104JU8lVYduRQrKSzrRbiNJsCfcXxErmPGXT6f5p/cbIi7uA/LbGIteqEtbFoBqupY
	YJHqFZ9i4CT6TUA97Bu5oz54g/HX98+DDqNmHcICJZJqs7MPyI2xjnOMFURSBpUTVZdZhRN8ETR
	QOie/7mg==
X-Received: by 2002:a05:620a:658e:b0:94b:3ad:634c with SMTP id af79cd13be357-94f1374d93amr769813085a.6.1797587749616;
        Fri, 18 Dec 2026 01:55:49 -0800 (PST)
X-Received: by 2002:a05:620a:658e:b0:94b:3ad:634c with SMTP id af79cd13be357-94f1374d93amr769810985a.6.1797587749142;
        Fri, 18 Dec 2026 01:55:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm3667331a12.30.2026.12.18.01.55.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:55:48 -0800 (PST)
Message-ID: <2ac0ba66-e853-48e3-a9cf-973dab42fdec@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:55:46 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add the lower
 panel 1.8V supply
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xhrlzxfIgRk0rtb8HyJg6QsghqE42ft2
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b250326 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=KXzRxIleJwlRCTj0rukA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8UpNwdHdnDzb
 YpQZZETupEvpDdBQfYsjMmqS86pSFF/ih//lMAnJ1ybziI9Yz6Xb6Iz7xZNtmWG1Bnp/2FP3xsp
 GnM8xa+zcGYtqHDzTfM5hHfdp3d8TdNTU3UIw94CSzZev9K8qiaI4k2xrDjz1jAA1VLydnQmyO/
 UNa7rb7R+4JPbcWxs4SMEu9H4YzSBCJmpZN6Rf4sH+TbiJpoCRFBNvoIG80bvWrAOFqkiiQRMsa
 fi9glBL/WNjhVylbQT2pdGOeZthBK8IJiWBJ8im2KJj2hpUVbN3brfxTKQcEINIzdBeMl3/QoNt
 YYDS57Xfwvn93qW+5LXUlfTdBgJEpAT8yVNzI5fzo01aJWFUOGSzez19ut5EAUb3jBB05+Hq7lh
 /SmsRZX1yhCQk1H0+Xt6kEUbdneAgeJ06qdCmTuj8sPcBQbO/hHmAoU5k1qOcByGlC7SgiJld/j
 ia75UuMhWUbLY8ZVJKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXx2n10+sRwJ00
 Q39HQzM1giF/5xBnwuDJXOj000CLYVBdDJ5dTtKFp+/9KA1ZeIOHxKicgf7xGPbRFNsbHzYfmdy
 3zKUSd21GW7EppNgWFDWIq3dxZi4Vgw=
X-Proofpoint-GUID: xhrlzxfIgRk0rtb8HyJg6QsghqE42ft2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/18/26 4:20 AM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> GPIO 41 switches the 1.8V rail of the lower panel, and the TCA6408 does
> not answer on I2C when it is off. The bootloader can leave it off, so
> describe it and keep it always on.

You wired it up as a supply of another regulator.. perhaps it
should just be a supply of the IC?

Do we know if the panel itself has more than one voltage input?

> Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
> Assisted-by: Claude:claude-fable-5-2

This tag has been deprecated for a while, please drop it

Konrad
