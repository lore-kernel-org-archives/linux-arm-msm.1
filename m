Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643601;
	b=hZI41quuPgZ0BCSkbIOTE8shlkEaY5Y27UrWkPWzaj2aarqGqjTDaYffCVDfQzi4vIIL
	 ipAmVCUTyGpepk/Q9b5GjJG8/szOcBdMFDZnqW6XW43jevsE8LexyRU61uND3Xbjvsgvv
	 Gt/EuyjTPzuNxJVanpDS3usDASn/0nMvu98/S6NzrSFKbkvsOJpOGbNNy2phidaS+d6hl
	 fuUtYla4c9CmpN/2/sVWtKYdvfibAIMEh+6GjLdyQYVc/gz/HAOHKTsev2b2P17HTKmXz
	 J8ZgtiBrhmrPbsTtmcSTVEJB9Q1J6zh5oCbxCkQMNava9IjCAc99fQRAQO9qnLtme/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
	b=nVCm5h6xmR6jYU/drPlyiUg1PddU+0rcqNp1IwQM7XNsn5bCGTq2/zUycVJm4S9av16y
	 sLgosoaRCAZJm9KxOeUt9mtsiWBzKAGuCLtVSWzES+DuAqVYhT/IE6uD96zlYXJSupe4D
	 724aaftRwOY1BDRJqXCHwzTEmatMCbVc08p514Wa1tcmhhUSJc4TJMzm3xNXpG14o+401
	 T8PrentuwGejFYMIiIAjmRkrJQFf+fTQBvLQHACVOPJ3I5UyVlK2zdXuN74MjpkHonIxK
	 qf7NCAPZDViCBbE4HM5AcYwFbGywVsj/rdFXF0qB3iQXkBwLO7eq6Z1OZO0kH21czLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9sa7j1o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9e0vhtW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E58A606A339
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E58A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9sa7j1o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9e0vhtW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBbE4162363
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=; b=S9sa7j1oYN9fly39
	+j6yA5iGDcDlKqX8l5nfnaSh1P6Xr2l466C7zerNq4o3uL00vMFBs760umRWk70L
	c90LSBXb1jgvuT8ebnvE0VQ4bcWbRQ+ADsYJyAosCcLfDc5oaabnoZg+FKDVe+YS
	BiDtorJZ1IqUZdauQpC0bWqhwi3IVLMm4K1gbLdjHHXILiKwukUYbJiVnqVkdyGm
	puG0Y8C9yw+MWLyjp2hzGv03nmu81a+i98YZX3DkACJzoukSA+3fF508DspXcsTp
	w4wQ9DZHXJ7boJTOCU7dVogiLQav7XhulwAERg4sdce1IGxs0l3nreQZwFy3W1fH
	CZSi8w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0bt3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:39:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f1f2ecfso69756785a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643599; x=1797248399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
        b=T9e0vhtW2gW+/JX+VBa/ibxVF7KnwmRift29qgvjZzobCCjVPmAdS1fv9b0bMHQqAK
         +hfDamYoAeQ74PDKzouhVQRQiLsGz2ToCjxAV5BVwVyrsBWsVGSWPzI43W0uUu0yUg4u
         uM0PPfYzF5GKDaHg0bqGLFsepWJuiQJJA0sBIk5++EacFZ+2EI11CEucU/xmHheHlx/J
         EKLjyN2dRy9HfY2hfkYBZEmEZeii4LZubTYbSdxlXEh0dRBSZjjq1D6MokJ5iEujtZFg
         9uqJExR14gu6XDpo/V17JEK1FzgVuhzyZOezCymZr/Hf1+2jg9jl5UeJRoHGNghVQiUE
         mOUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643599; x=1797248399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
        b=S0r4BpDQVnInXOxJUSSnYgS0vi3LC/DDvhjQ+5Q6iMttYyjDa2B+otqJk7yejD+mos
         0grlbS4L0t3kq98Dm3yV4PsFEje+0dNBI9mNITdVoSrzt+l8pMyA58qvxrQhFrwJRQvi
         sUTpCqFeCeemp9luJd5hPGvFzuDA1GUbUsMrNxHmL5WxcMSUv4B9mSLN5f0TwntR925Y
         j8gqZmZWTB05tBf3yMVnkA2JCpsMBiF0yP3xjKjM+2KouzyXZTmIzepO7ESAHEHYSDRO
         DLokKlPLE1Na1d1sTYmVBYGPcPIGB0nKbGvGvcu6RZKf14aKXkOZrcBnZzOSEaUoN7Hq
         +cFw==
X-Forwarded-Encrypted: i=1; AL+hErEtEmpu+9KsmjCeJoVNhOAGPeMYpl0pWgSAQbQharWZ7FufAVq4FuqcoFJADUL7xQWDn9/mS2h4MyL+dU7B@vger.kernel.org
X-Gm-Message-State: APuU4Z/9p+MsdV+zGfJ7IpPlcjOHO8qJBTCzra67Pg1oF+bflXJW8Oe2
	sru7ltwic5Ux0yw7HGI+ZwJepo8WX+6QeWssPkh96Ls4QpTa7FDLMIQdlAMTz5hIM7MysXG7bgQ
	QJ4wcwRz4r7fmHRFqmZR+A4wh9/ZLedOVDky1B3OQhwWFA6QhMR+2jdMMbQu4Jzh42Hy9
X-Gm-Gg: AZFdTZe52sUPv2l6fIR/jl84iIZ37SmKOAthRPxpw1GkSPRChZVvGtYFdi7Zggj8mph
	UCVErHb/e7AS6haksV4XH9SrEDneiLt+8zxvW1zr0mmdLgo+5P253kxrAwahAj2hC18ENp6mjaO
	r0YC3BjTzV5XCNyC1RUHx79q2nycUJ0nISIl4azZDXtFQiaxNfjvRGMWhumL5P8A2CDbrjIl7i5
	0Z0hTE/V6mhLTaTR48HuLRFsWyvDU5rmweTPn4MIUNOiYJwHV6cINx4atmCQUjoRI+JNvZgNm9Y
	Zi7ejVuNnT13MBWEr3KPscQFMB9aCJ3AkBD4b6HzE6IZimtxz1JWhCu9IzvUzyGc+rt3gFh6oiF
	GRsCS8IfKjlQlw4LM6E+opq7aAhhhavviWk4o9OeDTODWWVbdGs7+DOmA+Rf/OqPuaYUh8Q==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr102762581cf.2.1796643598762;
        Mon, 07 Dec 2026 03:39:58 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr102762271cf.2.1796643598314;
        Mon, 07 Dec 2026 03:39:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd40sm422280866b.20.2026.12.07.03.39.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:39:57 -0800 (PST)
Message-ID: <dc9f7c05-f82c-4691-b8cf-a6d12d106a40@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:39:55 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-3-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207090656.158494-3-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX7EcNER1Pqa2p
 jL/2lH2Amn+vurYryOHJa8aCKUV6l/Eam98zsuDGsiZGlWRL0boY61c3J2TKOicR5fU44QbVwQs
 Fup4Zs2Y11yVz38xw34EiaMbwq2V1tU=
X-Proofpoint-GUID: d0j5WvECnujLMSIUBvqOTZ9tZpLEua0Z
X-Proofpoint-ORIG-GUID: d0j5WvECnujLMSIUBvqOTZ9tZpLEua0Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX8Tppv+7/FeZo
 STH79WK/mpXJkQ9/SC8dOXzFyVYwZuyxU4JjKsCSO55EBtNBWugwR5N1Qo2gjDBJCUe6/npX6Vw
 USx0cs96GRBLdQXbtjatmAg4iy1cI156BFmv1p4HNl2/j5qAhmigyTlH+8H5nHhSk1dUppYE0ur
 p1E+wNGhMdxRkGPNykYw+tm7hb9y65IVOC2NN5JDNA89gbfii1gXf8LxI7ni3vpTX4sZHazjrYu
 3+Yj9n00Fzbd9hq9dY3bWef1GiqQWPuYcPEwHTUENBHKb+6CDu/XPPfzGIiDDRu6mB2xGbikMzR
 UJdCRTcHxvUjm/4neUnyLb4eXVjeqhwvSE3kPfFSdJqMEofhb1prSXcpbNlrFnHpdLKuhw22TqF
 4FLhf4s74PpUEwwk3WGAbt5O85GreBzTW0x5eJXPc/mmLFr5iri0/jhkjwXvoUrQC1G0R3YqpR8
 8kkVozsfu+FmnOW5VTQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b169b0f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=jTyTHdmRRXAO-zSSZMoA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 10:06 AM, Val Packett wrote:
> Add the CPU and LLC BWMONs (skip the NPU ones for now) on sm8150.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
> 
> Compile-tested only, Tested-by's appreciated.
> 
> Though since this exact thing (sm8150's table) works on sc8180x, I
> wouldn't expect it to fail on the actual sm8150 :)
> 
> ---
>  arch/arm64/boot/dts/qcom/sm8150.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> index cef84fc3da3e..78f428ce74ff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> @@ -1831,6 +1831,106 @@ mmss_noc: interconnect@1740000 {
>  			qcom,bcm-voters = <&apps_bcm_voter>;
>  		};
>  
> +		pmu@90b6400 {

This needs re-sorting (also the llcc node)

The rest looks good

Konrad
