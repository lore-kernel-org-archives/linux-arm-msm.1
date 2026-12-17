Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517535;
	b=ieTxbF+lFp+kbD1taPSgm4UMv7USmA+GmbxkUY8BGkgGGyyaHmPbJ45VDAF+aWcq+FVV
	 gy+c/FyQXpaG+gNbUAzXFcouQG8u3m66KY2KQiUB0Nbx47iYd3PNo54LJRe+ZNlPtq3RG
	 oBnpW8n7JQl4E13046xRFyG34x2wbHF+dd2g/ieEkx+9h951wEr4tgvChBYaJtqj94+2B
	 uGhuxrs+B89hTZWLpjkndu8g/8XF0kC9n2P2ht9Yd+RZMPJkEYb4lP33nK+OlpQGGwjhe
	 FdKDimduDzqsxg6KvmeQnaZfMCnsfX1A2/TGUO0UPmbML+1Z9q7xMWeDJBwEOnlFoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
	b=wdHW5e38gks5MEjsTQhdaxnJTnjxgvUwdWUgtXXPA6tRxIVGv6wJ6s8prEWHLsm9kSaf
	 g+tenaMFluZ586uOXsy3TqHA03j7cwulJq15x9c7phYR1jJIOj4XJIm1wRdymt59mCOza
	 vIqa/kq9PykyrhHmlY6DzL77cfqnfDykrm3UDaySsXtReaSMKUH6p7PJmNl1D3SjqYHgx
	 tFnMRLzSBrJSKyIFUMHKwr3AH61hj/aqjIVicJWikxhrzX6+dpp4/AS2q8aNZAR/pmbyg
	 HWnC/yJzckGe0pMXrkgARKwcxSkSj2uQOEgxUz6oiRny4i3kroEWQTEO0GUYyg80kTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfxI1nCC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928AB606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928AB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfxI1nCC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbUj453565
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lQRSP/I+AhdywIb6BE7+X8jc
	eGN9Du8hTQmyPviiT/U=; b=Hvk16mmquqBmUoNA2r5T0RtJMBJ/FlRWxG81NJVH
	VMgzmuipfJjA23Vp91PYxkipIl1ePQJGLNQKDpZh9EEbfdms4OnIRuIZoBPdtLCU
	zimYAQ2LJA+j/1Nj0V9qtd+PTrnBBIVPXzipPSs1qM6FfnUqzZ+kj9lMZXtU38Vk
	BIc0J03tNZhbDTLuUQLdxRsoThmdH6Z+ps0cFQFvQ1dtBZijWl5KM7eMZBV4ssiw
	Qo6VpGIhTCeMxlWCPiDBKjWVSp+Pbwo+rjs7ZK4e2DDNQej1x3n4B8FAy3tCXVoa
	3EAEytBPSQtEuQxooJ/UeN5H/968wZ/g6/WAk71x2WVtRw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2sk42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:25:33 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so161647241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517533; x=1798122333; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
        b=gfxI1nCCxcPA2CdfS5OkqHjYpMMVIERxXrTNf89RktXKhYvPxJNO70zo7dAV14CtrI
         Wyvoix6WuA98o0pk31gkmm6fkh5dP/lYGTN6PRTEEw7sDM1z3mDc3SMWpSt2M0ZtcstS
         Bo3ags+v0jw5NmEl5NZhxTSe0EHAatsj31QG7bTb+0IwC0XSAsPBbG+qJK2PCGtDrwRH
         ONivxTd+QsPgwAO8dCNJFSwegZa+kh+RH49Q672po4SEh4ydMCHE37c23Zl7YYieAZFE
         TtgBT3BznU5OCdmf1S/Sp7wQoUE8zBBGmNpX8R+1TZjMKLHOSN2lI3wVu9TAZtseKQSb
         5Lrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517533; x=1798122333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
        b=AV4EjhrAJsffMB3mory8uiHCrostfQlZXeFzg6OkNtNV6d0GpYQ8Hpe4bLYnTDG9Im
         FWEP6+roUX66p/7AretQV8DKvjjTYMSagsunJbkbLr9ndPPn4Wt1RUJzkzDKdl4xCfL3
         9RGIw5CzXhNcwlyP1o4fIBNQZZunNCH+9i3i1nY6twQiK2dd95onb3+DAChVjpbH8JP/
         nAyJhpbrNnCeBXwamMfSi25wn7xvwHSsEBdvPZKWNC/3AiJ8Mt4YWKZ9MHfbb+feG/BD
         yXfzRp3DGVbioVH5ATGZvmqmgK6/wOfDNJlWKwvwQu+r4YbFxq7YpdNpW/x5XVSxbynj
         nJ7Q==
X-Forwarded-Encrypted: i=1; AL+hErG1cQ65axlDK9NYBVI4lG3kpg6ZqlmngqQ7S7VYNPdkPz6Z2wft8GvFAd1jwDIc+u9P146PvIaqPoQ/U0ag@vger.kernel.org
X-Gm-Message-State: AB4q+uHoDN/3hugWBjfeR0+cS76Q2cJQKfqGQNOoUMWDgS1lO6a83n89
	fyL/yptopN3rrpfA+QuV1h9iUQOxsdQh3riDFNhgpZ8tW70gr1cw3TFVPwaNwzx1XCbEDD297wi
	HrshPAg0/q+j35SdOp3Tcjuih0gEPMgMjESbVGyOrfp4EDGVEEnTFhHhaENcfVqW+D6KC
X-Gm-Gg: AZFdTZdWjCX8ZGq2WQ7/gbITGPCCDcNuug61ECPdYfirOvnFyKeVeqjv6p4suk27/jm
	gKE+dVTOwIiwjHj4FeVnabQuuR9wPbhD0thA2sgZrI4j91cghxE527Z/E8BRN5tHAxf7LbuzSLE
	Gj9T8T2gBv/IeXz0VRyNcyL3u+UR63N0+ShqFkGO+qY7iq4+DbXpBAoyuVzrGZW5jP20VApuctx
	NC2RX0ThCN94J2oWkk72bYtvb5QXb063cAxEkqD6PbOnIohEWBD/GbsPeumjZb1cap8XloCbNqV
	P3xe3SJogWsP6GcA3Mo64tsK8TNOSLw4m7bU+S9R5nL/RCR3caYiBskcc+ip/9ZjJX5Xalu6llw
	cIMON1eQYO5/kujhjiX8OZ/bbSW4v/esdNeFfDCpCigN/uZrEsLPqzvNxYsHIwYrxV2IML4bizs
	/u
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr626519137.32.1797517532523;
        Thu, 17 Dec 2026 06:25:32 -0800 (PST)
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr626446137.32.1797517531790;
        Thu, 17 Dec 2026 06:25:31 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm217028585e9.11.2026.12.17.06.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:25:30 -0800 (PST)
Date: Thu, 17 Dec 2026 16:25:29 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <wnpnf2d7kceyrenbt5xu2pl7bhqexa2hggtcvo2eljqtcmnve6@wqxn2v4wtbb6>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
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
In-Reply-To: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
X-Proofpoint-ORIG-GUID: UpX9SvTdUTIhobZDdL-0EKtM9ij2hpTu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX3PBzAFAAPny+
 EbQkFU+gY5qDhRojlYHZUhU/zApZ6Nd0vlMZi3kPFjIcHhYiFmYTLv2NsaOHr7yL7HfhcGzCive
 njZbL5eVFQjC8KFKseoOkjXdhVRQP1g=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23f0dd cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=_rQJ6ve5AAAA:8 a=EUspDBNiAAAA:8 a=alfxzDfSl764oHwQ5EAA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX22hKAAin/Iva
 O2OMiLH1RoakgyNn+c5Db0S7SkRyTjW5LzdRJyLTjiasDwPo2n/d9OIuqhOzYSqRfcieShA2rwd
 9nR5iPedm8ZIgmoZ6j86C6KH7NjsR2BejQfZ/U02d0z8EOQ1eXGA+HG9N48BthNsPMMFlNWDK/o
 FfzANOLsLD9Q1Ltvk+lvQgw/3v5z1o9Vzt3TRK0p7U1SaRX4BTbMw4iCzgf+3uJs6BC92EUkE/Q
 AikvExDNTmvMqHQBR16h7lbRCfON5XqCqRB8uPA/DTv0WRzcWHwz2xnSMgvbnDJCHdMfSyseuT9
 PqQbp7buDEEci+Vu+kDV4cV3Kk9M52novtGCp7o3G9oUriEsIpux0QKkNaH+weiyk5eu8xbS91N
 z7v29+b1EnpaOUMANshCJY9Bd7ffEz2HHRIz7UUxk6fPlJFj9Rh6qKmSY+NbBhXzVzoXnLsrA7y
 hF/pDgcMOQKGreDKjKg==
X-Proofpoint-GUID: UpX9SvTdUTIhobZDdL-0EKtM9ij2hpTu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170057

On 26-12-16 12:27:07, Maksym Holovach wrote:
> Kaanapali has a second DSI controller at 0x9ac3000 with its PHY at
> 0x9ac4000, fed by INTF2 of the DPU. Describe them and pass the PHY's
> byte and pixel clocks to the display clock controller, so boards with a
> dual-link DSI panel can use both links.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
