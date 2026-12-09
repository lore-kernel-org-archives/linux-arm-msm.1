Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798917;
	b=CEkzRi3vRgi5vP5FJXms9Ggj9dOpqYCv1WX3ZqH4fEoPgW6suh4itfPzNl6RDfP8eBlF
	 QhyiqV7uSEzVwky1LSykCrVrBwPeSbFCCMjfR2Dp4jUWGspgc9KZmWSejIcAbdABZ0mSA
	 LcWIT5m7eo4bWXpqve5dToESnHPVsrSIUpui44ngSJvSU2lrNjgj08Sn2A3iAzBZlNnGE
	 bsOPPXFKfuQmjm8+N61cJe+OWQSNVzVE/S/xxcWBVYDOhtWaBwdRtiXJ77RhXVL9S42T3
	 kaXeLlAc9+oB/oLYJFyacZlPfSJnhJetl2H8dbKPbegtifKkdwDURHlgHtnMVEv18+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
	b=ikyWP4yO+DZ1FB8k266iqXnuLPQ7SlIvlTYV+ccVI0k57CdEC3Ki1NOdZzbFglfDDHAx
	 h9EJNf5f1PxybKsQ6ztuD8pTKysDvdeaqz7O+3dSKkOhHUQ0Xlc1lK0PDdpffFGuFWKKt
	 4oM8FrJJc1+RUnv+kMAtmFbuuXJLBbIe52IWuYUxr4YHgwST8Opd3wt3Yr1P3graeZPLY
	 BHFFRuyYOewVoaktG5Tg1/yCUG1VSa5aezIeuYNy0YKbooVZaZeP2G5GdFwQ1NFlw+UGI
	 T5kbub+F4NMhfcHIDc70tXCbkssaAUfYlDaP5jO5VBOFWYSEIWRw/FDnS7hjK9WUbNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NMzBn/u6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DC4606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 06:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DC4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMzBn/u6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B95PR3E3466790
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 06:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=; b=NMzBn/u6tBJNq0qL
	k1kZ2me6X9f+ffoAdrPhnS5gZZrhnWTOj/0eQujVyqhYH3QlV+Delx8pg+0u+j4w
	MhJXeFFV0OHs9Yt49q6ftzyFvmhjRZZKEmWeCf4uwaphXTcxfsOdrNJIOLLs6NUk
	Hic9wZtu/JIPIdXb2bT3D+D3I5ui5QDZJavnJIQYTkzBVI/01FpMh9+EQL/g6Gtn
	hvEfJwKpXzKpmVX9Om8GUjihUE0BiahqL4WDyIc4zWYYR7fa6DscdWFByEN33qQ/
	NzIY6wo0FOWnDwABbGCUl9orflBtScGdDXPoZftywu6C+6kCsuHGAz7Ksk32LwtJ
	A+Zw1g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh921cu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:48:35 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so505239b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796798915; x=1797403715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=HKEIOTeMSH+M/VZ3LN5P0viJJ/4IrTXPHrqsuc+Ukn5hDldfMx4z9JbzFR8rWZS68i
         WxF34Go2Yw8tgiAMBeSVaHDP1B8PVymJhZpeob7hjl9RlomS4H557ocxyW3mUOoRnOwD
         7jUH4OJ8ESasj+iF/iDIZntVL2/YVLD8i3oT8n4WHcbg+2MFtOlcM8ca6UV8FbN8Nem3
         LPyLMrAzdJEEVcBnqW/v19Jnv0ahneXpb2SvHVjsQ1XHtUGv3loZhGTszNfZbj526I6f
         6/0erPOymKAI25g1CzybQKzqA1ZZodxvctuH49x7Ezaa2L4t1yEnH3oeSGyG8o8ukF1l
         cwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798915; x=1797403715;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=KKSgVmY4KbaZA8nH76pVNCDnUdHO+Y7OQmqpPz85ARkmiki/1FgMELdbsIftQ31lsU
         7hl2JFwXH2A+rEfWIgsjA5nPn0zUq37rK5KXnvOdak/sN+idGGdTfqNon7kMfY/TGzJr
         2JLhb+XO31IUMQhfp1118YaPmm0RR7WcZADHdN09q0hKC155DnrTGnJ9pHBqcQF6P+K6
         gvf2xW0uQKQN2N189b7cuj+1ldVNWi+okYR444yKAY7bKq2UNJyA21jY0m1xjdnou+oA
         OZfb4wFb535sJAT+nLmaMnNwtLv4kwS1dKq9KWT4tgj55LZcqE2jM00o+6v/fZuD3ZJZ
         uxRw==
X-Forwarded-Encrypted: i=1; AL+hErFB7Wt9kzi7wXGvio28CKlGpq7dFR+Tf798hPEWFShLO5pnicNM2ITilQkxVkqpPc8TpRL45MPNsAxd/HYd@vger.kernel.org
X-Gm-Message-State: AB4q+uGcwomHmB/Q65VnKFgfLsiLqhqcGEEZ6oooCo2cHel+5GTdGh4F
	JTEky4JjPIXp/5w0rVDKGCyJG+5hYgc3RGbO0hKdHp3UIiGmreFyAx6H9RQ2wyCRefkZGzBF59x
	5D8SJOEGFIXT28/aGNfTG5VewY1Dhy7bP2LhYSo+BwQJtcptc+VsYXwgR7fpdqRFvf5kC
X-Gm-Gg: AZFdTZfenEIi5//YOqkHapRP5W3+4sKKT404b///AoGYjcN4sQP7YA7xexJrpeIOPt/
	S6278/964mMBAIOKpc7XqcPNhjKix+6TxJhZHIGsiWKfHr/Ghb7PE9FSBH2AtW3UZuqRNfnM7lt
	XJGgeJpEFel/UdAIZfKgHSPA7dwLCCoIpYgveYZGLjjzoEKIpO6f6Nb+FNoWd82zX/dLPBqZRhZ
	HlA0i266lJVys3+P47boozhpG5OXLcb5ADw71vkZVISIcePozAysb6WRYO9PPsc6Cptede27Y51
	/AhterQte1t6rPEUpVtSB1hyL7iQCOXaCLQLOBmcm9CQ3L6cjP0EbPlusCcKT+oW1MwcEZBHuLk
	lXLhWxGqeHoHTU9kbjgPdzstowJW99AnsdHEitm15e+t1BLr8f1h3nMSLkadnrL0IHYHR+GIsmn
	iEFHiRgFiuPa2bFTp8TVb/r/4B+zWIImAaBQ==
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023839b3a.23.1796798914817;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023810b3a.23.1796798914358;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1029507b3a.48.2026.12.08.22.48.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:48:33 -0800 (PST)
Message-ID: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 07:48:25 +0100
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
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18f9c3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=JAnspNoV8rqVRTSscsYA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX584PzEqba78C
 pL/M4ZJjXNPiuDWNp1StGwpGlz4RagMx6KkzWEq54/78Wcg0PCjNz0IRjghJoU5m++niAphvs+v
 hFEMCcO6X07VeLuSbxXCqm7kBZm+HQdbMuqtCBBV1/d+KF04LxyIfdjBGgstgMVjf13Brwcn6wn
 GcnUYEYsvd1OjTJGI2v4Rbd+AV7V5gZLKAC6gYnM7MZB3qKKjM2zJrVF3ru2oozvV8DMjzeQImV
 9yBoGYBbLiWEcVAAswBsthQu1jPwtf781veX3gffvaP1dNP1D+Lw3mH9tMHlYLMY4YnVW7ELURS
 P8JSkbfjUNgeXgAcvv821FAHjg+0jqdeW3KZ0i85DjkYACSVLuJAiKCKzPP+VUeLhr/iTi80yC9
 KiRPawMJp7WqiAK7Tz8oKedef19ycMCiLHfix6wsYCIS2e5Eptpk0fSy89jKHtI0LCbNMh3Gwe+
 M1u7WwsEte8eRZeQFzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfXwIv5gsKlkyHF
 aDZewtRqptEIaxc8j3njhCRcQFxAR8TN1lHGOjpKVSQfRkZrxO2Us5+YQUAzSfts0zqGfWHCmen
 vqVzA8ERtuKXtlhvVbvo4yxQE7HJG6k=
X-Proofpoint-ORIG-GUID: 9u6om3ZT0hGa2BpWwWB-8jh_k70kte7D
X-Proofpoint-GUID: 9u6om3ZT0hGa2BpWwWB-8jh_k70kte7D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090023

On 09/12/2026 05:44, Taniya Das wrote:
> Are you trying with the latest build combinations? The policy is
> updated on the latest builds, so please give it a try.
> 


This was reported as of next, so it is latest build, unless you meant
patches merged after that next release?

Best regards,
Krzysztof
