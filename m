Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245911;
	b=i73Sv57G2K/p2NL1pEEQma63gFqp4dglRHq1lPZhHMxRaAfbaLo63yuiGEQxQq/dhgSu
	 3u9BJh1vKGzAZVqtQuCG6l7FZ6nCtro590AeAMqajLNIKKGCaJxDMaHgmK3MddcfMeECM
	 dUsPmluXPbH8RqpjIrHf7Us76Jf7hdbWQYu0+04/eLTKFEaT5tq9PPQGGcKexU7FA2i4R
	 dG6NUPUVM40mYBvrzsMJKcacqbFv4FaP3NQIjZ3ElB/gIlC/HIWd+Zd+3I/8+OIAeEEEd
	 +NISHE9VDB+G00BIlkaxmXyxMF9S7ug2CvP+eRWBuyizDm4GYvxhCqJHAlDg3k+kjNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
	b=yAoy4OrYDNcHnZouVIoXJahwOdqnl3/+cdoAGpHfSNDoAdSY8i53SAARUVsmN1uFzW1T
	 CkcbhqP/BLR9wxaqVZ/vY43jVjDn/qeu4O++DjfcxFk2ew5TEBIkqOLkRrvu+Z41iz34f
	 +3og9HqfPMTy+Zo04aU42Y+l3oBmeFOKxMYGXkJ7JXuVT6hDGPEp98qKKcntWWY/Icu4U
	 y0TymSZgdpnkwScYEVEWFGkzf9w0EJSd/9eG1SrzVs7XiXJAVDfiTOMNrZwNFCLYk0/B5
	 X4bhOByVi+INnXOQjE8mr5zNbCl+BVk5ST9GS/nBtWgkzsOadDfT/mEpp7HODV6yIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5607606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5607606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhDXu2707089
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=; b=FXX+rHV7s4pLVcJK
	dxmEY3qUc1XZZqHAW0ncMsUnHRHIP3eF6YESQNG1LUsaRgNBDNS9JiAhTePbL/rI
	rmxNsncjyKT6yB5+ib7ugNJ6CFOi76pAzRfXXvuX7DmjmMJdTLfEowxeYpVUIB9k
	IOSt6PLWL9yvInpvfXHb9FSNT1mx/08Ih2/nHR92KudYVKEdSfCXVsXOYKUjTOyl
	Umb4H7BY80BpjsIxXURIJROgenrtx9zaju0aIi1RrIxQBs6BZIszUkuTegXXjd8+
	CGkcONNd2cRAzqbCoFIyELXFSw8kWGHCZw+R6F6VpYidPumywbY8rN6AFVrHIQRn
	aAQgFA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs6hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so2626071cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245909; x=1797850709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=hX9BpnjM53w0WzjFSnz83zKGuQbH822A9YXTgXGO0JF3tX+aKSy97bFwVSOebAGo9p
         t0/VTdNfB1wY8QjrZsPGc4G+pQm8BzNYVbr71V9nWvjAbXDUAmZ4QJPxc533HukvxkLB
         KFxhyUA3uKP0DT/3HwPq7D7gzijqlSjKJ8zJcUPTRf7+MfYUzEWFFbu+SsH0qikKb1n+
         0Q6RXc7AbbwllgIkSaOiN4m4LLgB4Vt8jRRYW1XCCwoFED1Hm1Z4aq1AiE+SgkkN+pNa
         +/aHCmp/eZdBovGsMR5CGmxsSem0WAWtgZ+ivGY2s6C70bzER0+hbNYR3Pdjzquxg6v9
         Tigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245909; x=1797850709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=gp4IUcioTwCWrhgPfwGQQTjVqhOq9O/2338wy3Z65bwC4QJncCoUucj5M1UgELddCF
         WpkxpshlhJNPoz9LdMDxNKag43ErfkE0AaLMcl3ebxSy25O+5oJ81rIzc+hc3e4/YHBw
         tdcG7YgtGaTThZGb+jo5yl27+5oBvcCdDEqSsjUaMT7C9i4ZAbiq1Y39jfPqTzSPXSci
         xtIPTxQOtJFk3k1DdEdGm136Hu+vKQ3CZWya6D51U1y1hvdK2iEVWOs1SLntat6OIswZ
         P3pen0mRc44xXG5rdZp8TxrZ28Smj0ziqtXzx6W/NlE7vDkeTyLq+Q7eCcgevaHwsILj
         Tljw==
X-Gm-Message-State: APuU4Z8FhZzRr9UKBFBX0JP8ofZwhAc03DxQ1CrIVSsdD/gJrif4bleC
	t3QVUhhiEKcQOZ9jM30KLdMSkXQz1xYizfV01PYkXwv7bi6aQ/In91mADjnobIGrbWQIzVQ8a9Q
	nfiVom7rsHv3+MPY2BABjGPH5eMSIO75C5UQpXAsX6NCJg45l2jMkGFCzKdSUUCaDSkHU
X-Gm-Gg: AZFdTZfxr7AVPyi6Cq3uBffe6ZeiwohbrXnwidB5Xc75X9cjjZeXmDlRfV1qBxKCXRS
	k85qzfcRn4pWurZyc6FDF1/uwO2bq0d/mWNYBWKH5x3iolqvIjRd36AzzMuznA3kDX2T9WLbXRb
	/zC+Ehxbf2ru+Mg2UDvmnCkBfOLf/0GdncsWGVoCaWT6FlzkTPx1xhR0YW3UIKdJaIkeV+c9IB3
	xtWXOMFFp3K2Iw+7HPXWyIur6hxkV5Lh8xQHo9yacsjC2yudsdXdYhuGtZsfU+FRJ/6ezRqqgOX
	FyFeS42S5oxVrbzOokKfTaH9BRloLaCVcvUdNdsc6ZS4a/iq06BjwYr+B/eBQ7goZrqck4vSJYF
	c5HwY+gIff4y0fOE2Me67ZAxBVomwJOrsOM5Rh2299MIfyZntd0C3Fhxa+OutLNjqSpqinLY=
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89162231cf.1.1797245908889;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89161911cf.1.1797245908464;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892b7sm163687766b.20.2026.12.14.02.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <71d90d6a-3f30-4ab3-863b-47fea07fd536@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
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
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX5cI6Sg50xGcI
 htn7yECp5MXxeFGJqzS5Z7l5kod+ev/UusPW2YXCUVbPhmduru98SIrHm8Or98J1oSNQjqkF5E2
 HLz6gYC6vY46OezHvGJcCP2aYdX6g9u7lGgOmemq1ebzdQkYm5ejSrt7LAOdzdxqX4p/cES4Hk3
 rP9CXTCfzE/br775R1bd4CNhoSN16gLgf/AOFXkSLvKMcRU7hVzvyMc9C0fAIIXgPXuBveLA9yT
 zzJkJh9PesLQeCWok56JlrDqCTHQhwYtae48lpG9oFsR6cV9tcEPWqpZBZo/E0+ImwnuQc2kODM
 TYET69ClBhUH6BCouanlV30iqNxKwXoy1VbvGHE2n00NkhBQAK8FY3F9XGEDxE/eMw6vgA8ea+E
 NzYG0m09UYwzop3jwTIiLEWGdxdRZAAWthZxvv0R/v5xfUxhEUJ83bshWpX63UGbMhzk+QfrUBH
 HbqdSvIeDrhKmCMr4/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXyFWCsDECDTz4
 VRnZIr75UFmJ7Yc3wOApH9hD1Fjj8QCUyAs0vHz9RWZXxwpbjm0pz+SBF5Leg0KqikAzDzIaYT/
 pWE/UAHAHgAGTdtivzhBsutmV5gI3Y8=
X-Proofpoint-ORIG-GUID: RYctvB-4wFDblrZY7a1GVKZC1bKT5iLZ
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fcbd5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YzURGcWesGG-5-xJePcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: RYctvB-4wFDblrZY7a1GVKZC1bKT5iLZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
