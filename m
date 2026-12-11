Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994436;
	b=NMAfnIaOCpHPJZbLVPRla1QrstYLivYyb5y6OSvLAaGat7BXZN6EsFMqvOBiQ2MBJtDE
	 5X3DIHcxLgv/hMEBXDrzyg/+QYghABfkFUS33iSBfQiEe0tQk+pALk53HNeJJOY8YLwmn
	 +kKd7Gmzi4eOdtbW52fYJ5U+t1JlCm1MQiN13BFMKyx0oIpUhej5WKcf2lC69zfXhYpO6
	 fYLkRcosQ6f+M8GHXI93xEX3B8sNY6zKKHs/cFQQEs1S02g0OQx9lYeghNL9X1ylhJ8ku
	 zwESskFoh12SEWqESRnAKqcvU5j3lRO2Dj5W89/HwpoxcTlWh+CADnIKdOc+k1RCjyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
	b=JIoPFrBGIPzlqT2UZl2+qKaXGxgbIU3jtxMAlK2NJ86rnwShTXvqAK6NmYgG2IxqAsmA
	 JxUNKAZOVl86dQ2UodeDvWJ2X4H8xxEMZ1zxkNfaKmsZW2a1YedfRmmUvl2gZRjLgyo67
	 w+CjHXklR76gMHhJK+IoMxkLpAfu0rDGDYrXKxNKLS+3bf1SJ2akp7ZNEJphpbagC/sud
	 Nb5cMr/Z527+tsy3nSN9lOFYWxG7FQG/v1yshKzTipVjAzSMTikdUqeuqQWm/dn1zugDg
	 LuPNsNJbnQdzkWbfjwSOcsOIVNMP4YjDDrvg3Cp0WC0kMoge5YD7C2fcUsvgCKP+sag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LW9LXcmS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4mPD4rn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADA1606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADA1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LW9LXcmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4mPD4rn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXfl2956628
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=F6hDFg8zkKA8jaqCtsDpBjrs
	s7eOUFCyATj7mFvwTD0=; b=LW9LXcmSnf7x+R9nHzh1/L6Fp5oNiSAPj9t01Yb9
	A78wcnziVgGBIy0uDGIKEXsUhMk7+xgwzqunImBRyb7gl3HYEbNwRg7VhPXPckYz
	b7AxExkBGstb3Lt6rwimRU5q+cY3pCHuBhnHsyAZ6Oqu0m6gjG/OsKz9KtT0LIFR
	+5WecSos4mqowqyQM1pLddXATLZrryyWFEyokwv1KOMLik8BrMpQlryM2VD98BDi
	a2lftLseIbT5244+q/rOWNHF1OIRA6MYzMe+/wYRuLvV21nhC48TxxweRT3Rt41Z
	5bTHbOxhGCDFoKIH40dw8Z2uwIzoJdp2LBfrGjJf/snZog==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw32dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:07:14 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so74876241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994434; x=1797599234; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
        b=D4mPD4rnf0zNgWc4H8cpTbRcKtidLrfibVhgiJKYdU9fLXPAKjzwNCu97KL8uV9q8A
         ClYhgb2qagLSR5cJesOtGLTsL+Aa3cy4CYh6i689f0UAQ8ufPMNPTPN6VTELg6QBJpGS
         C8jjBiNXcVpxigbNlr9msJOk6zbwLgOK+spYYSygHLbYb4/+kNLMniyUbkYVosP8xnSq
         eD+oQVQ7boKRtcfsb6wh+pUTBFdo9o8+4aPwkFmQnbLduXDwwlyYgcn/NKCayeFvtBbw
         FKTDSOhhrXpmuuEWIzmAJ9W1t4YSni+ufwvM+zgHvtVkDGNxiJtF9mhMc2IsFp1hTOIj
         tyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994434; x=1797599234;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6hDFg8zkKA8jaqCtsDpBjrss7eOUFCyATj7mFvwTD0=;
        b=iosrzqmZ5kwUVCVCmlryfzC/Nip8Qa5HQCq9XN9WjBx2N95WsKgdkHdPNXW9BkDdro
         5BF5uIfHjaoneNoKZCO+lIXUxYEeFSKFrmUHbMHf6dHdSX7Q1yBXir/IjQqFKIDhYlQm
         vdnR4SZIb183YTt0gvFJCCs0cl43ZxMh/9LgPt7BvlVgIWrxv6Xe5eKPJceHb0X8c44X
         +gY3s3Np5aOTxIQJY9j+JCUub1t8gF3PLU0OuhNm/gcjkeCbnY7Dv8agozfc7gBd+hUn
         9UuPsJewPJHDJPYuhlY6NN1Y6ll8bNEv4oY09x07RR3oyfDPBOn92Fu6OpeVwEkCG3Cw
         2rEQ==
X-Forwarded-Encrypted: i=1; AL+hErHMOLsEJ1bnVAa/cyoi3psQF2HSsNKmTFWAUThH0523odR+ADpNwiab9cam/qqZaCqTO1H9kUF1dnk+bIS8@vger.kernel.org
X-Gm-Message-State: AB4q+uG9V3CH1ivZLuiav+yMYDDWlfyDrvBeSOTea/14K4jC1pUcwJY4
	GLBpAuh9DZTUcpfo9HCyoKPrrHBYI/EmeEH3SIUMWLmhnBtFmuxfUZ0wAk546Yb/EIh4OagnfL7
	5tZKExTbsOrwQJNSX0PFr3eWevQr/NP8wppi6g5C17SzCfK4S3+uAysnSEXQ7c2czDC5N
X-Gm-Gg: AZFdTZfiBqgOX8rPxQZwWskCd/pwZWL3nPpgm2viFOKsOT7OcK5RS60r7C6p9GR9IfF
	3kvvgZrv1DJiLA6QtuEJRdKS9zcqm3qF2kczMwdB+cSYalcDG+nopsmk4ddB4JkakVe1Xl12SaK
	un2+ZkCgXlHnVYfdJ1A9U4QqguGyJSgqRPurzKfM0Ns8ADbw3jqB4y94LJ4STYQAFBPTghjqVz8
	duIxSp6yxCvUGOL24CpZ2JfNaqDFPHbqhi859B77bEd2B2z2MUl9GAl1hnAerMF2VE9V0cOVZlD
	GP/W/LLAfxupuuCckfcM+6LHHbZnDIfaMq07zvSw9wnnhJLbosIT7VotRksrYf6UWNaUwz85RtK
	z9t8VtJTDrBADKDGH1E0bI8WpU95kq3CNRDeCKrK/OV6j4014rQMViV3WhYTQZ0T1RfDoEv4Kgg
	==
X-Received: by 2002:a05:6102:510d:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7db731d3d30mr2096096137.11.1796994433701;
        Fri, 11 Dec 2026 05:07:13 -0800 (PST)
X-Received: by 2002:a05:6102:510d:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7db731d3d30mr2096065137.11.1796994433139;
        Fri, 11 Dec 2026 05:07:13 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm54708735e9.9.2026.12.11.05.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:12 -0800 (PST)
Date: Fri, 11 Dec 2026 15:07:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
Message-ID: <mb2qmtjszkr6th2jbmpqxuvim3axrbgxnoyi5we2zo7qgawnl6@ass2qu4tlsxo>
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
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
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX0DWV9q960Qog
 sKk7B3Mfb9mUtVH/RIpkYah8oNeTNVMLye2kLy9DIOkNjY/eJ1u1338QUaUrIROx2QgpHDeeh5A
 VYZ/C+BD4eOgpacp/DsoH+PD4ikwR482dzI7w/C5oYE7Emn3kXMHJxF8pKVGMFRuui6xYzw4ezq
 hHyjOtHbl6T8aERruLhJlabNp4Az3ShowE6z7R/BtHCTyfoJ0xHAbjlRb21TpkgkCp01xJiS+1S
 UlSmVF8C6Q7qJTQFuKd6+s3obDk1azgg1wj52XJpxnrJfP/ulnJYecFGbt/Wf+in1urEaHz0Vsc
 hKZZoG89/DheeecPA+WcBaxQD/Q8VSuskkEgdqHZLNvaSMU9WTAFAA/FwdpihHpCUsAFPvuSaao
 bteY7YRA0z5L3E0aCO3TNMW3uOXcVgtyDydy+PBzIy6La9RLk1OPni7jcwh5M2pETbpSy3hpVlZ
 6FJ0Um93CsVtKMu6fuA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf582 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=HTkqJST8Z-aRQ7syjMoA:9 a=CjuIK1q_8ugA:10
 a=AYr37p2UDEkA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: D_MiGtVCVQk1UU3q_shHSFGW8snjRb5M
X-Proofpoint-GUID: D_MiGtVCVQk1UU3q_shHSFGW8snjRb5M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX8RfaBwm5feJb
 wrsieXP8C5nRJDuUGGq8MHzmdHc7bH0upNwMiZB3TX3QLsqsc7hwkmGYLC7AN/FKB5eI51hdehH
 C59GU8694gXM+ySbgExnwErTXbC+3wA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-11 10:02:15, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
