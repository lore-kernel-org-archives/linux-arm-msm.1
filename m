Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901826;
	b=H1JYaJNrXeNvDwvHNUGA8+6n3yu5X+hJQs7tB0uxYQgbC/YUoyVkUz1EJH5727UiFkua
	 2esQJODmly7FvdcuaGGhGtDmD2ztoH2b1qEx96hK6ZDcZ7LBAqdS+k6f+MepXnXqQxMBz
	 KlDgxljfrdB6OiXoTb0bH3OIzYwnyq/8xxU2yxgVokIB7hTr//O2MMd1Z3N2KC06jfIGU
	 pwC2DkmmGIisar7WQS7nMXfNC0/gyRdtJC/rzgGKsJYchRIzRO1r8pegOmCgWt934lIC8
	 nhNaUyhoiMDJ5HWdJyYN4bk/2dEGvGgEqnrGKkKsjuBOI6R+bNAsw1sjMsPsrNF/aOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
	b=aAD/nKGl70wFy/bTEITUPrB8/xtoZGQGUSvSdpdqggsoXFz0YOq8pdpgjJm7DVkw2yIc
	 1Rdzy5+uDJ3wSBODEjFrccCJehmwTz7HYFP/rd26BjKJtuh4I6OGrt3TopuK8gTNPy54F
	 J4Kjv64UQDc4h0LjY5cZo4YGKBhwqbIvYVxyRrhlsKyipsKuyE0SOJUIA2ECOx1qmr1jG
	 0ECzBjAZSnriLydvT/0gP+7bD8KXMDyFtfFIaH+Q9Irnh8s2hkrDcMd8upyJwl9XYiiQR
	 uokOh4LPqOehrfVoQ983znG3eRenJgbnR6cdLY5CA/oDSFYe5fO5izrOtFVxnX9am1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4ch9D51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cV6OxuuA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E44B606A6AD
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E44B606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4ch9D51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cV6OxuuA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAK15w2669097
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=; b=i4ch9D51f41hSzfx
	78jyDRwhnrCHqvhc2bTZhbVnudreyslqQ6kVIVLQYVkqD4dEOcKSDJn5rcDjn1iz
	7gvSkDSBDIxy72qT9eCIKFRAznZEuDgRUeo9Y681V5feQpDi9krFpgFIt6wEWdM5
	co4+kfPW/Uw6LqCGV+514YxjAs/5qZ/Mcmujl0Qqp/Go0fV9UeTu8ZgzyubSOP4G
	uynvpEdGz6jSqcyEuS7Uh7cRrGLccP1ej2Dc/FRJBjo7XXQTZf29hqNNlvIGDXAu
	o1CV6/RB2QSD0xFHWLUuIIyvGLFt321A1PE3W40G1qbIF9kWmp3A60PpUu8jBrtP
	G2PXOQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s06ru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so3995581cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901824; x=1797506624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
        b=cV6OxuuAjbv2u6HOtEdPvAkwWwlU/7Y6DzIuKSd5VJE0sL/MPxRyaLNH8ppaLDR+Xb
         xBVik6X4qPpjj51WNm2R9EGkIGc2mYDF8JpCRJlX//AL0J65wwH1SDlZpycfDmXDWMFY
         LcmfcvO5CyGR2jWSr9+xLBO13g4Sa+Lkv93iEfAtA2g54G/sKH4CKkLY/+3OMWqQTHu8
         R3EE8Bea8gcaFuDZBxPLmsQtwVY22rsamJ/XwPvP3qrVieZ5s2XEeakYQmFlOLky99iM
         ea09FH4mnc/sQGmjx39p0k30gwCjDPNyT5rWJcBfuCzQXQrJYQKcJeTCkuwca5lwoXwr
         YPRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901824; x=1797506624;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
        b=EkfTbVtRDClv40aIBLQYxdvCXYbfgIEc38MuGaDmuBpvNqRouR7MBh8kZ4nl0Fpdce
         rDVU1QRdTEo8aaq5J8wgNP0vc63fMTluSfoodjyqowqS7ll+JHGZFicSjArvx8+Vh8+e
         9HDGonMkUkFWsFbOtxZFutOrysqgn0a/bT58yiYT11zjkWK0LHLXCLaXkVQHl2RA2zLJ
         tQimxK9LeyWZ9z0kWkCXGWVBDL4LLordBSLq8gPGi65B2RiYycI9CNCL/a3mZq6epDYb
         6e02Ss0fsVlpvhPMKbw5RHfpZ4yg35a+0tWcfMGVIcpVEF9j5At2mE1dHPwxemw91IHr
         HWCw==
X-Gm-Message-State: APuU4Z+X75uv0CMzup6HljwxGuWL5Ljb9xmDYx3PHnlIxsemF4YqWklI
	M6o37aXiHb4aH3xRCwMDR44tetKXNWx9LJx7O96FL0iUwdO5y33w+tPqcaXZ7Yw4cgJBYH3Q3Ic
	dbvzwHpt4F7GQby6rUA4g5Uf/aCvfk87CwzvDNE5iW3NFYis4ovPHlehq3tfrUP4+uGsC
X-Gm-Gg: AZFdTZcM1pobcbv+Tc74aFgxl0b8ooNo2EUV9AbKFUYSpNTzpCPq7QZzuJiqhOzX6Px
	tmAshxZ54KnxwwZ43So6pam0tJ4eJkigTLxAudNQphKGtm901X+KwTbU/eRUbb9mH8mjGalezH6
	Xz0EOOQ+usH28XPSNahv59IR+F/U+CX1Ze+sCJrO8fXPzJPxDmDiGaOyC7/qN7T3ExFHwnr/Amd
	vvgSt6t7OdLUbE5HXxZCcwwzGnKqjkQHIimYv/jh9krxdXU4HJxMhyEt6cZIzvy5e4QzyCj8prN
	iWpLqed0c6Os6+YqJuG4LdegIwTc+9HEE8X8NKG35iTNi41E5Kk+LCvrBitayn2dI79LBCJXRwE
	6chMAsHK9Q64NX/nF8cxHN+XK0HOTS454qbxWlavVszUrrg62I8I/MN3gJUFz9XQQRieKIaI=
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62295601cf.5.1796901824172;
        Thu, 10 Dec 2026 03:23:44 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62293091cf.5.1796901820303;
        Thu, 10 Dec 2026 03:23:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm178131866b.35.2026.12.10.03.23.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:39 -0800 (PST)
Message-ID: <a291e06b-975d-402e-93da-6dbd8a5a432c@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:37 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXyZ+93X3na3pc
 j6GT6SuP7cmgCxh7AhtVgpSEKVUHd7b0DV6PBGRthMkS+3lqSEce/+YYADfxFgmLzWz7uCRKma4
 79mjMNaEdAmrWpLrf8FbLbK/fvXz4cRzwYsOVUmrN+M8N3J3koE7a/CeFz7vOCzds8XiW/k6N80
 dkugRXt8XnGfpV62eCvkLXw0a2ptAICcfr4Zdq0U3mFj4NDwGsLoe3z17wrAoWRKhaI1mi99Bn3
 //+gvCmUNMOjruGVdeguyLtsnu6nE9jpjdxlPy35AlH53TbniX7nyaOXmt+S9cRIsPsGScqaA5g
 cwhM4XxGSVd4kWwRzKhJIOlgknG3Cfj1JkhEvV76QaZuCepCd4TIV3aL6uYvui89x04E6drQf0X
 Q3OKBVqEEbonayMBmmOuKikYs4zjLcTE0WLIcEPzi67wR15rGHC0OqHkbV1VT3fSj8XVeuVZuUn
 PRCvpxm+HoNDLwZSD1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXyaLped8WL+81
 TxfnbGwnKcRaS7OODR431KeKfPbApFuyN+b5t/9KvY7+cIznU2j2RmClgRSJgjmWo0QjcojWxmx
 3r5iSzbUnWtFTN5HjoVyLBlGfZTxmwk=
X-Proofpoint-ORIG-GUID: f2Q9JnHoBuCJFuEKqK9PyBoWDUDZl80F
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8bc1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=WIAUSF1VMX8XG_AsndAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: f2Q9JnHoBuCJFuEKqK9PyBoWDUDZl80F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI is also available with a Kalambo
> (X2P42100) SoC and an LCD panel. Add a new device tree variant
> reusing the shared x2-hp-elitebook-x-g2q.dtsi.
> This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
